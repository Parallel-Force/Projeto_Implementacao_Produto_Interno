/* Teste do ambiente MPI (Issue #3): mostra rank, total e hospedeiro de cada processo
 * e confirma a comunicacao entre eles com um MPI_Reduce. */
#include <mpi.h>
#include <stdio.h>

int main(int argc, char *argv[])
{
    int rank, size, len, soma = 0;
    char host[MPI_MAX_PROCESSOR_NAME];

    MPI_Init(&argc, &argv);
    MPI_Comm_rank(MPI_COMM_WORLD, &rank);
    MPI_Comm_size(MPI_COMM_WORLD, &size);
    MPI_Get_processor_name(host, &len);

    printf("rank %d de %d no hospedeiro %s\n", rank, size, host);
    fflush(stdout);

    MPI_Reduce(&rank, &soma, 1, MPI_INT, MPI_SUM, 0, MPI_COMM_WORLD);
    if (rank == 0) {
        printf("MPI_Reduce: soma dos ranks = %d (esperado %d)\n",
               soma, size * (size - 1) / 2);
    }

    MPI_Finalize();
    return 0;
}
