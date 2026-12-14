#define _POSIX_C_SOURCE 200809L
#include "bench.h"
#include "matrix_io.h"

#include <stdint.h>
#include <stdio.h>
#include <time.h>

double bench_tempo(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (double)ts.tv_sec + (double)ts.tv_nsec * 1e-9;
}

Matrix *bench_ler_matriz(const char *arquivo)
{
    uint64_t header[2];
    FILE *f = fopen(arquivo, "rb");

    if (f == NULL) {
        return NULL;
    }
    size_t lidos = fread(header, sizeof(uint64_t), 2, f);
    fclose(f);

    if (lidos != 2 || header[0] == 0 || header[1] == 0 ||
        header[0] > SIZE_MAX / sizeof(float) / header[1]) {
        return NULL;
    }

    Matrix *m = matrix_create(header[0], header[1]);

    if (m != NULL && matrix_read_bin(arquivo, m) != 0) {
        matrix_free(m);
        return NULL;
    }
    return m;
}

/* Formato unico de saida, lido por scripts/benchmark.sh. */
void bench_imprimir_tempos(double leitura, double calculo, double escrita)
{
    printf("TEMPO_LEITURA: %.9f | TEMPO_CALCULO: %.9f | TEMPO_ESCRITA: %.9f\n",
           leitura, calculo, escrita);
}
