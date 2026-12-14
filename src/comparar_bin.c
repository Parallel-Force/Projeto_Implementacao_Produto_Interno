/* Retorna 0 se as matrizes sao equivalentes dentro da tolerancia. */
#include "bench.h"

#include <math.h>
#include <stdio.h>

int main(int argc, char *argv[])
{
    if (argc != 3) {
        fprintf(stderr, "Uso: %s <referencia.bin> <resultado.bin>\n", argv[0]);
        return 2;
    }

    Matrix *r = bench_ler_matriz(argv[1]);
    Matrix *c = bench_ler_matriz(argv[2]);
    int status = 2;

    if (r != NULL && c != NULL) {
        status = r->rows != c->rows || r->cols != c->cols;

        for (uint64_t i = 0; status == 0 && i < r->rows * r->cols; i++) {
            float tol = 1e-5f + 1e-5f * fabsf(r->data[i]);
            /* escrito assim para reprovar tambem NaN */
            if (!(fabsf(r->data[i] - c->data[i]) <= tol)) {
                status = 1;
            }
        }
    }

    matrix_free(r);
    matrix_free(c);
    return status;
}
