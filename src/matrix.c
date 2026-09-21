#include "matrix.h"

#include <stdlib.h>

Matrix *matrix_create(uint64_t rows, uint64_t cols)
{
    Matrix *matrix = malloc(sizeof(Matrix));

    if (matrix == NULL) {
        return NULL;
    }

    matrix->rows = rows;
    matrix->cols = cols;

    matrix->data = malloc(rows * cols * sizeof(float));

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
