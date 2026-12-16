CC = gcc
MPICC = mpicc

CFLAGS_COMMON = -std=c11 -Wall -Wextra -Wpedantic
CFLAGS_BASE = -O0 -g0
CFLAGS_O2 = -O2
CFLAGS_O3 = -O3
CFLAGS_FAST = -O3 -march=native -ffast-math -funroll-loops

OMP_FLAGS = -fopenmp
MPI_FLAGS =

SRC_COMMON = src/matrix.c src/matrix_io.c
SRC_MATMUL = src/matmul.c $(SRC_COMMON)

.PHONY: all sequencial cache openmp openmpi clean

all: sequencial csv2bin bin2csv matmul_o2 matmul_o3 matmul_fast

sequencial: matmul_base

matmul_base:
	$(CC) $(CFLAGS_COMMON) $(CFLAGS_BASE) $(SRC_MATMUL) -o matmul_base

matmul_o2:
	$(CC) $(CFLAGS_COMMON) $(CFLAGS_O2) $(SRC_MATMUL) -o matmul_o2

matmul_o3:
	$(CC) $(CFLAGS_COMMON) $(CFLAGS_O3) $(SRC_MATMUL) -o matmul_o3

matmul_fast:
	$(CC) $(CFLAGS_COMMON) $(CFLAGS_FAST) $(SRC_MATMUL) -o matmul_fast

# Detecta a cache da CPU local e so entao compila (veja docs/CACHE.md).
cache:
	bash scripts/detectar_cache.sh build/cache_config.h
	mkdir -p bin
	$(CC) $(CFLAGS_COMMON) $(CFLAGS_O3) -Ibuild src/matmul_cache.c src/bench_main.c src/bench.c $(SRC_COMMON) -o bin/matmul_cache

openmp:
	@if [ -f src/matmul_openmp.c ]; then \
		$(CC) $(CFLAGS_COMMON) $(CFLAGS_O3) $(OMP_FLAGS) src/matmul_openmp.c src/bench_main.c src/bench.c $(SRC_COMMON) -o matmul_openmp; \
	else echo "Implementacao OpenMP ainda nao encontrada."; exit 1; fi

openmpi:
	@if [ -f src/matmul_openmpi.c ]; then \
		$(MPICC) $(CFLAGS_COMMON) $(CFLAGS_O3) $(MPI_FLAGS) src/matmul_openmpi.c src/bench.c $(SRC_COMMON) -o matmul_openmpi; \
	else echo "Implementacao OpenMPI ainda nao encontrada."; exit 1; fi

csv2bin:
	$(CC) $(CFLAGS_COMMON) src/csv2bin.c $(SRC_COMMON) -o csv2bin

bin2csv:
	$(CC) $(CFLAGS_COMMON) src/bin2csv.c $(SRC_COMMON) -o bin2csv

clean:
	rm -f matmul_base matmul_o2 matmul_o3 matmul_fast matmul_cache matmul_openmp matmul_openmpi csv2bin bin2csv bin/matmul_cache build/cache_config.h
