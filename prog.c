// Тестова програма для лабораторної: обробка великого масиву чисел.
// Має три функції, щоб на FlameGraph було видно, хто скільки часу займає.
#include <stdio.h>
#include <stdlib.h>

#define N 4000000      // кількість елементів у масиві
#define REPEAT 200     // скільки разів повторюємо обчислення

// Заповнює масиви початковими значеннями
__attribute__((noinline)) void init(float *a, float *b, int n) {
    for (int i = 0; i < n; i++) {
        a[i] = (float)(i % 100) * 0.5f;
        b[i] = (float)(i % 37) * 0.25f;
    }
}

// Головне обчислення: y = k*x + y для кожного елемента (SAXPY)
// Саме цей цикл компілятор при -O3 перетворює на SIMD-інструкції
__attribute__((noinline)) void saxpy(float *y, const float *x, float k, int n) {
    for (int i = 0; i < n; i++) {
        y[i] = k * x[i] + y[i];
    }
}

// Рахує суму всіх елементів, щоб результат не був «викинутий» компілятором
__attribute__((noinline)) double sum(const float *a, int n) {
    double s = 0;
    for (int i = 0; i < n; i++) {
        s += a[i];
    }
    return s;
}

int main(void) {
    float *x = malloc(N * sizeof(float));
    float *y = malloc(N * sizeof(float));
    if (!x || !y) return 1;

    init(x, y, N);
    for (int r = 0; r < REPEAT; r++) {
        saxpy(y, x, 0.0001f, N);
    }
    printf("result = %f\n", sum(y, N));

    free(x);
    free(y);
    return 0;
}
