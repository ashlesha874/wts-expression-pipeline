# Load required package
library(DESeq2)

# Read gene count matrix
count_matrix <- read.table("gene_counts_raw_for_deseq2_new.tsv", header = TRUE, row.names = 1, sep = "\t", check.names = FALSE)

# Load metadata file
metadata <- read.table("meta_new.txt", header = TRUE, sep = "\t", check.names = FALSE)
rownames(metadata) <- metadata$SampleID

# Set factor levels (Control as reference)
metadata$Condition <- factor(metadata$Condition, levels = c("Control", "Treated"))
metadata$Batch <- factor(metadata$Batch)

# Ensure sample order matches between metadata and count matrix
count_matrix <- count_matrix[, rownames(metadata)]

# Create DESeq2 dataset
dds <- DESeqDataSetFromMatrix(countData = count_matrix, colData = metadata, design = ~ Batch + Condition)

# Filter out low-count genes
dds <- dds[rowSums(counts(dds)) > 1, ]

# Run DESeq2
dds <- DESeq(dds)

# Extract results (Treated vs Control, adjusted for batch)
res <- results(dds)

# Save only DESeq2 results (log2FoldChange, pvalue, padj, etc.)
write.table(as.data.frame(res), file = "deseq2_results_new.tsv", sep = "\t", quote = FALSE, row.names = TRUE)

print("DESeq2 analysis completed. Results saved to deseq2_results.tsv")

