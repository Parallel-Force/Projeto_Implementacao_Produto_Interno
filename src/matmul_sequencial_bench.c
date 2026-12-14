/*
 * Liga a multiplicacao sequencial ORIGINAL ao medidor comum, sem alterar
 * matmul.c: o main original e apenas renomeado e nao e executado.
 */
#define main matmul_original_main
#include "matmul.c"
#undef main

#include "bench.h"

void matmul_executar(const Matrix *A, const Matrix *B, Matrix *C)
{
    matrix_multiply(A, B, C);
}
