#!/usr/bin/env bash
#This script is used to generate per-(sample, tube) RNA processing scripts for MethylSPECTRA or SPECTRA

dir=/path/to/raw_data

# Input requirement:
#   ${dir}/sample_RNA.txt   (one sample ID per line)

mkdir -p ${dir}/script/06_rna


for i in $(cat ${dir}/sample_RNA.txt); do
        for j in {01..12}; do
                echo "
                s=${dir}/${i}
                cd \${s}
                /path/to/cutadapt  -a CTGTCTCTTATA -m 20  ${i}_BC_cov.${j}.fq.gz -o ${i}_BC_cov.${j}_trim1.fq.gz
                /path/to/cutadapt  -a GCGGCCGCNNNN -m 20 ${i}_BC_cov.${j}_trim1.fq.gz -o ${i}_BC_cov.${j}_trim2.fq.gz
                /path/to/cutadapt  -a AAAAAAAAAACCTGCAGGNNNN -m 20 ${i}_BC_cov.${j}_trim2.fq.gz -o ${i}_BC_cov.${j}_trim3.fq.gz
                /path/to/cutadapt  -a CGAATGCTCTGGCCT -m 20 ${i}_BC_cov.${j}_trim3.fq.gz -o ${i}_BC_cov.${j}_trim4.fq.gz
                /path/to/cutadapt  -a AAAAAAAAAAAAAAA -m 20 ${i}_BC_cov.${j}_trim4.fq.gz -o ${i}_BC_cov.${j}_trim5.fq.gz
                /path/to/cutadapt  -a GGGGGGGGGGGGGG -m 20 ${i}_BC_cov.${j}_trim5.fq.gz -o ${i}_BC_cov.${j}_trim6.fq.gz
                /path/to/cutadapt -u 6 -m 20 ${i}_BC_cov.${j}_trim6.fq.gz -o ${i}_BC_cov.${j}_trim7.fq.gz            
                mkdir -p \${s}/${i}_${j}/output
                mkdir -p \${s}/${i}_${j}/tmp
                /path/to/STAR --runThreadN 24 --genomeDir /path/to/STAR_ref --alignEndsType Local --genomeLoad NoSharedMemory --outSAMstrandField intronMotif --outSAMtype BAM Unsorted --outSAMunmapped None --outSAMattributes NH HI AS NM MD --sjdbOverhang 75 --outFilterType BySJout --outFilterMultimapNmax 20 --alignSJoverhangMin 8 --alignSJDBoverhangMin 1 --outFilterMismatchNmax 999 --outFilterMismatchNoverLmax 0.04 --alignIntronMin 20 --alignIntronMax 1000000 --alignMatesGapMax 1000000  --outFileNamePrefix \${s}/${i}_${j}/output/${i}_${j} --outTmpDir \${s}/${i}_${j}/tmp/${i}_${j} --readFilesIn  \${s}/${i}_BC_cov.${j}_trim7.fq.gz --readFilesCommand zcat --outSAMattrRGline ID:${i}_${j}
                sed -n '6p;9p;24p;26p;29p;31p;33p' \${s}/${i}_${j}/output/${i}_${j}Log.final.out |awk -F '\t' '{print \$2}' > \${s}/${i}_${j}/output/${i}_${j}Log.final.out.txt
                cd \${s}/${i}_${j}/output
                /path/to/samtools view -h -F 256 ${i}_${j}Aligned.out.bam -b > ${i}_${j}_clean.bam
                /path/to/samtools sort -@ 40 -m 4G ${i}_${j}_clean.bam -f ${i}_${j}_clean.sorted.bam
                /path/to/samtools view -bh -q 10 -o ${i}_${j}_clean.sorted.q10.bam ${i}_${j}_clean.sorted.bam
                /path/to/samtools index ${i}_${j}_clean.sorted.q10.bam
                /path/to/yap-internal select-rna-reads --input_bam ${i}_${j}_clean.sorted.q10.bam --output_bam ${i}_${j}_clean.sorted.q10.RNA.bam --mc_rate_min_threshold 0.9 --cov_min_threshold 3 --nome --assay_type mc
                /path/to/reachtools rmdup2 ${i}_${j}_clean.sorted.q10.RNA.bam
                /path/to/allcools bam-to-allc --bam_path ${i}_${j}_clean.sorted.q10.RNA_rmdup.bam --reference_fasta /path/to/ref.fa --output_path ${i}_${j}.allc.tsv.gz --cpu 1 --num_downstr_bases 1 --save_count_df
		" > ${dir}/script/06_rna/06_rna_${i}_${j}.sh;done;done
