# Install required packages if not already installed
#if (!requireNamespace("tximport", quietly = TRUE)) install.packages("tximport")
#if (!requireNamespace("readr", quietly = TRUE)) install.packages("readr")

# Load required libraries
library(tximport)
#library(readr)
#library(GenomicFeatures)
#library(DESeq2)

quant_files <- list.files(pattern = "_quant$", full.names = TRUE)
quant_files <- file.path(quant_files, "quant.sf")

names(quant_files) <- basename(dirname(quant_files))


tx2gene <- read.csv("tx2gene_gene_symbols.tsv", sep="\t", header=FALSE, col.names=c("TXNAME", "GENEID", "GENE_SYMBOL"))
tx2gene <- tx2gene[, c("TXNAME", "GENE_SYMBOL")]  # Keep only transcript → gene symbol mapping


# Step 5: Import TPM counts using tximport with gene-level summarization
#txi <- tximport(quant_files, type = "salmon", tx2gene = tx2gene, countsFromAbundance = "lengthScaledTPM")
txi <- tximport(quant_files, type = "salmon", tx2gene = tx2gene, countsFromAbundance = "no")

#metadata <- read.csv("meta_new.txt", sep = "\t")
#metadata$Condition <- gsub("[^a-zA-Z0-9_.]", "_", metadata$Condition)
#metadata$Batch <- gsub("[^a-zA-Z0-9_.]", "_", metadata$Batch)
#metadata$Condition <- factor(metadata$Condition)
#metadata$Batch <- factor(metadata$Batch)
#levels(metadata$Condition)
#levels(metadata$Batch)

#dds <- DESeqDataSetFromTximport(txi, colData = metadata, design = ~ Batch + Condition)


# Step 6: Extract gene-level TPM matrix
tpm_matrix <- txi$abundance  # 'abundance' contains TPM values at the gene level
#raw_counts <- txi$counts

#write.table(counts(dds), file = "Nucleome_raw_counts_20250318.txt", sep = "\t", quote = FALSE, col.names = NA)

# Step 7: Save TPM matrix to a file
write.table(tpm_matrix, "A375_cells.tsv", sep = "\t", row.names = TRUE, quote = FALSE)
#write.table(metadata, "Nucleome_Metadata_20250318.tsv", sep = "\t", row.names = TRUE, quote = FALSE)

print("Gene-level normalized counts extracted and saved to 'A375_cells_v1.tsv'")
