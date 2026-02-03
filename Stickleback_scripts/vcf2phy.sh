
#!/bin/bash
#SBATCH --partition=defq
#SBATCH --nodes=1
#SBATCH --job-name=phylogeny
#SBATCH --ntasks-per-node=8
#SBATCH --mem=5G
#SBATCH --time=12:00:00
#SBATCH --mail-user=mbxof1@nottingham.ac.uk
#SBATCH --mail-type=begin
#SBATCH --mail-type=end
#SBATCH --mail-type=fail

# Load python module
module load python-uoneasy/3.10.4-GCCcore-11.3.0

# Script to make quick phylogeny
# First step is to convert vcf to phylip format using python script
REF=./vcf/stick
python vcf2phylip.py -i $REF.vcf.gz -o $REF.phy

