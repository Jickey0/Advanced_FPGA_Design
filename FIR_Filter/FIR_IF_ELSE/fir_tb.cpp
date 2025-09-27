#include <iostream>
using namespace std;

// Prototype of FIR function
void fir(int *out, int in);

int main() {
    // Test input signal (example: impulse + some random values)
    int SIZE = 256;
    int randomNumbers[256];

    for (int i = 0; i < SIZE; ++i) {
        randomNumbers[i] = rand() % 100; // Random numbers between 0 and 99
    }

    for (int i = 0; i < SIZE; i++) {
        int in  = randomNumbers[i];
        int out;

        fir(&out, in);

        cout << "TEST NUMs " << i+1
             << ", in: " << in
             << ", out: " << out << endl;
    }

    return 0;
}
