#!/usr/bin/env bash
#This script is used to generate the cell-to-bins matrix or the cell-to-genes matrix 

dir=/path/to/raw_data

# Input requirement:
#   ${dir}/sample_DNA.txt   (one sample ID per line)
#   ${dir}/sample_RNA.txt   (one sample ID per line)

##MethylSPECTRA_or_SPECTRA_DNA
for i in $(cat ${dir}/sample_DNA.txt); do
        for j in {01..12}; do
		/path/to/reachtools bam2Mtx2 ${i}_${j}_merge.new_rmdup.noblacklist.chr.sorted.bam /path/to/references/ref.bin5k.txt;done;done

##MethylSPECTRA_or_SPECTRA_RNA
for i in $(cat ${dir}/sample_RNA.txt); do
        for j in {01..12}; do
		/path/to/reachtools bam2Mtx2 ${i}_${j}_merge.new_rmdup.sorted.bam  /path/to/references/ref.RNA.txt;done;done
