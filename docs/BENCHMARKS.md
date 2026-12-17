# Benchmarks (Issue #1)

## Como executar (Linux ou WSL)

```bash
bash scripts/benchmark.sh
```

O CSV é criado em `resultados/oficiais/csv/benchmark_<host>_<data>.csv`. O `benchmark.sh` roda sequencial, cache, OpenMP e OpenMPI (exige `HOSTFILE`); o `benchmark_cache_openmp.sh` roda só os três primeiros.

| Variável | Padrão | Uso |
|---|---|---|
| `TAMANHOS` | `500 1000 2000` | ordens das matrizes |
| `REPETICOES` | `35` | repetições válidas |
| `THREADS` | `1 2 4` | só OpenMP; precisa incluir 1, 2 e 4 e o script para com erro se `nproc` for menor |
| `PROCESSOS` | `3` | só OpenMPI |
| `HOSTFILE` | (obrigatório no MPI) | ex.: `HOSTFILE=hosts bash scripts/benchmark.sh` |
| `SAIDA` | automática | caminho do CSV |

## Metodologia

- Entradas em `benchmark_data/`, geradas com semente fixa (valores em [0, 1)). São as mesmas para todas as implementações.
- Uma execução de aquecimento (descartada) por combinação.
- Cada repetição é um processo separado, registrado em uma linha do CSV.
- `correto=1` se o resultado confere com o sequencial (tolerância 1e-5 absoluta + 1e-5 relativa). Só linhas corretas contam para as 35; **a análise deve usar apenas `correto=1`**.
- `tempo_leitura`: leitura de A e B, incluindo a alocação delas.
- `tempo_calculo`: somente a multiplicação (inclui zerar C). É a métrica principal.
- `tempo_escrita`: gravação de C (até o cache do sistema operacional, sem `fsync`).
- Todos os binários usam `-O3` (variável `CFLAGS`). As novas implementações devem usar as mesmas flags. O `Makefile` e o `matmul.c` não foram alterados.

Rode todas as implementações que serão comparadas na mesma máquina, na tomada e sem outros programas pesados.

## Como integrar as próximas implementações

- Binários gerados pelo `Makefile` na raiz: `matmul_cache`, `matmul_openmp` e `matmul_openmpi`, chamados como `binario A.bin B.bin C.bin`.
- Saída: uma única linha, via `bench_imprimir_tempos()` (`src/bench.h`).
- Cache: `make cache` detecta a cache e gera `bin/matmul_cache` (veja `docs/CACHE.md`).
- OpenMP: basta implementar `matmul_executar()` e compilar com `src/bench_main.c`. O script define `OMP_NUM_THREADS`, portanto não fixe o número de threads no código.
- OpenMPI: precisa de `main` próprio. Somente o rank 0 lê, grava e imprime. Sugestão a confirmar no grupo: `tempo_calculo` abrange `MPI_Bcast`, `MPI_Scatterv`, cálculo e `MPI_Gatherv`, para que o custo de comunicação apareça.
- Os binários devem estar no mesmo caminho em todos os hospedeiros. Coloque o hospedeiro local em primeiro no hostfile.
