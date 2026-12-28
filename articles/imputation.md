# Imputation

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
```

## Examples

``` r

dataImput <- impute.min_local(dataFilt)
```

| R.Condition | R.Replicate | NUD4B_HUMAN (+1) | A0A7P0T808_HUMAN (+1) | A0A8I5KU53_HUMAN (+1) | ZN840_HUMAN | CC85C_HUMAN | C9JEV0_HUMAN (+1) | C9JNU9_HUMAN | CYC_BOVIN | TRFE_BOVIN | F8W0H2_HUMAN | H0Y7V7_HUMAN (+1) | H0YD14_HUMAN | H3BUF6_HUMAN | H7C1W4_HUMAN (+1) | H7C3M7_HUMAN | TLR3_HUMAN | LRIG2_HUMAN | RAB3D_HUMAN | ADH1_YEAST | LYSC_CHICK | BGAL_ECOLI | CYTA_HUMAN | KPCB_HUMAN | LIPL_HUMAN | CO6_HUMAN | BGAL_HUMAN | SYTC_HUMAN | CASPE_HUMAN | DCAF6_HUMAN | DALD3_HUMAN | HGNAT_HUMAN | RFFL_HUMAN | RN185_HUMAN | ZN462_HUMAN | ALKB7_HUMAN | POLK_HUMAN | ACAD8_HUMAN |
|:---|:---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 100fmol | 1 | 1.1682702 | 1.2754461 | 1.9354737 | -1.0687912 | -1.0405108 | -1.6251610 | -1.4856910 | 3.937760 | 4.480644 | -0.3551537 | 0.9419892 | 0.7252021 | -0.9752886 | -1.315834 | 0.7258246 | -1.992330 | -0.4497138 | 1.0673036 | 5.523629 | 4.450102 | 5.182069 | -0.1283151 | 0.3999373 | -0.6343790 | -1.744836 | 2.669132 | 5.248352 | -2.6655982 | -1.771349 | 0.9042183 | 1.1966839 | -2.176214 | 0.2108480 | 0.0000000 | -1.6539237 | -2.1237333 | -1.4991376 |
| 100fmol | 2 | 1.6790977 | 1.9257622 | -1.2620201 | -0.4228737 | -0.4289401 | -1.3945500 | -0.7630907 | 4.320223 | 4.853182 | 0.0000000 | 1.0542750 | 1.0928812 | -0.9216326 | -1.271102 | 0.8856195 | -1.350359 | -0.4473271 | 1.2097281 | 5.680152 | 4.597031 | 5.649743 | 0.1403338 | 1.1135886 | -0.4150832 | -2.230622 | 2.541311 | 5.660976 | -1.9364408 | -0.805393 | 0.5881395 | 1.1186032 | -2.266347 | 0.6696032 | -0.6983081 | -2.0303453 | -0.7640275 | -1.1945832 |
| 100fmol | 3 | 0.6736934 | 1.4500715 | 1.3195616 | -1.9465835 | -1.0148411 | -2.8946532 | -0.7656721 | 3.308321 | 4.275914 | -0.4767812 | 0.1569561 | -0.0157663 | -1.4998802 | -2.198473 | 0.7300088 | -2.336558 | -1.6977330 | 0.5945849 | 5.221697 | 3.801273 | 4.818998 | -0.6372816 | 0.3572531 | -1.6725500 | -2.894201 | 2.078515 | 4.852981 | -3.0803073 | -1.633123 | 0.0157663 | 0.1103888 | -3.152674 | 0.8133335 | -1.1227383 | -2.5627059 | -2.5999139 | -2.1018050 |
| 100fmol | 4 | 1.1979680 | 1.4974873 | 1.3728251 | -1.0735009 | -0.7180222 | -3.0835406 | -0.8529980 | 3.932056 | 4.343264 | -0.0005524 | 0.8691080 | 0.6228614 | -1.4998802 | -2.029092 | 0.0205017 | -1.602512 | -0.9680879 | 0.7947687 | 5.109096 | 4.205874 | 4.816205 | -0.8101436 | 0.7941120 | -1.0738255 | -2.336372 | 2.434886 | 5.085499 | -3.2753363 | -1.572879 | -0.6578422 | 0.9006018 | -3.129568 | 0.0000000 | -1.0090141 | -2.3725702 | -2.2755098 | -1.7232193 |
| 200fmol | 1 | 1.2925163 | 1.8547524 | 1.5837406 | -1.1007042 | -2.5040470 | -2.2297252 | -1.1817600 | 4.982483 | 4.931613 | -0.3192671 | 0.9073075 | 0.6939640 | -1.1290941 | -1.339854 | 1.1368613 | -1.554706 | -1.1674085 | 0.7076110 | 6.217311 | 5.237161 | 6.051706 | -0.5620092 | 1.2876169 | -0.4328892 | -2.279428 | 2.460012 | 5.420666 | -2.7794014 | -1.606433 | 0.7844018 | 1.4338891 | -2.370713 | -1.0349174 | -0.5665900 | -1.4026010 | -2.2078224 | -0.6441409 |
| 200fmol | 2 | 1.1488714 | 1.7328435 | 1.6064100 | -1.1007042 | -0.8046019 | -2.2246267 | -1.1817600 | 4.676911 | 4.841672 | -0.1279479 | 0.6380382 | 0.6939640 | -1.0113179 | -1.539925 | 0.5346830 | -1.910017 | -0.7370640 | 0.8556351 | 6.086654 | 4.922921 | 6.120827 | -0.0519428 | 0.7848002 | -0.6000366 | -2.303780 | 2.270795 | 5.353542 | -3.4095741 | -1.367066 | 0.7982760 | -0.0753105 | -2.460899 | 0.0519428 | -0.8095891 | -2.2362835 | -2.2252346 | -2.2512824 |
| 200fmol | 3 | 1.1710633 | -0.1283901 | 1.4498180 | -1.0422365 | -0.4254885 | -2.6771579 | -0.3074506 | 4.571149 | 5.289834 | -0.1734203 | 1.1283283 | 0.8509670 | -1.2287460 | -2.050021 | 0.4871965 | -1.947492 | -0.3249339 | 0.5852816 | 6.134068 | 5.301188 | 6.024020 | -0.6971007 | 0.4680524 | -0.8536848 | -2.654364 | 2.360204 | 5.329552 | -3.4471067 | -2.285323 | 1.0209529 | 1.6158791 | -2.558534 | 0.2311892 | -0.3785237 | -1.1349539 | -2.2223205 | -1.9052528 |
| 200fmol | 4 | 1.3242619 | -0.1153053 | 2.0919669 | -0.6721273 | -0.6917200 | -2.5381442 | -0.5270145 | 5.090038 | 4.900177 | 0.0163296 | 0.7388258 | 1.2032926 | -0.7364521 | -2.267079 | 0.8117341 | -1.834545 | -1.1674085 | 1.0518574 | 6.785688 | 5.330119 | 6.201821 | -0.0609344 | 1.0044640 | -0.7948585 | -2.397688 | 2.812988 | 5.749742 | -2.9974138 | -1.144746 | 0.7823926 | 1.7671028 | -2.167132 | 0.1318013 | -0.2949708 | -1.4922688 | -1.7124080 | -0.1662806 |
| 50fmol | 1 | 1.0592618 | 0.4982917 | -0.8578911 | -1.1908079 | -0.7310404 | 0.2309419 | -1.2400761 | 3.788187 | 4.284801 | -0.0640750 | 0.6566300 | 1.1366283 | -1.0846392 | -1.681463 | -0.1594387 | -1.818952 | -0.8270970 | 0.9749173 | 4.851046 | 3.673640 | 4.714162 | 2.1241571 | 1.1032942 | -1.0531964 | -2.014561 | 2.725371 | 5.237620 | 0.4970161 | -1.959687 | -0.0194291 | 0.0640750 | -2.628963 | -0.1936638 | -2.8051328 | -1.4866741 | -3.9020005 | -1.4870984 |
| 50fmol | 2 | 1.4401703 | -1.6270289 | 1.8386832 | -0.4680952 | -0.6631424 | -1.1505292 | -0.4042006 | 3.812315 | 4.528373 | 0.0000000 | 0.3740540 | 0.8171757 | -0.8968300 | -1.627386 | 0.5947975 | -1.789733 | -0.6773972 | 1.1582990 | 4.851107 | 3.757455 | 4.827505 | 0.4867127 | 0.8659615 | -0.3627736 | -1.624412 | 3.023114 | 5.494417 | -1.1281838 | -1.583020 | 0.0123938 | 1.5121083 | -2.219108 | 0.5310298 | -0.0178697 | -1.9704099 | -2.3479356 | -1.9546697 |
| 50fmol | 3 | 1.5224993 | -1.6270289 | 2.0066088 | -1.6776277 | -0.6531339 | -1.0799812 | -0.5840266 | 3.372148 | 4.519355 | 0.0194291 | 0.0000000 | 1.0900831 | -1.0616217 | -2.537072 | 0.3662922 | -2.138038 | -1.4648772 | 0.9303269 | 4.899569 | 3.485722 | 4.846880 | 1.0587690 | 1.2922322 | -0.6544066 | -2.392004 | 2.768502 | 5.537807 | -1.4281724 | -1.744807 | -0.0194291 | 1.0641289 | -2.432405 | 0.1570178 | -0.1629144 | -0.7678105 | -1.7698744 | -2.4140120 |
| 50fmol | 4 | 0.8985752 | 0.9959935 | 1.0961325 | -1.1487296 | -1.1848976 | -2.2452020 | -0.6353428 | 3.103269 | 3.891726 | -0.0640750 | 0.0000000 | 0.6965462 | -1.0192912 | -3.358832 | 0.3679544 | -2.138038 | -1.4648772 | 0.5828882 | 4.473350 | 3.079508 | 4.308785 | 0.1816239 | 0.8659615 | -1.0531964 | -2.392004 | 2.322600 | 5.264019 | -1.6232320 | -1.443097 | 0.1030174 | 0.7898819 | -3.868552 | -0.2637004 | -0.3828656 | -2.1066750 | -2.0964465 | -2.0128070 |

## Details

The two primary MS/MS acquisition types implemented in large scale
MS-based proteomics have unique advantages and disadvantages.
Traditional data-dependent acquisition (DDA) methods favor specificity
in MS/MS sampling over comprehensive proteome coverage. Small peptide
isolation windows (\< 3 m/z) result in MS/MS spectra that contain
fragmentation data from ideally only one peptide. This specificity
promotes clear peptide identifications but comes at the expense of added
scan time. In DDA experiments, the number of peptides that can be
selected for MS/MS is limited by instrument scan speeds and is therefore
prioritized by highest peptide abundance. Low abundance peptides are
sampled less frequently for MS/MS and this can result in variable
peptide coverage and many missing protein data across large sample
datasets.

Data-independent acquisition (DIA) methods promote comprehensive peptide
coverage over specificity by sampling many peptides for MS/MS
simultaneously. Sequential and large mass isolation windows (4-50 m/z)
are used to isolate large numbers of peptides at once for concurrent
MS/MS. This produces complicated fragmentation spectra, but these
spectra contain data on every observable peptide. A major disadvantage
with this type of acquisition is that DIA MS/MS spectra are incredibly
complex and difficult to deconvolve. Powerful and relatively new
software programs like Spectronaut are capable of successfully parsing
out which fragment ions came from each co-fragmented peptide using
custom libraries, machine learning algorithms, and precisely determined
retention times or measured ion mobility data. Because all observable
ions are sampled for MS/MS, DIA reduces missingness substantially
compared to DDA, though not entirely.

Various imputation methods have been developed to address the
missing-value issue and assign a reasonable guess of quantitative value
to proteins with missing values. So far, this package provides the
following imputation methods:

1.  [`impute.min_local()`](https://uconn-scs.github.io/msDiaLogue/reference/impute.min_local.md):
    Replaces missing values with the lowest measured value for that
    protein in that condition.

2.  [`impute.min_global()`](https://uconn-scs.github.io/msDiaLogue/reference/impute.min_global.md):
    Replaces missing values with the lowest measured value from any
    protein found within the entire dataset.

3.  [`impute.knn()`](https://uconn-scs.github.io/msDiaLogue/reference/impute.knn.md):
    Replaces missing values using the k-nearest neighbors algorithm
    ([Troyanskaya et al. 2001](#ref-troyanskaya2001missing)).

4.  [`impute.knn_seq()`](https://uconn-scs.github.io/msDiaLogue/reference/impute.knn_seq.md):
    Replaces missing values using the sequential k-nearest neighbors
    algorithm ([Kim et al. 2004](#ref-kim2004reuse)).

5.  [`impute.knn_trunc()`](https://uconn-scs.github.io/msDiaLogue/reference/impute.knn_trunc.md):
    Replaces missing values using the truncated k-nearest neighbors
    algorithm ([Shah et al. 2017](#ref-shah2017distribution)).

6.  [`impute.nuc_norm()`](https://uconn-scs.github.io/msDiaLogue/reference/impute.nuc_norm.md):
    Replaces missing values using the nuclear-norm regularization
    ([Hastie et al. 2015](#ref-hastie2015matrix)).

7.  [`impute.mice_cart()`](https://uconn-scs.github.io/msDiaLogue/reference/impute.mice_cart.md):
    Replaces missing values using the classification and regression
    trees ([Breiman et al. 1984](#ref-breiman1984classification); [Doove
    et al. 2014](#ref-doove2014recursive); [van Buuren
    2018](#ref-van2018flexible)).

8.  [`impute.mice_norm()`](https://uconn-scs.github.io/msDiaLogue/reference/impute.mice_norm.md):
    Replaces missing values using the Bayesian linear regression ([Rubin
    1987](#ref-rubin1987multiple); [Schafer
    1997](#ref-schafer1997analysis); [van Buuren and Groothuis-Oudshoorn
    2011](#ref-van2011mice)).

9.  [`impute.pca_bayes()`](https://uconn-scs.github.io/msDiaLogue/reference/impute.pca_bayes.md):
    Replaces missing values using the Bayesian principal components
    analysis ([Oba et al. 2003](#ref-oba2003bayesian)).

10. [`impute.pca_prob()`](https://uconn-scs.github.io/msDiaLogue/reference/impute.pca_prob.md):
    Replaces missing values using the probabilistic principal components
    analysis ([Stacklies et al. 2007](#ref-stacklies2007pcamethods)).

Additional methods will be added later.

## Reference

[←
Previous](https://uconn-scs.github.io/msDiaLogue/articles/filtering_data_driven.md)

[Next
→](https://uconn-scs.github.io/msDiaLogue/articles/summarization.md)

Breiman, L., J. Friedman, R. A. Olshen, and C. J. Stone. 1984.
*Classification and Regression Trees*. Routledge.

Doove, Lisa L., Stef van Buuren, and Elise Dusseldorp. 2014. “Recursive
Partitioning for Missing Data Imputation in the Presence of Interaction
Effects.” *Computational Statistics & Data Analysis* 72: 92–104.
<https://doi.org/10.1016/j.csda.2013.10.025>.

Hastie, Trevor, Rahul Mazumder, Jason D. Lee, and Reza Zadeh. 2015.
“Matrix Completion and Low-Rank SVD via Fast Alternating Least Squares.”
*Journal of Machine Learning Research* 16 (104): 3367—3402.
[http://jmlr.org/papers/v16/hastie15a.html](http://jmlr.org/papers/v16/hastie15a.md).

Kim, Ki-Yeol, Byoung-Jin Kim, and Gwan-Su Yi. 2004. “Reuse of Imputed
Data in Microarray Analysis Increases Imputation Efficiency.” *BMC
Bioinformatics* 5: 160. <https://doi.org/10.1186/1471-2105-5-160>.

Oba, Shigeyuki, Masa-aki Sato, Ichiro Takemasa, Morito Monden, Ken-ichi
Matsubara, and Shin Ishii. 2003. “A Bayesian Missing Value Estimation
Method for Gene Expression Profile Data.” *Bioinformatics* 19 (16):
2088–96. <https://doi.org/10.1093/bioinformatics/btg287>.

Rubin, Donald B. 1987. *Multiple Imputation for Nonresponse in Surveys*.
John Wiley & Sons.

Schafer, Joseph L. 1997. *Analysis of Incomplete Multivariate Data*.
Chapman & Hall/CRC.

Shah, Jasmit S., Shesh N. Rai, Andrew P. DeFilippis, Bradford G. Hill,
Aruni Bhatnagar, and Guy N. Brock. 2017. “Distribution Based Nearest
Neighbor Imputation for Truncated High Dimensional Data with
Applications to Pre-Clinical and Clinical Metabolomics Studies.” *BMC
Bioinformatics* 18: 114. <https://doi.org/10.1186/s12859-017-1547-6>.

Stacklies, Wolfram, Henning Redestig, Matthias Scholz, Dirk Walther, and
Joachim Selbig. 2007. “pcaMethods–a Bioconductor Package Providing PCA
Methods for Incomplete Data.” *Bioinformatics* 23 (9): 1164–67.
<https://doi.org/10.1093/bioinformatics/btm069>.

Troyanskaya, Olga, Michael Cantor, Gavin Sherlock, et al. 2001. “Missing
Value Estimation Methods for DNA Microarrays.” *Bioinformatics* 17 (6):
520–25. <https://doi.org/10.1093/bioinformatics/17.6.520>.

van Buuren, Stef. 2018. *Flexible Imputation of Missing Data*. Chapman &
Hall/CRC.

van Buuren, Stef, and Karin Groothuis-Oudshoorn. 2011. “Mice:
Multivariate Imputation by Chained Equations in R.” *Journal of
Statistical Software* 45 (3): 1–67.
<https://doi.org/10.18637/jss.v045.i03>.
