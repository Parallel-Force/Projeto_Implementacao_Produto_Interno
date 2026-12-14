#ifndef BENCH_H
#define BENCH_H

#include "matrix.h"

/* Cada implementacao de memoria compartilhada fornece esta funcao: C = A * B.
 * Ela deve zerar C, para que todas meçam o mesmo trabalho. */
void matmul_executar(const Matrix *A, const Matrix *B, Matrix *C);

/* Utilitarios comuns (tambem podem ser usados pelo rank 0 no MPI). */
double bench_tempo(void);
Matrix *bench_ler_matriz(const char *arquivo);
void bench_imprimir_tempos(double leitura, double calculo, double escrita);

#endif
