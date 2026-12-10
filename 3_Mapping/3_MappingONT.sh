#!/bin/bash
#SBATCH --job-name=mapping
#SBATCH --partition=fast
#SBATCH --ntasks-per-node=32
#SBATCH --mem=100GB
#SBATCH --nodes=1
#SBATCH --time=08:00:00
#SBATCH -o mapping_ONT/logs/mapp_ont.out
#SBATCH -e mapping_ONT/logs/mapp_ont.err

# module
module load samtools/1.21 
module load bwa
module load picard/2.23.5
module load minimap2/2.24

ref_path="/PATHTO/ref_genomes/"
ref_file="GCA_001649415.1_ASM164941v1_genomic.fna.mmi"

reads_path="/PATHTO/trimming/nanopore/"
reads_file="SRR28089660.TRIM.fastq.gz"

outpath="/PATHOUT/mapping_ONT/"
mkdir -p ${outpath}

minimap2 -t 32 -ax map-ont ${ref_path}${ref_bsv} ${reads_path}${reads} | samtools sort -@ 8 -o ${outpath}XXXX.sorted.bam

# Index BAM
samtools index ${outpath}XXXX.sorted.bam

# Mapping statistics
samtools flagstat ${outpath}XXXX.sorted.bam
samtools stats ${outpath}XXXX.sorted.bam > ${outpath}XXXX.sorted.stats
samtools coverage -o ${outpath}XXXX.sorted_metrics_coverage.txt ${outpath}XXXX.sorted.bam
samtools depth -a ${outpath}XXXX.sorted.bam${outpath}SRR28089660.sorted.bam >> ${outpath}XXXX.sorted.DEPTH.TXT 

