#include "matrix_io.h"

#include <errno.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define IO_BUFFER_SIZE (64 * 1024)
#define CSV_LINE_BUFFER_SIZE 4096

/*
 * --------------------------------------------------------------------------
 * Funções auxiliares
 * --------------------------------------------------------------------------
 */

/*
 * Verifica se a quantidade de elementos da matriz é válida
 * e se não haverá overflow ao calcular M * N * sizeof(float).
 */
static int calculate_element_count(
    uint64_t rows,
    uint64_t cols,
    size_t *count
) {
    if (rows == 0 || cols == 0 || count == NULL) {
        return -1;
    }

    /*
     * Verifica overflow em:
     *
     * rows * cols
     */
    if (rows > SIZE_MAX / cols) {
        return -1;
    }

    uint64_t total = rows * cols;

    /*
     * Verifica overflow ao considerar o tamanho de cada float.
     */
    if (total > SIZE_MAX / sizeof(float)) {
        return -1;
    }

    *count = (size_t)total;

    return 0;
}

/*
 * Lê um valor uint64_t a partir de uma string.
 *
 * Exemplo:
 *
 * "3,4"
 *
 * lê o valor 3 e deixa 'end' apontando para a vírgula.
 */
static int parse_uint64(
    const char *text,
    uint64_t *value,
    const char **end
) {
    if (text == NULL || value == NULL) {
        return -1;
    }

    /*
     * Dimensões negativas não são permitidas.
     */
    if (*text == '-') {
        return -1;
    }

    char *parse_end;

    errno = 0;

    unsigned long long parsed = strtoull(
        text,
        &parse_end,
        10
    );

    /*
     * ERANGE indica overflow.
     *
     * parse_end == text indica que nenhum número foi encontrado.
     */
    if (errno == ERANGE || parse_end == text) {
        return -1;
    }

    if (parsed > UINT64_MAX) {
        return -1;
    }

    *value = (uint64_t)parsed;

    if (end != NULL) {
        *end = parse_end;
    }

    return 0;
}

/*
 * Lê a primeira linha do CSV:
 *
 * M,N
 */
static int parse_dimensions(
    const char *line,
    uint64_t *rows,
    uint64_t *cols
) {
    if (line == NULL || rows == NULL || cols == NULL) {
        return -1;
    }

    const char *position;

    /*
     * Lê M.
     */
    if (parse_uint64(
            line,
            rows,
            &position
        ) != 0) {

        return -1;
    }

    /*
     * Depois de M precisa existir uma vírgula.
     */
    if (*position != ',') {
        return -1;
    }

    position++;

    /*
     * Lê N.
     */
    if (parse_uint64(
            position,
            cols,
            &position
        ) != 0) {

        return -1;
    }

    /*
     * Depois de N só permitimos:
     *
     * espaço
     * tab
     * \r
     * \n
     */
    while (*position != '\0') {

        if (*position != '\n' &&
            *position != '\r' &&
            *position != ' ' &&
            *position != '\t') {

            return -1;
        }

        position++;
    }

    /*
     * Matrizes com dimensão zero não são aceitas.
     */
    if (*rows == 0 || *cols == 0) {
        return -1;
    }

    return 0;
}

/*
 * Converte um valor textual para float.
 */
static int parse_float(
    const char *text,
    float *value,
    const char **end
) {
    if (text == NULL || value == NULL) {
        return -1;
    }

    char *parse_end;

    errno = 0;

    float parsed = strtof(
        text,
        &parse_end
    );

    /*
     * ERANGE indica overflow/underflow.
     *
     * parse_end == text indica que nenhum número foi encontrado.
     */
    if (errno == ERANGE || parse_end == text) {
        return -1;
    }

    /*
     * Não aceitamos NaN ou infinito.
     */
    if (!isfinite(parsed)) {
        return -1;
    }

    *value = parsed;

    if (end != NULL) {
        *end = parse_end;
    }

    return 0;
}

/*
 * --------------------------------------------------------------------------
 * CSV
 * --------------------------------------------------------------------------
 */

