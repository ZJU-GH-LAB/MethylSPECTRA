#!/usr/bin/env bash
#This script is used to downsample

dir=/path/to/raw_data

# Input requirement:
#   ${dir}/sample_DNA.txt   (one sample ID per line)
#   ${dir}/sample_RNA.txt   (one sample ID per line)

for i in $(cat ${dir}/sample_DNA.txt); do
	for j in {01..12}; do
		for a in $(seq 0.1 0.1 0.9); do
			samtools view -b -s ${a} -o ${i}_${j}_merge.new_rmdup.noblacklist.chr.${a}.bam ${i}_${j}_merge.new_rmdup.noblacklist.chr.sorted.bam;done;done;done

for i in $(cat ${dir}/sample_DNA.txt); do
	for j in {01..12}; do
		for a in $(seq 0.01 0.01 0.09); do
			samtools view -b -s ${a} -o ${i}_${j}_merge.new_rmdup.noblacklist.chr.${a}.bam ${i}_${j}_merge.new_rmdup.noblacklist.chr.sorted.bam;done;done;done

for i in $(cat ${dir}/sample_RNA.txt); do
	for j in {01..12}; do
		for a in $(seq 0.1 0.1 0.9); do
			samtools view -b -s ${a} -o ${i}_${j}_merge.new_rmdup.${a}.bam ${i}_${j}_merge.new_rmdup.sorted.bam;done;done;done

for i in $(cat ${dir}/sample_RNA.txt); do
        for j in {01..12}; do
		for a in $(seq 0.01 0.01 0.09); do
			samtools view -b -s ${a} -o ${i}_${j}_merge.new_rmdup.${a}.bam ${i}_${j}_merge.new_rmdup.sorted.bam;done;done;done

