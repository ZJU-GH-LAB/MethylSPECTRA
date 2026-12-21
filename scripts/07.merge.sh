#!/usr/bin/env bash
#This script is only required to merge technical-replicate or additional sequencing sub-libraries

dir=/path/to/raw_data

# Input requirement:
#   ${dir}/sample_DNA.txt   (one sample ID per line)
#   ${dir}/sample_RNA.txt   (one sample ID per line)

##MethylSPECTRA_DNA
for i in $(cat ${dir}/sample_DNA.txt); do
	for j in {01..12}; do
		/path/to/samtools merge -@ 24 ${i}_${j}_merge.new.bam  /path/to/${i}_${j}*DNA.0.03_rmdup.bam
		/path/to/reachtools rmdup2 ${i}_${j}_merge.new.bam
		/path/to/samtools sort -@ 40 -m 4G ${i}_${j}_merge.new_rmdup.bam > ${i}_${j}_merge.new_rmdup.sorted.bam;done;done

##SPECTRA_DNA
for i in $(cat ${dir}/sample_DNA.txt); do
        for j in {01..12}; do
		/path/to/samtools merge -@ 24 ${i}_${j}_merge.new.bam /path/to/${i}_${j}*q10_rmdup.bam
		/path/to/reachtools rmdup2 ${i}_${j}_merge.new.bam
		/path/to/samtools sort -@ 40 -m 4G ${i}_${j}_merge.new_rmdup.bam > ${i}_${j}_merge.new_rmdup.sorted.bam;done;done
		
##MethylSPECTRA_or_SPECTRA_RNA
for i in $(cat ${dir}/sample_RNA.txt); do
	for j in {01..12}; do
		/path/to/samtools merge -@ 24 ${i}_${j}_merge.new.bam /path/to/${i}_${j}*q10.RNA_rmdup.bam
		/path/to/reachtools rmdup2 ${i}_${j}_merge.new.bam
		/path/to/samtools sort -@ 40 -m 4G ${i}_${j}_merge.new_rmdup.bam > ${i}_${j}_merge.new_rmdup.sorted.bam;done;done