int matrix_read_csv(
    const char *filename,
    Matrix *matrix
) {
    if (filename == NULL || matrix == NULL) {
        return -1;
    }

    FILE *file = fopen(
        filename,
        "rb"
    );

    if (file == NULL) {
        return -1;
    }

    char line[CSV_LINE_BUFFER_SIZE];

    /*
     * Primeira linha:
     *
     * M,N
     */
    if (fgets(
            line,
            sizeof(line),
            file
        ) == NULL) {

        fclose(file);
        return -1;
    }

    uint64_t rows;
    uint64_t cols;

    if (parse_dimensions(
            line,
            &rows,
            &cols
        ) != 0) {

        fclose(file);
        return -1;
    }

    /*
     * Verifica o tamanho da matriz.
     */
    size_t element_count;

    if (calculate_element_count(
            rows,
            cols,
            &element_count
        ) != 0) {

        fclose(file);
        return -1;
    }

    /*
     * O chamador precisa ter criado uma matriz
     * com as mesmas dimensões.
     */
    if (matrix->rows != rows ||
        matrix->cols != cols ||
        matrix->data == NULL) {

        fclose(file);
        return -1;
    }

    /*
     * Lê cada linha da matriz.
     */
    for (uint64_t i = 0; i < rows; i++) {

        if (fgets(
                line,
                sizeof(line),
                file
            ) == NULL) {

            fclose(file);
            return -1;
        }

        /*
         * Se a linha não terminou dentro do buffer,
         * significa que ela é maior que o permitido.
         */
        size_t line_length = 0;

        while (line[line_length] != '\0') {
            line_length++;
        }

        if (line_length == sizeof(line) - 1 &&
            line[line_length - 1] != '\n') {

            /*
             * Consome o restante da linha antes de retornar.
             */
            int character;

            while ((character = fgetc(file)) != '\n' &&
                   character != EOF) {
            }

            fclose(file);
            return -1;
        }

        char *position = line;

        for (uint64_t j = 0; j < cols; j++) {

            float value;
            const char *end;

            if (parse_float(
                    position,
                    &value,
                    &end
                ) != 0) {

                fclose(file);
                return -1;
            }

            /*
             * Row-major:
             *
             * índice = i * número_de_colunas + j
             */
            matrix->data[
                (size_t)i * (size_t)cols +
                (size_t)j
            ] = value;

            position = (char *)end;

            /*
             * Todos os valores, exceto o último,
             * precisam ser seguidos por uma vírgula.
             */
            if (j + 1 < cols) {

                if (*position != ',') {
                    fclose(file);
                    return -1;
                }

                position++;
            }
        }

        /*
         * Depois do último valor da linha,
         * aceitamos somente:
         *
         * espaço
         * tab
         * \r
         * \n
         */
        while (*position != '\0') {

            if (*position != ' ' &&
                *position != '\t' &&
                *position != '\r' &&
                *position != '\n') {

                fclose(file);
                return -1;
            }

            position++;
        }
    }

    /*
     * Depois das M linhas, não deve existir
     * nenhuma outra linha contendo dados.
     */
    while (fgets(
               line,
               sizeof(line),
               file
           ) != NULL) {

        char *position = line;

        while (*position != '\0') {

            if (*position != ' ' &&
                *position != '\t' &&
                *position != '\r' &&
                *position != '\n') {

                fclose(file);
                return -1;
            }

            position++;
        }
    }

    fclose(file);

    return 0;
}

/*
 * Escreve uma matriz no formato CSV.
 *
 * Formato:
 *
 * M,N
 * valor,valor,...
 * valor,valor,...
 *
 * Os valores possuem 6 casas decimais.
 */
