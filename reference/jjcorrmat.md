# Correlation Matrix

Correlation matrix analysis and visualization supporting zero-order and
partial Pearson, Spearman, 20 percent Winsorized Pearson, and Bayesian
correlations, with optional subgroup stratification and multiplicity
adjustment.

## Usage

``` r
jjcorrmat(
  data,
  dep,
  grvar = NULL,
  typestatistics = "parametric",
  bayesseed = 20250101,
  matrixtype = "upper",
  matrixmethod = "square",
  siglevel = 0.05,
  conflevel = 0.95,
  padjustmethod = "holm",
  k = 2,
  partial = FALSE,
  naHandling = "listwise",
  lowcolor = "#E69F00",
  midcolor = "white",
  highcolor = "#009E73",
  originaltheme = FALSE,
  title = "",
  subtitle = "",
  caption = "",
  showexplanations = FALSE,
  plotwidth = 600,
  plotheight = 450
)
```

## Arguments

- data:

  The data as a data frame.

- dep:

  List of continuous variables for which the correlation matrix will be
  computed and visualized. All variables must be numeric.

- grvar:

  Optional grouping variable to create separate correlation matrices for
  each level of the grouping variable.

- typestatistics:

  Type of correlation analysis to perform. 'parametric' uses Pearson
  correlation, 'nonparametric' uses Spearman's rho, 'robust' uses
  Winsorized Pearson correlation (the most extreme 20 percent of
  observations in each tail are pulled in rather than removed), 'bayes'
  reports the median posterior estimate and BF10.

- bayesseed:

  Seed for the Bayesian sampler. The Bayes factor and the median
  posterior estimate come from an MCMC draw, so a fixed seed keeps the
  table, the plot and repeat runs identical. Change it to confirm the
  result is stable across draws.

- matrixtype:

  Display upper triangular, lower triangular or full matrix.

- matrixmethod:

  The visualization method of correlation matrix to be used.

- siglevel:

  Significance level for marking correlations as insignificant.

- conflevel:

  Level for the interval estimate. For the parametric, nonparametric and
  robust methods this is a confidence interval; for the Bayesian method
  it is a credible interval drawn from the posterior.

- padjustmethod:

  Adjustment method for multiple comparisons.

- k:

  Number of decimal places for the correlation coefficients printed
  inside the plot. The correlation table is formatted by jamovi and is
  not affected.

- partial:

  Compute partial correlations instead of zero-order correlations.
  Partial correlations control for all other variables in the analysis.

- naHandling:

  Choose how missing values are handled. Listwise drops rows with
  missing values in selected variables; pairwise uses available data for
  each pair.

- lowcolor:

  Color for low (negative) correlation values.

- midcolor:

  Color for mid (zero) correlation values.

- highcolor:

  Color for high (positive) correlation values.

- originaltheme:

  Use the original ggstatsplot theme rather than jamovi's default.

- title:

  Title for the correlation matrix plot.

- subtitle:

  Subtitle for the correlation matrix plot.

- caption:

  Caption for the correlation matrix plot.

- showexplanations:

  Show detailed explanations of the analysis, including assumptions,
  interpretation, and a copy-ready report.

- plotwidth:

  Width of the correlation matrix plot in pixels. Default is 600.

- plotheight:

  Height of the correlation matrix plot in pixels. Default is 450.

## Value

A results object containing:

|                          |     |     |     |     |          |
|--------------------------|-----|-----|-----|-----|----------|
| `results$todo`           |     |     |     |     | a html   |
| `results$warnings`       |     |     |     |     | a html   |
| `results$interpretation` |     |     |     |     | a html   |
| `results$about`          |     |     |     |     | a html   |
| `results$summary`        |     |     |     |     | a html   |
| `results$assumptions`    |     |     |     |     | a html   |
| `results$plot2`          |     |     |     |     | an image |
| `results$plot`           |     |     |     |     | an image |
| `results$table`          |     |     |     |     | a table  |

