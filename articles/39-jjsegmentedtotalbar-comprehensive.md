# Segmented Total Bar Charts with jjsegmentedtotalbar

## Overview

[`jjsegmentedtotalbar()`](https://www.serdarbalci.com/jjstatsplot/reference/jjsegmentedtotalbar.md)
creates 100% stacked composition bar charts (`plot_type = "stacked"`)
and Flerlage segmented total bars (`plot_type = "flerlage"`) with exact
percentage labels, optional counts and panels. When the Value Variable
counts cases (`y_is_count = TRUE`), it tests whether the composition
differs between categories: Pearson chi-square with Cramér’s V, an
optional Fisher’s exact test (with the conditional odds ratio and its CI
for 2 × 2 tables, naming the odds it compares), and, with a Panel
Variable, a Cochran–Mantel–Haenszel test plus one chi-square test per
panel with Holm-adjusted p-values in a footnote.

### Reading the result

**Check sparse panels.** The stratified Cochran–Mantel–Haenszel result
uses an asymptotic reference distribution. Check the expected counts
within each panel. Fisher rows describe individual two-by-two panels.
They do not replace a common association test. Report the approximation
warning with the stratified estimate. See [R stratified
tests](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/mantelhaen.test.html).

### Example

``` r

library(jjstatsplot)

d <- data.frame(
  cohort = factor(rep(c("Cohort A", "Cohort B", "Cohort C"), each = 3)),
  stage = factor(rep(c("Stage I", "Stage II", "Stage III"), times = 3)),
  count = c(18, 22, 10, 12, 20, 18, 25, 15, 10)
)

res <- jjsegmentedtotalbar(
  data = d,
  x_var = "cohort",
  y_var = "count",
  fill_var = "stage",
  y_is_count = TRUE,
  chart_style = "jamovi",
  color_palette = "clinical",
  show_plot = TRUE,
  show_percentages = TRUE,
  show_statistical_tests = TRUE
)

res$summary$asDF
#>     categories segments rows_analysed total_observations
#> "1"          3        3             9                150
#>                             chart_type
#> "1" Segmented Total Bar (100% Stacked)
res$statistical_tests$asDF
#>                    test_name statistic df    p_value cramers_v
#> "chisq" Pearson's Chi-square  9.355024  4 0.05281295 0.1765883
#>                                                                                                                                   interpretation
#> "chisq" No significant association was detected between cohort and stage (p >= 0.05); this does not establish that the variables are independent
```

### Compare workflows and sites in the jamovi Data Library

In **Categorical displays with frequency counts**, use *Workflow* for
category, *Count* for value and *Outcome* for segment. Leave **Value
Variable counts cases** enabled. The digital workflow has 36 complete
specimens out of 48 (75%). Compare the same workflow in the waffle
chart.

In **Sparse categorical tables by laboratory site**, use *Review route*
for category, *Count* for value, *Repeat stain* for segment and
*Laboratory site* for panel. Compare repeat-stain percentages **within**
each site. The absolute differences between routes are 31.5 percentage
points at Central and 38.3 at Satellite. The 41.3-point range across all
bars combines route and site differences. Read the site tests separately
from the stratified test. Enable **Clinical Summary** to see the largest
within-site difference, 38.3 percentage points. The Satellite odds ratio
interval has a small positive lower limit, about 0.0012. The table adds
precision to preserve this value.

### Notes

- Set `y_is_count = TRUE` when `y_var` contains frequency counts rather
  than continuous measurements.
- `chart_style = "jamovi"` applies jamovi’s theme while preserving your
  selected `color_palette`.
- Horizontal faceted plots keep the 0–100% value axis fixed across
  panels.
- With `exclude_missing = FALSE`, rows with a missing category, segment
  or panel are drawn as a `(Missing)` category, but they never enter a
  statistical test; a table footnote gives how many cases were left out.
- The tests use the categories in their data order, so `sort_categories`
  changes only the display.
- The **Most Variable Segment** statistic summarizes variability across
  all nonempty bars, including differences between sites.
- A bar with a zero total has undefined percentages, shown as blank
  cells. A zero count within a nonempty bar contributes 0%.
- If the stratified test is unavailable, inspect the test table for
  results from individual panels. A panel with only one observed
  category cannot support its own association test.

A Holm-adjusted p-value close to 0.05 may be shown with extra digits.
For example, 0.0498602 would round to 0.050 at three decimal places.
Compare each adjusted value in the footnote with its panel’s raw Pearson
chi-square p-value. Holm adjusts across these panel tests. Testing
whether effects differ across sites requires a separate analysis.

### Menu Path in jamovi

**JJStatsPlot → Categorical vs Categorical → Segmented Total Bar
Charts**
