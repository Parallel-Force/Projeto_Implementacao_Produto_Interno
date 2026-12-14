/* Gera uma matriz N x N reproduzivel (mesma semente => mesmo arquivo). */
#include "matrix.h"
#include "matrix_io.h"

#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[])
{
    if (argc != 4) {
        fprintf(stderr, "Uso: %s <N> <semente> <saida.bin>\n", argv[0]);
        return 1;
    }

    uint64_t n = strtoull(argv[1], NULL, 10);
    uint32_t x = (uint32_t)strtoul(argv[2], NULL, 10);

    if (n == 0 || n > 16384 || x == 0) {
        fprintf(stderr, "Erro: N ou semente invalidos\n");
        return 1;
    }

    Matrix *m = matrix_create(n, n);
    if (m == NULL) {
        return 1;
    }

    for (uint64_t i = 0; i < n * n; i++) {
        /* xorshift32: nao depende do rand() de cada sistema */
        x ^= x << 13;
        x ^= x >> 17;
        x ^= x << 5;
        m->data[i] = (float)(x >> 8) / 16777216.0f; /* [0, 1) */
    }

    int erro = matrix_write_bin(argv[3], m) != 0;
    matrix_free(m);
    return erro;
}
