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
3.  Assign `MeasurementA` to **X-Axis** (`dep`) and `MeasurementB` to
    **Y-Axis** (`group`).
4.  Optionally assign `Group` to **Split By (Optional)** (`grvar`) to
    evaluate the association separately within each subgroup.

## Step 2: Equivalent R Code

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
\
`# Overall Pearson correlation with marginal histograms`\
[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"MeasurementA"``,`\
`  group ``=`` ``"MeasurementB"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  conflevel ``=`` ``0.95``,`\
`  marginal ``=`` ``TRUE``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Measurement A vs Measurement B"``,`\
`  xtitle ``=`` ``"Measurement A"``,`\
`  ytitle ``=`` ``"Measurement B"`\
`)`\
\
`# Grouped robust (20% Winsorized) correlation by study group`\
[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"MeasurementA"``,`\
`  group ``=`` ``"MeasurementB"``,`\
`  grvar ``=`` ``"Group"``,`\
`  typestatistics ``=`` ``"robust"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

## Interpreting the Statistical Paradigm

- **Parametric**: Pearson product-moment correlation $`r`$ with a
  Fisher-$`z`$ confidence interval. The optional fitted line uses a
  separate regression setting.
- **Nonparametric**: Spearman rank correlation $`\rho`$ (including exact
  log-space permutation $`p`$-values for tied perfect correlations).
- **Robust**: 20% Winsorized Pearson correlation, resistant to marginal
  outliers, with seeded bootstrap confidence intervals synchronized
  across single and grouped panels.
- **Bayesian**: Bayesian Pearson correlation reporting
  $`\log_e(\mathrm{BF}_{01})`$, posterior median $`\hat{\rho}`$, and
  highest density credible interval (HDI).

The optional ggpubr panel has a separate correlation-method selector.
When you choose Spearman in both panels, the annotations use the same
inference for the same observations, including the exact permutation
test for perfectly aligned tied ranks.

Use the scatter plot and interval to assess the direction, possible
nonlinearity, and uncertainty of the association. If you split by a
group, the panel tests address association within each group. Comparing
those separate $`p`$-values does not test a difference between
correlations.
