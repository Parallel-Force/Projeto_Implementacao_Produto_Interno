# Roteiro para as integrantes: ambiente MPI (Issue #3)

Cada integrante executa os passos abaixo no próprio notebook (cerca de 20 minutos).
Papéis: **node1** = quem executa o `mpirun`; **node2** e **node3** = as outras duas.
Preencha antes de começar:

| Nome | Integrante | Windows | IP |
|---|---|---|---|
| node1 | | | |
| node2 | | | |
| node3 | | | |

Detalhes e solução de problemas: [`AMBIENTE_MPI.md`](AMBIENTE_MPI.md).

## Antes de começar

- Precisa ser **Windows 11 22H2 ou superior** (modo de rede *mirrored* do WSL). Em outra versão, avise o grupo.
- As três devem estar na **mesma rede**. Em redes diferentes, ou em Wi-Fi que isole os aparelhos (comum em faculdade), use a opção B (Tailscale) do `AMBIENTE_MPI.md`.

## Passo 1: Windows (cada integrante)

Crie o arquivo `C:\Users\SEU_USUARIO\.wslconfig` com:

```ini
[wsl2]
networkingMode=mirrored
```

Abra o PowerShell **como administrador** e execute:

```powershell
wsl --shutdown
Set-NetFirewallHyperVVMSetting -Name '{40E0AC32-46A5-438A-A0B2-2B479E8F2E90}' -DefaultInboundAction Allow
```

Marque a rede Wi-Fi como **Privada** (Configurações → Rede e Internet → Wi-Fi → propriedades da rede). Reabra o Ubuntu.

## Passo 2: Ubuntu/WSL (cada integrante)

```bash
sudo adduser mpiuser                 # senha à escolha
sudo usermod -aG sudo mpiuser
su - mpiuser

sudo apt update
sudo apt install -y build-essential openmpi-bin libopenmpi-dev openssh-server git
sudo service ssh start

ip -br addr                          # anote o IP
hostname                             # precisa ser diferente nas três máquinas
```

Informe o IP e o `hostname` ao grupo. Se o `hostname` for igual ao de outra máquina, altere `/etc/wsl.conf`:

```ini
[network]
hostname = node2
[boot]
systemd = true
```

Depois, no PowerShell: `wsl --shutdown`, e reabra o Ubuntu.

## Passo 3: `/etc/hosts` (cada integrante, após o grupo reunir os 3 IPs)

Troque pelos IPs reais:

```bash
sudo tee -a /etc/hosts <<'EOF'
IP_NODE1 node1
IP_NODE2 node2
IP_NODE3 node3
EOF

ping -c 3 node1
ping -c 3 node2
ping -c 3 node3
```

Os três `ping` devem responder. Se algum falhar, avise o grupo antes de continuar.

## Passo 4: Código e compilação (cada integrante)

O caminho deve ser **exatamente** `/home/mpiuser/Projeto_Implementacao_Produto_Interno` nas três máquinas.

```bash
cd ~
git clone https://github.com/Parallel-Force/Projeto_Implementacao_Produto_Interno.git
cd Projeto_Implementacao_Produto_Interno
git checkout feature/issue-3-ambiente-mpi

mkdir -p bin
mpicc -std=c11 -O2 src/mpi_hello.c -o bin/mpi_hello
mpirun --version | head -1
```

Informe ao grupo a versão do `mpirun`: ela deve ser **igual** nas três.

## Passo 5: SSH e teste (somente node1)

Aguarde as outras duas confirmarem o passo 4.

```bash
ssh-keygen -t ed25519 -N "" -f ~/.ssh/id_ed25519
for h in node1 node2 node3; do ssh-copy-id -o StrictHostKeyChecking=accept-new mpiuser@$h; done
for h in node1 node2 node3; do ssh $h hostname; done      # sem pedir senha

cd ~/Projeto_Implementacao_Produto_Interno
cp hostfile.example hostfile
mpirun -np 3 --hostfile hostfile --map-by node bin/mpi_hello
mpirun -np 3 --hostfile hostfile --map-by node hostname | sort -u | wc -l    # deve imprimir 3
```

Resultado esperado do `mpi_hello`: três linhas `rank 0/1/2 de 3` em hospedeiros diferentes e `MPI_Reduce: soma dos ranks = 3 (esperado 3)`.

## Passo 6: Registro da máquina (cada integrante, após o teste funcionar)

Na pasta do projeto:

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

Envie `docs/ambiente_mpi/<hostname>.txt` a quem fará o commit (a pessoa do node1).

## Decisões a confirmar pelo grupo

- [ ] **Tamanhos das matrizes no MPI:** `64 128 256` (padrão do `scripts/benchmark.sh`) ou `1000 2000 4000` (comparativo de E/S do README §8)?
- [ ] **"Formato do CSV":** o das matrizes (README §2.1), o de resultados do benchmark, ou ambos?
- [ ] **`tempo_calculo` do MPI** inclui a comunicação (`MPI_Bcast`/`MPI_Scatterv`/`MPI_Gatherv`)? Sugestão em `docs/BENCHMARKS.md`: sim.
- [ ] **Divisão de linhas:** nenhum desses tamanhos é divisível por 3, então usar `MPI_Scatterv`/`MPI_Gatherv`. De acordo?
