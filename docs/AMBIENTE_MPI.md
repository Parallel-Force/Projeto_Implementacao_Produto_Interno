# Ambiente distribuído OpenMPI (Issue #3)

Objetivo: executar uma aplicação MPI com 3 processos, 1 em cada um de 3 hospedeiros Linux.
Convenção deste guia: os hospedeiros se chamam `node1` (onde o `mpirun` é executado, rank 0), `node2` e `node3`.

## 0. Antes de começar

Os `lscpu` em `machines/` mostram que as três máquinas do grupo são **WSL2** (`Hypervisor vendor: Microsoft`). Escolha **uma** topologia:

| Opção | Quando usar | Observação |
|---|---|---|
| A. Três WSL2 (um por integrante) em modo *mirrored* | As três estão na mesma rede local | Hardware real distinto por hospedeiro. Wi-Fi de faculdade costuma isolar clientes: teste o `ping` antes. |
| B. Três WSL2 + VPN (Tailscale) | Estão em redes diferentes | Os IPs passam a ser os da VPN; o restante do guia é igual. |
| C. Três VMs (VirtualBox/Multipass) na mesma máquina | Só uma pessoa pode montar tudo | Atende ao critério, mas as 3 VMs dividem a mesma CPU, o que distorce os benchmarks. Registre isso no relatório. |

Preencha a tabela (e mantenha no repositório):

| Nome | Responsável | IP | Usuário | Distro |
|---|---|---|---|---|
| node1 | | | mpiuser | |
| node2 | | | mpiuser | |
| node3 | | | mpiuser | |

## 1. Linux e usuário (nos 3 hospedeiros)

```bash
lsb_release -a && uname -r      # prefira a mesma versão do Ubuntu nos três
hostname                          # os 3 nomes devem ser diferentes
```

WSL usa por padrão o nome do computador Windows. Para mudar, em `/etc/wsl.conf`:

```ini
[network]
hostname = node1
[boot]
systemd = true
```

Depois, no PowerShell: `wsl --shutdown` e reabra o Ubuntu.

Use o mesmo usuário nos três (evita configuração extra de SSH):

```bash
sudo adduser mpiuser && sudo usermod -aG sudo mpiuser
su - mpiuser            # e trabalhe com ele a partir daqui
```

Nunca rode o `mpirun` como root.

## 2. Rede

### Opção A: WSL2 em modo mirrored (Windows 11 22H2+)

No Windows, crie/edite `%UserProfile%\.wslconfig`:

```ini
[wsl2]
networkingMode=mirrored
```

PowerShell **como administrador**:

```powershell
wsl --shutdown
Set-NetFirewallHyperVVMSetting -Name '{40E0AC32-46A5-438A-A0B2-2B479E8F2E90}' -DefaultInboundAction Allow
```

(Alternativa mais restrita: `New-NetFirewallHyperVRule` apenas para perfil Privado.) Marque a rede do Windows como **Privada**. Fonte: <https://learn.microsoft.com/windows/wsl/networking>.

### Opção B: Tailscale

Em cada WSL (com `systemd = true`): instale o Tailscale conforme <https://tailscale.com/download/linux>, rode `sudo tailscale up` e entre na mesma conta/tailnet. Use os IPs `100.x` no `/etc/hosts`.

### Em todas as opções

```bash
ip -br addr                       # anote o IP de cada hospedeiro
```

Em **cada** hospedeiro, adicione os três em `/etc/hosts` (use os IPs reais):

```bash
sudo tee -a /etc/hosts <<'EOF'
192.168.0.11 node1
192.168.0.12 node2
192.168.0.13 node3
EOF
```

Teste (de cada hospedeiro para os outros dois): `ping -c 3 node2`.

Se o Ubuntu tiver `ufw` ativo (`sudo ufw status`), libere os outros hospedeiros, pois o MPI usa portas TCP dinâmicas:

```bash
sudo ufw allow from 192.168.0.12
sudo ufw allow from 192.168.0.13   # ajuste conforme o hospedeiro
```

## 3. SSH sem senha

Nos 3 hospedeiros:

```bash
sudo apt update && sudo apt install -y openssh-server
sudo service ssh start            # com systemd: sudo systemctl enable --now ssh
```

No `node1` (e nos outros dois, se qualquer um for lançar o `mpirun`):

```bash
ssh-keygen -t ed25519 -N "" -f ~/.ssh/id_ed25519
for h in node1 node2 node3; do ssh-copy-id -o StrictHostKeyChecking=accept-new mpiuser@$h; done
```

Validação: precisa imprimir o nome **sem pedir senha nem confirmação**:

```bash
for h in node1 node2 node3; do ssh $h hostname; done
```

## 4. OpenMPI (nos 3 hospedeiros)

```bash
sudo apt install -y build-essential openmpi-bin libopenmpi-dev git
mpirun --version && mpicc --version
```

