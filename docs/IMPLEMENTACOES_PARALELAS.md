# Implementações para Multiplicação de Matrizes

## 1. Objetivo e escopo

Este documento descreve as implementações utilizadas para comparar diferentes estratégias de multiplicação de matrizes no projeto.

A operação considerada é:

\[
C = A \times B
\]

Em que:

- `A` possui dimensões \(M \times K\);
- `B` possui dimensões \(K \times N\);
- `C` possui dimensões \(M \times N\).

A comparação contempla quatro versões:

- **Sequencial:** implementação original, utilizada como referência de corretude e desempenho.
- **Cache:** otimização por bloqueio (*tiling*), que busca melhorar o aproveitamento da hierarquia de memória.
- **OpenMP:** paralelização do cálculo utilizando múltiplas threads em memória compartilhada.
- **OpenMPI:** distribuição do cálculo entre processos executados em diferentes hospedeiros.

O objetivo é avaliar como cada estratégia influencia o tempo de execução, considerando diferentes tamanhos de matrizes e configurações de processamento.

## 2. Implementação sequencial

A implementação sequencial, localizada em `src/matmul.c`, realiza a multiplicação utilizando três laços aninhados, seguindo a ordem:

```c
for (i = 0; i < M; i++)
    for (k = 0; k < K; k++)
        for (j = 0; j < N; j++)
            C[i][j] += A[i][k] * B[k][j];
```

O cálculo é executado por uma única linha de execução, sem divisão explícita do trabalho entre threads ou processos.

Essa implementação serve como referência para:

- Comparação de desempenho das demais versões.
- Verificação da corretude dos resultados.
- Cálculo do speedup das implementações paralelas.

A ordem das operações de soma é preservada nas demais implementações para permitir a comparação dos resultados.

## 3. Implementação otimizada com Cache

### 3.1. Estratégia utilizada

A implementação está localizada em `src/matmul_cache.c` e utiliza a técnica de bloqueio (*tiling*).

Em vez de percorrer as matrizes inteiras de maneira contínua, o algoritmo divide o processamento em blocos menores, buscando melhorar a localidade espacial e temporal dos dados.

A estratégia procura manter na memória cache os blocos de A, B e C que estão sendo utilizados, reduzindo a necessidade de acessos frequentes à memória principal.

Essa abordagem não cria paralelismo explícito: o cálculo continua sendo executado sequencialmente, mas com uma organização diferente dos acessos à memória.

### 3.2. Identificação da hierarquia de cache

Antes da compilação, o comando `make cache` executa o script `scripts/detectar_cache.sh`, responsável por identificar as características da cache da máquina.

A identificação utiliza:

1. **sysfs:** consulta informações disponíveis em `/sys/devices/system/cpu/cpu0/cache/index*`, considerando as caches de dados.
2. **getconf:** utilizado como alternativa quando as informações necessárias não são encontradas no sysfs.

São identificados:

- L1 de dados;
- L2;
- L3;
- Tamanho da linha de cache;
- Fonte das informações identificadas.

Os valores encontrados são utilizados para gerar `build/cache_config.h`, que contém a configuração dos blocos utilizada na compilação.

A configuração deve ser registrada para cada máquina, pois diferentes processadores podem apresentar hierarquias de cache distintas.

### 3.3. Cálculo dos blocos

O tamanho dos blocos é calculado considerando que três blocos quadrados, correspondentes às matrizes A, B e C, devem caber na cache considerada.

Considerando que cada elemento é um `float`, com 4 bytes:

\[
3 \cdot B^2 \cdot 4 \leq S
\]

Assim:

\[
B = \left\lfloor \sqrt{\frac{S}{12}} \right\rfloor
\]

Em que:

- \(B\) representa o lado do bloco;
- \(S\) representa o tamanho da cache em bytes.

O valor é ajustado para respeitar o alinhamento com o tamanho da linha de cache.

São utilizadas duas configurações principais:

- `BLOCO_L1`: calculada a partir da cache L1 de dados.
- `BLOCO_L2`: calculada a partir da cache L2 e ajustada para múltiplos do bloco L1.

