# MethylSPECTRA / SPECTRA analysis pipeline
#
# This folder contains the scripts used to analyze MethylSPECTRA or SPECTRA data, from raw FASTQ to the final cell-by-feature matrices.

  01_generate_cell_barcode_list.sh
        Generate barcode.fa (FASTA) from barcode1.txt, barcode2.txt and barcode3.txt. 

  02_build_cell_barcode_index.sh
        Build the bowtie index for cell barcode demultiplexing from barcode.fa.

  03_preprocess.sh
        Split cell barcodes from paired-end reads. 

  04_split_fq_reads_by_tube.sh
        Split reads into per-tube FASTQ. The script only outputs tube 01 as an example.

  05_MethylSPECTRA_DNA_process.sh
  05_SPECTRA_DNA_process.sh
        Generate per-(sample, tube) DNA processing scripts. 

  06_MethylSPECTRA_or_SPECTRA_RNA_process.sh
        Generate per-(sample, tube) RNA processing scripts.

  07.merge.sh
        Merge technical-replicate and/or additional sequencing sub-libraries per (sample, tube). 

  08.blacklist_removal.sh
        Exclude reads overlapping ENCODE blacklist regions.

  09.umi.sh
        Count UMI occurrences per (sample, tube) from BAM files.

  10.allc.sh
        Generate per-site allc files with allcools bam-to-allc.

  11.CpG_0based_bed.R
    Convert the allc TSV file into a 0-based CpG BED file.

  12.meth_TSS_1k.sh
    Aggregate per-CpG methylation counts into TSS +/-1 kb windows.

  13.downsample.sh
    Downsample DNA and RNA reads.  

  14.bw.sh
    Generate RPKM-normalized bigWig tracks per sample x tube.

  15.meth_bw.sh
    Convert per-CpG methylation counts (5-column BED: chr, start, end, mC, totalC) into a bigWig track of methylation rate (mC / totalC).

  16.mtx.sh
        Generate the cell-to-bins matrix (DNA) and cell-to-genes matrix (RNA).
