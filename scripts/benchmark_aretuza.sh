
#!/bin/bash

for size in 1000 2000 4000; do
    for version in base o2 o3 fast; do
        for repetition in 1 2 3; do
            output="benchmark_data/C_${size}${version}${repetition}.bin"

            line=$(machines/Aretuza/bin/matmul_${version} \
                "benchmark_data/A_${size}.bin" \
                "benchmark_data/B_${size}.bin" \
                "$output")

            set -- $line

            printf "%s,%s,%s,%s,%s,%s\n" \
                "$size" \
                "$version" \
                "$repetition" \
                "$2" \
                "$5" \
                "$8" \
                >> machines/Aretuza/benchmark_Aretuza.csv

            echo "Concluído: ${size} ${version} repetição ${repetition}"
        done
    done
done
