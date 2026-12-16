
#!/usr/bin/env bash
# Benchmark oficial da Issue #7.
# Metodologia: docs/BENCHMARKS.md e docs/ANALISE_ESTATISTICA.md.

set -Eeuo pipefail
export LC_ALL=C

cd "$(dirname "$0")/.."

TAMANHOS="${TAMANHOS:-500 1000 2000}"
REPETICOES="${REPETICOES:-35}"
THREADS="${THREADS:-1 2 4}"
PROCESSOS="${PROCESSOS:-3}"
HOSTFILE="${HOSTFILE:-}"
SAIDA="${SAIDA:-resultados/oficiais/csv/benchmark_$(hostname)_$(date +%Y%m%d_%H%M%S).csv}"
DADOS="benchmark_data"
MAX_TENTATIVAS="${MAX_TENTATIVAS:-$((REPETICOES * 2))}"

CC="${CC:-gcc}"
CFLAGS="${CFLAGS:--std=c11 -Wall -Wextra -Wpedantic -O3}"
FONTES="src/matrix.c src/matrix_io.c"

erro() {
    echo "ERRO: $*" >&2
    exit 1
}

inteiro_positivo() {
    [[ "$1" =~ ^[1-9][0-9]*$ ]]
}

validar_lista_inteiros() {
    local item
    for item in $1; do
        inteiro_positivo "$item" || erro "valor inteiro positivo invalido: $item"
    done
}

numero_valido() {
    local valor=$1

    [[ "$valor" =~ ^[0-9]+([.][0-9]*)?([eE][+-]?[0-9]+)?$ ]] || return 1

    awk -v x="$valor" 'BEGIN {
        if (x != x || x < 0 || x >= 1e308) exit 1
        exit 0
    }'
}

validar_lista_inteiros "$TAMANHOS"
validar_lista_inteiros "$THREADS"

inteiro_positivo "$REPETICOES" || erro "REPETICOES deve ser inteiro positivo"
inteiro_positivo "$PROCESSOS" || erro "PROCESSOS deve ser inteiro positivo"
inteiro_positivo "$MAX_TENTATIVAS" || erro "MAX_TENTATIVAS deve ser inteiro positivo"

[ "$REPETICOES" -ge 35 ] || erro "sao exigidas pelo menos 35 repeticoes validas"
[ "$MAX_TENTATIVAS" -ge "$REPETICOES" ] || erro "MAX_TENTATIVAS nao pode ser menor que REPETICOES"
[ "$PROCESSOS" -eq 3 ] || erro "a metodologia exige exatamente 3 processos MPI"

# A configuração oficial exige todas as implementações.
IMPLS=(sequencial cache openmp openmpi)

binario() {
    case "$1" in
        sequencial) echo "build/matmul_sequencial" ;;
        cache)      echo "bin/matmul_cache" ;;
        openmp)     echo "./matmul_openmp" ;;
        openmpi)    echo "./matmul_openmpi" ;;
        *)          erro "implementacao desconhecida: $1" ;;
    esac
}

# Verifica as ferramentas e os binários antes de iniciar.
command -v "$CC" >/dev/null 2>&1 || erro "compilador nao encontrado: $CC"
command -v awk >/dev/null 2>&1 || erro "awk nao encontrado"
command -v mpirun >/dev/null 2>&1 || erro "mpirun nao encontrado"

for impl in "${IMPLS[@]:1}"; do
    arquivo="$(binario "$impl")"
    [ -x "$arquivo" ] || erro "$arquivo nao encontrado. Compile a implementacao antes."
done

if [[ " $THREADS " != *" 1 "* ]] ||
   [[ " $THREADS " != *" 2 "* ]] ||
   [[ " $THREADS " != *" 4 "* ]]; then
    erro "THREADS deve incluir 1, 2 e 4"
fi

for th in $THREADS; do
    [ "$th" -le "$(nproc)" ] ||
        erro "configuracao de $th threads indisponivel: nproc=$(nproc). Nao sera ignorada."
done

[ -n "$HOSTFILE" ] || erro "defina HOSTFILE para a execucao OpenMPI"
[ -f "$HOSTFILE" ] || erro "hostfile nao encontrado: $HOSTFILE"

mkdir -p "$(dirname "$SAIDA")" "$DADOS" build

[ ! -e "$SAIDA" ] || erro "arquivo de saida ja existe: $SAIDA"
[ ! -e "$SAIDA.parcial" ] || erro "arquivo parcial ja existe: $SAIDA.parcial"

# Compila apenas os programas auxiliares e a referência sequencial.
$CC $CFLAGS src/gerar_matriz.c $FONTES -o build/gerar_matriz
$CC $CFLAGS src/comparar_bin.c src/bench.c $FONTES -o build/comparar_bin -lm
$CC $CFLAGS src/matmul_sequencial_bench.c src/bench_main.c src/bench.c $FONTES -o build/matmul_sequencial

TMP="$(mktemp -d)"
CSV_TEMP="$SAIDA.tmp.$$"
SUCESSO=0

finalizar() {
    local status=$?

    if [ "$SUCESSO" -ne 1 ] && [ -f "$CSV_TEMP" ]; then
        mv "$CSV_TEMP" "$SAIDA.parcial"
        echo "Execucao incompleta. Tentativas preservadas em: $SAIDA.parcial" >&2
    fi

    rm -rf "$TMP"
    exit "$status"
}
trap finalizar EXIT