Tables can be converted to data frames with `asDF` or
[`as.data.frame`](https://rdrr.io/r/base/as.data.frame.html). For
example:

`results$table$asDF`

`as.data.frame(results$table)`

## Examples

``` r
# \donttest{
# Load example data
data("mtcars")

# Basic Pearson correlation matrix with Holm multiplicity adjustment
jjcorrmat(
  data = mtcars,
  dep = c("mpg", "hp", "wt", "qsec"),
  typestatistics = "parametric"
)
#> 
#>  CORRELATION MATRIX
#> 
#>  You have selected to use a correlation matrix to compare continuous
#>  variables.
#> 
#>  <div style='margin: 10px 0;'><div style='background-color: rgba(33,
#>  163, 188, 0.21); border-left: 4px solid #0c5460; padding: 10px;
#>  margin: 5px 0; border-radius: 4px; color: inherit;'><strong
#>  style='color: inherit;'> INFO: <span style='color: inherit;'>Computed
#>  6 zero-order Pearson correlations of 4 variables.
#> 
#>  Correlation Table                                                                                                         
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Variable 1    Variable 2    N     Coefficient    Lower       Upper      p         p (adjusted)    Method                
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    mpg           hp            32        -0.7762    -0.88527    -0.5861    < .001          < .001    Pearson correlation   
#>    mpg           wt            32        -0.8677    -0.93383    -0.7441    < .001          < .001    Pearson correlation   
#>    mpg           qsec          32         0.4187     0.08195     0.6696      .017            .034    Pearson correlation   
#>    hp            wt            32         0.6587     0.40251     0.8193    < .001          < .001    Pearson correlation   
#>    hp            qsec          32        -0.7082    -0.84760    -0.4774    < .001          < .001    Pearson correlation   
#>    wt            qsec          32        -0.1747    -0.49335     0.1853      .339            .339    Pearson correlation   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. <b>p (adjusted)</b> applies the Holm correction across pairwise tests within each split panel (not across
#>    panels). This is the p-value the plot uses to mark cells as non-significant at 0.05.
#> 


# Partial Spearman correlation matrix with circle display
jjcorrmat(
  data = mtcars,
  dep = c("mpg", "hp", "wt", "qsec", "disp"),
  typestatistics = "nonparametric",
  partial = TRUE,
  matrixtype = "lower",
  matrixmethod = "circle",
  padjustmethod = "bonferroni",
  k = 3,
  title = "Motor Trend Partial Correlations"
)
#> 
#>  CORRELATION MATRIX
#> 
#>  You have selected to use a correlation matrix to compare continuous
#>  variables.
#> 
#>  <div style='margin: 10px 0;'><div style='background-color: rgba(33,
#>  163, 188, 0.21); border-left: 4px solid #0c5460; padding: 10px;
#>  margin: 5px 0; border-radius: 4px; color: inherit;'><strong
#>  style='color: inherit;'> INFO: <span style='color: inherit;'>Computed
#>  10 partial Spearman correlations of 5 variables.
#> 
#>  Correlation Table                                                                                                                  
#>  ────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Variable 1    Variable 2    N     Coefficient    Lower      Upper       p         p (adjusted)    Method                         
#>  ────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    mpg           hp            32       -0.46766    -0.7177    -0.11086      .011            .105    Partial Spearman correlation   
#>    mpg           wt            32       -0.33424    -0.6312     0.04811      .076            .764    Partial Spearman correlation   
#>    mpg           qsec          32       -0.02662    -0.3989     0.35322      .891           1.000    Partial Spearman correlation   
#>    mpg           disp          32       -0.26574    -0.5837     0.12285      .164           1.000    Partial Spearman correlation   
#>    hp            wt            32        0.23041    -0.1597     0.55830      .229           1.000    Partial Spearman correlation   
#>    hp            qsec          32       -0.62962    -0.8132    -0.33197    < .001            .003    Partial Spearman correlation   
#>    hp            disp          32        0.01653    -0.3620     0.39041      .932           1.000    Partial Spearman correlation   
#>    wt            qsec          32        0.58254     0.2641     0.78644    < .001            .009    Partial Spearman correlation   
#>    wt            disp          32        0.56996     0.2465     0.77915      .001            .012    Partial Spearman correlation   
#>    qsec          disp          32       -0.30377    -0.6103     0.08189      .109           1.000    Partial Spearman correlation   
#>  ────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. <b>p (adjusted)</b> applies the Bonferroni correction across pairwise tests within each split panel (not across
#>    panels). This is the p-value the plot uses to mark cells as non-significant at 0.05. Spearman confidence intervals use the
#>    Fieller, Hartley & Pearson (1957) approximation; zero-order p-values use the exact distribution when untied (n <= 1290) and
#>    exact permutation at tied |rho| = 1.
#> 


# Grouped 20 percent Winsorized robust correlation matrix
mtcars_g <- mtcars
mtcars_g$cyl <- factor(mtcars_g$cyl)
jjcorrmat(
  data = mtcars_g,
  dep = c("mpg", "hp", "wt", "qsec"),
  grvar = "cyl",
  typestatistics = "robust",
  siglevel = 0.01
)
#> 
#>  CORRELATION MATRIX
#> 
#>  You have selected to use a correlation matrix to compare continuous
#>  variables.
#> 
#>  <div style='margin: 10px 0;'><div style='background-color: rgba(255,
#>  202, 33, 0.23); border-left: 4px solid #ff9800; padding: 10px; margin:
#>  5px 0; border-radius: 4px; color: inherit;'><strong style='color:
#>  inherit;'> STRONG WARNING: <span style='color: inherit;'>Small sample
#>  size in subgroup(s): 4 (n = 11), 6 (n = 7), 8 (n = 14). Correlations
#>  with n < 20 may be unreliable. Consider collecting more data or
#>  interpreting subgroup results cautiously.<div style='background-color:
#>  rgba(33, 163, 188, 0.21); border-left: 4px solid #0c5460; padding:
#>  10px; margin: 5px 0; border-radius: 4px; color: inherit;'><strong
#>  style='color: inherit;'> INFO: <span style='color: inherit;'>Computed
#>  18 zero-order Winsorized Pearson correlations of 4 variables.
#> 
#>  Correlation Table                                                                                                                           
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Variable 1    Variable 2    N     Coefficient    Lower       Upper      p       p (adjusted)    Method                            Group   
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    mpg           hp            11       -0.58845    -0.96878     0.2305    .081            .404    Winsorized Pearson correlation    4       
#>    mpg           wt            11       -0.83499    -0.97933    -0.1293    .006            .037    Winsorized Pearson correlation    4       
#>    mpg           qsec          11       -0.19512    -0.76222     0.6312    .577           1.000    Winsorized Pearson correlation    4       
#>    hp            wt            11        0.37266    -0.57199     0.9309    .282            .941    Winsorized Pearson correlation    4       
#>    hp            qsec          11       -0.21579    -0.85425     0.6077    .537           1.000    Winsorized Pearson correlation    4       
#>    wt            qsec          11        0.41000    -0.28527     0.8858    .235            .941    Winsorized Pearson correlation    4       
#>    mpg           hp             7       -0.51680    -1.00000     0.9225    .270           1.000    Winsorized Pearson correlation    6       
#>    mpg           wt             7       -0.72258    -1.00000     0.6741    .101            .507    Winsorized Pearson correlation    6       
#>    mpg           qsec           7       -0.50027    -0.98970     0.8872    .287           1.000    Winsorized Pearson correlation    6       
#>    hp            wt             7        0.23566    -0.97853     0.9055    .625           1.000    Winsorized Pearson correlation    6       
#>    hp            qsec           7       -0.08120    -0.99788     0.7338    .867           1.000    Winsorized Pearson correlation    6       
#>    wt            qsec           7        0.89097    -0.35583     1.0000    .022            .132    Winsorized Pearson correlation    6       
#>    mpg           hp            14       -0.59190    -0.83196     0.1478    .035            .173    Winsorized Pearson correlation    8       
#>    mpg           wt            14       -0.53741    -0.92531     0.4349    .058            .233    Winsorized Pearson correlation    8       
#>    mpg           qsec          14        0.11877    -0.73567     0.6254    .689           1.000    Winsorized Pearson correlation    8       
#>    hp            wt            14        0.15384    -0.62159     0.7891    .604           1.000    Winsorized Pearson correlation    8       
#>    hp            qsec          14       -0.71185    -0.95522     0.4384    .008            .048    Winsorized Pearson correlation    8       
#>    wt            qsec          14        0.51958    -0.01873     0.8321    .068            .233    Winsorized Pearson correlation    8       
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Random seed: 20250101
#>    Note. <b>p (adjusted)</b> applies the Holm correction across pairwise tests within each split panel (not across panels). This is the
#>    p-value the plot uses to mark cells as non-significant at 0.01. Winsorized Pearson (20% per tail) uses Wilcox's (2012) effective
#>    degrees of freedom (df = h - 2, reduced by control variables when partial) and seeded percentile bootstrap confidence intervals (599
#>    resamples).
#> 

# }
```
