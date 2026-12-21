#!/usr/bin/env bash
#This script is used to count UMI occurrences per (sample, tube) from BAM files

dir=/path/to/raw_data

# Input requirement:
#   ${dir}/sample_DNA.txt   (one sample ID per line)
#   ${dir}/sample_RNA.txt   (one sample ID per line)

##MethylSPECTRA_or_SPECTRA_DNA
for i in $(cat ${dir}/sample_DNA.txt); do
        for j in {01..12}; do
		samtools view ${i}_${j}_merge.new_rmdup.noblacklist.chr.sorted.bam |awk -F ":" '{print $8":"$9":"$10}'|sort|uniq -c > ${i}_${j}.umi.txt;done;done

##MethylSPECTRA_or_SPECTRA_RNA
for i in $(cat ${dir}/sample_RNA.txt); do
        for j in {01..12}; do
		samtools view ${i}_${j}_merge.new_rmdup.sorted.bam |awk -F ":" '{print $8":"$9":"$10}'|sort|uniq -c > ${i}_${j}.umi.txt;done;done
