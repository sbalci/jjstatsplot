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
if (FALSE) { # \dontrun{
# Load example data
data("mtcars")

# Basic Pearson correlation matrix with Holm multiplicity adjustment
jjcorrmat(
  data = mtcars,
  dep = c("mpg", "hp", "wt", "qsec"),
  typestatistics = "parametric"
)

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
} # }
```
