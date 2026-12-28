# Preprocessing

## Preliminary

``` r

## load R package
library(msDiaLogue)
```

## Example

``` r

## if the raw data is in a .csv file
fileName <- "../inst/extdata/Spectronaut_HeLa6Mix_Data.csv"
dataSet <- preprocessing(fileName,
                         filterNaN = TRUE, filterUnique = 2,
                         replaceBlank = TRUE, saveRm = TRUE)
```

**Note:**
[`preprocessing()`](https://uconn-scs.github.io/msDiaLogue/reference/preprocessing.md)
does not perform a transformation on your data. You still need to use
the function
[`transform()`](https://uconn-scs.github.io/msDiaLogue/reference/transform.md).

``` r

## if the raw data is in an R data file
data("Spectronaut_HeLa6Mix_Data")
dataSet <- preprocessing(dataSet = Spectronaut_HeLa6Mix_Data,
                         filterNaN = TRUE, filterUnique = 2,
                         replaceBlank = TRUE, saveRm = TRUE)
#> Warning: Removed 62 rows containing non-finite outside the scale range
#> (`stat_bin()`).
```

![](preprocessing_files/figure-html/unnamed-chunk-3-1.png)

    #> Summary of Preprocessed Data Signals:
    #>      Min.   1st Qu.    Median      Mean   3rd Qu.      Max.
    #>     40.92    263.63    709.31   6954.84   2048.63 131988.53

![](preprocessing_files/figure-html/unnamed-chunk-3-2.png)

    #> Levels of Condition: 100fmol, 200fmol, 50fmol
    #> Levels of Replicate: 1, 2, 3, 4

| R.Condition | R.Replicate | NUD4B_HUMAN (+1) | A0A7P0T808_HUMAN (+1) | A0A8I5KU53_HUMAN (+1) | ZN840_HUMAN | CC85C_HUMAN | TMC5B_HUMAN | C9JEV0_HUMAN (+1) | C9JNU9_HUMAN | ALBU_BOVIN | CYC_BOVIN | TRFE_BOVIN | KRT16_MOUSE | F8W0H2_HUMAN | H0Y7V7_HUMAN (+1) | H0YD14_HUMAN | H3BUF6_HUMAN | H7C1W4_HUMAN (+1) | H7C3M7_HUMAN | TCPR2_HUMAN | TLR3_HUMAN | LRIG2_HUMAN | RAB3D_HUMAN | ADH1_YEAST | LYSC_CHICK | BGAL_ECOLI | CYTA_HUMAN | KPCB_HUMAN | LIPL_HUMAN | PIP_HUMAN | CO6_HUMAN | BGAL_HUMAN | SYTC_HUMAN | CASPE_HUMAN | DCAF6_HUMAN | DALD3_HUMAN | HGNAT_HUMAN | RFFL_HUMAN | RN185_HUMAN | ZN462_HUMAN | ALKB7_HUMAN | POLK_HUMAN | ACAD8_HUMAN | A0A7I2PK40_HUMAN (+2) | NBDY_HUMAN | H0Y5R1_HUMAN (+1) |
|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|:---|
| 100fmol | 1 | 1419.914 | 1529.4144 | 2416.6473 | 301.1892 | 307.1515 | 464.3862 | 204.81201 | 225.6005 | 108627.23 | 9681.923 | 14105.41 | 1702.836 | 493.9303 | 1213.7930 | 1044.4442 | 321.3561 | 253.78858 | 1044.8949 | 2586.552 | 158.7913 | 462.5943 | 1323.939 | 29064.02 | 13809.939 | 22936.95 | 578.0308 | 833.6251 | 407.0151 | 80.17909 | 188.5079 | 4018.524 | 24015.35 | 99.57553 | 185.0752 | 1182.4273 | 1448.1562 | 139.78870 | 731.2219 | 631.79712 | 200.7692 | 144.96736 | 223.5076 | NA | NA | NA |
| 100fmol | 2 | 1736.973 | 2060.8507 | 226.1666 | 404.6101 | 402.9123 | 430.6350 | 206.31603 | 319.6106 | 98689.75 | 10835.552 | 15677.89 | NA | 542.4183 | 1126.4262 | 1156.9761 | 286.3487 | 224.74738 | 1002.1492 | 20362.817 | 212.7335 | 397.8098 | 1254.581 | 27811.89 | 13127.396 | 27231.80 | 597.8318 | 1173.7022 | 406.8009 | 125.78974 | 115.5714 | 3157.514 | 27444.67 | 141.71232 | 310.3751 | 815.4212 | 1177.7890 | 112.74463 | 862.7898 | 334.28944 | 132.7821 | 319.40312 | 236.9894 | 1901.833 | NA | NA |
| 100fmol | 3 | 1390.360 | 2381.4439 | 2175.4694 | 226.1233 | 431.3479 | NA | 117.20548 | 512.6667 | 101335.82 | 8634.339 | 16885.10 | NA | 626.3252 | 971.7931 | 862.1428 | 308.1885 | 189.89746 | 1445.7057 | 14025.156 | 172.5644 | 268.6933 | 1316.174 | 32524.66 | 12151.298 | 24603.02 | 560.3824 | 1116.5270 | 273.4246 | NA | 117.2422 | 3681.465 | 25189.42 | 103.05295 | 281.0000 | 881.1939 | 940.9265 | 98.01124 | 1531.6626 | 400.26483 | 147.5278 | 143.77166 | 203.0575 | 2162.348 | 981.5262 | NA |
| 100fmol | 4 | 1664.558 | 2048.6290 | 1879.0409 | 344.7615 | 441.0913 | 473.7692 | 85.59265 | 401.6953 | 99196.83 | 11074.947 | 14727.45 | NA | 725.2846 | 1325.2637 | 1117.3126 | NA | 177.76943 | 735.9467 | 21837.893 | 238.9300 | 370.8952 | 1258.705 | 25041.82 | 13389.639 | 20440.75 | 413.8064 | 1258.1321 | 344.6839 | NA | 143.6668 | 3923.271 | 24635.56 | 74.93768 | 243.8883 | 459.8800 | 1354.5120 | 82.90503 | 725.5623 | 360.52152 | 140.1070 | 149.85734 | 219.7526 | 2332.398 | 832.7675 | 766.6059 |
| 200fmol | 1 | 1516.037 | 2238.5137 | 1855.1416 | 288.5883 | 109.1014 | 423.7797 | 131.95002 | NA | 131988.53 | 19565.929 | 18888.05 | 2473.064 | 496.0377 | 1160.7813 | 1001.2157 | 282.9648 | 244.50475 | 1360.9840 | 18200.111 | 210.6738 | 275.5489 | 1010.731 | 46049.05 | 23343.519 | 41055.25 | 419.2200 | 1510.8973 | 458.4701 | 59.04179 | 127.4816 | 3405.346 | 26509.81 | 90.14475 | 203.2540 | 1065.9875 | 1672.1193 | 119.66519 | 302.0525 | 417.89103 | 234.0985 | 133.96855 | 396.0207 | 3525.997 | NA | 772.2050 |
| 200fmol | 2 | 1605.906 | 2407.2067 | 2205.2260 | NA | 414.6352 | NA | 154.95163 | 319.2496 | 105018.91 | 18525.336 | 20766.53 | NA | 662.7646 | 1127.0525 | NA | 359.2845 | 249.06460 | 1049.1344 | 17626.023 | 192.7094 | 434.5074 | 1310.531 | 49219.93 | 21969.605 | 50399.72 | 698.6170 | 1247.7394 | 477.8004 | NA | 146.6793 | 3495.046 | 29610.95 | 68.15401 | 280.7680 | 1259.4488 | 687.3925 | 131.54403 | 750.7785 | 413.20437 | 153.7047 | 154.88634 | 152.1150 | NA | 1161.7154 | 887.5364 |
| 200fmol | 3 | 1549.228 | 629.4207 | 1879.4422 | 334.0764 | 512.2777 | 467.7597 | 107.56858 | 555.9534 | 113714.70 | 16354.723 | 26914.67 | 1676.014 | 610.0783 | 1504.0108 | 1240.9574 | 293.5627 | 166.13934 | 964.3863 | NA | 178.3761 | 549.2568 | 1032.233 | 48320.20 | 27127.322 | 44771.42 | 424.3674 | 951.6737 | 380.7199 | NA | 109.2816 | 3532.502 | 27665.93 | 63.08233 | 141.1365 | 1396.1360 | 2108.7173 | 116.78708 | 807.5792 | 529.22858 | 313.2818 | 147.43655 | 183.6758 | 2076.811 | 752.0376 | 774.5243 |
| 200fmol | 4 | 1432.126 | 527.9932 | 2438.2792 | 358.9287 | 354.0872 | 565.4874 | 98.46482 | 396.9095 | 114919.38 | 19480.173 | 17078.07 | NA | 578.4347 | 954.4373 | 1316.9395 | 343.2768 | 118.81736 | 1003.9104 | NA | 160.3561 | NA | 1185.712 | 63100.71 | 23007.230 | 42099.08 | 548.2714 | 1147.3937 | 329.6571 | NA | 108.5332 | 4019.132 | 30773.96 | 71.61883 | 258.6639 | 983.6991 | 1946.6577 | 127.34059 | 626.6352 | 466.16921 | 203.2923 | 174.52293 | 509.6631 | 1413.531 | NA | NA |
| 50fmol | 1 | 1274.622 | 863.9977 | 337.4900 | 267.9433 | 368.5079 | NA | 717.84765 | 258.9475 | 131870.84 | 8450.252 | 11922.45 | NA | 585.0909 | 964.2223 | 1344.8414 | 288.4051 | 190.69574 | 547.6663 | 12583.380 | 173.3616 | 344.7711 | 1202.240 | 17653.15 | 7805.267 | 16055.21 | 2666.5322 | 1314.1244 | 294.7597 | 833.56907 | 151.3800 | 4045.110 | 23077.71 | 863.23411 | 157.2488 | NA | 639.4408 | 98.88154 | 534.8269 | 87.51505 | 218.2621 | 40.91595 | 218.1979 | NA | NA | NA |
| 50fmol | 2 | 1503.404 | NA | 1981.7103 | 400.5260 | 349.8772 | NA | 249.57298 | 418.6633 | 116327.32 | 7783.280 | 12785.49 | NA | 554.0403 | 718.0304 | 976.1931 | 297.5559 | 179.32856 | 836.7452 | 33315.983 | 160.2426 | 346.4372 | 1236.585 | 15990.79 | 7492.864 | 15731.32 | 776.3481 | NA | 430.8594 | 161.80269 | 179.6986 | 4503.907 | 24976.16 | 253.46862 | 184.9289 | 558.8204 | 1580.2700 | 118.99355 | 800.5662 | 547.22009 | 141.3803 | 108.82842 | 142.9312 | NA | NA | NA |
| 50fmol | 3 | 1580.847 | 178.1506 | 2211.1659 | 172.0108 | 349.9121 | 386.8864 | 260.29461 | 367.0814 | 104608.60 | 5697.568 | 12619.25 | 1736.010 | 557.7257 | NA | 1171.4388 | 263.6282 | 94.80631 | 709.3112 | 1875.413 | NA | NA | 1048.644 | 16424.39 | 6164.230 | 15835.37 | 1146.2863 | 1347.6358 | 349.6036 | 137.41020 | 104.8352 | 3749.507 | 25563.35 | 204.47921 | 164.1846 | 542.9041 | 1150.5529 | 101.94013 | 613.5345 | 491.50706 | 323.1751 | 161.35656 | 103.2481 | NA | NA | NA |
| 50fmol | 4 | 1449.078 | 1550.3070 | 1661.7381 | 350.5837 | 341.9039 | 436.5735 | 163.95348 | 500.4222 | 123770.06 | 6679.913 | 11537.72 | NA | NA | 777.3092 | 1259.7231 | 383.4922 | 75.76780 | 1003.1344 | 24222.107 | 176.5957 | 281.5930 | 1164.289 | 17266.58 | 6570.795 | 15405.20 | 881.5928 | 1416.6879 | NA | 176.94498 | NA | 3888.357 | 29869.04 | 252.32035 | 285.8764 | 834.8436 | 1343.9155 | 53.21615 | 647.4587 | 596.12835 | 180.4768 | 181.76092 | 192.6099 | NA | NA | NA |

## Details

The function
[`preprocessing()`](https://uconn-scs.github.io/msDiaLogue/reference/preprocessing.md)
takes a `.csv` file of summarized protein abundances, exported from
Spectronaut. The most important columns that need to be included in this
file are: `R.Condition`, `R.Replicate`, `PG.ProteinAccessions`,
`PG.ProteinNames`, `PG.NrOfStrippedSequencesIdentified`, and
`PG.Quantity`. This function will reformat the data and provide
functionality for some initial filtering (based on the number of unique
peptides). The steps below describe the operations performed during
preprocessing.

### 1. Loads the raw data

- If the raw data is in a `.csv` file
  [Spectronaut_HeLa6Mix_Data.csv](https://github.com/uconn-scs/msDiaLogue/blob/main/inst/extdata/Spectronaut_HeLa6Mix_Data.csv),
  specify the `fileName` to read the raw data file into R.

- If the raw data is stored in an R data file (e.g.,
  [Spectronaut_HeLa6Mix_Data.rda](https://github.com/uconn-scs/msDiaLogue/blob/main/data/Spectronaut_HeLa6Mix_Data.rda)
  or a `.RData` file), first load the data file directly, then specify
  the loaded object as the `dataSet` argument.

### 2. Filters out identified proteins that exhibit `NaN` quantitative values

`NaN`, which stands for “Not a Number,” can be found in the
`PG.Quantity` column for proteins that were identified by MS and MS/MS
evidence in the raw data, but all peptides from that protein lack an
associated integrated peak area or intensity. This usually occurs in low
abundance peptides that exhibit intensities close to the limit of
detection resulting in poor signal-to-noise (S/N) and/or when there is
interference from other co-eluting peptide ions with very similar or
identical m/z values that lead to difficulty in parsing out individual
intensity profiles.

### 3. Applies a unique peptides per protein filter

General practice in the proteomics field is to filter out proteins which
were identified on the basis of a single peptide. Because approximately
1% of all identified peptides are false positive matches, it’s more
likely that 1 peptide was incorrectly identified and that protein ID is
incorrect than that, for example, 5 peptides from the same protein were
all incorrectly identified and that protein ID is incorrect. We
recommend focusing on proteins with 2 or more peptide identifications,
as these will be higher confidence. If you have a protein of interest
with only 1 peptide identified, contact [PMF
faculty](https://proteomics.uconn.edu/about-us/) and we can help you
evaluate the evidence from the raw data to determine believability.

### 4. Adds accession numbers to identified proteins without informative names

Spectronaut reports contain 4 different columns of identifying
information:

- `PG.Genes`, which is the gene name (e.g. CDK1).
- `PG.ProteinAccessions`, which is the UniProt identifier number for a
  unique entry in the online database (e.g. P06493).
- `PG.ProteinDescriptions`, which is the protein name as provided on
  UniProt (e.g. cyclin-dependent kinase 1).
- `PG.ProteinNames`, which is a concatenation of an identifier and the
  species (e.g. CDK1_HUMAN).

Every entry in [UniProt](https://www.uniprot.org/) will have an
accession number, but may not have all of the other identifiers, due to
incomplete annotation. Because [UniProt](https://www.uniprot.org/)
includes entries for fragments of proteins and some proteins entries are
redundant, a peptide can match to multiple entries for the same protein,
which generates multiple possible identifiers in Spectronaut. Further,
the `ProteinNames` entry in Spectronaut can switch formats: the
preference is accession number and species, but can also be gene name
and species instead.

This option tells msDiaLogue to substitute the accession number for an
identifier if it tries to pull an identifier from a column with no
information.

**Note:** Not all proteins can be identified unambiguously. In many
cases, the identified peptides can be found in multiple protein
sequences, which yields a protein group or protein cluster rather than a
single protein identification. When this happens, the accession numbers
for all potential matches are concatenated into one string, separated by
periods. When you see long strings of multiple identifiers later in your
data processing, this is why. Spectronaut sorts these alphanumerically,
so you should not assume that the first protein in the list is most
likely to be correct (other search algorithms such as MaxQuant, which is
used in [PMF](https://proteomics.uconn.edu/) for most Scaffold-based
results, do rank protein cluster IDs by likelihood of correctness).

### 5. Saves a document to your working directory with all filtered out data, if desired

If `saveRm = TRUE`, the data removed in step 2
(`preprocess_filterNaN.csv`) and step 3 (`preprocess_filterUnique.csv`)
will be saved in the current working directory.

As part of the
[`preprocessing()`](https://uconn-scs.github.io/msDiaLogue/reference/preprocessing.md),
a histogram of \\log_2\\-transformed protein abundances is provided.
This is a helpful way to confirm that the data have been read in
correctly, and there are no issues with the numerical values of the
protein abundances. Ideally, this histogram will appear fairly
symmetrical (bell-shaped) without too much skew towards smaller or
larger values.

[Next
→](https://uconn-scs.github.io/msDiaLogue/articles/transformation.md)
