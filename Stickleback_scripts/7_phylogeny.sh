#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --job-name=phylogeny
#SBATCH --ntasks-per-node=8
#SBATCH --mem=150G
#SBATCH --time=12:00:00
#SBATCH --mail-user=mbxof1@nottingham.ac.uk
#SBATCH --mail-type=begin
#SBATCH --mail-type=end
#SBATCH --mail-type=fail

# Load python module
module load python-uoneasy/3.10.4-GCCcore-11.3.0

# Script to make quick phylogeny
# First step is to convert vcf to phylip format using python script
FILE=stick.0b
REF=./vcf/$FILE
python vcf2phylip.py -i $REF.vcf.gz -o $REF.phy
mv $FILE.min4.phy $FILE.phy

# Use raxml to make bootstrapped phylogeny
module load raxml-ng-uoneasy/1.2.0-GCC-12.3.0
# This may take some time to run even with small datasets
# GTR is model of evolution assumed
raxml-ng --all --msa $FILE.phy --threads 8 --force perf_threads --model GTR --prefix $FILE.phy --bs-trees 100
# many softwares available to visualise tree, output is Newick Standard Format
