#include "matrix.h"
#include "matrix_io.h"

#include <stdint.h>
#include <stdio.h>

int main(int argc, char **argv)
{
    if (argc != 3) {
        return 1;
    }

    const char *input = argv[1];
    const char *output = argv[2];

    /*
     * Precisamos descobrir M e N antes de alocar.
     */
    FILE *file = fopen(input, "rb");

    if (file == NULL) {
        return 1;
    }

    uint64_t rows;
    uint64_t cols;

    if (fread(&rows, sizeof(uint64_t), 1, file) != 1 ||
        fread(&cols, sizeof(uint64_t), 1, file) != 1) {

        fclose(file);
        return 1;
    }

    fclose(file);

    Matrix *matrix = matrix_create(rows, cols);

    if (matrix == NULL) {
        return 1;
    }

    if (matrix_read_bin(input, matrix) != 0) {
        matrix_free(matrix);
        return 1;
    }

    if (matrix_write_csv(output, matrix) != 0) {
        matrix_free(matrix);
        return 1;
    }

    matrix_free(matrix);

    return 0;
}