#!/bin/bash

#Set error handling
set -euo pipefail

# Change to the diretory that this script is saved in
cd "$(dirname "${BASH_SORUCE[0]}")"

#Make a directory to hold FASTQ files from this directory
mkdir -p ../data/raw/fastq/SRP255885

#Print an indicator
echo "Obtaining R1 file"

#Download the R1 file
curl -O https://raw.githubusercontent.com/AlexsLemonade/reproducible-research/main/instructor_notes/fastq_subset/subset-SRR11518889_1.fastq.gz

#Count how many lines are in the file
echo "The number of lines in subset-SRR11518889_1.fastq.gz is: "
gunzip -c subset-SRR11518889_1.fastq.gz | wc -l

#Move to where we keep the FASTQ files
mv subset-SRR11518889_1.fastq.gz ../data/raw/fastq/SRP255885

#Print an indicator
echo "Obtaining R2 file"

#Download the R1 file
curl -O https://raw.githubusercontent.com/AlexsLemonade/reproducible-research/main/instructor_notes/fastq_subset/subset-SRR11518889_2.fastq.gz

#Count how many lines are in the file
echo "The number of lines in subset-SRR11518889_2.fastq.gz is: "
gunzip -c subset-SRR11518889_2.fastq.gz | wc -l

#Move to where we keep the FASTQ files
mv subset-SRR11518889_2.fastq.gz ../data/raw/fastq/SRP255885

