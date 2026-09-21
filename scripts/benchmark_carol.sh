#!/usr/bin/env bash

set -eu

root_dir="$(cd "$(dirname "$0")/.." && pwd)"
bin_dir="$root_dir/machines/Carol/bin"
data_dir="$root_dir/benchmark_data"
result_file="$root_dir/machines/Carol/benchmark_carol.csv"
sizes="${*:-1000 2000 4000}"

if [ ! -s "$result_file" ]; then
    printf 'tamanho,versao,repeticao,tempo_io,tempo_comp,gflops\n' > "$result_file"
fi

for size in $sizes; do
    for version in base o2 o3 fast; do
        for repetition in 1 2 3; do
            output="$data_dir/C_${size}_${version}_${repetition}.bin"
            line="$($bin_dir/matmul_${version} \
                "$data_dir/A_${size}.bin" \
                "$data_dir/B_${size}.bin" \
                "$output")"

            set -- $line

            printf '%s,%s,%s,%s,%s,%s\n' \
                "$size" \
                "$version" \
                "$repetition" \
                "$2" \
                "$5" \
                "$8" \
                >> "$result_file"

            printf 'concluido: %sx%s repeticao %s\n' \
                "$size" "$version" "$repetition"
        done
    done
done