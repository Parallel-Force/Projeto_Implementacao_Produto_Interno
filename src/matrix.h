#ifndef MATRIX_H
#define MATRIX_H

#include <stdint.h>

typedef struct {
    uint64_t rows;
    uint64_t cols;
    float *data;
} Matrix;

Matrix *matrix_create(uint64_t rows, uint64_t cols);
void matrix_free(Matrix *matrix);

#endif