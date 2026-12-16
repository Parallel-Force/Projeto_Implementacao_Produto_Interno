# Multiplicação distribuída com OpenMPI (Issue #6)

Implementação: `src/matmul_openmpi.c`. Ambiente (hospedeiros, rede, SSH): `AMBIENTE_MPI.md`.
Metodologia de medição e CSV: `BENCHMARKS.md`.

## 1. Algoritmo

`C = A × B`, com `A` (M×K), `B` (K×N), `C` (M×N), `P` processos (um por hospedeiro).

| Etapa | Quem | Como |
|---|---|---|
| Leitura de `A` e `B` (`.bin`) | rank 0 | `bench_ler_matriz` (mesmo módulo de E/S do sequencial) |
| Dimensões `M, K, N` + indicador de erro | rank 0 → todos | `MPI_Bcast` |
| `B` inteira | rank 0 → todos | `MPI_Bcast` |
| Linhas de `A` | rank 0 → todos | `MPI_Scatterv` |
| Cálculo das linhas de `C` correspondentes | todos | laço `i-k-j`, igual ao `matmul.c` |
| Linhas de `C` | todos → rank 0 | `MPI_Gatherv` |
| Gravação de `C` (`.bin`) | rank 0 | `matrix_write_bin` |

### Divisão das linhas (qualquer `M`, qualquer `P`)

Cada processo recebe `M / P` linhas; os `M % P` primeiros ranks recebem uma a mais.
Ex.: `M = 64`, `P = 3` → 22, 21, 21 linhas. Os vetores de contagens e deslocamentos
do `Scatterv`/`Gatherv` são calculados em todos os ranks com a mesma fórmula
(`contagem_A = linhas·K`, `contagem_C = linhas·N`). Funciona também quando `P > M`
(ranks com 0 linhas participam das coletivas com contagem 0).

### Por que o resultado é idêntico ao sequencial

Cada elemento `C[i][j]` é acumulado pelo mesmo laço, na mesma ordem de somas
(`k = 0 … K-1`) do `matmul.c`; apenas muda qual processo calcula cada linha.
Compilando com `-O3` (sem `-ffast-math`), o `.bin` resultante é idêntico bit a bit
ao do sequencial (verificado com `cmp`).

### Tratamento de erros

Arquivo ausente/inválido, dimensões incompatíveis ou matriz grande demais para as contagens
`int` do MPI: o rank 0 sinaliza no `MPI_Bcast` inicial e todos os ranks saem juntos
(sem deadlock), com código de saída 1. Falha na gravação também é propagada a todos.

## 2. Medição

Saída: uma única linha, impressa apenas pelo rank 0, no formato de `bench_imprimir_tempos()`:

```
TEMPO_LEITURA: x | TEMPO_CALCULO: y | TEMPO_ESCRITA: z
```

- `TEMPO_LEITURA`: rank 0 lê `A` e `B`.
- `TEMPO_CALCULO`: `MPI_Bcast(B)` + `MPI_Scatterv(A)` + cálculo + `MPI_Gatherv(C)`
  (decisão do grupo: inclui a comunicação). Há um `MPI_Barrier` imediatamente antes de
  iniciar o cronômetro; as alocações ficam fora.
- `TEMPO_ESCRITA`: rank 0 grava `C`.

## 3. Compilação

Em cada hospedeiro, no mesmo caminho (`/home/mpiuser/Projeto_Implementacao_Produto_Interno`):

```bash
make openmpi        # gera ./matmul_openmpi (mpicc -O3)
```

Todos os hospedeiros precisam da mesma versão do OpenMPI (aqui: 5.0.10-1) e do binário
no mesmo caminho. Somente o node1 (rank 0) precisa dos arquivos `.bin` de entrada.

## 4. Execução

No node1, com `hostfile` (cópia de `hostfile.example`, `slots=1` por hospedeiro):

```bash
cp hostfile.example hostfile
mpirun -np 3 --hostfile hostfile --map-by node hostname | sort -u | wc -l     # → 3

mkdir -p build
gcc -std=c11 -O3 src/gerar_matriz.c src/matrix.c src/matrix_io.c -o build/gerar_matriz
build/gerar_matriz 64 129 A.bin; build/gerar_matriz 64 130 B.bin

mpirun -np 3 --hostfile hostfile --map-by node ./matmul_openmpi A.bin B.bin C.bin
```

`--map-by node` distribui os ranks entre os hospedeiros (rank 0 = node1, rank 1 = node2,
rank 2 = node3). Configuração de rede (`~/.openmpi/mca-params.conf`):

```
btl_tcp_if_include = 100.64.0.0/10
oob_tcp_if_include = 100.64.0.0/10
```

## 5. Validação contra o sequencial

```bash
build/matmul_sequencial A.bin B.bin ref.bin > /dev/null      # compilado pelo scripts/benchmark.sh
build/comparar_bin ref.bin C.bin && echo OK                  # tolerância 1e-5 abs + 1e-5 rel
cmp ref.bin C.bin && echo "identico bit a bit"
```

O `scripts/benchmark.sh` já faz a comparação em toda repetição e grava `correto=0/1`.

## 6. Experimentos (64, 128, 256; 35 repetições válidas)

```bash
IMPLS=openmpi HOSTFILE=hostfile TAMANHOS="64 128 256" REPETICOES=35 \
    bash scripts/benchmark.sh
```

O script gera entradas com semente fixa, calcula a referência sequencial, faz 1 execução
de aquecimento (descartada), exige 3 hospedeiros distintos e registra cada repetição em
`resultados/benchmark_<host>_<data>.csv` com as colunas

```
implementacao,tamanho,threads,processos,hospedeiros,repeticao,tempo_leitura,tempo_calculo,tempo_escrita,correto
```

A análise deve usar somente linhas com `correto=1`.

## 7. Testes realizados no desenvolvimento

Em uma única máquina (processos locais; não substitui a execução nos 3 hospedeiros):

- `n` em {1, 2, 5, 7, 64, 128, 256} e `P` em {1, 2, 3, 4, 7}: 35 combinações, todas idênticas
  bit a bit ao sequencial (inclui `M` não divisível por `P` e `P > M`).
- Erros (arquivo ausente, dimensões incompatíveis, argumentos errados, saída inválida):
  saída limpa com código 1, sem travar.
- `valgrind`: sem acesso inválido e sem vazamento originado no código do projeto.
- Pipeline do `benchmark.sh` validado (35 repetições x 3 tamanhos, formato do CSV correto).

## 8. Observações para a análise

- O hardware dos hospedeiros é heterogêneo e o `Gatherv` espera o mais lento.
- Para 64 a 256 o cálculo (cerca de 0,17 Mflop por processo para 64 e 11 Mflop para 256) é
  muito curto frente à latência de rede (Tailscale/WSL2); é esperado que a versão
  distribuída seja mais lenta que a sequencial. É um resultado legítimo a discutir
  (custo de comunicação vs. computação), não um defeito.
