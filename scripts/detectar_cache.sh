#!/usr/bin/env bash
# Detecta as caches da CPU local e gera o cabecalho de configuracao do bloqueio.
# Uso: bash scripts/detectar_cache.sh [saida.h]   (padrao: build/cache_config.h)
# Chamado pelo "make cache", antes de compilar src/matmul_cache.c. Veja docs/CACHE.md.
set -euo pipefail
export LC_ALL=C

saida="${1:-build/cache_config.h}"
sys=/sys/devices/system/cpu/cpu0/cache

# "48K" -> 49152 ; "12M" -> 12582912 ; "512" -> 512
para_bytes() {
    case "$1" in
        *K) echo $(( ${1%K} * 1024 )) ;;
        *M) echo $(( ${1%M} * 1024 * 1024 )) ;;
        *G) echo $(( ${1%G} * 1024 * 1024 * 1024 )) ;;
        *)  echo "$1" ;;
    esac
}

l1d=0; l2=0; l3=0; linha=0; fonte=

# 1) sysfs: tamanho de UMA instancia de cada cache (a da CPU 0), nao o total do lscpu.
if [ -d "$sys" ]; then
    for d in "$sys"/index*; do
        [ -r "$d/level" ] && [ -r "$d/type" ] && [ -r "$d/size" ] || continue
        [ "$(<"$d/type")" != Instruction ] || continue
        tam="$(para_bytes "$(<"$d/size")")"
        case "$(<"$d/level")" in
            1) l1d=$tam
               [ ! -r "$d/coherency_line_size" ] || linha="$(<"$d/coherency_line_size")" ;;
            2) l2=$tam ;;
            3) l3=$tam ;;
        esac
    done
    fonte=sysfs
fi

# 2) getconf (glibc), se o sysfs nao informou a L1 de dados.
if [ "$l1d" -eq 0 ]; then
    l1d="$(getconf LEVEL1_DCACHE_SIZE 2>/dev/null || echo 0)"
    l2="$(getconf LEVEL2_CACHE_SIZE 2>/dev/null || echo 0)"
    l3="$(getconf LEVEL3_CACHE_SIZE 2>/dev/null || echo 0)"
    linha="$(getconf LEVEL1_DCACHE_LINESIZE 2>/dev/null || echo 0)"
    fonte=getconf
fi

if ! [ "$l1d" -gt 0 ] 2>/dev/null; then
    echo "ERRO: nao foi possivel identificar a cache L1 de dados (sysfs e getconf)." >&2
    exit 1
fi
if ! [ "$linha" -gt 0 ] 2>/dev/null; then
    linha=64
    echo "aviso: tamanho da linha de cache nao informado; usando 64 bytes" >&2
fi

# Bloco B (B x B floats): 3 blocos (de A, B e C) devem caber na cache:
#   3 * B * B * 4 bytes <= tamanho  =>  B = sqrt(tamanho / 12),
# arredondado para baixo a um multiplo da linha de cache (floats por linha).
bloco() { # bytes linha_em_bytes
    awk -v t="$1" -v f="$(( $2 / 4 ))" \
        'BEGIN { n = int(sqrt(t / 12)); n = int(n / f) * f; if (n < f) n = f; print n }'
}

b1="$(bloco "$l1d" "$linha")"
if [ "$l2" -gt 0 ]; then
    b2="$(bloco "$l2" "$linha")"
    b2=$(( b2 / b1 * b1 ))               # multiplo de b1: os blocos da L1 encaixam
    [ "$b2" -ge "$b1" ] || b2=$b1
else
    b2=$b1                               # sem L2 informada: um unico nivel de bloqueio
fi

mkdir -p "$(dirname "$saida")"
cat > "$saida" <<EOF
/* Gerado por scripts/detectar_cache.sh em $(date '+%Y-%m-%d %H:%M:%S') no host $(hostname). Nao edite. */
#ifndef CACHE_CONFIG_H
#define CACHE_CONFIG_H

#define CACHE_FONTE "$fonte"
#define CACHE_LINHA_BYTES $linha
#define CACHE_L1D_BYTES $l1d   /* 0 = nao disponivel */
#define CACHE_L2_BYTES  $l2
#define CACHE_L3_BYTES  $l3

/* Lado (em elementos) dos blocos: 3 blocos de floats cabem na L1d / na L2. */
#define BLOCO_L1 $b1
#define BLOCO_L2 $b2

#endif
EOF

echo "Cache detectada (fonte: $fonte): L1d=$l1d B, L2=$l2 B, L3=$l3 B, linha=$linha B"
echo "Blocos: BLOCO_L1=$b1 BLOCO_L2=$b2  ->  $saida"