cat > src/matmul_cache.c <<'FIM_C'
/*
 * Multiplicacao C = A * B com bloqueio (tiling) dimensionado pela cache.
 * Mesma ordem i -> k -> j da versao sequencial; so muda a ordem dos blocos.
 * Compilada com src/bench_main.c (veja "make cache") e com build/cache_config.h,
 * gerado por scripts/detectar_cache.sh. Veja docs/CACHE.md.
 */
#include "bench.h"

#include "cache_config.h"

#include <stdint.h>
#include <string.h>

static inline uint64_t menor(uint64_t a, uint64_t b)
{
    return a < b ? a : b;
}

void matmul_executar(const Matrix *A, const Matrix *B, Matrix *C)
{
    const uint64_t m = A->rows, k_total = A->cols, n = B->cols;
    const float *restrict a = A->data;
    const float *restrict b = B->data;
    float *restrict c = C->data;

    memset(c, 0, (size_t)m * (size_t)n * sizeof(float));

    /* Blocos grandes (L2) e, dentro deles, blocos pequenos (L1). */
    for (uint64_t i2 = 0; i2 < m; i2 += BLOCO_L2)
    for (uint64_t k2 = 0; k2 < k_total; k2 += BLOCO_L2)
    for (uint64_t j2 = 0; j2 < n; j2 += BLOCO_L2) {
        const uint64_t i2f = menor(i2 + BLOCO_L2, m);
        const uint64_t k2f = menor(k2 + BLOCO_L2, k_total);
        const uint64_t j2f = menor(j2 + BLOCO_L2, n);

        for (uint64_t i1 = i2; i1 < i2f; i1 += BLOCO_L1)
        for (uint64_t k1 = k2; k1 < k2f; k1 += BLOCO_L1)
        for (uint64_t j1 = j2; j1 < j2f; j1 += BLOCO_L1) {
            const uint64_t i1f = menor(i1 + BLOCO_L1, i2f);
            const uint64_t k1f = menor(k1 + BLOCO_L1, k2f);
            const uint64_t j1f = menor(j1 + BLOCO_L1, j2f);

            for (uint64_t i = i1; i < i1f; i++) {
                for (uint64_t k = k1; k < k1f; k++) {
                    const float aik = a[i * k_total + k];
                    for (uint64_t j = j1; j < j1f; j++) {
                        c[i * n + j] += aik * b[k * n + j];
                    }
                }
            }
        }
    }
}
FIM_C