A L3 também é identificada e registrada, mas não participa diretamente do cálculo dos tamanhos dos blocos.

Após o cálculo inicial, os tamanhos dos blocos são ajustados para respeitar o alinhamento com a linha de cache e a relação entre os níveis L1 e L2. Quando determinadas informações não estão disponíveis, o script utiliza os mecanismos alternativos previstos em sua implementação. Portanto, a fórmula apresentada representa o dimensionamento inicial, não necessariamente o valor final utilizado.

### 3.4. Preservação da corretude

A implementação mantém a ordem de acumulação dos valores de cada elemento de C em relação à dimensão K.

Dessa forma, a organização em blocos altera a ordem de acesso aos dados, mas preserva a ordem das somas de cada elemento.

Nos testes de desenvolvimento, os resultados foram comparados com a implementação sequencial, incluindo verificações de igualdade bit a bit.

## 4. Implementação paralela com OpenMP

### 4.1. Estratégia utilizada

A implementação está localizada em `src/matmul_openmp.c` e utiliza OpenMP para distribuir o processamento entre múltiplas threads.

O paralelismo é aplicado ao laço responsável pelo processamento das linhas da matriz C.

A diretiva utilizada é:

```c
#pragma omp parallel for default(none) shared(A, B, C, M, K, N) schedule(static)
```

Cada thread recebe um conjunto de iterações do laço e calcula linhas específicas da matriz resultante.

O número de threads é configurado por meio da variável de ambiente `OMP_NUM_THREADS`, não sendo fixado diretamente no código.

### 4.2. Diretivas OpenMP

As principais cláusulas utilizadas são:

| Cláusula | Função |
|---|---|
| `parallel for` | Cria a equipe de threads e distribui as iterações do laço entre elas. |
| `default(none)` | Exige a declaração explícita do escopo das variáveis utilizadas na região paralela. |
| `shared(A, B, C, M, K, N)` | Declara as matrizes e dimensões compartilhadas entre as threads. |
| `schedule(static)` | Distribui previamente as iterações entre as threads. |

A distribuição estática foi escolhida porque as linhas possuem custos de processamento semelhantes, considerando as mesmas dimensões das matrizes.

### 4.3. Ausência de condições de corrida

A paralelização ocorre por linhas da matriz C.

Cada iteração do laço corresponde a uma linha específica, atribuída a uma única thread. Assim:

- As matrizes A e B são compartilhadas somente para leitura.
- Cada thread escreve em posições distintas de C.
- As variáveis locais de cálculo são independentes entre as threads.
- Não é necessário utilizar `critical`, `atomic` ou `reduction`.

A implementação mantém a ordem original das operações de soma na dimensão K.

Nos testes de desenvolvimento, foram verificadas configurações com 1, 2, 4 e 8 threads, com resultados idênticos bit a bit aos da implementação sequencial.

### 4.4. Custo de paralelização

A criação das threads ocorre durante a execução da implementação. Portanto, o custo de inicialização da equipe de threads está incluído no tempo de cálculo medido.

O desempenho depende da quantidade de núcleos disponíveis, da quantidade de threads configuradas e das características do processador.

A utilização de mais threads não garante necessariamente uma redução proporcional do tempo de execução, pois existem custos de gerenciamento e limitações de hardware.

## 5. Implementação distribuída com OpenMPI

### 5.1. Estratégia utilizada

A implementação está localizada em `src/matmul_openmpi.c` e utiliza MPI (*Message Passing Interface*) para distribuir o cálculo entre processos.

Diferentemente do OpenMP, que utiliza memória compartilhada, o OpenMPI trabalha com processos que possuem espaços de memória independentes e precisam trocar dados por comunicação.

No ambiente do projeto, são utilizados três hospedeiros, com um processo por máquina.

O processo de rank 0 é responsável pela leitura das matrizes, organização da distribuição dos dados e gravação do resultado.

### 5.2. Distribuição do processamento

A execução segue as seguintes etapas:

