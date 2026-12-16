/*
 * Multiplicacao de matrizes distribuida com OpenMPI (Issue #6).
 *
 * C = A * B, com A (M x K), B (K x N) e C (M x N).
 *
 * rank 0 le A e B e grava C; dimensoes e B por MPI_Bcast;
 * linhas de A por MPI_Scatterv; linhas de C reunidas por MPI_Gatherv.
 * Divisao: M/P linhas por processo, os M%P primeiros ranks ganham uma a mais.
 *
 * Uso: mpirun -np 3 --hostfile hostfile --map-by node ./matmul_openmpi A.bin B.bin C.bin
 */
#include "bench.h"
#include "matrix_io.h"

#include <limits.h>
#include <mpi.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static void multiplicar_bloco(const float *restrict a, const float *restrict b,
                              float *restrict c, uint64_t linhas, uint64_t K,
                              uint64_t N)
{
    memset(c, 0, (size_t)linhas * (size_t)N * sizeof(float));

    for (uint64_t i = 0; i < linhas; i++) {
        for (uint64_t k = 0; k < K; k++) {
            const float a_ik = a[i * K + k];

            for (uint64_t j = 0; j < N; j++) {
                c[i * N + j] += a_ik * b[k * N + j];
            }
        }
    }
}

static void *alocar(size_t n)
{
    return malloc(n > 0 ? n : 1);
}

int main(int argc, char *argv[])
{
    int rank, size;

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &size);

    if (argc != 4) {
        if (rank == 0) {
            fprintf(stderr, "Uso: %s <A.bin> <B.bin> <C.bin>\n", argv[0]);
        }
        MPI_Finalize();
        return 1;
    }

    Matrix *A = NULL;
    Matrix *B = NULL;
    Matrix *C = NULL;
    float *b_local = NULL;
    float *a_local = NULL;
    float *c_local = NULL;
    int *cont_a = NULL, *desl_a = NULL, *cont_c = NULL, *desl_c = NULL;
    int status = 1;

    uint64_t dims[4] = {0, 0, 0, 0};
    double t_leitura = 0.0, t_calculo = 0.0, t_escrita = 0.0;

    if (rank == 0) {
        double t0 = bench_tempo();
        A = bench_ler_matriz(argv[1]);
        B = bench_ler_matriz(argv[2]);
        double t1 = bench_tempo();
        t_leitura = t1 - t0;

        if (A == NULL || B == NULL || A->cols != B->rows) {
            fprintf(stderr, "Erro: entrada invalida ou dimensoes incompativeis\n");
            dims[3] = 1;
        } else if (A->rows * A->cols > (uint64_t)INT_MAX ||
                   B->rows * B->cols > (uint64_t)INT_MAX ||
                   A->rows * B->cols > (uint64_t)INT_MAX) {
            fprintf(stderr, "Erro: matriz grande demais para as contagens int do MPI\n");
            dims[3] = 1;
        } else {
            dims[0] = A->rows;
            dims[1] = A->cols;
            dims[2] = B->cols;
        }
    }

    MPI_Bcast(dims, 4, MPI_UINT64_T, 0, MPI_COMM_WORLD);
    if (dims[3] != 0) {
        goto fim;
    }

    const uint64_t M = dims[0], K = dims[1], N = dims[2];

    cont_a = alocar((size_t)size * sizeof(int));
    desl_a = alocar((size_t)size * sizeof(int));
    cont_c = alocar((size_t)size * sizeof(int));
    desl_c = alocar((size_t)size * sizeof(int));
    if (cont_a == NULL || desl_a == NULL || cont_c == NULL || desl_c == NULL) {
        fprintf(stderr, "rank %d: sem memoria\n", rank);
        MPI_Abort(MPI_COMM_WORLD, 1);
    }

    const uint64_t base = M / (uint64_t)size;
    const uint64_t resto = M % (uint64_t)size;
    uint64_t linha_atual = 0;

    for (int p = 0; p < size; p++) {
        uint64_t linhas_p = base + ((uint64_t)p < resto ? 1 : 0);

        cont_a[p] = (int)(linhas_p * K);
        desl_a[p] = (int)(linha_atual * K);
        cont_c[p] = (int)(linhas_p * N);
        desl_c[p] = (int)(linha_atual * N);
        linha_atual += linhas_p;
    }

    const uint64_t minhas_linhas = base + ((uint64_t)rank < resto ? 1 : 0);

    if (rank == 0) {
        C = matrix_create(M, N);
        if (C == NULL) {
            fprintf(stderr, "Erro: sem memoria\n");
            MPI_Abort(MPI_COMM_WORLD, 1);
        }
    } else {
        b_local = alocar((size_t)K * (size_t)N * sizeof(float));
        if (b_local == NULL) {
            fprintf(stderr, "rank %d: sem memoria para B\n", rank);
            MPI_Abort(MPI_COMM_WORLD, 1);
        }
    }
    a_local = alocar((size_t)minhas_linhas * (size_t)K * sizeof(float));
    c_local = alocar((size_t)minhas_linhas * (size_t)N * sizeof(float));
    if (a_local == NULL || c_local == NULL) {
        fprintf(stderr, "rank %d: sem memoria\n", rank);
        MPI_Abort(MPI_COMM_WORLD, 1);
    }

    float *b_buf = (rank == 0) ? B->data : b_local;

    MPI_Barrier(MPI_COMM_WORLD);
    double t2 = bench_tempo();

    MPI_Bcast(b_buf, (int)(K * N), MPI_FLOAT, 0, MPI_COMM_WORLD);

    MPI_Scatterv(rank == 0 ? A->data : NULL, cont_a, desl_a, MPI_FLOAT,
                 a_local, (int)(minhas_linhas * K), MPI_FLOAT,
                 0, MPI_COMM_WORLD);

    multiplicar_bloco(a_local, b_buf, c_local, minhas_linhas, K, N);

    MPI_Gatherv(c_local, (int)(minhas_linhas * N), MPI_FLOAT,
                rank == 0 ? C->data : NULL, cont_c, desl_c, MPI_FLOAT,
                0, MPI_COMM_WORLD);

    double t3 = bench_tempo();
    t_calculo = t3 - t2;

    int erro_escrita = 0;

    if (rank == 0) {
        if (matrix_write_bin(argv[3], C) != 0) {
            fprintf(stderr, "Erro: nao foi possivel escrever %s\n", argv[3]);
            erro_escrita = 1;
        }
        t_escrita = bench_tempo() - t3;

        if (!erro_escrita) {
            bench_imprimir_tempos(t_leitura, t_calculo, t_escrita);
        }
    }
    MPI_Bcast(&erro_escrita, 1, MPI_INT, 0, MPI_COMM_WORLD);
    status = erro_escrita;

fim:
    matrix_free(A);
    matrix_free(B);
    matrix_free(C);
    free(b_local);
    free(a_local);
    free(c_local);
    free(cont_a);
    free(desl_a);
    free(cont_c);
    free(desl_c);

    MPI_Finalize();
    return status;
}
