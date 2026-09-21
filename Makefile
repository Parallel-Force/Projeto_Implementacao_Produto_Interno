CC = gcc

CFLAGS_COMMON = -std=c11 -Wall -Wextra -Wpedantic

CFLAGS_BASE = -O0 -g0
CFLAGS_O2 = -O2
CFLAGS_O3 = -O3
CFLAGS_FAST = -O3 -march=native -ffast-math -funroll-loops

SRC_MATMUL = src/matmul.c src/matrix.c src/matrix_io.c

all: matmul_base matmul_o2 matmul_o3 matmul_fast csv2bin bin2csv

matmul_base:
	$(CC) $(CFLAGS_COMMON) $(CFLAGS_BASE) $(SRC_MATMUL) -o matmul_base

matmul_o2:
	$(CC) $(CFLAGS_COMMON) $(CFLAGS_O2) $(SRC_MATMUL) -o matmul_o2

matmul_o3:
	$(CC) $(CFLAGS_COMMON) $(CFLAGS_O3) $(SRC_MATMUL) -o matmul_o3

matmul_fast:
	$(CC) $(CFLAGS_COMMON) $(CFLAGS_FAST) $(SRC_MATMUL) -o matmul_fast

csv2bin:
	$(CC) $(CFLAGS_COMMON) src/csv2bin.c src/matrix.c src/matrix_io.c -o csv2bin

bin2csv:
	$(CC) $(CFLAGS_COMMON) src/bin2csv.c src/matrix.c src/matrix_io.c -o bin2csv

clean:
	rm -f matmul_base matmul_o2 matmul_o3 matmul_fast csv2bin bin2csv