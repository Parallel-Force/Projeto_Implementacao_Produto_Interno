#include "matrix.h"
#include "matrix_io.h"

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

int main(int argc, char **argv)
{
    if (argc != 3) {
        return 1;
    }

    const char *input = argv[1];
    const char *output = argv[2];

    /*
     * Primeiro precisamos descobrir as dimensões
     * da matriz para poder alocar memória.
     *
     * Para isso, abrimos o CSV e lemos a primeira linha.
     */
    FILE *file = fopen(input, "rb");

    if (file == NULL) {
        return 1;
    }

    unsigned long long rows;
    unsigned long long cols;

    if (fscanf(file, "%llu,%llu",
               &rows, &cols) != 2) {

        fclose(file);
        return 1;
    }

    fclose(file);

    Matrix matrix;

    matrix.rows = (uint64_t)rows;
    matrix.cols = (uint64_t)cols;

    if (matrix.rows == 0 || matrix.cols == 0 ||
        matrix.rows > SIZE_MAX / matrix.cols) {
        return 1;
    }

    size_t total = (size_t)matrix.rows * (size_t)matrix.cols;

    if (total > SIZE_MAX / sizeof(float)) {
        return 1;
    }

    matrix.data = malloc(total * sizeof(float));

    if (matrix.data == NULL) {
        return 1;
    }

    if (matrix_read_csv(input, &matrix) != 0) {
        free(matrix.data);
        return 1;
    }

    if (matrix_write_bin(output, &matrix) != 0) {
        free(matrix.data);
        return 1;
    }

    free(matrix.data);

    return 0;
}