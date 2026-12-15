/*
 * Multiplicacao de matrizes com OpenMP (Issue #5).
 * Paraleliza o calculo das linhas da matriz resultante. Justificativa das
 * diretivas em docs/OPENMP.md. Compilar com -fopenmp e src/bench_main.c.
 */
#include "bench.h"

#include <omp.h>
#include <stdint.h>
#include <string.h>

void matmul_executar(const Matrix *A, const Matrix *B, Matrix *C)
{
    const uint64_t M = A->rows;
    const uint64_t K = A->cols;
    const uint64_t N = B->cols;

    /* Cada iteracao i calcula somente a linha i de C. */
    #pragma omp parallel for default(none) shared(A, B, C, M, K, N) schedule(static)
    for (uint64_t i = 0; i < M; i++) {
        float *c = &C->data[i * N];

        memset(c, 0, (size_t)N * sizeof(float)); /* zera a propria linha */

        for (uint64_t k = 0; k < K; k++) {
            const float a = A->data[i * K + k];

            for (uint64_t j = 0; j < N; j++) {
                c[j] += a * B->data[k * N + j];
            }
        }
    }
}
