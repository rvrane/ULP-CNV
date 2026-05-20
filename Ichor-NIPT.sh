#!/bin/bash

# Loop through all .wig files in the current directory
for wig_file in *.wig; do
    base=$(basename "$wig_file" .wig)
    sample_id="${base%.*}"

    output_dir="./$sample_id"  # Output directory in current working directory

    mkdir -p "$output_dir"

#Updated Ichor script (Ichor-NIPT.sh) to inlcude path to 'libdir'. R scripts within the library directory modified to output "Fetal fraction" instead of "Tumor fraction" in results.
    Rscript /media/user/36d81ee3-f383-4bc4-b619-20abd785be33/ichorCNA/scripts/runIchorCNA.R \
        --id "$sample_id" \
        --WIG "$wig_file" \
        --libdir "/media/user/36d81ee3-f383-4bc4-b619-20abd785be33/ichorCNA" \
        --ploidy "c(2,3)" \
        --normal "c(0.5,0.6,0.7,0.8,0.9)" \
        --maxCN 5 \
        --gcWig /media/user/36d81ee3-f383-4bc4-b619-20abd785be33/DATA/NGS-12.01.2024/Combined/NIPT/map/PoN/gc_hg38_1000kb.wig \
        --mapWig /media/user/36d81ee3-f383-4bc4-b619-20abd785be33/DATA/NGS-12.01.2024/Combined/NIPT/map/PoN/map_hg38_1000kb.wig \
        --centromere /media/user/36d81ee3-f383-4bc4-b619-20abd785be33/DATA/NGS-12.01.2024/Combined/NIPT/map/PoN/GRCh38.GCA_000001405.2_centromere_acen.txt \
        --includeHOMD False \
        --chrs "c(1:22, \"X\")" \
        --chrTrain "c(1:22)" \
        --estimateNormal True \
        --estimatePloidy True \
        --estimateScPrevalence True \
        --scStates "c(1,3)" \
        --txnE 0.9999 \
        --txnStrength 10000 \
        --outDir "$output_dir"
done
