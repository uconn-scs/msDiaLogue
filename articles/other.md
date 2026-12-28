# Other Useful

## Preliminary

``` r

## load R package
library(msDiaLogue)
## preprocessing
fileName <- "../inst/extdata/Spectronaut_HeLa6Mix_Data.csv"
dataSet <- preprocessing(fileName,
                         filterNaN = TRUE, filterUnique = 2,
                         replaceBlank = TRUE, saveRm = TRUE)
## transformation
dataTran <- transform(dataSet, logFold = 2)
## annotation-based filtering
dataFiltAnno <- filterOutIn(dataTran, listName = "ALBU_BOVIN",
                            removeList = TRUE, saveRm = TRUE)
## normalization
dataNorm <- normalize(dataFiltAnno, normalizeType = "median")
## data-driven filtering
dataFilt <- filterNA(dataNorm, minProp = 0.51, by = "cond", saveRm = TRUE)
## imputation
dataImput <- impute.min_local(dataFilt)
```

## pullProteinPath

The function
[`pullProteinPath()`](https://uconn-scs.github.io/msDiaLogue/reference/pullProteinPath.md)
allows you to see the quantitative values associated with specific
proteins at each step of processing, using either the exact match
argument `listname`, or the text match argument `regexName`, or both.

This can be useful for questions such as,

- “Which of the values for my favorite protein were actually measured,
  vs. imputed?”
- “Why didn’t my favorite protein make it to the final list? At what
  step was it filtered out?”.

It can also be used to check whether the fold-change observed for a
specific protein is an artifact from one of the processing steps.

``` r

Check <- pullProteinPath(
  listName = c("LYSC_CHICK", "BGAL_ECOLI"),
  regexName = c("BOVIN"),
  by = "PG.ProteinNames",
  dataSetList = list(Initial = dataSet,
                     Transformed = dataTran,
                     Normalized = dataNorm,
                     Imputed = dataImput))
```

| PG.ProteinNames | PG.Genes | PG.ProteinAccession | PG.ProteinAccessions | PG.ProteinDescriptions | PG.ProteinName | R.Condition | R.Replicate | Initial | Transformed | Normalized | Imputed |
|:---|:---|:---|:---|:---|:---|:---|:---|---:|---:|---:|---:|
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 100fmol | 1 | 108627.228 | 16.72903 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 100fmol | 2 | 98689.754 | 16.59061 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 100fmol | 3 | 101335.823 | 16.62878 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 100fmol | 4 | 99196.828 | 16.59801 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 200fmol | 1 | 131988.529 | 17.01005 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 200fmol | 2 | 105018.905 | 16.68029 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 200fmol | 3 | 113714.701 | 16.79506 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 200fmol | 4 | 114919.379 | 16.81026 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 50fmol | 1 | 131870.838 | 17.00877 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 50fmol | 2 | 116327.317 | 16.82783 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 50fmol | 3 | 104608.604 | 16.67464 | NA | NA |
| ALBU_BOVIN | ALB | CON\_\_P02769 | CON\_\_P02769 | Bovine serum albumin | ALBU_BOVIN | 50fmol | 4 | 123770.056 | 16.91730 | NA | NA |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 100fmol | 1 | 22936.954 | 14.48539 | 5.182069 | 5.182069 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 100fmol | 2 | 27231.805 | 14.73301 | 5.649743 | 5.649743 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 100fmol | 3 | 24603.019 | 14.58655 | 4.818998 | 4.818998 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 100fmol | 4 | 20440.747 | 14.31916 | 4.816205 | 4.816205 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 200fmol | 1 | 41055.247 | 15.32528 | 6.051706 | 6.051706 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 200fmol | 2 | 50399.721 | 15.62113 | 6.120827 | 6.120827 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 200fmol | 3 | 44771.420 | 15.45029 | 6.024020 | 6.024020 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 200fmol | 4 | 42099.085 | 15.36150 | 6.201821 | 6.201821 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 50fmol | 1 | 16055.213 | 13.97075 | 4.714162 | 4.714162 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 50fmol | 2 | 15731.323 | 13.94135 | 4.827505 | 4.827505 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 50fmol | 3 | 15835.371 | 13.95086 | 4.846880 | 4.846880 |
| BGAL_ECOLI | lacZ | P00722 | P00722 | Beta-galactosidase | BGAL_ECOLI | 50fmol | 4 | 15405.200 | 13.91113 | 4.308785 | 4.308785 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 100fmol | 1 | 9681.923 | 13.24108 | 3.937760 | 3.937760 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 100fmol | 2 | 10835.552 | 13.40349 | 4.320223 | 4.320223 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 100fmol | 3 | 8634.339 | 13.07587 | 3.308321 | 3.308321 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 100fmol | 4 | 11074.947 | 13.43501 | 3.932056 | 3.932056 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 200fmol | 1 | 19565.929 | 14.25606 | 4.982483 | 4.982483 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 200fmol | 2 | 18525.336 | 14.17721 | 4.676911 | 4.676911 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 200fmol | 3 | 16354.723 | 13.99742 | 4.571149 | 4.571149 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 200fmol | 4 | 19480.173 | 14.24972 | 5.090038 | 5.090038 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 50fmol | 1 | 8450.252 | 13.04478 | 3.788187 | 3.788187 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 50fmol | 2 | 7783.280 | 12.92616 | 3.812315 | 3.812315 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 50fmol | 3 | 5697.568 | 12.47613 | 3.372148 | 3.372148 |
| CYC_BOVIN | CYCS | CON\_\_P62894 | CON\_\_P62894 | Cytochrome c | CYC_BOVIN | 50fmol | 4 | 6679.913 | 12.70561 | 3.103269 | 3.103269 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 100fmol | 1 | 13809.939 | 13.75342 | 4.450102 | 4.450102 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 100fmol | 2 | 13127.396 | 13.68029 | 4.597031 | 4.597031 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 100fmol | 3 | 12151.298 | 13.56882 | 3.801273 | 3.801273 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 100fmol | 4 | 13389.639 | 13.70883 | 4.205874 | 4.205874 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 200fmol | 1 | 23343.519 | 14.51073 | 5.237161 | 5.237161 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 200fmol | 2 | 21969.605 | 14.42322 | 4.922921 | 4.922921 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 200fmol | 3 | 27127.322 | 14.72746 | 5.301188 | 5.301188 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 200fmol | 4 | 23007.230 | 14.48980 | 5.330119 | 5.330119 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 50fmol | 1 | 7805.267 | 12.93023 | 3.673640 | 3.673640 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 50fmol | 2 | 7492.864 | 12.87130 | 3.757455 | 3.757455 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 50fmol | 3 | 6164.230 | 12.58971 | 3.485722 | 3.485722 |
| LYSC_CHICK | LYZ | P00698 | P00698 | Lysozyme C | LYSC_CHICK | 50fmol | 4 | 6570.795 | 12.68185 | 3.079508 | 3.079508 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 100fmol | 1 | 14105.410 | 13.78396 | 4.480644 | 4.480644 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 100fmol | 2 | 15677.891 | 13.93644 | 4.853182 | 4.853182 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 100fmol | 3 | 16885.102 | 14.04346 | 4.275914 | 4.275914 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 100fmol | 4 | 14727.448 | 13.84622 | 4.343264 | 4.343264 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 200fmol | 1 | 18888.051 | 14.20519 | 4.931613 | 4.931613 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 200fmol | 2 | 20766.529 | 14.34197 | 4.841672 | 4.841672 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 200fmol | 3 | 26914.671 | 14.71611 | 5.289834 | 5.289834 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 200fmol | 4 | 17078.073 | 14.05986 | 4.900177 | 4.900177 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 50fmol | 1 | 11922.452 | 13.54139 | 4.284801 | 4.284801 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 50fmol | 2 | 12785.494 | 13.64222 | 4.528373 | 4.528373 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 50fmol | 3 | 12619.246 | 13.62334 | 4.519355 | 4.519355 |
| TRFE_BOVIN | TF | CON\_\_Q0IIK2 | CON\_\_Q0IIK2 | Serotransferrin (UP merge to Q29443) | TRFE_BOVIN | 50fmol | 4 | 11537.721 | 13.49407 | 3.891726 | 3.891726 |

## trimFASTA

[←
Previous](https://uconn-scs.github.io/msDiaLogue/articles/visualization.md)