| Etapa | Operação | Responsável |
|---|---|---|
| 1 | Leitura das matrizes A e B | Rank 0 |
| 2 | Distribuição das dimensões e indicador de erro | `MPI_Bcast` |
| 3 | Distribuição da matriz B | `MPI_Bcast` |
| 4 | Distribuição das linhas de A | `MPI_Scatterv` |
| 5 | Multiplicação das linhas recebidas | Todos os processos |
| 6 | Reunião das partes calculadas de C | `MPI_Gatherv` |
| 7 | Gravação da matriz resultante | Rank 0 |

A matriz B é distribuída integralmente para todos os processos, enquanto a matriz A é dividida em conjuntos de linhas.

### 5.3. Divisão das linhas

A quantidade de linhas atribuída a cada processo é calculada considerando o número total de linhas M e a quantidade de processos P.

Cada processo recebe inicialmente:

\[
\left\lfloor \frac{M}{P} \right\rfloor
\]

linhas.

Os primeiros \(M \bmod P\) processos recebem uma linha adicional.

Por exemplo, considerando 64 linhas e 3 processos:

- Processo 0: 22 linhas.
- Processo 1: 21 linhas.
- Processo 2: 21 linhas.

Essa estratégia permite distribuir matrizes mesmo quando a quantidade de linhas não é divisível pelo número de processos.

### 5.4. Comunicação entre processos

São utilizadas operações coletivas do MPI:

- `MPI_Bcast`: transmite informações de um processo para todos os demais.
- `MPI_Scatterv`: distribui partes de um conjunto de dados, permitindo quantidades diferentes para cada processo.
- `MPI_Gatherv`: reúne os resultados calculados pelos processos em um processo central.
- `MPI_Barrier`: sincroniza os processos antes do início da medição do cálculo.

A comunicação é necessária porque os processos não compartilham diretamente suas áreas de memória.

### 5.5. Medição do tempo

A implementação produz os tempos de leitura, cálculo e escrita.

O tempo de cálculo inclui:

- Comunicação da matriz B.
- Distribuição das linhas de A.
- Multiplicação das linhas atribuídas a cada processo.
- Reunião dos resultados da matriz C.

O cronômetro é iniciado após a sincronização dos processos com `MPI_Barrier`, e as alocações necessárias ficam fora desse intervalo.

A decisão de incluir a comunicação no tempo de cálculo permite avaliar o custo total da estratégia distribuída, e não apenas o processamento aritmético.

### 5.6. Ambiente distribuído

O ambiente experimental utiliza três hospedeiros Linux executados em WSL2, conectados por meio da rede Tailscale.

A configuração utiliza:

- OpenMPI versão 5.0.10-1;
- Um processo por hospedeiro;
- Comunicação por SSH;
- Interface de rede Tailscale;
- Mesmo caminho do projeto e do executável nos três hospedeiros.

Os detalhes de configuração da rede, dos hospedeiros e do SSH estão documentados em `docs/AMBIENTE_MPI.md`.

### 5.7. Limitações

O desempenho da implementação depende da capacidade de processamento dos hospedeiros e da comunicação entre eles.

A operação de reunião dos resultados pode ser limitada pelo processo mais lento, pois os processos precisam concluir suas respectivas partes para que o resultado seja consolidado.

Em matrizes menores, o custo de comunicação pode representar uma parcela significativa do tempo total. Em matrizes maiores, o aumento do volume de operações pode tornar a distribuição mais vantajosa.

## 6. Comparação entre as implementações

As quatro versões utilizam estratégias diferentes para executar a mesma operação matemática.

| Implementação | Estratégia | Unidade de execução | Memória |
|---|---|---|---|
| Sequencial | Laços tradicionais | Uma execução | Compartilhada no processo |
| Cache | Bloqueio (*tiling*) | Uma execução | Hierarquia de cache local |
| OpenMP | Paralelismo por linhas | Múltiplas threads | Memória compartilhada |
| OpenMPI | Distribuição de linhas | Múltiplos processos | Memória distribuída |

