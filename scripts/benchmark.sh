#!/usr/bin/env bash
# Benchmark padronizado. Veja docs/BENCHMARKS.md.
set -euo pipefail
export LC_ALL=C

cd "$(dirname "$0")/.."

TAMANHOS="${TAMANHOS:-500 1000 2000}"
REPETICOES="${REPETICOES:-35}"
THREADS="${THREADS:-1 2 4}"
PROCESSOS="${PROCESSOS:-3}"
HOSTFILE="${HOSTFILE:-}"
SAIDA="${SAIDA:-resultados/benchmark_$(hostname)_$(date +%Y%m%d_%H%M%S).csv}"
DADOS=benchmark_data

erro() { echo "ERRO: $*" >&2; exit 1; }

# O script compila o que e da propria medicao; o Makefile nao e alterado.
CC="${CC:-gcc}"
CFLAGS="${CFLAGS:--std=c11 -Wall -Wextra -Wpedantic -O3}"
FONTES="src/matrix.c src/matrix_io.c"
mkdir -p build
$CC $CFLAGS src/gerar_matriz.c $FONTES -o build/gerar_matriz
$CC $CFLAGS src/comparar_bin.c src/bench.c $FONTES -o build/comparar_bin -lm
$CC $CFLAGS src/matmul_sequencial_bench.c src/bench_main.c src/bench.c $FONTES -o build/matmul_sequencial

binario() {
    case "$1" in
        sequencial) echo "build/matmul_sequencial" ;;
        cache)      echo "bin/matmul_cache" ;;
        openmp)     echo "./matmul_openmp" ;;
        openmpi)    echo "./matmul_openmpi" ;;
        *)          echo "./matmul_$1" ;;
    esac
}

# Sem IMPLS, roda a sequencial e as demais ja compiladas (make cache/openmp/openmpi).
if [ -z "${IMPLS:-}" ]; then
    IMPLS=sequencial
    for i in cache openmp openmpi; do
        if [ -x "$(binario "$i")" ]; then IMPLS="$IMPLS $i"; else echo "aviso: $(binario "$i") nao existe, pulando"; fi
    done
fi
for i in $IMPLS; do
    [ -x "$(binario "$i")" ] || erro "$(binario "$i") nao encontrado"
done

[ ! -e "$SAIDA" ] || erro "$SAIDA ja existe"
[ "$REPETICOES" -ge 35 ] || erro "use pelo menos 35 repeticoes validas"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$DADOS" "$(dirname "$SAIDA")"

echo "implementacao,tamanho,threads,processos,hospedeiros,repeticao,tempo_leitura,tempo_calculo,tempo_escrita,correto" > "$SAIDA"

# Executa uma configuracao: 1 aquecimento + REPETICOES validas.
medir() { # impl n threads processos hosts comando...
    local impl=$1 n=$2 th=$3 np=$4 hosts=$5; shift 5
    local a="$DADOS/A_$n.bin" b="$DADOS/B_$n.bin" c="$tmp/C.bin"
    local validas=0 rep=0 falhas=0 linha ok

    OMP_NUM_THREADS=$th "$@" "$a" "$b" "$c" > /dev/null < /dev/null \
        || erro "aquecimento falhou: $impl n=$n"

    while [ "$validas" -lt "$REPETICOES" ]; do
        rep=$((rep + 1))
        rm -f "$c"
        linha="$(OMP_NUM_THREADS=$th "$@" "$a" "$b" "$c" < /dev/null)" \
            || erro "execucao falhou: $impl n=$n repeticao $rep"
        if build/comparar_bin "$tmp/ref_$n.bin" "$c"; then
            ok=1; validas=$((validas + 1))
        else
            ok=0; falhas=$((falhas + 1))
        fi
        # campos: TEMPO_LEITURA: x | TEMPO_CALCULO: y | TEMPO_ESCRITA: z
        local tempos
        tempos="$(awk '$1=="TEMPO_LEITURA:" && NF==8 {print $2","$5","$8}' <<< "$linha")"
        [ -n "$tempos" ] || erro "saida fora do padrao em $impl: $linha"
        echo "$impl,$n,$th,$np,$hosts,$rep,$tempos,$ok" >> "$SAIDA"
        [ "$falhas" -lt 3 ] || erro "$impl n=$n produz resultados incorretos"
    done
    echo "ok: $impl n=$n threads=$th processos=$np ($validas validas)"
}

for n in $TAMANHOS; do
    # Entradas com sementes fixas: identicas em qualquer maquina.
    build/gerar_matriz "$n" $((n * 2 + 1)) "$DADOS/A_$n.bin"
    build/gerar_matriz "$n" $((n * 2 + 2)) "$DADOS/B_$n.bin"
    build/matmul_sequencial "$DADOS/A_$n.bin" "$DADOS/B_$n.bin" "$tmp/ref_$n.bin" > /dev/null

    for impl in $IMPLS; do
        case "$impl" in
            sequencial|cache)
                medir "$impl" "$n" 1 1 1 "$(binario "$impl")" ;;
            openmp)
                for th in $THREADS; do
                    if [ "$th" -gt "$(nproc)" ]; then
                        echo "aviso: $th threads > $(nproc) CPUs, pulando"; continue
                    fi
                    medir openmp "$n" "$th" 1 1 "$(binario openmp)"
                done ;;
            openmpi)
                [ -n "$HOSTFILE" ] || erro "defina HOSTFILE para o openmpi"
                mpi=(mpirun -np "$PROCESSOS" --hostfile "$HOSTFILE" --map-by node)
                hosts="$("${mpi[@]}" hostname < /dev/null | sort -u | wc -l)"
                [ "$hosts" -ge 3 ] || erro "apenas $hosts hospedeiro(s); sao exigidos 3"
                medir openmpi "$n" 1 "$PROCESSOS" "$hosts" "${mpi[@]}" "$(binario openmpi)" ;;
            *) erro "implementacao desconhecida: $impl" ;;
        esac
    done
done

echo "Resultados em $SAIDA"
