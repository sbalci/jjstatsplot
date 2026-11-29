# Exploring Relationships with Scatter Plots

This guide demonstrates how to examine bivariate continuous associations
using `jjscatterstats`.

## Clinical Scenario

Using the bundled `histopathology` dataset, we examine the correlation
between two continuous measurements (`MeasurementA` and `MeasurementB`),
both overall and stratified by study group (`Group`).

## Step 1: Analysis in jamovi

1.  Load `histopathology` into jamovi.
2.  From the ribbon, select **JJStatsPlot -\> Continuous vs Continuous
    -\> Scatter Plot**.
3.  Assign `MeasurementA` to **X-Axis Variable (`dep`)** and
    `MeasurementB` to **Y-Axis Variable (`group`)**.
4.  Optionally assign `Group` to **Split By (`grvar`)** to evaluate the
    association separately within each subgroup.

## Step 2: Equivalent R Code

``` r

data("histopathology", package = "jjstatsplot")

# Overall Pearson correlation with marginal histograms
jjscatterstats(
  data = histopathology,
  dep = "MeasurementA",
  group = "MeasurementB",
  typestatistics = "parametric",
  conflevel = 0.95,
  marginal = TRUE,
  resultssubtitle = TRUE,
  mytitle = "Measurement A vs Measurement B",
  xtitle = "Measurement A",
  ytitle = "Measurement B"
)

# Grouped robust (percentage-bend) correlation by study group
jjscatterstats(
  data = histopathology,
  dep = "MeasurementA",
  group = "MeasurementB",
  grvar = "Group",
  typestatistics = "robust",
  resultssubtitle = TRUE
)
```

## Interpreting the Statistical Paradigm

- **Parametric**: Pearson product-moment correlation $`r`$ with
  Fisher-$`z`$ confidence interval and OLS regression line.
- **Nonparametric**: Spearman rank correlation $`\rho`$ (including exact
  log-space permutation $`p`$-values for tied perfect correlations).
- **Robust**: Percentage-bend correlation resistant to bivariate
  outliers, with seeded bootstrap confidence intervals synchronized
  across single and grouped panels.
- **Bayesian**: Bayesian Pearson correlation reporting
  $`\log_e(\mathrm{BF}_{01})`$, posterior median $`\hat{\rho}`$, and
  highest density credible interval (HDI).