A implementação sequencial é utilizada como referência. A versão Cache busca reduzir o custo dos acessos à memória, enquanto OpenMP e OpenMPI exploram o processamento paralelo por meio de estratégias distintas.

A comparação considera o tempo de cálculo como métrica principal, sem desconsiderar os tempos de leitura e escrita registrados.

Para as implementações sequencial, Cache e OpenMP, o tempo de cálculo representa o processamento local. Na implementação OpenMPI, o tempo de cálculo inclui também as operações de comunicação necessárias à distribuição e reunião dos dados. Essa diferença deve ser considerada na interpretação dos resultados.

## 7. Compilação e execução

Os comandos de compilação são:

```bash
make all
make cache
make openmp
make openmpi
```

Execução das implementações:
```
# Sequencial original
make sequencial
./matmul_base A.bin B.bin C.bin

# Sequencial utilizado pelo benchmark
# Compilado automaticamente por scripts/benchmark.sh
./build/matmul_sequencial A.bin B.bin C.bin

# Cache
make cache
./bin/matmul_cache A.bin B.bin C.bin

# OpenMP
make openmp
OMP_NUM_THREADS=4 ./matmul_openmp A.bin B.bin C.bin

# OpenMPI
make openmpi
mpirun -np 3 --hostfile hostfile --map-by node \
    ./matmul_openmpi A.bin B.bin C.bin
```

Os comandos específicos e as dependências de cada implementação estão descritos nos documentos:

- `docs/CACHE.md`
- `docs/OPENMP.md`
- `docs/OPENMPI.md`

## 8. Validação de corretude

A corretude é verificada comparando o resultado de cada implementação com o resultado produzido pela versão sequencial.

O projeto utiliza `src/comparar_bin.c` para verificar a equivalência entre os arquivos binários gerados.

A comparação considera tolerância absoluta e relativa de \(10^{-5}\).

Nos testes de desenvolvimento, também foram realizadas verificações de igualdade bit a bit com `cmp`, quando aplicável.

Nos experimentos oficiais, cada execução deverá ser validada individualmente. Somente resultados aprovados na comparação poderão integrar a análise estatística.

A referência sequencial utilizada pelo script de benchmark é compilada a partir de ```src/matmul_sequencial_bench.c```, gerando ```build/matmul_sequencial```. Ela mantém o algoritmo sequencial original e utiliza a mesma estrutura de medição das demais implementações.

## 9. Configurações dos experimentos oficiais

A metodologia experimental da Issue #7 estabelece as seguintes configurações:

| Parâmetro | Configuração |
|---|---|
| Tamanhos das matrizes | 500×500, 1000×1000 e 2000×2000 |
| Repetições válidas | 35 por configuração |
| Implementações | Sequencial, Cache, OpenMP e OpenMPI |
| Threads OpenMP | 1, 2 e 4 |
| Processos OpenMPI | 3 |
| Hospedeiros OpenMPI | 3 |

Os resultados deverão ser armazenados em arquivos CSV, acompanhados das informações necessárias para identificar a máquina e a configuração utilizada.

A análise estatística será apresentada separadamente, em `docs/ANALISE_ESTATISTICA.md`.

Os resultados preliminares e os experimentos oficiais serão mantidos em diretórios distintos, evitando misturar testes de desenvolvimento com os dados utilizados na avaliação final.

## 10. Considerações finais

As implementações permitem avaliar diferentes formas de otimizar a multiplicação de matrizes.

A versão Cache explora a hierarquia de memória por meio do bloqueio. A versão OpenMP distribui o cálculo entre threads que compartilham a memória. A versão OpenMPI distribui os dados e o processamento entre processos executados em diferentes hospedeiros.

A comparação experimental permitirá identificar os efeitos dessas estratégias sobre o desempenho, considerando o tamanho das matrizes, as características dos computadores e os custos de comunicação e paralelização.

As conclusões sobre ganhos de desempenho deverão ser baseadas nos resultados oficiais obtidos e analisados, não apenas nas expectativas teóricas.
