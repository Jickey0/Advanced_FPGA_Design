#include <iostream>
#include <cstdlib>
#include "ap_int.h"

using namespace std;

// Match FIR prototype with new types
typedef ap_int<12> data_t;

void fir(data_t *out, data_t in);

int main() {
    const int SIZE = 256;
    data_t randomNumbers[SIZE];

    // Generate random inputs
    for (int i = 0; i < SIZE; ++i) {
        randomNumbers[i] = rand() % 100;
    }

    // Apply FIR to each input
    for (int i = 0; i < SIZE; i++) {
        data_t in  = randomNumbers[i];
        data_t out;

        fir(&out, in);

        cout << "Sample " << i+1
             << " | in: " << in
             << " | out: " << out << endl;
    }

    return 0;
}

