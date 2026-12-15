# Multiplicação com OpenMP (Issue #5)

```bash
make openmp                              # gera ./matmul_openmp
OMP_NUM_THREADS=4 ./matmul_openmp A.bin B.bin C.bin
IMPLS=openmp bash scripts/benchmark.sh   # 1, 2 e 4 threads (as que couberem em nproc)
```

O número de threads vem de `OMP_NUM_THREADS`; não está fixo no código.
O código está em `src/matmul_openmp.c` e é compilado com `src/bench_main.c`, que mede leitura, cálculo e escrita.

## A diretiva

```c
#pragma omp parallel for default(none) shared(A, B, C, M, K, N) schedule(static)
for (uint64_t i = 0; i < M; i++) { ... }
```

O laço paralelizado é o das **linhas** de C. Cada iteração `i` lê a linha `i` de A e toda a B, e escreve só na linha `i` de C.

| Elemento | Justificativa |
|---|---|
| `parallel for` | Cria a equipe de threads e divide as iterações do laço `i` entre elas. As `M` iterações são independentes. |
| `schedule(static)` | Todas as linhas custam o mesmo (`K × N` operações), então não há desbalanceamento a corrigir. A divisão estática é decidida antes da execução e não tem o custo de distribuição dinâmica. Cada thread recebe um bloco contíguo de linhas de A e de C, o que favorece a cache. |
| `default(none)` | Obriga a declarar o escopo de toda variável usada na região. Uma variável esquecida vira erro de compilação, em vez de compartilhamento acidental. |
| `shared(A, B, C, M, K, N)` | São somente lidas (`A`, `B`, dimensões) ou escritas em posições distintas por thread (`C`). |
| Privadas | `i` é privada por ser o índice do laço. `c`, `k`, `a` e `j` são declaradas dentro do laço, então cada thread tem a sua. |

## Por que não há condição de corrida

- Duas threads nunca escrevem na mesma linha de C, pois cada `i` pertence a uma única thread.
- `A` e `B` só são lidas.
- `C` é zerada linha a linha (`memset`) pela thread que a calcula, sem etapa serial antes do laço.
- Por isso não são necessários `critical`, `atomic` nem `reduction`.

Se o laço `k` fosse paralelizado, várias threads somariam no mesmo `C[i][j]`, exigindo `reduction` ou `atomic`, que custariam caro. Paralelizar `i` evita isso.

## Equivalência com o sequencial

Cada `C[i][j]` é somado na mesma ordem de `k` do código original, e os laços `k` e `j` são os mesmos. O resultado é idêntico bit a bit ao da versão sequencial, como verificado com 1, 2, 4 e 8 threads.

## O que esperar (para o relatório)

- O processo é iniciado a cada execução, então o `tempo_calculo` inclui a criação das threads. Em 64×64 (≈ 50 µs de cálculo) esse custo pode superar o ganho; em 256×256 o ganho deve aparecer.
- Com 1 thread o tempo fica praticamente igual ao sequencial.
- Ganho esperado: até o número de núcleos físicos. Com mais threads do que núcleos, ou com hyper-threading, o ganho é menor.
- Em notebooks, o resultado varia com energia e temperatura. Rode com o computador na tomada.
