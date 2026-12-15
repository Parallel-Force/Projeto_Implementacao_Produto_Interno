# Ambiente distribuído MPI (Issue #3)

Três hospedeiros Linux (WSL2) ligados por VPN Tailscale, OpenMPI 5.0.10-1 em todos, 1 processo MPI por hospedeiro.

## 1. Hospedeiros

| Hospedeiro | IP (Tailscale) | Hardware e SO |
|---|---|---|
| node1 | 100.122.53.71 | `docs/ambiente_mpi/node1.txt` |
| node2 | 100.105.117.115 | `docs/ambiente_mpi/node2.txt` |
| node3 | 100.103.75.87 | `docs/ambiente_mpi/node3.txt` |

- Todos: Ubuntu 26.04.1 LTS sobre WSL2 (hipervisor Microsoft), OpenMPI 5.0.10-1.
- O hardware é heterogêneo (CPUs e memória diferentes). O tempo de uma execução distribuída tende a seguir o hospedeiro mais lento.
- A latência medida entre os hospedeiros está no fim de `docs/ambiente_mpi/node1.txt`.

## 2. Configuração de cada hospedeiro

Usuário `mpiuser` em todos. Troque `nodeN` pelo nome do hospedeiro.

1. `/etc/wsl.conf` (depois rodar `wsl --shutdown` no PowerShell):
   ```
   [boot]
   systemd=true
   [network]
   hostname = nodeN
   generateHosts = false
   [user]
   default=mpiuser
   ```
   O `generateHosts = false` impede o WSL de apagar o `/etc/hosts` a cada reinício.
2. Tailscale instalado dentro do WSL (`sudo tailscale up`). Todos na mesma rede Tailscale, IPs na faixa `100.x`.
3. `/etc/hosts` igual nos três:
   ```
   100.122.53.71 node1
   100.105.117.115 node2
   100.103.75.87 node3
   ```
4. SSH sem senha: `sudo apt install -y openssh-server`, `sudo systemctl enable --now ssh`, `ssh-keygen -t ed25519` e `ssh-copy-id mpiuser@nodeN` do node1 para os três.
5. OpenMPI: `sudo apt install -y openmpi-bin libopenmpi-dev`.
6. `~/.openmpi/mca-params.conf`:
   ```
   btl_tcp_if_include = 100.64.0.0/10
   oob_tcp_if_include = 100.64.0.0/10
   ```
   Obriga o MPI a usar apenas a interface do Tailscale.
7. Projeto na mesma pasta nos três (`~/Projeto_Implementacao_Produto_Interno`) e `mpi_hello` compilado: `mpicc -o bin/mpi_hello src/mpi_hello.c`.

## 3. Verificação

Versão do OpenMPI (precisa ser idêntica; 4.x e 5.x não se comunicam). Use `dpkg`, porque `mpirun --version` falha no WSL por falta de arquivos de ajuda:
```bash
for h in node1 node2 node3; do ssh $h 'hostname; dpkg -s openmpi-bin | grep Version; grep -c " node[123]$" /etc/hosts'; done
```
Esperado: `5.0.10-1` e `3` em cada hospedeiro.

Teste MPI nos 3 hospedeiros, executado no node1:
```bash
cp hostfile.example hostfile
mpirun -np 3 --hostfile hostfile --map-by node bin/mpi_hello
mpirun -np 3 --hostfile hostfile --map-by node hostname | sort -u | wc -l
```
Resultado obtido: um rank em cada hospedeiro (`rank 0` no node1, `rank 1` no node2, `rank 2` no node3), `MPI_Reduce: soma dos ranks = 3 (esperado 3)` e `3` hospedeiros distintos.

O `hostfile` usa `slots=1` e o hospedeiro local vem primeiro. O `scripts/benchmark.sh` confere que há pelo menos 3 hospedeiros distintos.

## 4. Problemas encontrados

- Versões diferentes do OpenMPI (4.1.6 num hospedeiro, 5.0.10 nos outros): resolvido atualizando o Ubuntu do hospedeiro com `do-release-upgrade`.
- Avisos `Unable to find reachable pairing between local and remote interfaces` ao usar `btl_tcp_if_include = tailscale0`: resolvido indicando a faixa de IPs `100.64.0.0/10`.
- `/etc/hosts` apagado depois de `wsl --shutdown`: resolvido com `generateHosts = false`.
- O WSL desliga quando fica sem uso e o SSH cai: manter um terminal do Ubuntu aberto durante os testes.
- Redes com interceptação de TLS impedem o Tailscale de conectar: trocar de rede (por exemplo, roteador do celular).

## 5. Decisões do grupo

1. Tamanhos das matrizes: 1000, 2000 e 4000 nos benchmarks distribuídos. Os tamanhos 64, 128 e 256 ficam para testes rápidos e para a versão com cache.
2. CSV de resultados do benchmark, com as colunas `implementacao,tamanho,threads,processos,hospedeiros,repeticao,tempo_leitura,tempo_calculo,tempo_escrita,correto`. O CSV das matrizes de entrada segue o formato do README (§2.1).
3. O `tempo_calculo` da versão OpenMPI inclui a comunicação (envio e recebimento das matrizes).
4. Como nenhum dos tamanhos é divisível por 3, a divisão das linhas usa `MPI_Scatterv` e `MPI_Gatherv`.
