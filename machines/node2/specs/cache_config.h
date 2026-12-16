/* Gerado por scripts/detectar_cache.sh em 2026-12-16 18:52:38 no host node2. Nao edite. */
#ifndef CACHE_CONFIG_H
#define CACHE_CONFIG_H

#define CACHE_FONTE "sysfs"
#define CACHE_LINHA_BYTES 64
#define CACHE_L1D_BYTES 32768   /* 0 = nao disponivel */
#define CACHE_L2_BYTES  524288
#define CACHE_L3_BYTES  16777216

/* Lado (em elementos) dos blocos: 3 blocos de floats cabem na L1d / na L2. */
#define BLOCO_L1 48
#define BLOCO_L2 192

#endif
