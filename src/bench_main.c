/* Programa principal comum: mede leitura, calculo e escrita separadamente. */
#include "bench.h"
#include "matrix_io.h"

#include <stdio.h>

int main(int argc, char *argv[])
{
    if (argc != 4) {
        fprintf(stderr, "Uso: %s <A.bin> <B.bin> <C.bin>\n", argv[0]);
        return 1;
    }

    int status = 1;
    Matrix *C = NULL;

    double t0 = bench_tempo();
    Matrix *A = bench_ler_matriz(argv[1]);
    Matrix *B = bench_ler_matriz(argv[2]);
    double t1 = bench_tempo();

    if (A == NULL || B == NULL || A->cols != B->rows) {
        fprintf(stderr, "Erro: entrada invalida ou dimensoes incompativeis\n");
        goto fim;
    }

    C = matrix_create(A->rows, B->cols);
    if (C == NULL) {
        fprintf(stderr, "Erro: sem memoria\n");
        goto fim;
    }

    double t2 = bench_tempo();
    matmul_executar(A, B, C);
    double t3 = bench_tempo();

    if (matrix_write_bin(argv[3], C) != 0) {
        fprintf(stderr, "Erro: nao foi possivel escrever %s\n", argv[3]);
        goto fim;
    }
    double t4 = bench_tempo();

    bench_imprimir_tempos(t1 - t0, t3 - t2, t4 - t3);
    status = 0;

fim:
    matrix_free(A);
    matrix_free(B);
    matrix_free(C);
    return status;
}
