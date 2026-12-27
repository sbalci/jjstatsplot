# Raincloud Plots with raincloud

## Overview

[`raincloud()`](https://www.serdarbalci.com/jjstatsplot/reference/raincloud.md)
combines half-density violins, box plots, and raw observations in a
single figure, paired with native tables for descriptive statistics,
Shapiro–Wilk normality checks, outlier detection, overall group
comparisons, and adjusted pairwise post-hoc tests.

### Example

``` r

library(jjstatsplot)

res <- raincloud(
  data = iris,
  dep_var = "Sepal.Width",
  group_var = "Species",
  plot_theme = "jamovi",
  show_statistics = TRUE,
  normality_test = TRUE,
  comparison_test = TRUE,
  comparison_method = "auto",
  adjust_method = "holm"
)

res$statistics$asDF
#>                   group  n  mean median        sd     mad   iqr min max
#> "setosa"         setosa 50 3.428    3.4 0.3790644 0.37065 0.475 2.3 4.4
#> "versicolor" versicolor 50 2.770    2.8 0.3137983 0.29652 0.475 2.0 3.4
#> "virginica"   virginica 50 2.974    3.0 0.3224966 0.29652 0.375 2.2 3.8
#>                 skewness kurtosis
#> "setosa"      0.03992109 3.744222
#> "versicolor" -0.35186750 2.551728
#> "virginica"   0.35487781 3.519766
res$comparison$asDF
#>               method statistic df1 df2            p
#> "test" one-way ANOVA  49.16004   2 147 4.492017e-17
```

### Key Features

- Independent toggling of violin, box plot, and dot layers (component
  size controls enable automatically with their parent layer).
- Optional log transformation (`log_transform = TRUE`) and effect sizes
  (`effect_size = TRUE`).
- Near-cutoff p-values retain extra decimal places so rounding never
  contradicts significance statements.
- For repeated-measures/longitudinal raincloud plots with change scores
  and responder analysis, use
  [`advancedraincloud()`](https://www.serdarbalci.com/jjstatsplot/reference/advancedraincloud.md).

### Check within-group variation

Three groups containing only 1s, only 2s and only 3s have different
means but zero pooled residual variance. The ordinary ANOVA denominator
is zero. Read the summaries without an F test or pooled contrasts. If
only one group is constant, other groups can supply positive pooled
variation. Welch’s procedure has different variance requirements.

### Menu Path in jamovi

**JJStatsPlot → Categorical vs Continuous → Raincloud Plot**
