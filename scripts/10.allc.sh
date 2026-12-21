#!/usr/bin/env bash
#This script is used to generates per-site allc files

dir=/path/to/raw_data

# Input requirement:
#   ${dir}/sample_DNA.txt   (one sample ID per line)

##MethylSPECTRA_DNA
for i in $(cat ${dir}/sample_DNA.txt); do
        for j in {01..12}; do
		allcools bam-to-allc --bam_path ${i}_${j}_merge.new_rmdup.noblacklist.chr.sorted.bam --reference_fasta /path/to/ref.fa --output_path ${i}_${j}_merge.new_rmdup.noblacklist.chr.allc.0.03.tsv.gz --cpu 1 --num_downstr_bases 1 --save_count_df
		awk -F ',' 'NR==FNR{a[$1]=$2"\t"$3;next}{print a[$1]}' ${i}_${j}_merge.new_rmdup.noblacklist.chr.allc.0.03.tsv.gz.count.csv /path/to/allc.txt|xargs > ${i}_${j}_merge.new_rmdup.noblacklist.chr.allc.0.03.txt;done;done
