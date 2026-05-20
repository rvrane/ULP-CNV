#!/bin/bash

wig_files=(/media/user/36d81ee3-f383-4bc4-b619-20abd785be33/NIPT/mapping_results/*.wig)  # Update the path to your WIG files
output_dir="./output1"

mkdir -p "$output_dir"

for wig_file in "${wig_files[@]}"; do
    base=$(basename "$wig_file" .wig)
    sample_id="${base%.*}"

    Rscript /home/user/ichorCNA/scripts/runIchorCNA.R \
        --id "$sample_id" \
        --WIG "$wig_file" \
        --ploidy "c(2,3)" \
        --normal "c(0.5,0.6,0.7,0.8,0.9)" \
        --maxCN 5 \
        --gcWig /home/user/ichorCNA/inst/extdata/gc_hg38_1000kb.wig \
        --mapWig /home/user/ichorCNA/inst/extdata/map_hg38_1000kb.wig \
        --centromere /home/user/ichorCNA/inst/extdata/GRCh38.GCA_000001405.2_centromere_acen.txt \
        --normalPanel /home/user/ichorCNA/inst/extdata/HD_ULP_PoN_hg38_1Mb_median_normAutosome_median.rds \
        --includeHOMD False \
        --chrs "c(1:22, \"X\")" \
        --chrTrain "c(1:22)" \
        --estimateNormal True \
        --estimatePloidy True \
        --estimateScPrevalence True \
        --scStates "c(1,3)" \
        --txnE 0.9999 \
        --txnStrength 10000 \
        --outDir "$output_dir/$sample_id"
done

