# Dot Chart (Summary vs Reference Value)

Compares equally weighted group summaries with a reference value.

## Usage

``` r
jjdotchart(
  data,
  dep = NULL,
  group = NULL,
  grvar = NULL,
  testvalue = 0,
  typestatistics = "parametric",
  conflevel = 0.95,
  k = 2,
  trimprop = 0.2,
  bfprior = 0.707,
  nboot = 200,
  ciresamples = 2000,
  mapresamples = 500,
  resultssubtitle = TRUE,
  showSummaryTable = TRUE,
  showWeightedTable = FALSE,
  centralityplotting = FALSE,
  centralitytype = "parametric",
  originaltheme = FALSE,
  mytitle = "",
  xtitle = "",
  ytitle = "",
  plotwidth = 650,
  plotheight = 450,
  seed = 20250101
)
```

## Arguments

- data:

  The data as a data frame.

- dep:

  The continuous variable to summarize across complete finite
  observations within each group. Each group is reduced to one point on
  the chart - its mean, median, 20 percent trimmed mean, or kernel mode,
  matching the Type of statistic selected below.

- group:

  The clustering or unit variable (for example laboratory, center, or
  rater). Every observed non-missing level contributes one equally
  weighted point (weight 1/k), and the number of groups k is the sample
  size of the one-sample test.

- grvar:

  Optional stratification variable producing a separate dot chart and
  separate per-stratum one-sample test (sample size k_s groups within
  each stratum) for each non-missing level, without removing rows that
  are missing only Split By from the unstratified table and chart.

- testvalue:

  The target benchmark value that the k group summaries are tested
  against (for example an upper limit of normal, a target turnaround
  time, or an external calibration standard). Replace the default of 0
  whenever 0 is not a meaningful clinical benchmark on the scale of your
  measurement, because extreme separation from 0 can make standardized
  effect-size intervals non-estimable.

- typestatistics:

  Selects both the within-group summary and the one-sample test across
  the k group summaries: Parametric uses arithmetic means (Student-t
  within-group CIs) and a one-sample t-test with Hedges' g;
  Nonparametric uses medians (B = 2000 percentile bootstrap CIs) and a
  continuity-corrected Wilcoxon signed-rank test with Fisher-z
  rank-biserial correlation; Robust uses trimmed means (20 percent by
  default) with approximate Winsorized-t within-group CIs (trimse) and
  Wilcox's bootstrapped trimmed-mean t-test (nboot = 200, Phipson-Smyth
  bounded p-values); Bayesian uses 1024-grid Sheather-Jones kernel modes
  (B = 500 percentile bootstrap CIs) and a Cauchy-JZS Bayes factor
  t-test (r = 0.707, where positive log_e(BF_01) favors the Reference
  Value null). Equal maxima at separated peaks leave the group mode and
  benchmark unavailable.

- conflevel:

  Confidence (or credible) level for the within-group error bars in the
  chart and Group Summaries table, and for the interval in the plot
  subtitle (0.95 gives 95 percent intervals). The subtitle interval is
  for Hedges' g (parametric), the rank-biserial correlation
  (nonparametric), the trimmed mean of the group summaries (robust) or
  the posterior difference (Bayesian).

- k:

  Number of decimal places for the statistics annotated on the plot
  subtitle and optional centrality label. Table cell rounding follows
  jamovi's global Results number-format setting.

- trimprop:

  Symmetric tail-trimming proportion (0.05 to 0.40 per tail; default
  0.20 for 20 percent trimmed means) used in Robust mode for
  within-group trimmed means, approximate Winsorized-t intervals, the
  bootstrapped trimmed-mean test, and the optional trimmed-mean center
  line. Within-group intervals use the trimse approximation with the
  requested proportion, even when rounding leaves no values to trim.

- bfprior:

  Scale parameter r (0.10 to 2.00; default 0.707 = sqrt(2)/2 medium
  prior) of the zero-centered Cauchy Jeffreys-Zellner-Siow prior on
  standardized effect size in Bayesian mode.

- nboot:

  Number of percentile-t bootstrap resamples (100 to 5000; default 200)
  for Wilcox's one-sample trimmed-mean test across the k group summaries
  in Robust mode. Larger values refine the Phipson-Smyth lower p-value
  bound 1 / (B + 1).

- ciresamples:

  Number of within-group percentile bootstrap resamples (200 to 10000;
  default 2000) used to form group-median confidence intervals and
  bootstrap standard errors in Nonparametric mode.

- mapresamples:

  Number of within-group percentile bootstrap resamples (100 to 5000;
  default 500) used to form Sheather-Jones kernel mode intervals and
  bootstrap standard errors in Bayesian mode.

- resultssubtitle:

  Show the one-sample test result against the Reference Value as the
  plot subtitle.

- showSummaryTable:

  Show the per-group audit table behind the chart: complete observation
  count, plotted group summary (dynamically titled Mean, Median, Trimmed
  mean, or kernel mode), raw within-group SD, within-group confidence
  limits matching the plotted error bars, and signed difference from the
  Reference Value.

- showWeightedTable:

  Display a companion sensitivity table comparing the unweighted group
  mean (equal weight 1/k per group) against a caseload-weighted
  cluster-robust estimate (weights n_g / N with CR1 cluster sandwich SE)
  and a DerSimonian-Laird random-effects precision-weighted estimate
  (inverse-variance weights incorporating between-group heterogeneity
  tau-squared and I-squared) relative to the Reference Value.

- centralityplotting:

  Draw a second solid blue vertical line at the center of the k plotted
  group summaries (distinct from the dashed red Reference Value line,
  which is always drawn and labeled in the caption).

- centralitytype:

  Which center to use for the optional second line, when 'Center line
  across plotted points' is ticked. It affects that line ONLY - the
  plotted points always follow the Type of statistic. Leave it matching
  your Type of statistic unless you have a specific reason.

- originaltheme:

  Use the original ggstatsplot theme rather than jamovi's default.

- mytitle:

  Main title for the plot. Leave blank for no title.

- xtitle:

  Label for the horizontal axis, which carries the measurement values.
  Leave blank to use the variable name.

- ytitle:

  Label for the vertical axis, which carries the group labels. Leave
  blank to use the variable name.

- plotwidth:

  Width of the plot in pixels.

- plotheight:

  Height of the plot in pixels. Increase it when there are many groups,
  since each one needs a labeled row.

- seed:

  Seed for reproducible bootstrap intervals and stochastic statistical
  methods.

## Value

A results object containing:

|                             |     |     |     |     |          |
|-----------------------------|-----|-----|-----|-----|----------|
| `results$todo`              |     |     |     |     | a html   |
| `results$summary`           |     |     |     |     | a table  |
| `results$weightsensitivity` |     |     |     |     | a table  |
| `results$plot2`             |     |     |     |     | an image |
| `results$plot`              |     |     |     |     | an image |

Tables can be converted to data frames with `asDF` or
[`as.data.frame`](https://rdrr.io/r/base/as.data.frame.html). For
example:

`results$summary$asDF`

`as.data.frame(results$summary)`
