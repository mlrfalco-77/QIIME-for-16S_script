#!/bin/bash
#SBATCH -J metawrap
#SBATCH -o output.txt
#SBATCH --error  /work/bliu002/UPPA/16S/error.txt
#SBATCH --mail-type=ALL
#SBATCH --mail-user=bliu003@163.com
#SBATCH -D /work/bliu002/UPPA/16S/
#SBATCH -p bonus
#SBATCH -A bonus
#SBATCH -t 5-00:00:00  
#SBATCH --nodes=1
#SBATCH -n 1
#SBATCH -c 32
#SBATCH --mem-per-cpu=5G
#SBATCH -- priority=100
#SBATCH --qos= debug
#SBATCH --exclusive
# MODULES

# load QIIME2
module load anaconda/3
source activate qiime2-2023.2

# enable tab completion in Bash
source tab-qiime

# Import data
#qiime tools import \
 ## --type 'SampleData[PairedEndSequencesWithQuality]'  \
  #--input-path pe_64_manifest \
  #--input-format PairedEndFastqManifestPhred33V2 \
  #--output-path cdna-paired-end-sequences.qza

#qiime demux summarize \
#   --i-data demux.qza \
#   --o-visualization demux.qzv


# validate map file by keemei 

# demultiplex the sequence reads
#qiime demux emp-paired \
#  --i-seqs cdna-paired-end-sequences.qza \
#  --o-per-sample-sequences demux \


# view a summary the umber of sequences were obtained per sample.
#qiime demux summarize \
#  --i-data demux.qza \
#  --o-visualization demux.qzv

# DADA2 sequence quality control
#qiime dada2 denoise-paired \
 # --i-demultiplexed-seqs paired-end-demux.qza \
  #--o-table table.qza \
  #--o-representative-sequences rep-seqs.qza \
  #--p-trim-left-f 0 \
  #--p-trim-left-r 0 \
  #--p-trunc-len-f 0 \
  #--p-trunc-len-r 0 \
  #--o-denoising-stats denoising-stats.qza

# FeatureTable and FeatureData summarize
#qiime feature-table summarize \
  #--i-table table.qza \
  #--o-visualization table.qzv \
  #--m-sample-metadata-file sample-metadata.tsv

#qiime feature-table tabulate-seqs \
  #--i-data rep-seqs.qza \
 # --o-visualization rep-seqs.qzv

# exporting a nontaxa OTU table
#qiime feature-table summarize \
  #--i-table table.qza \
  #--o-visualization table.qzv \

# convert biom to txt
#biom convert -i feature-table.biom -o OTU_table.csv --to-tsv

# Generate a tree for phylogenetic diversity analysis
# multiple sequence alignment
qiime alignment mafft \
  #--i-sequences rep-seqs.qza \
  #--o-alignment aligned-rep-seqs.qza

# mask/filter the alignment to remove positions that are highly variable
qiime alignment mask \
 # --i-alignment aligned-rep-seqs.qza \
  #--o-masked-alignment masked-aligned-rep-seqs.qza

# generate a phylogenetic tree from the masked alighment
#qiime phylogeny fasttree \
  #--i-alignment masked-aligned-rep-seqs.qza \
  #--o-tree unrooted-tree.qza

# place the root of the tree at the midpoint of the longest tip-to-tip distance in the unrooted tree
#qiime phylogeny midpoint-root \
  #--i-tree unrooted-tree.qza \
  #--o-rooted-tree rooted-tree.qza

# exporting a phylogenetic tree (newick formatted file)
#qiime tools export \
  #rooted-tree.qza \
 # --output-dir exported-tree 

# Taxonomic analysis
qiime feature-classifier classify-sklearn \
  --i-classifier silva-138-99-nb-classifier.qza \
  --i-reads rep-seqs.qza \
  --o-classification taxonomy-silva.qza

#qiime metadata tabulate \
  #--m-input-file taxonomy-silva.qza \
  #--o-visualization taxonomy-silva.qzv
  
# Export taxonomy
#qiime tools export taxonomy-silva.qza --output-dir exported-taxonomy
#cp exported-taxonomy/taxonomy.tsv taxonomy-silva.tsv









######################### END UNIX COMMANDS #########################
