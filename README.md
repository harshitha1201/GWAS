# Genome-Wide Association Study of Prostate Cancer in African Men

A genome-wide association study (GWAS) to identify genetic variants associated with prostate cancer in 4,728 men (2,505 cases, 2,223 controls) from Ghana, Nigeria, Senegal and South Africa.

**Tools:** PLINK 2, Python (pandas, NumPy, Matplotlib), Bash, Jupyter Notebook

## Data

Genotypes come from the MADCaP Network (Men of African Descent and Carcinoma of the Prostate), collected at 7 study sites and genotyped on the MADCaP Array. Genome build: GRCh38/hg38.

**The data are access-restricted and are not included in this repository.**

## Quality control (completed by the MADCaP Network before this analysis)

The dataset was provided after these QC steps.

| Step | Filter | Removed | Remaining |
|---|---|---|---|
| 1 | Genotype missingness (1%) | 236,921 markers | 1,239,446 markers |
| 2 | Individual missingness (2%) | 124 individuals | 4,973 individuals |
| 3 | Minor allele frequency (1%) | 142,686 markers | 1,096,760 markers |
| 4 | Relatedness (KING, 0.0884) | 154 individuals | 4,819 individuals |
| 5 | XX filter (9 XXY, 2 female) | 11 individuals | 4,808 individuals |
| 6 | Hardy-Weinberg equilibrium | 4,116 markers | 1,092,644 markers |
| 7 | ADMIXTURE, African ancestry >= 70% (K = 10, with 1000 Genomes) | 24 individuals | 4,784 individuals |
| 8 | Remove 1000 Genomes samples | 5 individuals | 4,779 individuals |
| 9 | Abnormal genomic positions | 35 markers | 1,092,609 markers |
| 10 | Duplicate IDs, missing phenotype or limited consent | 51 individuals | 4,728 individuals |

## Methods

1. **Phenotype preparation:** derived case/control status, study site and country from encoded sample identifiers.
2. **LD pruning:** kept 519,441 autosomal SNPs (window 50, step 5, r2 < 0.2).
3. **PCA:** calculated 10 principal components to assess population structure.
4. **Association testing:** logistic regression on autosomal variants, adjusted for 10 principal components. Significance threshold: p < 5e-8.
5. **Clumping:** grouped linked variants into signals (r2 = 0.1, 1 Mb window).
6. **Visualization:** scree, PCA, QQ and Manhattan plots.

## Results

### Population structure

PC1 separated South African from West African participants, and PC2 separated Senegalese participants from those in Ghana and Nigeria. Cases and controls overlapped across clusters.

![PCA plot](<img width="1356" height="566" alt="image" src="https://github.com/user-attachments/assets/4a909eeb-8edb-4554-aac0-0a488bf30582" />
)
![Scree plot](<img width="740" height="567" alt="image" src="https://github.com/user-attachments/assets/6984db8f-8320-42fc-9630-fe8623523ed5" />
)

### Association results

The genomic inflation factor was 1.014, indicating minimal residual stratification. Nineteen variants in two regions reached genome-wide significance.

| Region | Lead SNP | Tested allele | OR (95% CI) | p-value |
|---|---|---|---|---|
| 8q24 | rs73705708 | G | 1.69 (1.50-1.90) | 4.0e-18 |
| 6q22 (near RFX6) | rs339320 | A | 0.73 (0.65-0.81) | 1.7e-9 |

Both are established prostate cancer risk regions. A suggestive signal was also seen at 11q13.3 (rs11228580, OR = 1.29, p = 9.0e-7).

![Manhattan plot](figures/manhattan_plot.png)
![QQ plot](figures/qq_plot.png)

## Limitations

- No adjustment for age
- No genotype imputation
- No independent replication cohort
- 135 cases from one site were collected before 2016 without controls from the same period, so a batch effect cannot be ruled out

## Repository contents

- `run_gwas.sh`: PLINK 2 commands
- `analysis.ipynb`: Python code for the plots and results
- `figures/`: plots

## Reference

Harlemon et al. (2020). A custom genotyping array reveals population-level heterogeneity for the genetic risks of prostate cancer and other cancers in Africa. *Cancer Research*.

MADCaP Network: https://www.madcapnetwork.org
