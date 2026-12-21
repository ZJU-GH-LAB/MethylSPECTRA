#!/usr/bin/env bash
#This script is used to generate cell barcode list 
rm -f barcode.fa
aa=0
bb=0
cc=0
for a in $(cat barcode3.txt); do 
    let bb=0	
    let aa=${aa}+1  
    for b in $(cat barcode2.txt); do
	 let cc=0
	 let bb=${bb}+1 
	 for c in $(cat barcode1.txt); do
	         let cc=${cc}+1
		 aa1=$(printf "%02d" ${aa})
		 bb1=$(printf "%02d" ${bb})
		 cc1=$(printf "%02d" ${cc})
		 echo -e ">${aa1}:${bb1}:${cc1}\n${a}${b}${c}" >> barcode.fa ;done ;done ;done
