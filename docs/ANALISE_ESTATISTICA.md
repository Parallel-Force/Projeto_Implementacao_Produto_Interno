# Análise Estatística dos Experimentos

## 1. Objetivo

Este documento estabelece os critérios utilizados para organizar, analisar e interpretar os resultados dos experimentos de multiplicação de matrizes da Issue #7.

A análise compara quatro implementações:

- Sequencial;
- Cache;
- OpenMP;
- OpenMPI.

O objetivo é avaliar o desempenho das diferentes estratégias considerando os tempos de execução, a variabilidade das medições e os efeitos do tamanho das matrizes e das configurações de processamento.

A métrica principal será o tempo de cálculo (`tempo_calculo`).

## 2. Organização dos dados

Os experimentos oficiais utilizarão matrizes quadradas com as seguintes dimensões:

- 500 × 500;
- 1000 × 1000;
- 2000 × 2000.

Serão realizadas 35 repetições válidas para cada combinação de implementação, tamanho de matriz e configuração de processamento.

As configurações consideradas são:

| Implementação | Configurações |
|---|---|
| Sequencial | Uma execução por repetição |
| Cache | Uma execução por repetição |
| OpenMP | 1, 2 e 4 threads |
| OpenMPI | 3 processos distribuídos em 3 hospedeiros |

Cada execução deverá gerar uma linha no CSV, contendo as informações necessárias para identificar a implementação, o tamanho da matriz, a configuração utilizada, os tempos medidos e o resultado da validação.

As colunas previstas são:

```csv
implementacao,tamanho,threads,processos,hospedeiros,repeticao,tempo_leitura,tempo_calculo,tempo_escrita,correto
```

Os arquivos oficiais serão armazenados em `resultados/oficiais/csv/`.

Os testes de desenvolvimento e demais medições preliminares ficarão separados em `resultados/preliminares/` e não serão utilizados nos cálculos oficiais.

## 3. Critérios de validade

Uma execução será considerada válida quando:

1. A implementação for compilada e executada sem erros.
2. O programa produzir os tempos no formato esperado.
3. O resultado calculado for equivalente ao resultado da implementação sequencial.
4. A configuração de processamento corresponder àquela prevista para o experimento.
5. Os valores de tempo forem numéricos, finitos e não negativos.

O campo `correto` deverá indicar o resultado da comparação:

- `correto=1`: resultado aprovado.
- `correto=0`: resultado reprovado.

Somente execuções válidas e aprovadas serão utilizadas na análise estatística.

Uma execução inválida não será contabilizada entre as 35 repetições válidas. A tentativa deverá ser registrada para fins de rastreabilidade, e uma nova execução deverá ser realizada até completar a quantidade exigida.

Não será permitido substituir silenciosamente resultados incorretos ou excluir medições apenas por apresentarem tempos maiores.

O campo `repeticao` identificará a ordem da tentativa realizada para determinada configuração. Assim, poderão existir mais de 35 tentativas registradas para completar 35 execuções válidas. As tentativas reprovadas deverão permanecer identificáveis no histórico, sem serem contabilizadas nas estatísticas. A seleção das 35 execuções válidas deverá considerar o campo `correto` e os demais critérios de validade.

## 4. Estatística descritiva

Para cada combinação de implementação, tamanho de matriz e configuração de processamento, serão calculadas as seguintes medidas.

### 4.1. Média aritmética

A média representa o tempo médio observado nas 35 execuções válidas.

\[
\bar{x} = \frac{1}{n}\sum_{i=1}^{n}x_i
\]

Em que:

- \(x_i\) é o tempo de uma execução;
- \(n\) é a quantidade de repetições válidas;
- \(\bar{x}\) é o tempo médio.

A média será calculada separadamente para leitura, cálculo e escrita, embora o tempo de cálculo seja a principal métrica de comparação.

### 4.2. Desvio-padrão amostral

O desvio-padrão amostral indica a dispersão dos tempos em relação à média.

\[
s = \sqrt{\frac{\sum_{i=1}^{n}(x_i-\bar{x})^2}{n-1}}
\]

Será utilizado o desvio-padrão amostral, com denominador \(n-1\), pois as medições representam uma amostra de possíveis execuções do programa.

Um desvio-padrão menor indica menor dispersão dos tempos observados, enquanto um valor maior indica maior variabilidade.

### 4.3. Intervalo de confiança de 95%

O intervalo de confiança será calculado utilizando a distribuição t de Student, com \(n-1\) graus de liberdade.

\[
IC_{95\%} =
\bar{x} \pm t_{0,975;n-1}\frac{s}{\sqrt{n}}
\]

Em que:

- \(\bar{x}\) é a média amostral;
- \(s\) é o desvio-padrão amostral;
- \(n\) é o número de repetições válidas;
- \(t_{0,975;n-1}\) é o valor crítico da distribuição t de Student.

Para 35 repetições válidas, são utilizados 34 graus de liberdade.

O intervalo será apresentado pelos seus limites inferior e superior, permitindo visualizar a incerteza associada à média estimada.

A interpretação do intervalo pressupõe medições independentes e condições experimentais suficientemente estáveis. O intervalo de confiança estima a incerteza da média e não substitui testes específicos de hipótese.

## 5. Comparação de desempenho

### 5.1. Speedup

O speedup representa a relação entre o tempo da implementação sequencial e o tempo da implementação avaliada.

\[
S = \frac{T_{sequencial}}{T_{implementacao}}
\]

Em que:

- \(T_{sequencial}\) é o tempo médio de cálculo da versão sequencial;
- \(T_{implementacao}\) é o tempo médio de cálculo da versão analisada.

Interpretação:

