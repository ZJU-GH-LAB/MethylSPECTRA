#!/usr/bin/env bash
#This script is used to remove blacklist regions (ENCODE blacklist) from the BAM

dir=/path/to/raw_data

# Input requirement:
#   ${dir}/sample_DNA.txt   (one sample ID per line)

##MethylSPECTRA_or_SPECTRA_DNA
for i in $(cat ${dir}/sample_DNA.txt); do
        for j in {01..12}; do
		/path/to/bedtools intersect -v -a ${i}_${j}_merge.new_rmdup.sorted.bam -b /path/to/references/ref.blacklist.bed > ${i}_${j}_merge.new_rmdup.sorted.noblacklist.bam
		/path/to/samtools sort -@ 40 -m 4G ${i}_${j}_merge.new_rmdup.sorted.noblacklist.bam > ${i}_${j}_merge.new_rmdup.noblacklist.sorted.bam
		/path/to/samtools index ${i}_${j}_merge.new_rmdup.noblacklist.sorted.bam
		/path/to/samtools view -b -o ${i}_${j}_merge.new_rmdup.noblacklist.chr.bam ${i}_${j}_merge.new_rmdup.noblacklist.sorted.bam chr1 chr2 chr3 chr4 chr5 chr6 chr7 chr8 chr9 chr10 chr11 chr12 chr13 chr14 chr15 chr16 chr17 chr18 chr19 chr20 chr21 chr22 chrX
		/path/to/samtools sort -@ 40 -m 4G ${i}_${j}_merge.new_rmdup.noblacklist.chr.bam > ${i}_${j}_merge.new_rmdup.noblacklist.chr.sorted.bam
		/path/to/samtools index ${i}_${j}_merge.new_rmdup.noblacklist.chr.sorted.bam;done;done
