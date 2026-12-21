#!/usr/bin/env bash
#This script is used to generate RPKM-normalized bigWigs per sample × tube

dir=/path/to/raw_data

# Input requirement:
#   ${dir}/sample_DNA.txt   (one sample ID per line)

for i in $(cat ${dir}/sample_DNA.txt); do
        for j in {01..12}; do
		/path/to/bamCoverage --normalizeUsing RPKM -b ${i}_${j}_merge.new_rmdup.noblacklist.chr.sorted.bam -o ${i}_${j}_merge.new_rmdup.noblacklist.chr.sorted.RPKM.bw;done;done
