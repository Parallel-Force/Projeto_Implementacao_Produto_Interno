#ifndef MATRIX_IO_H
#define MATRIX_IO_H

#include "matrix.h"

/*
 * Lê uma matriz no formato CSV.
 *
 * Formato:
 * M,N
 * valor,valor,...
 * valor,valor,...
 *
 * Retorna:
 *  0  em caso de sucesso
 * -1  em caso de erro
 */
int matrix_read_csv(const char *filename, Matrix *matrix);

/*
 * Escreve uma matriz no formato CSV.
 *
 * Os valores são escritos com exatamente 6 casas decimais.
 *
 * Retorna:
 *  0  em caso de sucesso
 * -1  em caso de erro
 */
int matrix_write_csv(const char *filename, const Matrix *matrix);

/*
 * Lê uma matriz no formato binário especificado pelo trabalho.
 *
 * Header:
 *   uint64_t M
 *   uint64_t N
 *
 * Payload:
 *   M * N floats em row-major.
 *
 * Retorna:
 *  0  em caso de sucesso
 * -1  em caso de erro
 */
int matrix_read_bin(const char *filename, Matrix *matrix);

/*
 * Escreve uma matriz no formato binário especificado pelo trabalho.
 *
 * Retorna:
 *  0  em caso de sucesso
 * -1  em caso de erro
 */
int matrix_write_bin(const char *filename, const Matrix *matrix);

/*
 * Valida estruturalmente um arquivo binário de matriz.
 *
 * Retorna:
 *  0  se estiver válido
 * -1  se estiver inválido
 */
int matrix_validate_bin(const char *filename);

#endif