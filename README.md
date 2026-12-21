# MethylSPECTRA_or_SPECTRA_pipeline

Processing pipeline for **MethylSPECTRA** and **SPECTRA** single-cell multi-omic data, including DNA and RNA libraries.

**MethylSPECTRA** resolves multidimensional epigenomic regulation through simultaneous single-cell profiling of histone modifications, transcriptome, and DNA methylation. **SPECTRA**, a streamlined variant of MethylSPECTRA, enables joint profiling of histone modifications and gene expression.

## Scripts
- `01_generate_cell_barcode_list.sh` — generate cell barcode FASTA
- `02_build_cell_barcode_index.sh` — build Bowtie index for barcode demultiplexing
- `03_preprocess.sh` — split cell barcodes from paired-end reads
- `04_split_fq_reads_by_tube.sh` — split reads into per-tube FASTQ
- `05_MethylSPECTRA_DNA_process.sh` / `05_SPECTRA_DNA_process.sh` — DNA processing for MethylSPECTRA or SPECTRA
- `06_MethylSPECTRA_or_SPECTRA_RNA_process.sh` — RNA processing for MethylSPECTRA or SPECTRA
- `07.merge.sh` — merge technical replicates or additional sub-libraries
- `08.blacklist_removal.sh` — remove ENCODE blacklist regions
- `09.umi.sh` — count UMI occurrences
- `10.allc.sh` — generate per-site allc files
- `11.CpG_0based_bed.R` — convert allc output to 0-based CpG BED
- `12.meth_TSS_1k.sh` — aggregate CpG methylation into TSS ±1 kb windows
- `13.downsample.sh` — downsample DNA and RNA reads
- `14.bw.sh` — generate RPKM-normalized bigWig tracks
- `15.meth_bw.sh` — generate methylation-rate bigWig tracks
- `16.mtx.sh` — generate DNA cell-to-bin and RNA cell-to-gene matrices
