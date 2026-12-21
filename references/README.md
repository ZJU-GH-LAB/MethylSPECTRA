This folder contains the reference files used for (1) demultiplexing cellular barcodes, (2) generating cell-to-gene and cell-to-bin matrices, (3) excluding ENCODE blacklist regions (hg38 and mm10), and (4) quantifying TSS-proximal signal (±1 kb, hg38). For other reference genome versions, please prepare your own reference files using the same format as described below.

-------------------------------------------------------------------------------
1. Barcode references for cellular barcode demultiplexing
-------------------------------------------------------------------------------

barcode1.txt 
barcode2.txt 
barcode3.txt 
	Barcode definition files for the different barcode sets used in this project. The exact barcode length and number of barcodes are defined by the contents of these files.

barcode.fa
	FASTA file containing the barcode sequences used to build the bowtie index for demultiplexing cellular barcodes. This file can be generated from barcode1.txt, barcode2.txt and barcode3.txt using "scripts/01_generate_barcode.sh". If barcode.fa is already provided, it can be used directly.

-------------------------------------------------------------------------------
2. Reference files for generating cell-to-genes and cell-to-bins matrices
-------------------------------------------------------------------------------

The following files are formatted for "reachtools bam2Mtx2" from the Paired-Tag project. They are used to generate either a cell-to-genes matrix or a cell-to-bins matrix from BAM files.

The tool "reachtools bam2Mtx2", used together with the RNA/bin reference files below, comes from the existing Paired-Tag project (https://github.com/cxzhu/Paired-Tag). The reachtools source code is not included in this folder; only the reference files required by bam2Mtx2 are provided here. If you use these files or the resulting matrices in a publication, please cite the original Paired-Tag paper and the corresponding software repository.

Two versions of each reference file are provided:

  (A) Standard version, WITHOUT a species suffix in the chromosome names (e.g. "chr1", "chr2", ...). Used for single-species data.

  (B) Species-suffixed version (".1.txt"), WITH "_hg38" or "_mm10" appended to the chromosome names (e.g. "chr1_hg38", "chr1_mm10"). Used for species-mixing (human + mouse) data.

-------------------------------------------------------------------------------
(A) Standard version --- for single-species data

mm10.RNA.txt
    Mouse mm10 reference file for generating the cell-to-genes matrix with "reachtools bam2Mtx2".

mm10.bin5k.txt
    Mouse mm10 reference file for generating the cell-to-bins matrix (5 kb bins) with "reachtools bam2Mtx2".

hg38.RNA.txt
    Human hg38 reference file (based on GENCODE v38) for generating the cell-to-genes matrix with "reachtools bam2Mtx2".

hg38.bin5k.txt
    Human hg38 reference file for generating the cell-to-bins matrix (5 kb bins) with "reachtools bam2Mtx2".

-------------------------------------------------------------------------------
(B) Species-suffixed version (".1.txt") --- for species-mixing data

hg38.RNA.1.txt
hg38.bin5k.1.txt
mm10.RNA.1.txt
mm10.bin5k.1.txt

    These files are identical in format and content to the standard versions above, EXCEPT that the chromosome names carry a species suffix:
        - hg38 files use "chr<N>_hg38"  (e.g. "chr1_hg38")
        - mm10 files use "chr<N>_mm10"  (e.g. "chr1_mm10")

    Purpose: when a single library contains a mixture of human and mouse cells(species-mixing / barnyard experiment), the chromosome names in the BAM file must be distinguishable by species. The "_hg38" / "_mm10" suffix allows "reachtools bam2Mtx2" to assign reads to the correct species and generate SEPARATE human and mouse matrices from the same BAM file.

    Usage with "reachtools bam2Mtx2":
        - For the human fraction of a mixed sample, use hg38.RNA.1.txt or hg38.bin5k.1.txt.
        - For the mouse fraction of a mixed sample, use mm10.RNA.1.txt or mm10.bin5k.1.txt.

    IMPORTANT: the chromosome names in the BAM file must match the chromosome names in the reference file. If the BAM was aligned to a genome whose chromosomes are named "chr1_hg38" / "chr1_mm10", use the ".1.txt" versions; if the BAM uses plain "chr1", use the standard versions.

-------------------------------------------------------------------------------
3. Blacklist files
-------------------------------------------------------------------------------
hg38.blacklist.bed
mm10.blacklist.bed
        BED files of blacklist regions (ENCODE blacklist) for human hg38 and mouse mm10, respectively. Used to exclude reads overlapping blacklist regions from aligned BAM files before downstream analysis.

-------------------------------------------------------------------------------
4. TSS1k BED file
-------------------------------------------------------------------------------
hg38.TSS1k.sorted.bed
        BED file of TSS-centered 2-kb windows (±1 kb around the TSS) for human hg38. Used to quantify promoter / TSS-proximal signal or as a reference for promoter-level analyses.