- \(S > 1\): a implementação avaliada foi mais rápida.
- \(S = 1\): os tempos médios foram iguais.
- \(S < 1\): a implementação avaliada foi mais lenta.

O speedup será calculado separadamente para cada tamanho de matriz e ambiente experimental.

Para Cache e OpenMP, será utilizada a implementação sequencial executada na mesma máquina como referência.

Para OpenMPI, será utilizada a versão sequencial executada no node1, que corresponde ao hospedeiro responsável pelo rank 0.

Para que a comparação seja válida, a versão sequencial de referência e a execução OpenMPI deverão utilizar os mesmos arquivos de entrada, o mesmo tamanho de matriz e condições de compilação equivalentes. O tempo sequencial será medido no node1. O tempo OpenMPI incluirá as operações de comunicação definidas na metodologia experimental.

O speedup será calculado pela razão entre o tempo médio da implementação sequencial e o tempo médio da implementação avaliada, utilizando as 35 execuções válidas de cada configuração. Não será utilizada a média dos speedups calculados individualmente por repetição.

### 5.2. Eficiência paralela

A eficiência paralela será calculada para OpenMP e OpenMPI, utilizando a quantidade de unidades de processamento configuradas.

\[
E = \frac{S}{P}
\]

Em que:

- \(S\) é o speedup;
- \(P\) é a quantidade de threads ou processos.

O resultado pode ser apresentado em porcentagem:

\[
E_{\%} = \frac{S}{P}\times 100
\]

Para OpenMP, serão consideradas as configurações de 1, 2 e 4 threads.

Para OpenMPI, será considerada a configuração de 3 processos.

A eficiência não será utilizada para a versão Cache, pois ela não emprega paralelismo explícito.

A eficiência deve ser interpretada considerando os custos de comunicação, gerenciamento de threads e características do hardware.

A configuração OpenMP com uma thread será utilizada como parte da comparação experimental, mas sua eficiência não deverá ser interpretada como medida de escalabilidade paralela. A análise de eficiência paralela terá como foco as configurações com 2 e 4 threads.

## 6. Comparação entre máquinas

As implementações sequencial, Cache e OpenMP serão analisadas individualmente em cada computador.

Os resultados de Alice, Aretuza e Carol não deverão ser simplesmente agrupados em uma única média, pois os computadores podem possuir processadores, frequências, caches e capacidades de memória diferentes.

Para cada máquina, deverão ser apresentados:

- Características do processador;
- Quantidade de núcleos e threads disponíveis;
- Hierarquia de cache identificada;
- Memória disponível;
- Versões do compilador e das ferramentas utilizadas;
- Resultados das implementações locais.

A implementação OpenMPI será analisada separadamente, considerando o ambiente distribuído formado pelos três hospedeiros.

A heterogeneidade dos computadores deverá ser considerada na interpretação dos resultados, especialmente porque o tempo da execução distribuída depende da participação de todos os processos.

## 7. Apresentação dos resultados

Os resultados serão organizados em tabelas e gráficos.

### 7.1. Tabelas

As tabelas deverão apresentar, para cada configuração:

- Implementação;
- Tamanho da matriz;
- Quantidade de threads ou processos;
- Número de repetições válidas;
- Tempo médio de cálculo;
- Desvio-padrão;
- Limites inferior e superior do intervalo de confiança de 95%;
- Speedup, quando aplicável;
- Eficiência paralela, quando aplicável.

Os tempos de leitura e escrita também poderão ser apresentados em tabelas complementares.

### 7.2. Gráficos

Serão elaborados gráficos que permitam visualizar:

1. Tempo médio de cálculo por implementação e tamanho de matriz.
2. Comparação entre as quantidades de threads do OpenMP.
3. Comparação entre a versão sequencial e a versão Cache.
4. Comparação entre a versão sequencial e a versão OpenMPI.
5. Speedup das implementações avaliadas.
6. Eficiência paralela de OpenMP e OpenMPI.

Os gráficos de tempo médio deverão apresentar barras de erro correspondentes aos intervalos de confiança de 95%, quando apropriado.

Os eixos, unidades e legendas deverão identificar claramente as implementações e configurações comparadas.

### 7.3. Interpretação

A análise não deverá se limitar a identificar qual implementação apresentou o menor tempo médio.

Também deverão ser discutidos:

- A variação do desempenho conforme o tamanho da matriz.
- A influência da hierarquia de cache.
- O efeito do aumento da quantidade de threads.
- O custo de comunicação entre os hospedeiros no OpenMPI.
- A variabilidade das medições.
- As limitações impostas pelas características do hardware.

A sobreposição ou não sobreposição de intervalos de confiança pode auxiliar a interpretação, mas não substitui um teste estatístico específico de hipótese.

## 8. Organização dos arquivos

Os arquivos de resultados serão organizados da seguinte maneira:

```text
resultados/
├── preliminares/
└── oficiais/
    ├── csv/
    ├── tabelas/
    └── graficos/
```

Os arquivos CSV originais deverão ser preservados.

As tabelas e os gráficos serão produzidos a partir dos dados oficiais validados, mantendo a possibilidade de reproduzir os cálculos.

Os arquivos preliminares não deverão ser misturados aos oficiais.

## 9. Considerações finais

A análise estatística permitirá avaliar não apenas os tempos médios das implementações, mas também a consistência das medições e a incerteza associada aos resultados.

A utilização de 35 repetições válidas, do desvio-padrão amostral e dos intervalos de confiança de 95% fornece uma base quantitativa para a comparação.

As conclusões deverão considerar as características de cada estratégia e do ambiente experimental, evitando atribuir ganhos de desempenho a uma implementação sem suporte nos resultados obtidos.
