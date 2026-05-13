# WTS expression pipeline

![fastp](https://img.shields.io/badge/fastp-0.24-blue)
![Salmon](https://img.shields.io/badge/Salmon-1.10-brightgreen)
![DESeq2](https://img.shields.io/badge/DESeq2-1.38-green)
![Platform](https://img.shields.io/badge/Platform-HPC_PBSPro-purple)

## Overview
End-to-end RNA-seq pipeline for differential gene expression
and pathway enrichment analysis. Compares normal vs cancer
samples across metastasis, co-culture, and radiation study designs.

Developed at ACTREC, Tata Memorial Centre for WTS analysis
across 20+ tumour and cell-line samples.

## Pipeline steps
[200~Raw FASTQ
↓
FastQC (raw QC)
↓
fastp (adapter trimming, Q20, min length 50bp)  [PBS array job]
↓
FastQC (post-trim QC)
↓
Salmon quant (TPM quantification)               [PBS array job]
↓
tximport (TPM → gene-level counts)              [R]
↓
DESeq2 / edgeR (differential expression)        [R]
↓
GSEA (pathway enrichment)~
## Sample types analysed

| Study | Samples |
|---|---|
| Metastasis | MDA-MB-231, A375, Clone MG6, Clone AG5 |
| Co-culture | NIH3T3, NIH3T3+dead A375 |
| cfChPs & Radiation | RADIATION P100 (6hr and P100) |
| Heterogeneity | 4T1 tumour, MDA-MB-231 tumour, mixed |
| Tumour stemness | Keratinocytes, Keratinocytes h-PCF |

## Usage

```bash
# 1. Add sample names to config/jobs.txt (one per line)
nano config/jobs.txt

# 2. Run preprocessing (PBS array job)
qsub scripts/bash/01_fastp_preprocess.sh

# 3. Run Salmon quantification (PBS array job)
qsub scripts/bash/02_salmon_quant.sh

# 4. Convert TPM to gene-level counts
Rscript scripts/R/03_tximport_gene_counts.R

# 5. Run differential expression
Rscript scripts/R/04_deseq2_differential_expression.R
```

## Requirements

### HPC modules
fastqc/0.12.1
fastp/0.24
salmon/1.10.0
java/17
### R packages
```r
install.packages("tximport")
install.packages("DESeq2")
install.packages("edgeR")
```

## Input files needed
- `jobs.txt` — sample name list for PBS array jobs
- `tx2gene_gene_symbols.tsv` — transcript to gene symbol mapping
- `gene_counts_raw_for_deseq2_new.tsv` — gene count matrix
- `meta_new.txt` — sample metadata (SampleID, Condition, Batch)

## Key output files
- `*_quant/quant.sf` — per-sample Salmon quantification
- `A375_cells.tsv` — gene-level TPM matrix
- `deseq2_results_new.tsv` — DESeq2 results (log2FC, pvalue, padj)

## Author
Ashlesha Pande — Senior Research Fellow
ACTREC, Tata Memorial Centre, Mumbai
ashlesha543@gmail.com
