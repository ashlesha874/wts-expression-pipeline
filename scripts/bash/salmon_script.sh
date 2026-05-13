#!/bin/bash
#PBS  -l select=1:ncpus=48:mem=120GB
#PBS -q short
#PBS -l walltime=24:00:00
#PBS -N salmon_run
#PBS -J 0-7


cd $PBS_O_WORKDIR
echo "SAMPLE: index " $PBS_ARRAY_INDEX

INDEX_DIR="salmon_index"
TRIMMED_DIR="Trimmed_fastq"
OUT_DIR="salmon_quant"

SAMPLE_LIST=($(grep -v '^$' jobs.txt)) #edit the path of jobs.txt
SAMPLE=${SAMPLE_LIST[${PBS_ARRAY_INDEX}]}

r1=${TRIMMED_DIR}/${SAMPLE}_R1_paired.fastq.gz
r2=${TRIMMED_DIR}/${SAMPLE}_R2_paired.fastq.gz

module load salmon/1.10.0

salmon quant -i ${INDEX_DIR} -l A -1 ${r1} -2 ${r2} --seqBias --gcBias -p 24 -o ${OUT_DIR}/${SAMPLE}_quant

echo "Finished: ${SAMPLE}"

