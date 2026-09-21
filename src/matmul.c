#include "matrix.h"
#include "matrix_io.h"

#include <stdio.h>

/*
 * Multiplicação de matrizes:
 *
 * C = A * B
 *
 * A: M x K
 * B: K x N
 * C: M x N
 */
static void matrix_multiply(
    const Matrix *A,
    const Matrix *B,
    Matrix *C
) {
    for (uint64_t i = 0; i < A->rows; i++) {

        for (uint64_t j = 0; j < B->cols; j++) {

            float sum = 0.0f;

            for (uint64_t k = 0; k < A->cols; k++) {

                sum +=
                    A->data[i * A->cols + k] *
                    B->data[k * B->cols + j];
            }

            C->data[i * C->cols + j] = sum;
        }
    }
}

int main(int argc, char *argv[])
{
    /*
     * Uso:
     *
     * matmul A.bin B.bin C.bin
     */
    if (argc != 4) {
        fprintf(
            stderr,
            "Uso: %s <matriz_A.bin> <matriz_B.bin> <matriz_C.bin>\n",
            argv[0]
        );

        return 1;
    }

    const char *input_a = argv[1];
    const char *input_b = argv[2];
    const char *output = argv[3];

    /*
     * Primeiro criamos as estruturas das matrizes.
     *
     * As dimensões ainda não são conhecidas,
     * pois elas estão dentro dos arquivos BIN.
     *
     * Por isso, precisamos ler o cabeçalho primeiro.
     */
    FILE *file_a = fopen(input_a, "rb");

    if (file_a == NULL) {
        fprintf(
            stderr,
            "Erro: nao foi possivel abrir %s\n",
            input_a
        );

        return 1;
    }

    FILE *file_b = fopen(input_b, "rb");

    if (file_b == NULL) {
        fprintf(
            stderr,
            "Erro: nao foi possivel abrir %s\n",
            input_b
        );

        fclose(file_a);
        return 1;
    }

    /*
     * O formato BIN possui:
     *
     * 8 bytes -> numero de linhas
     * 8 bytes -> numero de colunas
     */
    uint64_t header_a[2];
    uint64_t header_b[2];

    if (fread(header_a, sizeof(uint64_t), 2, file_a) != 2) {
        fprintf(
            stderr,
            "Erro: cabecalho invalido em %s\n",
            input_a
        );

        fclose(file_a);
        fclose(file_b);

        return 1;
    }

    if (fread(header_b, sizeof(uint64_t), 2, file_b) != 2) {
        fprintf(
            stderr,
            "Erro: cabecalho invalido em %s\n",
            input_b
        );

        fclose(file_a);
        fclose(file_b);

        return 1;
    }

    fclose(file_a);
    fclose(file_b);

    uint64_t a_rows = header_a[0];
    uint64_t a_cols = header_a[1];

    uint64_t b_rows = header_b[0];
    uint64_t b_cols = header_b[1];

    /*
     * Para multiplicar:
     *
     * A(M x K) * B(K x N)
     *
     * O numero de colunas de A precisa ser
     * igual ao numero de linhas de B.
     */
    if (a_cols != b_rows) {
        fprintf(
            stderr,
            "Erro: dimensoes incompativeis para multiplicacao\n"
            "A: %llu x %llu\n"
            "B: %llu x %llu\n",
            (unsigned long long)a_rows,
            (unsigned long long)a_cols,
            (unsigned long long)b_rows,
            (unsigned long long)b_cols
        );

        return 1;
    }

    /*
     * Cria as matrizes na memoria.
     *
     * A: a_rows x a_cols
     * B: b_rows x b_cols
     * C: a_rows x b_cols
     */
    Matrix *A = matrix_create(a_rows, a_cols);
    Matrix *B = matrix_create(b_rows, b_cols);
    Matrix *C = matrix_create(a_rows, b_cols);

    if (A == NULL || B == NULL || C == NULL) {

        fprintf(
            stderr,
            "Erro: nao foi possivel alocar memoria para as matrizes\n"
        );

        matrix_free(A);
        matrix_free(B);
        matrix_free(C);

        return 1;
    }

    /*
     * Le as matrizes completas dos arquivos BIN.
     */
    if (matrix_read_bin(input_a, A) != 0) {

        fprintf(
            stderr,
            "Erro: nao foi possivel ler %s\n",
            input_a
        );

        matrix_free(A);
        matrix_free(B);
        matrix_free(C);

        return 1;
    }

    if (matrix_read_bin(input_b, B) != 0) {

        fprintf(
            stderr,
            "Erro: nao foi possivel ler %s\n",
            input_b
        );

        matrix_free(A);
        matrix_free(B);
        matrix_free(C);

        return 1;
    }

    /*
     * Realiza a multiplicacao.
     */
    matrix_multiply(A, B, C);

    /*
     * Salva a matriz resultado.
     */
    if (matrix_write_bin(output, C) != 0) {

        fprintf(
            stderr,
            "Erro: nao foi possivel escrever %s\n",
            output
        );

        matrix_free(A);
        matrix_free(B);
        matrix_free(C);

        return 1;
    }

    /*
     * Libera toda a memoria utilizada.
     */
    matrix_free(A);
    matrix_free(B);
    matrix_free(C);

    return 0;
}