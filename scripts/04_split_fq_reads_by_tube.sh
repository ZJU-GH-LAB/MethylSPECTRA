#!/usr/bin/env bash
#This script is used to split fq reads by tube (example: tube 01) 

dir=/path/to/raw_data

# Input requirement:
#   ${dir}/sample.txt   (one sample ID per line)
#   ${dir}/${i}/${i}_BC_cov.fq.gz

for i in $(cat ${dir}/sample.txt); do
       s=${dir}/${i}
       cd ${s}
       zcat ${i}_BC_cov.fq.gz|awk 'NR%4==1 {split($1, arr, ":");num = arr[10] +0 ; if(num ==1) {print $0;for (i=1; i<=3; i++){getline; print}}}' > ${i}_BC_cov.01.fq
       gzip ${i}_BC_cov.01.fq;done
