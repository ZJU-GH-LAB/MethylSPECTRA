#!/usr/bin/env bash
#This script is used to generate per-(sample, tube) DNA processing scripts for MethylSPECTRA

dir=/path/to/raw_data

# Input requirement:
#   ${dir}/sample_DNA.txt   (one sample ID per line)

mkdir -p ${dir}/script/05_dna

for i in $(cat ${dir}/sample_DNA.txt); do
        for j in {01..12}; do
                echo "
                s=${dir}/${i}
                cd ${dir}/${i}
                /path/to/cutadapt  -a CTGTCTCTTATA -m 20  ${i}_BC_cov.${j}.fq.gz -o ${i}_BC_cov_${j}_trim1.fq.gz
                /path/to/cutadapt  -a GCGGCCGCNNNN -m 20 ${i}_BC_cov_${j}_trim1.fq.gz -o ${i}_BC_cov_${j}_trim2.fq.gz
                /path/to/cutadapt  -a AAAAAAAAAACCTGCAGGNNNN -m 20 ${i}_BC_cov_${j}_trim2.fq.gz -o ${i}_BC_cov_${j}_trim3.fq.gz
                /path/to/cutadapt  -a CGAATGCTCTGGCCT -m 20 ${i}_BC_cov_${j}_trim3.fq.gz -o ${i}_BC_cov_${j}_trim4.fq.gz
                /path/to/cutadapt  -a AAAAAAAAAAAAAAA -m 20 ${i}_BC_cov_${j}_trim4.fq.gz -o ${i}_BC_cov_${j}_trim5.fq.gz
                /path/to/cutadapt  -a GGGGGGGGGGGGGG -m 20 ${i}_BC_cov_${j}_trim5.fq.gz -o ${i}_BC_cov_${j}_trim6.fq.gz
                /path/to/cutadapt -u 6 -m 20 ${i}_BC_cov_${j}_trim6.fq.gz -o ${i}_BC_cov_${j}_trim7.fq.gz
                mkdir -p ${dir}/${i}/bismark
                /path/to/bismark /path/to/Bismark_ref \${s}/${i}_BC_cov_${j}_trim7.fq.gz -o \${s}/bismark --pbat
                /path/to/samtools sort -@ 40 -m 4G \${s}/bismark/${i}_BC_cov_${j}_trim7_bismark_bt2.bam > \${s}/bismark/${i}_BC_cov_${j}_trim7_bismark_bt2.sorted.bam
                /path/to/samtools view -bh -q 10 -o \${s}/bismark/${i}_BC_cov_${j}_trim7_bismark_bt2.sorted.q10.bam \${s}/bismark/${i}_BC_cov_${j}_trim7_bismark_bt2.sorted.bam
                /path/to/yap-internal select-dna-reads --input_bam \${s}/bismark/${i}_BC_cov_${j}_trim7_bismark_bt2.sorted.q10.bam --output_bam \${s}/bismark/${i}_BC_cov_${j}_trim7_bismark_bt2.sorted.q10.DNA.0.03.bam --mc_rate_max_threshold 0.03 --cov_min_threshold 3 --assay_type mc  
                /path/to//reachtools rmdup2 \${s}/bismark/${i}_BC_cov_${j}_trim7_bismark_bt2.sorted.q10.DNA.0.03.bam
                /path/to/allcools bam-to-allc --bam_path \${s}/bismark/${i}_BC_cov_${j}_trim7_bismark_bt2.sorted.q10.DNA.0.03_rmdup.bam --reference_fasta /path/to/ref/ref.fa --output_path \${s}/bismark/${i}_${j}.allc.0.03.tsv.gz --cpu 1 --num_downstr_bases 1 --save_count_df
		" > ${dir}/script/05_dna/05_dna_${i}_${j}.sh;done;done

