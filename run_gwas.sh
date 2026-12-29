#!/bin/bash
# GWAS of prostate cancer using PLINK 2
# samples.txt holds FID, IID and CaP (2 = case, 1 = control)

DATA=path/to/genotypes

# 1. LD pruning
plink2 --bfile $DATA --autosome --indep-pairwise 50 5 0.2 --out prune

# 2. PCA on pruned SNPs
plink2 --bfile $DATA --extract prune.prune.in --pca 10 --out pca

# 3. Logistic regression adjusted for 10 PCs
plink2 --bfile $DATA --autosome \
  --pheno samples.txt --pheno-name CaP \
  --covar pca.eigenvec --covar-name PC1-PC10 --covar-variance-standardize \
  --glm hide-covar --ci 0.95 --out gwas

# 4. Clump linked variants
plink2 --bfile $DATA --clump gwas.CaP.glm.logistic.hybrid \
  --clump-p1 5e-8 --clump-p2 1e-4 --clump-r2 0.1 --clump-kb 1000 --out clumps