A versão do OpenMPI deve ser **idêntica** nos três. Se vierem versões diferentes, use a mesma distro/versão do Ubuntu.

## 5. Código no mesmo caminho nos três

```bash
cd ~ && git clone https://github.com/Parallel-Force/Projeto_Implementacao_Produto_Interno.git
cd Projeto_Implementacao_Produto_Interno && git checkout <branch-desta-issue>
```

O caminho precisa ser o mesmo (`/home/mpiuser/Projeto_Implementacao_Produto_Interno`) em todos, porque o `mpirun` localiza o executável pelo mesmo caminho em cada hospedeiro, e o `scripts/benchmark.sh` usa `bin/matmul_openmpi` relativo à raiz do repositório.

## 6. Hostfile e teste

No `node1`, na raiz do repositório:

```bash
cp hostfile.example hostfile      # ajuste os nomes se necessário
```

Compile o teste **nos três** hospedeiros:

```bash
mkdir -p bin && mpicc -std=c11 -Wall -Wextra -O2 src/mpi_hello.c -o bin/mpi_hello
```

Execute só no `node1`:

```bash
mpirun -np 3 --hostfile hostfile --map-by node bin/mpi_hello
```

Saída esperada (ordem pode variar):

```
rank 0 de 3 no hospedeiro node1
rank 1 de 3 no hospedeiro node2
rank 2 de 3 no hospedeiro node3
MPI_Reduce: soma dos ranks = 3 (esperado 3)
```

Verificação usada pelo `benchmark.sh` (deve imprimir `3`):

```bash
mpirun -np 3 --hostfile hostfile --map-by node hostname | sort -u | wc -l
```

## 7. Registro de hardware, SO e rede

Em cada hospedeiro, na raiz do repositório:

```bash
H=$(hostname); mkdir -p docs/ambiente_mpi
{
  echo "## SO";    lsb_release -a 2>/dev/null; uname -a
  echo "## CPU";   lscpu
  echo "## Cache"; lscpu -C
  echo "## RAM";   free -h
  echo "## GCC";   gcc --version | head -1
  echo "## MPI";   mpirun --version | head -1
  echo "## Rede";  ip -br addr
} > docs/ambiente_mpi/$H.txt
```

Latência entre hospedeiros (anexe ao registro do `node1`):

```bash
ping -c 20 node2 | tail -2 >> docs/ambiente_mpi/node1.txt
ping -c 20 node3 | tail -2 >> docs/ambiente_mpi/node1.txt
```

Registre também: Windows/WSL (`wsl --version`), tipo de rede (Wi-Fi/cabo/VPN) e a topologia escolhida (A, B ou C).

## 8. Combinar com o grupo (itens da issue)

O que o repositório já define:

- CSV de matriz (README §2.1): primeira linha `M,N`; depois M linhas com N `float` `%.6f` separados por vírgula, sem espaços.
- `scripts/benchmark.sh` usa por padrão `TAMANHOS="64 128 256"`; o relatório (README §8) pede E/S com 1000, 2000 e 4000. `gerar_matriz` aceita N até 16384.
- CSV de resultados do benchmark: `implementacao,tamanho,threads,processos,hospedeiros,repeticao,tempo_leitura,tempo_calculo,tempo_escrita,correto`.

Confirmar com as integrantes:

1. Quais tamanhos o MPI vai rodar (e se serão os de `TAMANHOS` ou 1000/2000/4000).
2. Se "formato do CSV" é o das matrizes (§2.1), o dos resultados do benchmark, ou ambos.
3. Se `tempo_calculo` do MPI inclui `MPI_Bcast`/`MPI_Scatterv`/`MPI_Gatherv` (sugestão de `docs/BENCHMARKS.md`).
4. Nenhum desses tamanhos é divisível por 3 (64, 128, 256, 1000, 2000, 4000), logo a divisão de linhas por processo precisa de `MPI_Scatterv`/`MPI_Gatherv`.

## 9. Problemas comuns

| Sintoma | Causa provável | Ação |
|---|---|---|
| `ssh` pede senha | Chave não copiada | Refazer `ssh-copy-id` |
| `Connection refused` na porta 22 | `sshd` parado | `sudo service ssh start` |
| `mpirun` trava ou "timed out" | Firewall (Windows, Hyper-V ou `ufw`) | Rever seção 2 |
| Erro de interface/rotas | Várias placas (ex.: `docker0`, `lo`) | Adicionar `--mca btl_tcp_if_include <interface-ou-sub-rede> --mca oob_tcp_if_include <interface-ou-sub-rede>` |
| "executable not found" | Caminho diferente ou binário não compilado em algum nó | Conferir seção 5 e compilar nos 3 |
| Versões diferentes de OpenMPI | Distros distintas | Alinhar a distro/versão |
| Só 1 ou 2 hospedeiros no `hostname` | Hostfile errado ou nomes iguais | Conferir `hostname` e `hostfile` |
