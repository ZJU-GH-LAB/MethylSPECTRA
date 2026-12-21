#!/usr/bin/env bash
#This script is used to aggregate per-CpG methylation counts into TSS ±1 kb windows

sort -k1,1 -k2,2n K562_all_CT.allc.0.03.0base.mCpG.CpG.bed > K562_all_CT.allc.0.03.0base.mCpG.CpG.sorted.bed

/path/to/bedtools map -a /path/to/refereces/hg38.TSS1k.sorted.bed -b K562_all_CT.allc.0.03.0base.mCpG.CpG.sorted.bed -c 4,5 -o sum >  K562_all_CT.hg38.TSS1k.meth.bed

sed -i '$d' K562_all_CT.hg38.TSS1k.meth.bed