echo "implementacao,tamanho,threads,processos,hospedeiros,repeticao,tempo_leitura,tempo_calculo,tempo_escrita,correto" > "$CSV_TEMP"

# Verifica a disponibilidade real dos três hospedeiros.
MPI=(mpirun -np 3 --hostfile "$HOSTFILE" --map-by node)

echo "Verificando os tres hospedeiros MPI..."
HOSTS="$("${MPI[@]}" hostname < /dev/null | sort -u | wc -l)"
[ "$HOSTS" -eq 3 ] || erro "MPI encontrou $HOSTS hospedeiro(s); sao exigidos exatamente 3"

echo "Hospedeiros MPI encontrados: $HOSTS"

# Executa uma configuração e coleta 35 resultados aprovados.
medir() {
    local impl=$1
    local n=$2
    local th=$3
    local np=$4
    local hosts=$5
    shift 5

    local a="$DADOS/A_$n.bin"
    local b="$DADOS/B_$n.bin"
    local c="$TMP/C_${impl}_${n}_${th}.bin"
    local referencia="$TMP/ref_$n.bin"

    local validas=0
    local tentativa=0
    local linha=""
    local tempos=""
    local leitura=""
    local calculo=""
    local escrita=""
    local correto=0
    local retorno=0

    echo "Aquecimento: $impl n=$n threads=$th"

    OMP_NUM_THREADS="$th" "$@" "$a" "$b" "$c" \
        > /dev/null < /dev/null ||
        erro "aquecimento falhou: $impl n=$n threads=$th"

    while [ "$validas" -lt "$REPETICOES" ]; do
        tentativa=$((tentativa + 1))

        [ "$tentativa" -le "$MAX_TENTATIVAS" ] ||
            erro "$impl n=$n threads=$th excedeu $MAX_TENTATIVAS tentativas sem completar $REPETICOES validas"

        rm -f "$c"
        linha=""
        tempos=""
        leitura=""
        calculo=""
        escrita=""
        correto=0
        retorno=0

        if linha="$(OMP_NUM_THREADS="$th" "$@" "$a" "$b" "$c" < /dev/null 2>"$TMP/erro_execucao")"; then
            # Exige exatamente uma linha no formato esperado.
            tempos="$(awk '
                NF == 8 &&
                $1 == "TEMPO_LEITURA:" &&
                $3 == "|" &&
                $4 == "TEMPO_CALCULO:" &&
                $6 == "|" &&
                $7 == "TEMPO_ESCRITA:" {
                    print $2 "," $5 "," $8
                    encontrados++
                }
                END {
                    if (encontrados != 1) exit 1
                }
            ' <<< "$linha")" || tempos=""

            if [ -n "$tempos" ]; then
                IFS=, read -r leitura calculo escrita <<< "$tempos"

                if numero_valido "$leitura" &&
                   numero_valido "$calculo" &&
                   numero_valido "$escrita" &&
                   [ -f "$c" ]; then

                    if build/comparar_bin "$referencia" "$c" > /dev/null 2>"$TMP/erro_comparacao"; then
                        correto=1
                    else
                        retorno=$?
                        if [ "$retorno" -gt 1 ]; then
                            echo "Erro do comparador:" >&2
                            cat "$TMP/erro_comparacao" >&2
                            erro "falha ao comparar resultado: $impl n=$n tentativa=$tentativa"
                        fi
                    fi
                fi
            fi
        fi

        # Registra toda tentativa. Falhas recebem tempos vazios e correto=0.
        echo "$impl,$n,$th,$np,$hosts,$tentativa,$leitura,$calculo,$escrita,$correto" >> "$CSV_TEMP"

        if [ "$correto" -eq 1 ]; then
            validas=$((validas + 1))
            echo "  tentativa $tentativa: aprovada ($validas/$REPETICOES)"
        else
            echo "  tentativa $tentativa: reprovada; nao contabilizada" >&2
        fi
    done

    echo "Concluido: $impl n=$n threads=$th ($validas validas em $tentativa tentativas)"
}

for n in $TAMANHOS; do
    echo
    echo "===== MATRIZES ${n}x${n} ====="

    # Mesmas entradas determinísticas para todas as implementações.
    build/gerar_matriz "$n" "$((n * 2 + 1))" "$DADOS/A_$n.bin"
    build/gerar_matriz "$n" "$((n * 2 + 2))" "$DADOS/B_$n.bin"

    build/matmul_sequencial "$DADOS/A_$n.bin" "$DADOS/B_$n.bin" "$TMP/ref_$n.bin" \
        > /dev/null ||
        erro "falha ao gerar referencia sequencial para n=$n"

    [ -s "$TMP/ref_$n.bin" ] || erro "referencia sequencial vazia para n=$n"

    medir sequencial "$n" 1 1 1 "$(binario sequencial)"
    medir cache "$n" 1 1 1 "$(binario cache)"

    for th in $THREADS; do
        medir openmp "$n" "$th" 1 1 "$(binario openmp)"
    done

    medir openmpi "$n" 1 3 3 "${MPI[@]}" "$(binario openmpi)"
done

# Publica o CSV somente depois da conclusão de todas as configurações.
mv "$CSV_TEMP" "$SAIDA"
SUCESSO=1

echo
echo "=========================================="
echo "Benchmark concluido."
echo "Arquivo oficial: $SAIDA"
echo "=========================================="
