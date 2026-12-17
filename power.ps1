# Заміряє енергію процесора під час роботи програми через лічильник RAPL у Windows
# (Energy Meter -> RAPL_Package0_PKG -> Energy, одиниці: пиковат-години).
# WSL2 сам цих лічильників не бачить, тому міряємо з боку Windows.
# 1) 10 с простою -> фонова потужність; 2) програма Runs разів поспіль -> енергія під навантаженням.
param([string]$Prog = "prog_O0", [int]$Runs = 3)
$lab = "/mnt/" + ($PSScriptRoot.Substring(0,1).ToLower()) + ($PSScriptRoot.Substring(2) -replace '\\','/')
$ctr = '\Energy Meter(RAPL_Package0_PKG)\Energy'
function E { (Get-Counter $ctr).CounterSamples[0].RawValue * 3.6e-9 }   # пВт·год -> Дж

wsl -d Ubuntu -u root -e true   # «розбудити» WSL заздалегідь

$e0 = E; $sw = [Diagnostics.Stopwatch]::StartNew(); Start-Sleep 10; $idleW = ((E) - $e0) / $sw.Elapsed.TotalSeconds

$e0 = E; $sw = [Diagnostics.Stopwatch]::StartNew()
for ($k = 0; $k -lt $Runs; $k++) { wsl -d Ubuntu -u root -e sh -c "cd '$lab' && ./$Prog > /dev/null" }
$secs = $sw.Elapsed.TotalSeconds; $sysJ = (E) - $e0

$progJ = $sysJ - $idleW * $secs
"{0}: runs={1}  time={2:N2} s  CPU idle={3:N2} W  CPU under load={4:N2} W  system(CPU package) energy={5:N1} J  program-only={6:N1} J  per run={7:N2} J" -f $Prog,$Runs,$secs,$idleW,($sysJ/$secs),$sysJ,$progJ,($progJ/$Runs)
