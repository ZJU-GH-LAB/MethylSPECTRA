#!/usr/bin/env bash
#This script is used to split cell barcodes from paired-end reads 

dir=/path/to/raw_data
p=/path/to/cell_barcode_list_index

# Input requirement:
#   ${dir}/${i}/${i}_R1.fq.gz
#   ${dir}/${i}/${i}_R2.fq.gz
#   ${dir}/sample.txt   (one sample ID per line)

dir=/path/to/raw_data
p=/path/to/cell_barcode_list_index

for i in $(cat ${dir}/sample.txt); do
	s=${dir}/${i}
	cd ${s}
	/path/to/reachtools combine2 ${i} &> ${i}.full_of_barcode.txt
	zcat ${i}_combined.fq.gz | /path/to/bowtie -x ${p} - --norc -m 1 -v 1 -S ${i}_BC.sam
	/path/to/reachtools convert2 ${i}_BC.sam
	rm ${i}_BC.sam;done