int matrix_write_csv(
    const char *filename,
    const Matrix *matrix
) {
    if (filename == NULL || matrix == NULL ||
        matrix->data == NULL) {

        return -1;
    }

    /*
     * Verifica dimensões e overflow.
     */
    size_t total;

    if (calculate_element_count(
            matrix->rows,
            matrix->cols,
            &total
        ) != 0) {

        return -1;
    }

    FILE *file = fopen(
        filename,
        "wb"
    );

    if (file == NULL) {
        return -1;
    }

    char buffer[IO_BUFFER_SIZE];

    /*
     * Primeira linha:
     *
     * M,N
     */
    int written = snprintf(
        buffer,
        sizeof(buffer),
        "%llu,%llu\n",
        (unsigned long long)matrix->rows,
        (unsigned long long)matrix->cols
    );

    if (written < 0 ||
        (size_t)written >= sizeof(buffer)) {

        fclose(file);
        return -1;
    }

    if (fwrite(
            buffer,
            1,
            (size_t)written,
            file
        ) != (size_t)written) {

        fclose(file);
        return -1;
    }

    /*
     * Limpa o buffer antes de começar a escrever
     * os valores da matriz.
     */
    size_t used = 0;

    for (size_t i = 0; i < total; i++) {

        /*
         * Final de cada linha:
         *
         * \n
         *
         * Demais valores:
         *
         * ,
         */
        const char *separator;

        if ((i + 1) % (size_t)matrix->cols == 0) {
            separator = "\n";
        } else {
            separator = ",";
        }

        int length = snprintf(
            buffer + used,
            sizeof(buffer) - used,
            "%.6f%s",
            matrix->data[i],
            separator
        );

        if (length < 0) {
            fclose(file);
            return -1;
        }

        /*
         * O valor não coube no espaço restante.
         *
         * Grava o buffer atual e tenta novamente.
         */
        if ((size_t)length >=
            sizeof(buffer) - used) {

            if (used > 0) {

                if (fwrite(
                        buffer,
                        1,
                        used,
                        file
                    ) != used) {

                    fclose(file);
                    return -1;
                }
            }

            used = 0;

            length = snprintf(
                buffer,
                sizeof(buffer),
                "%.6f%s",
                matrix->data[i],
                separator
            );

            if (length < 0 ||
                (size_t)length >= sizeof(buffer)) {

                fclose(file);
                return -1;
            }
        }

        used += (size_t)length;

        /*
         * Grava periodicamente para não deixar
         * o buffer crescer demais.
         */
        if (used >= IO_BUFFER_SIZE / 2) {

            if (fwrite(
                    buffer,
                    1,
                    used,
                    file
                ) != used) {

                fclose(file);
                return -1;
            }

            used = 0;
        }
    }

    /*
     * Grava o restante do buffer.
     */
    if (used > 0) {

        if (fwrite(
                buffer,
                1,
                used,
                file
            ) != used) {

            fclose(file);
            return -1;
        }
    }

    if (fclose(file) != 0) {
        return -1;
    }

    return 0;
}

/*
 * --------------------------------------------------------------------------
 * BINÁRIO
 * --------------------------------------------------------------------------
 */

int matrix_write_bin(
    const char *filename,
    const Matrix *matrix
) {
    if (filename == NULL || matrix == NULL ||
        matrix->data == NULL) {

        return -1;
    }

    /*
     * Verifica dimensões e overflow.
     */
    size_t total;

    if (calculate_element_count(
            matrix->rows,
            matrix->cols,
            &total
        ) != 0) {

        return -1;
    }

    FILE *file = fopen(
        filename,
        "wb"
    );

    if (file == NULL) {
        return -1;
    }

    /*
     * Cabeçalho de 16 bytes:
     *
     * bytes 0-7  -> M
     * bytes 8-15 -> N
     */
    uint64_t header[2];

    header[0] = matrix->rows;
    header[1] = matrix->cols;

    if (fwrite(
            header,
            sizeof(uint64_t),
            2,
            file
        ) != 2) {

        fclose(file);
        return -1;
    }

    /*
     * Quantidade máxima de floats por bloco.
     *
     * 64 KiB / 4 bytes = 16384 floats.
     */
    const size_t block_capacity =
        IO_BUFFER_SIZE / sizeof(float);

    size_t written = 0;

    while (written < total) {

        size_t remaining = total - written;

        size_t block_count =
            remaining < block_capacity
                ? remaining
                : block_capacity;

        size_t result = fwrite(
            matrix->data + written,
            sizeof(float),
            block_count,
            file
        );

        if (result != block_count) {

            fclose(file);
            return -1;
        }

        written += result;
    }

    if (fclose(file) != 0) {
        return -1;
    }

    return 0;
}

