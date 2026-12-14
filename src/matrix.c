#include "matrix.h"

#include <stdint.h>
#include <stdlib.h>

Matrix *matrix_create(uint64_t rows, uint64_t cols)
{
    if (rows == 0 || cols == 0 ||
        rows > SIZE_MAX / cols) {
        return NULL;
    }

    size_t total = (size_t)rows * (size_t)cols;

    if (total > SIZE_MAX / sizeof(float)) {
        return NULL;
    }

    Matrix *matrix = malloc(sizeof(Matrix));

    if (matrix == NULL) {
        return NULL;
    }

    matrix->rows = rows;
    matrix->cols = cols;

    matrix->data = malloc(total * sizeof(float));

    if (matrix->data == NULL) {
        free(matrix);
        return NULL;
    }

    return matrix;
}

void matrix_free(Matrix *matrix)
{
    if (matrix == NULL) {
        return;
    }

    free(matrix->data);
    free(matrix);
}
