#!/usr/bin/env bash
#This script is used to convert per-CpG methylation counts (5-col BED: chr, start, end, mC, totalC) into a bigWig track of methylation rate (mC / totalC)

sort -k1,1 -k2,2n K562_all_CT.allc.0.03.0base.mCpG.CpG.bed > K562_all_CT.allc.0.03.0base.mCpG.CpG.sorted.bed

awk '{
    if ($5 > 0) {
        rate = $4 / $5
        printf "%s\t%d\t%d\t%.4f\n", $1, $2, $3, rate
    } else {
        #printf "%s\t%d\t%d\tNA\n", $1, $2, $3
    }
}' K562_all_CT.allc.0.03.0base.mCpG.CpG.sorted.bed > K562_all_CT.meth.bedGraph

sort -k1,1 -k2,2n K562_all_CT.meth.bedGraph > K562_all_CT.meth.sorted.bedGraph

/path/to/bedGraphToBigWig K562_all_CT.meth.sorted.bedGraph /path/to/ref.chrom.sizes K562_all_CT.meth.bw