/*
 * Lê uma matriz do formato binário.
 */
int matrix_read_bin(
    const char *filename,
    Matrix *matrix
) {
    if (filename == NULL || matrix == NULL ||
        matrix->data == NULL) {

        return -1;
    }

    FILE *file = fopen(
        filename,
        "rb"
    );

    if (file == NULL) {
        return -1;
    }

    /*
     * Lê o cabeçalho:
     *
     * M = 8 bytes
     * N = 8 bytes
     */
    uint64_t header[2];

    if (fread(
            header,
            sizeof(uint64_t),
            2,
            file
        ) != 2) {

        fclose(file);
        return -1;
    }

    uint64_t rows = header[0];
    uint64_t cols = header[1];

    /*
     * Verifica dimensões e overflow.
     */
    size_t total;

    if (calculate_element_count(
            rows,
            cols,
            &total
        ) != 0) {

        fclose(file);
        return -1;
    }

    /*
     * A matriz fornecida pelo chamador precisa
     * ter as mesmas dimensões do arquivo.
     */
    if (matrix->rows != rows ||
        matrix->cols != cols) {

        fclose(file);
        return -1;
    }

    /*
     * Lê os floats em blocos.
     */
    const size_t block_capacity =
        IO_BUFFER_SIZE / sizeof(float);

    size_t read_count = 0;

    while (read_count < total) {

        size_t remaining = total - read_count;

        size_t block_count =
            remaining < block_capacity
                ? remaining
                : block_capacity;

        size_t result = fread(
            matrix->data + read_count,
            sizeof(float),
            block_count,
            file
        );

        if (result != block_count) {

            fclose(file);
            return -1;
        }

        read_count += result;
    }

    /*
     * O arquivo deve terminar exatamente
     * depois do último float.
     */
    unsigned char extra;

    if (fread(
            &extra,
            1,
            1,
            file
        ) != 0) {

        fclose(file);
        return -1;
    }

    fclose(file);

    return 0;
}

/*
 * --------------------------------------------------------------------------
 * VALIDAÇÃO DO BINÁRIO
 * --------------------------------------------------------------------------
 */

/*
 * Verifica se um arquivo BIN:
 *
 * - possui cabeçalho completo;
 * - possui dimensões válidas;
 * - possui exatamente M * N floats;
 * - não possui dados extras.
 *
 * Não verifica se os valores matemáticos dos floats
 * estão corretos. A validação é estrutural.
 */
int matrix_validate_bin(
    const char *filename
) {
    if (filename == NULL) {
        return -1;
    }

    FILE *file = fopen(
        filename,
        "rb"
    );

    if (file == NULL) {
        return -1;
    }

    /*
     * Lê o cabeçalho de 16 bytes.
     */
    uint64_t header[2];

    if (fread(
            header,
            sizeof(uint64_t),
            2,
            file
        ) != 2) {

        fclose(file);
        return -1;
    }

    uint64_t rows = header[0];
    uint64_t cols = header[1];

    /*
     * Verifica dimensões e tamanho total.
     */
    size_t total;

    if (calculate_element_count(
            rows,
            cols,
            &total
        ) != 0) {

        fclose(file);
        return -1;
    }

    /*
     * Buffer temporário para leitura dos floats.
     */
    float buffer[
        IO_BUFFER_SIZE / sizeof(float)
    ];

    size_t processed = 0;

    while (processed < total) {

        size_t remaining = total - processed;

        size_t block_count =
            remaining < (
                IO_BUFFER_SIZE / sizeof(float)
            )
                ? remaining
                : (
                    IO_BUFFER_SIZE / sizeof(float)
                );

        size_t result = fread(
            buffer,
            sizeof(float),
            block_count,
            file
        );

        if (result != block_count) {

            fclose(file);
            return -1;
        }

        processed += result;
    }

    /*
     * Não deve existir nenhum byte depois
     * do último float.
     */
    unsigned char extra;

    if (fread(
            &extra,
            1,
            1,
            file
        ) != 0) {

        fclose(file);
        return -1;
    }

    fclose(file);

    return 0;
}