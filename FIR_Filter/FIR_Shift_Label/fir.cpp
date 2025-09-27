#include "ap_int.h"
#define N 16

// Define optimized bit-width types
typedef ap_int<12> data_t;   // input samples
typedef ap_int<8>  coef_t;   // filter coefficients
typedef ap_int<24> acc_t;    // accumulator

void fir(data_t *out, data_t in) {
    #pragma HLS top

    // Filter coefficients
    const coef_t c[N] = {1, 2, 0, -3, 0, 4, -5, 0,
                         1, -2, 0, -3, 0, 4, -5, 0};

    // Shift register --> persists across function calls
    static data_t shift_reg[N];

    acc_t sum = 0;
    int i;

    // Shift old samples
    Shift_Loop:
    for (i = N - 1; i > 0; i--) {
        #pragma HLS UNROLL
        shift_reg[i] = shift_reg[i - 1];
    }
    shift_reg[0] = in;

    // Multiply-accumulate
    MAC_Loop:
    for (i = 0; i < N; i++) {
        #pragma HLS UNROLL
        sum += shift_reg[i] * c[i];
    }

    *out = sum;
}

