# Normalization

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
```

## Example

``` r

dataNorm <- normalize(dataFiltAnno, normalizeType = "median")
#> Warning: Removed 55 rows containing non-finite outside the scale range
#> (`stat_boxplot()`).
```

![](normalization_files/figure-html/unnamed-chunk-2-1.png)

    #> Warning: Removed 55 rows containing non-finite outside the scale range
    #> (`stat_boxplot()`).

![](normalization_files/figure-html/unnamed-chunk-2-2.png)

The message “Warning: Removed 55 rows containing non-finite values
outside the scale range
([`stat_boxplot()`](https://ggplot2.tidyverse.org/reference/geom_boxplot.html))”
indicates the presence of 55 `NA` (Not Available) values in the data.
These `NA` values arise when a protein was not identified in a
particular sample or condition and are automatically excluded when
generating the boxplot but retained in the actual dataset.

| R.Condition | R.Replicate | NUD4B_HUMAN (+1) | A0A7P0T808_HUMAN (+1) | A0A8I5KU53_HUMAN (+1) | ZN840_HUMAN | CC85C_HUMAN | TMC5B_HUMAN | C9JEV0_HUMAN (+1) | C9JNU9_HUMAN | CYC_BOVIN | TRFE_BOVIN | KRT16_MOUSE | F8W0H2_HUMAN | H0Y7V7_HUMAN (+1) | H0YD14_HUMAN | H3BUF6_HUMAN | H7C1W4_HUMAN (+1) | H7C3M7_HUMAN | TCPR2_HUMAN | TLR3_HUMAN | LRIG2_HUMAN | RAB3D_HUMAN | ADH1_YEAST | LYSC_CHICK | BGAL_ECOLI | CYTA_HUMAN | KPCB_HUMAN | LIPL_HUMAN | PIP_HUMAN | CO6_HUMAN | BGAL_HUMAN | SYTC_HUMAN | CASPE_HUMAN | DCAF6_HUMAN | DALD3_HUMAN | HGNAT_HUMAN | RFFL_HUMAN | RN185_HUMAN | ZN462_HUMAN | ALKB7_HUMAN | POLK_HUMAN | ACAD8_HUMAN | A0A7I2PK40_HUMAN (+2) | NBDY_HUMAN | H0Y5R1_HUMAN (+1) |
|:---|:---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 100fmol | 1 | 1.1682702 | 1.2754461 | 1.9354737 | -1.0687912 | -1.0405108 | -0.4441363 | -1.6251610 | -1.4856910 | 3.937760 | 4.480644 | 1.430406 | -0.3551537 | 0.9419892 | 0.7252021 | -0.9752886 | -1.315834 | 0.7258246 | 2.033497 | -1.992330 | -0.4497138 | 1.0673036 | 5.523629 | 4.450102 | 5.182069 | -0.1283151 | 0.3999373 | -0.6343790 | -2.978163 | -1.744836 | 2.669132 | 5.248352 | -2.6655982 | -1.771349 | 0.9042183 | 1.1966839 | -2.176214 | 0.2108480 | 0.0000000 | -1.6539237 | -2.1237333 | -1.4991376 | NA | NA | NA |
| 100fmol | 2 | 1.6790977 | 1.9257622 | -1.2620201 | -0.4228737 | -0.4289401 | -0.3329404 | -1.3945500 | -0.7630907 | 4.320223 | 4.853182 | NA | 0.0000000 | 1.0542750 | 1.0928812 | -0.9216326 | -1.271102 | 0.8856195 | 5.230387 | -1.350359 | -0.4473271 | 1.2097281 | 5.680152 | 4.597031 | 5.649743 | 0.1403338 | 1.1135886 | -0.4150832 | -2.108392 | -2.230622 | 2.541311 | 5.660976 | -1.9364408 | -0.805393 | 0.5881395 | 1.1186032 | -2.266347 | 0.6696032 | -0.6983081 | -2.0303453 | -0.7640275 | -1.1945832 | 1.809912 | NA | NA |
| 100fmol | 3 | 0.6736934 | 1.4500715 | 1.3195616 | -1.9465835 | -1.0148411 | NA | -2.8946532 | -0.7656721 | 3.308321 | 4.275914 | NA | -0.4767812 | 0.1569561 | -0.0157663 | -1.4998802 | -2.198473 | 0.7300088 | 4.008180 | -2.336558 | -1.6977330 | 0.5945849 | 5.221697 | 3.801273 | 4.818998 | -0.6372816 | 0.3572531 | -1.6725500 | NA | -2.894201 | 2.078515 | 4.852981 | -3.0803073 | -1.633123 | 0.0157663 | 0.1103888 | -3.152674 | 0.8133335 | -1.1227383 | -2.5627059 | -2.5999139 | -2.1018050 | 1.310834 | 0.1713337 | NA |
| 100fmol | 4 | 1.1979680 | 1.4974873 | 1.3728251 | -1.0735009 | -0.7180222 | -0.6149151 | -3.0835406 | -0.8529980 | 3.932056 | 4.343264 | NA | -0.0005524 | 0.8691080 | 0.6228614 | NA | -2.029092 | 0.0205017 | 4.911590 | -1.602512 | -0.9680879 | 0.7947687 | 5.109096 | 4.205874 | 4.816205 | -0.8101436 | 0.7941120 | -1.0738255 | NA | -2.336372 | 2.434886 | 5.085499 | -3.2753363 | -1.572879 | -0.6578422 | 0.9006018 | -3.129568 | 0.0000000 | -1.0090141 | -2.3725702 | -2.2755098 | -1.7232193 | 1.684642 | 0.1988143 | 0.0793856 |
| 200fmol | 1 | 1.2925163 | 1.8547524 | 1.5837406 | -1.1007042 | -2.5040470 | -0.5464025 | -2.2297252 | NA | 4.982483 | 4.931613 | 1.998511 | -0.3192671 | 0.9073075 | 0.6939640 | -1.1290941 | -1.339854 | 1.1368613 | 4.878087 | -1.554706 | -1.1674085 | 0.7076110 | 6.217311 | 5.237161 | 6.051706 | -0.5620092 | 1.2876169 | -0.4328892 | -3.389909 | -2.279428 | 2.460012 | 5.420666 | -2.7794014 | -1.606433 | 0.7844018 | 1.4338891 | -2.370713 | -1.0349174 | -0.5665900 | -1.4026010 | -2.2078224 | -0.6441409 | 2.510242 | NA | 0.3192671 |
| 200fmol | 2 | 1.1488714 | 1.7328435 | 1.6064100 | NA | -0.8046019 | NA | -2.2246267 | -1.1817600 | 4.676911 | 4.841672 | NA | -0.1279479 | 0.6380382 | NA | -1.0113179 | -1.539925 | 0.5346830 | 4.605119 | -1.910017 | -0.7370640 | 0.8556351 | 6.086654 | 4.922921 | 6.120827 | -0.0519428 | 0.7848002 | -0.6000366 | NA | -2.303780 | 2.270795 | 5.353542 | -3.4095741 | -1.367066 | 0.7982760 | -0.0753105 | -2.460899 | 0.0519428 | -0.8095891 | -2.2362835 | -2.2252346 | -2.2512824 | NA | 0.6817402 | 0.2933616 |
| 200fmol | 3 | 1.1710633 | -0.1283901 | 1.4498180 | -1.0422365 | -0.4254885 | -0.5566472 | -2.6771579 | -0.3074506 | 4.571149 | 5.289834 | 1.284547 | -0.1734203 | 1.1283283 | 0.8509670 | -1.2287460 | -2.050021 | 0.4871965 | NA | -1.947492 | -0.3249339 | 0.5852816 | 6.134068 | 5.301188 | 6.024020 | -0.6971007 | 0.4680524 | -0.8536848 | NA | -2.654364 | 2.360204 | 5.329552 | -3.4471067 | -2.285323 | 1.0209529 | 1.6158791 | -2.558534 | 0.2311892 | -0.3785237 | -1.1349539 | -2.2223205 | -1.9052528 | 1.593884 | 0.1283901 | 0.1708958 |
| 200fmol | 4 | 1.3242619 | -0.1153053 | 2.0919669 | -0.6721273 | -0.6917200 | -0.0163296 | -2.5381442 | -0.5270145 | 5.090038 | 4.900177 | NA | 0.0163296 | 0.7388258 | 1.2032926 | -0.7364521 | -2.267079 | 0.8117341 | NA | -1.834545 | NA | 1.0518574 | 6.785688 | 5.330119 | 6.201821 | -0.0609344 | 1.0044640 | -0.7948585 | NA | -2.397688 | 2.812988 | 5.749742 | -2.9974138 | -1.144746 | 0.7823926 | 1.7671028 | -2.167132 | 0.1318013 | -0.2949708 | -1.4922688 | -1.7124080 | -0.1662806 | 1.305407 | NA | NA |
| 50fmol | 1 | 1.0592618 | 0.4982917 | -0.8578911 | -1.1908079 | -0.7310404 | NA | 0.2309419 | -1.2400761 | 3.788187 | 4.284801 | NA | -0.0640750 | 0.6566300 | 1.1366283 | -1.0846392 | -1.681463 | -0.1594387 | 4.362640 | -1.818952 | -0.8270970 | 0.9749173 | 4.851046 | 3.673640 | 4.714162 | 2.1241571 | 1.1032942 | -1.0531964 | 0.446566 | -2.014561 | 2.725371 | 5.237620 | 0.4970161 | -1.959687 | NA | 0.0640750 | -2.628963 | -0.1936638 | -2.8051328 | -1.4866741 | -3.9020005 | -1.4870984 | NA | NA | NA |
| 50fmol | 2 | 1.4401703 | NA | 1.8386832 | -0.4680952 | -0.6631424 | NA | -1.1505292 | -0.4042006 | 3.812315 | 4.528373 | NA | 0.0000000 | 0.3740540 | 0.8171757 | -0.8968300 | -1.627386 | 0.5947975 | 5.910080 | -1.789733 | -0.6773972 | 1.1582990 | 4.851107 | 3.757455 | 4.827505 | 0.4867127 | NA | -0.3627736 | -1.775755 | -1.624412 | 3.023114 | 5.494417 | -1.1281838 | -1.583020 | 0.0123938 | 1.5121083 | -2.219108 | 0.5310298 | -0.0178697 | -1.9704099 | -2.3479356 | -1.9546697 | NA | NA | NA |
| 50fmol | 3 | 1.5224993 | -1.6270289 | 2.0066088 | -1.6776277 | -0.6531339 | -0.5082166 | -1.0799812 | -0.5840266 | 3.372148 | 4.519355 | 1.657577 | 0.0194291 | NA | 1.0900831 | -1.0616217 | -2.537072 | 0.3662922 | 1.769010 | NA | NA | 0.9303269 | 4.899569 | 3.485722 | 4.846880 | 1.0587690 | 1.2922322 | -0.6544066 | -2.001638 | -2.392004 | 2.768502 | 5.537807 | -1.4281724 | -1.744807 | -0.0194291 | 1.0641289 | -2.432405 | 0.1570178 | -0.1629144 | -0.7678105 | -1.7698744 | -2.4140120 | NA | NA | NA |
| 50fmol | 4 | 0.8985752 | 0.9959935 | 1.0961325 | -1.1487296 | -1.1848976 | -0.8322640 | -2.2452020 | -0.6353428 | 3.103269 | 3.891726 | NA | NA | 0.0000000 | 0.6965462 | -1.0192912 | -3.358832 | 0.3679544 | 4.961692 | -2.138038 | -1.4648772 | 0.5828882 | 4.473350 | 3.079508 | 4.308785 | 0.1816239 | 0.8659615 | NA | -2.135188 | NA | 2.322600 | 5.264019 | -1.6232320 | -1.443097 | 0.1030174 | 0.7898819 | -3.868552 | -0.2637004 | -0.3828656 | -2.1066750 | -2.0964465 | -2.0128070 | NA | NA | NA |

## Details

Normalization is designed to address systematic biases in the data.
Biases can arise from inadvertent sample grouping during generation or
preparation, from variations in instrument performance during
acquisition, analysis of different peptide amounts across experiments,
or other reasons. These factors can artificially mask or enhance actual
biological changes.

Many normalization methods have been developed for large datasets, each
with its own strengths and weaknesses. The following factors should be
considered when choosing a normalization method:

1.  Experiment-Specific Normalization:  
    Most experiments run with [UConn PMF](https://proteomics.uconn.edu)
    are normalized by injection amount at the time of analysis to
    facilitate comparison. “Amount” is measured by UV absorbance at 280
    nm, a standard method for generic protein quantification.

2.  Assumption of Non-Changing Species:  
    Most biological experiments implicitly assume that the majority of
    measured species in an experiment will not change across conditions.
    This assumption is more robust the more measurements your experiment
    has (e.g. several thousand proteins). It may not be true at all for
    small datasets (tens of proteins).

If you are analyzing a batch of samples with very different complexities
(e.g. a set of IPs where the control samples have tens of proteins and
the experimental samples have hundreds of proteins), you should not
normalize all of these together, but break them up into subsets of
similar complexity.

By default, normalization is performed across samples, adjusting protein
expression levels within each sample relative to the other samples. So
far, this package provides eight normalization methods for use:

1.  “auto”: Auto scaling (mean centering and then dividing by the
    standard deviation of each variable) ([Jackson
    1991](#ref-jackson1991user)).

2.  “level”: Level scaling (mean centering and then dividing by the mean
    of each variable).

3.  “mean”: Mean centering.

4.  “median”: Median centering.

5.  “pareto”: Pareto scaling (mean centering and then dividing by the
    square root of the standard deviation of each variable).

6.  “quant”: Quantile normalization ([Bolstad et al.
    2003](#ref-bolstad2003comparison)).

7.  “range”: Range scaling (mean centering and then dividing by the
    range of each variable).

8.  “vast”: Variable stability (VAST) scaling ([Keun et al.
    2003](#ref-keun2003improved)).

## Reference

[←
Previous](https://uconn-scs.github.io/msDiaLogue/articles/filtering_annotation_based.md)

[Next
→](https://uconn-scs.github.io/msDiaLogue/articles/filtering_data_driven.md)

Bolstad, B. M., R. A. Irizarry, M. Astrand, and T. P. Speed. 2003. “A
Comparison of Normalization Methods for High Density Oligonucleotide
Array Data Based on Variance and Bias.” *Bioinformatics* 19 (2): 185–93.
<https://doi.org/10.1093/bioinformatics/19.2.185>.

Jackson, J. Edward. 1991. *A User’s Guide to Principal Components*. John
Wiley & Sons.

Keun, Hector C., Timothy M. D. Ebbels, Henrik Antti, et al. 2003.
“Improved Analysis of Multivariate Data by Variable Stability Scaling:
Application to NMR-Based Metabolic Profiling.” *Analytica Chimica Acta*
490 (1–2): 265–76. <https://doi.org/10.1016/S0003-2670(03)00094-1>.
