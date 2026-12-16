/* Gerado por scripts/detectar_cache.sh em 2026-12-16 19:43:07 no host node3. Nao edite. */
#ifndef CACHE_CONFIG_H
#define CACHE_CONFIG_H

#define CACHE_FONTE "sysfs"
#define CACHE_LINHA_BYTES 64
#define CACHE_L1D_BYTES 49152   /* 0 = nao disponivel */
#define CACHE_L2_BYTES  1310720
#define CACHE_L3_BYTES  12582912

/* Lado (em elementos) dos blocos: 3 blocos de floats cabem na L1d / na L2. */
#define BLOCO_L1 64
#define BLOCO_L2 320

#endif
