# Multiplicação com bloqueio pela cache (Issue #4)

`src/matmul_cache.c` calcula `C = A × B` com **bloqueio (tiling)**. O tamanho dos blocos é calculado a partir das caches da CPU em que o programa é compilado. A implementação sequencial (`src/matmul.c`) não foi alterada.

## Como compilar e executar

```bash
make cache                    # detecta a cache e compila -> bin/matmul_cache
bin/matmul_cache A.bin B.bin C.bin
```

A saída é a linha padronizada de `src/bench.h` (`TEMPO_LEITURA | TEMPO_CALCULO | TEMPO_ESCRITA`). O alvo é independente dos demais: não depende de `make all` nem de outra implementação. O binário vai para `bin/` porque é onde o `scripts/benchmark.sh` o procura. `make clean` remove `bin/matmul_cache` e `build/cache_config.h`.

## Como a cache é identificada

`make cache` executa antes `scripts/detectar_cache.sh`, que gera `build/cache_config.h`. O arquivo é regenerado a cada `make cache`, por isso sempre corresponde à máquina onde se compila.

1. **sysfs** (`/sys/devices/system/cpu/cpu0/cache/index*`): lê nível, tipo, tamanho e tamanho da linha. Ignora a cache de instruções. O tamanho é o de **uma instância** (a da CPU 0), não o total que o `lscpu` mostra (por exemplo, `288 KiB (6 instances)` são 48 KiB por núcleo).
2. **`getconf`** (`LEVEL1_DCACHE_SIZE`, `LEVEL2_CACHE_SIZE`, `LEVEL3_CACHE_SIZE`, `LEVEL1_DCACHE_LINESIZE`), se o sysfs não informar a L1 de dados.
3. Se nenhum dos dois informar a L1 de dados, o script **termina com erro** e o `make` para. Não há tamanho de bloco "padrão" escolhido ao acaso. Se só o tamanho da linha faltar, usa 64 bytes e avisa.

Um valor `0` no arquivo gerado significa "nível não disponível". O arquivo traz L1d, L2, L3, a linha de cache e a fonte da informação, e serve como registro da máquina.

## Como a cache define o tamanho dos blocos

Um bloco de lado `B` tem `B × B` floats. Durante o cálculo de um bloco, um bloco de A, um de B e um de C devem caber juntos na cache:

```
3 · B² · 4 bytes ≤ tamanho da cache      →      B = ⌊√(tamanho / 12)⌋
```

`B` é arredondado para baixo a um múltiplo de floats por linha de cache (16 para linhas de 64 bytes).

| Constante | Calculada a partir de | Papel |
|---|---|---|
| `BLOCO_L1` | L1 de dados | bloco pequeno: o trabalho interno fica na L1 |
| `BLOCO_L2` | L2 (arredondado para múltiplo de `BLOCO_L1`) | bloco grande: agrupa blocos da L1 que reaproveitam dados da L2 |

Exemplo: L1d de 48 KiB dá `√(49152/12) = 64`, logo `BLOCO_L1 = 64`. Uma L2 de 2 MiB dá 418, arredondado para 416 e depois para o múltiplo de 64 `384`, logo `BLOCO_L2 = 384`. Sem L2 informada, `BLOCO_L2 = BLOCO_L1` (um único nível).

A **L3** é identificada e registrada, mas **não entra no cálculo**. Ela é compartilhada entre os núcleos e este programa é sequencial, então a parte da L3 que ele usaria de fato é desconhecida. Em 256×256, as três matrizes ocupam 768 KiB; se isso cabe na L2 depende da máquina (por exemplo, 512 KiB por núcleo na Aretuza e 1,25 MiB na Carol, segundo os `lscpu` de `machines/`).

## O que o código faz

- Mesma ordem de laços da versão sequencial (`i → k → j`), mas percorrendo a matriz por blocos (L2, depois L1). Os blocos de borda são tratados quando a ordem não é múltipla do bloco, e as matrizes não precisam ser quadradas.
- Para cada `C[i][j]`, as somas ocorrem na mesma ordem de `k` da versão sequencial. Por isso o resultado é **idêntico bit a bit** ao sequencial (confirmado com `cmp` nos testes, não apenas dentro da tolerância).
- Zera `C` no início, como exige o contrato de `matmul_executar()` em `src/bench.h`.
- Usa as mesmas flags (`-O3`) das outras implementações, para a comparação ser justa.

## Como validar e medir

O `scripts/benchmark.sh` já compara cada execução com a sequencial (`correto=1`) e faz 35 repetições válidas:

```bash
make cache
IMPLS="sequencial cache" bash scripts/benchmark.sh      # 64, 128 e 256, 35 repetições
```

O CSV sai em `resultados/benchmark_<host>_<data>.csv`, no formato padronizado (veja `docs/BENCHMARKS.md`). Para rastrear o resultado, guarde junto o `build/cache_config.h` da máquina. Rode na mesma máquina, na tomada e sem outros programas pesados.

## Limitações

- Em CPUs híbridas (núcleos P e E) o sysfs informa as caches da CPU 0, normalmente um núcleo de desempenho. O processo pode rodar em outro tipo de núcleo.
- Em WSL ou máquinas virtuais, o sistema pode informar caches virtualizadas. Os valores são os que o Linux enxerga.
- Para 64×64 a 256×256 os dados são pequenos (de 16 KiB a 256 KiB por matriz), então o ganho do bloqueio sobre a versão sequencial pode ser pequeno ou não aparecer em medições ruidosas. O efeito costuma ser maior em matrizes maiores.
