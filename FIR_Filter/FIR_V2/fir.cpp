#define N 16
#include "ap_int.h"

typedef int coef;
typedef int summation;

void fir(int *out, int in) {
    #pragma HLS top
    // Filter coefficients
    coef c[N] = {1, 2, 0, -3, 0, 4, -5, 0, 1, -2, 0, -3, 0, 4, -5, 0};

    // Shift register (persists across function calls)
    static int shift_reg[N];
    summation sum = 0;
    int i;

    // Shift old samples
    for (i = N - 1; i > 0; i--) {
        #pragma HLS UNROLL
        shift_reg[i] = shift_reg[i - 1];
    }
    shift_reg[0] = in;

    // Multiply-accumulate
    for (i = 0; i < N; i++) {
        #pragma HLS UNROLL
        sum += shift_reg[i] * c[i];
    }

    *out = sum;
}
