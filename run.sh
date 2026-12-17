#!/bin/bash
# Збирає всі дані для лабораторної: time, perf stat, perf record/report, FlameGraph, асемблер.
# Запуск: bash run.sh   (з папки lab2)
set -u
cd "$(dirname "$0")"
OUT=results
mkdir -p $OUT

PERF=$(command -v perf || ls /usr/lib/linux-tools/*/perf 2>/dev/null | head -1)
echo "perf: $PERF"
[ -d FlameGraph ] || git clone --depth 1 https://github.com/brendangregg/FlameGraph.git

# Дві версії: без оптимізації і з оптимізацією
gcc -O0 -g -fno-omit-frame-pointer -o prog_O0 prog.c
gcc -O3 -march=native -g -fno-omit-frame-pointer -o prog_O3 prog.c

# Асемблерний код функції saxpy для обох версій
gcc -O0 -S -fno-asynchronous-unwind-tables -o $OUT/prog_O0.s prog.c
gcc -O3 -march=native -S -fno-asynchronous-unwind-tables -o $OUT/prog_O3.s prog.c

for v in O0 O3; do
  echo "=== $v ==="
  /usr/bin/time --verbose ./prog_$v > /dev/null 2> $OUT/time_$v.txt
  $PERF stat -d ./prog_$v > /dev/null 2> $OUT/perfstat_$v.txt
  $PERF record -F 999 -g -o $OUT/perf_$v.data ./prog_$v > /dev/null 2> $OUT/record_$v.log
  $PERF report -i $OUT/perf_$v.data --stdio --no-children 2>/dev/null | head -60 > $OUT/report_$v.txt
  $PERF script -i $OUT/perf_$v.data 2>/dev/null > $OUT/out_$v.perf
  ./FlameGraph/stackcollapse-perf.pl $OUT/out_$v.perf > $OUT/out_$v.folded
  ./FlameGraph/flamegraph.pl --title "prog -$v" $OUT/out_$v.folded > $OUT/flamegraph_$v.svg
  # Енергія через RAPL, якщо доступно
  $PERF stat -a -e power/energy-pkg/ ./prog_$v > /dev/null 2> $OUT/energy_$v.txt || true
done
ls /sys/class/powercap > $OUT/powercap.txt 2>&1 || true
lscpu > $OUT/lscpu.txt
echo DONE
