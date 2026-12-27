# jjcorrmat: Comprehensive Correlation Matrix Analysis

## Overview

[`jjcorrmat()`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md)
displays a matrix for all observations or one per group (`grvar`).
jjstatsplot computes the coefficients and uncertainty estimates. The
plot uses `ggcorrplot` to display rounded values. Check the table for
the method, sample size and interval for each pair.

## What happens when the last control drops out?

Take five complete rows with `x = 1:5`, `y = c(1, 2, 3, 5, 4)` and a
third column containing only ones. The third column cannot adjust the
relationship. Selecting partial Spearman correlation gives the
zero-order test on those same rows. The rank correlation is 0.9. Ten of
the 120 possible permutations are at least as extreme, giving a
two-sided p-value of 0.0833.

``` r

cor.test(1:5, c(1, 2, 3, 5, 4), method = "spearman", exact = TRUE)$p.value
```

    ## [1] 0.08333333

Check the retained sample before comparing a pairwise analysis with a
complete-case analysis. For Bayesian output, a missing Bayes factor
leaves the evidence threshold unevaluated for that pair. A posterior
interval cannot supply the missing factor. See [R correlation
tests](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/cor.test.html).

## Try the saved matrices in jamovi

Open **Scatter plots and correlation matrices** in the Data Library
(`jjstatsplot_relationships.omv`). Compare **Marker score** with
**Specimen volume** in the Pearson and Spearman matrices. Both include
**Turnaround hours** as a third variable and use Holm adjustment across
three pairs. Compare the coefficients, then the adjusted p-values. A
crossed cell leaves uncertainty about the association.

In **Winsorized partial matrix**, find the warning about **Sparse
score**. After 20% Winsorization this variable is constant, so it cannot
serve as a control. The remaining three variables yield three partial
correlations. For the same pair as above, **Turnaround hours** is the
control. The saved interval level also changes from 95% to 90%. To
isolate the effect of adjustment, toggle **Partial correlations** in
this matrix alone.

Set **Decimal places** to zero, then restore two decimals. A coefficient
of −0.49 may print as zero, but its cell still uses the underlying sign
and magnitude. Read the table for the estimate. For perfect zero-order
Spearman correlations the test counts possible extreme rank arrangements
and leaves interval limits unavailable.

## Key Features

- **Multiple correlation methods**: Parametric (Pearson), nonparametric
  (Spearman), robust (20% Winsorized Pearson), and Bayesian (Pearson
  with Bayes factor)
- **Grouped analysis**: Create separate correlation matrices for
  different groups
- **Partial correlations** (`partial = TRUE`, 3+ variables) and listwise
  or pairwise missing-data handling (`naHandling`)
- **Comprehensive visualization**: High-quality correlation plots with
  statistical annotations

## Installation and Setup

``` r

# install.packages("remotes"); remotes::install_github("sbalci/jjstatsplot")
library(jjstatsplot)
library(ggplot2)
```

## Quick Start

### Basic Correlation Matrix

``` r

# Example data ship with jjstatsplot
data("jjcorrmat_test", package = "jjstatsplot")

# Basic correlation matrix
result <- jjcorrmat(
  data = jjcorrmat_test,
  dep = c("ki67_index", "mitotic_count", "necrosis_percent", "tumor_size"),
  typestatistics = "parametric"
)

# View the plot
result$plot
```

### Grouped Correlation Matrix

``` r

# Grouped correlation matrix by tumor stage
result_grouped <- jjcorrmat(
  data = jjcorrmat_test,
  dep = c("ki67_index", "mitotic_count", "necrosis_percent"),
  grvar = "tumor_stage",
  typestatistics = "nonparametric"
)

# View the grouped plot
result_grouped$plot2
result_grouped$table$asDF
```

With **Split By**, check the method within each group. If only two
variables retain variation in one group, that group can fall back to a
zero-order correlation while others still report partial correlations.
The completion notice and analysis summary count each type separately
when this happens. Use the method column and subgroup warning to
identify which pairs underwent adjustment. A comparison between a
zero-order and a partial coefficient also changes the adjustment
variables.

## Function Parameters

### Core Parameters

- **`data`**: Input data frame containing the variables to analyze
- **`dep`**: List of continuous variables for correlation analysis (must
  be numeric)
- **`grvar`**: Optional grouping variable for creating separate
  correlation matrices
- **`typestatistics`**: Type of correlation analysis to perform

### Statistical Methods

The `typestatistics` parameter supports four different approaches:

1.  **“parametric”** (default): Pearson product-moment correlation
    - Measures linear association; its p-values/CIs assume approximate
      bivariate normality
    - Sensitive to outliers
2.  **“nonparametric”**: Spearman’s rank correlation
    - Rank-based; no normality assumption
    - Less sensitive to outliers than Pearson
    - Captures monotonic relationships
3.  **“robust”**: 20% Winsorized Pearson correlation
    - The most extreme 20% of values in each tail are pulled in (not
      removed) before computing Pearson’s r
    - Less influenced by outliers and heavy tails
    - Matches
      [`WRS2::wincor()`](https://rdrr.io/pkg/WRS2/man/pbcor.html);
      confidence intervals use a seeded percentile bootstrap
      (`bayesseed`)
4.  **“bayes”**: Bayesian Pearson correlation
    - Reports the posterior median and BF10 (evidence for a correlation
      relative to none; BF01 = 1/BF10)
    - Uses a fixed default prior (shifted Beta(1.414, 1.414),
      i.e. rscale = 0.707); user priors are not supported
    - Results come from MCMC sampling, so `bayesseed` fixes them

## Advanced Usage Examples

### Multiple Statistical Methods

``` r

# Compare different correlation methods
methods <- c("parametric", "nonparametric", "robust", "bayes")
variables <- c("ki67_index", "mitotic_count", "necrosis_percent")

results <- list()
for (method in methods) {
  results[[method]] <- do.call(jjcorrmat, list(
    data = jjcorrmat_test,
    dep = variables,
    typestatistics = method
  ))
}

# Each result contains the correlation matrix plot
# results$parametric$plot
# results$nonparametric$plot
# etc.
```

### Clinical Research Example

``` r

# Analyze pathology marker correlations
biomarkers <- c("ki67_index", "mitotic_count", "necrosis_percent", "tumor_size", "age")

# Overall correlation matrix
overall_corr <- do.call(jjcorrmat, list(
  data = jjcorrmat_test,
  dep = biomarkers,
  typestatistics = "parametric"
))

# Stratified by tumor stage
stratified_corr <- do.call(jjcorrmat, list(
  data = jjcorrmat_test,
  dep = biomarkers,
  grvar = "tumor_stage",
  typestatistics = "parametric"
))

# Rank-based correlations across tumor stages
stage_corr <- jjcorrmat(
  data = jjcorrmat_test,
  dep = biomarkers[1:4],  # Exclude age for clarity
  grvar = "tumor_stage",
  typestatistics = "nonparametric"
)
```

## Data Requirements

### Input Data Structure

The input data should be a data frame with:

- **Continuous variables**: Numeric columns for correlation analysis
- **Grouping variables**: Factor or character columns for stratified
  analysis
- For zero-order correlations, `naHandling = "listwise"` (default) uses
  rows complete on all selected variables. With `"pairwise"`, each pair
  uses its own complete rows. Partial correlations require complete rows
  across the selected variables under either setting.

### Example Data Structure

``` r

# Structure of the example data
str(jjcorrmat_test)

# Variables: patient_id, tumor_size, ki67_index, mitotic_count,
# necrosis_percent, age, bmi (numeric) and tumor_stage (factor)
```

## Best Practices

### Variable Selection

1.  **Choose appropriate variables**: Select variables that
    theoretically should be correlated
2.  **Check distributions**: Consider log transformation for skewed
    variables
3.  **Handle missing data**: Decide on complete case analysis
    vs. imputation
4.  **Sample size**: Ensure adequate sample size for stable correlations

### Statistical Method Selection

- Choose **Pearson** to measure linear association. Check the scatter
  plot for curvature and influential points.
- Choose **Spearman** to measure monotonic association using ranks.
- Choose **robust** to measure linear association after limiting the
  influence of extreme values. Check that the variables still vary after
  Winsorization.
- Choose **Bayesian** to quantify evidence for or against a Pearson
  correlation under the stated prior.

### Interpretation Guidelines

- **Correlation magnitude**: The output uses the descriptive Mukaka
  bands for $`|r|`$. Values below 0.30 are negligible, 0.30 to below
  0.50 are weak, 0.50 to below 0.70 are moderate, 0.70 to below 0.90 are
  strong, and 0.90 or above are very strong.
- **Evidence and clinical importance**: Assess the coefficient and its
  interval alongside the adjusted p-value or the Bayes factor. Clinical
  importance requires a criterion justified for the outcome and
  population. With a Bayesian analysis, the Bayes factor addresses zero
  correlation versus a two-sided alternative. The posterior and its
  interval describe direction and magnitude.
- **Covariates**: `partial = TRUE` adjusts each pair for the other
  retained variables. The result may still reflect omitted or
  mismeasured confounders and does not establish causation.
- **Sample and multiplicity**: Listwise deletion uses common complete
  rows. Pairwise deletion can give a different sample size for each
  pair. Partial correlations require complete cases across all selected
  variables. Matrix p-values are adjusted with `padjustmethod` (Holm by
  default) within each displayed group. A direct contrast is needed to
  infer that correlations differ between groups.

## Troubleshooting

### Common Issues

1.  **“Data contains no complete rows after filtering”**
    - Check for missing values in your variables
    - Ensure at least some complete cases exist
2.  **No plot generated**
    - Verify that you have at least 2 continuous variables
    - Check that variables are properly formatted as numeric
3.  **Slow performance**
    - Bayesian and robust (bootstrap CI) methods are slower
    - For very large datasets, consider sampling

### Error Messages

``` r

# Example error handling
tryCatch({
  result <- jjcorrmat(
    data = my_data,
    dep = c("var1", "var2"),
    typestatistics = "parametric"
  )
}, error = function(e) {
  message("Error in correlation analysis: ", e$message)
  message("Check your data structure and variable types")
})
```

## Technical Details

### Underlying Functions

The `jjcorrmat` function is built on:

- **ggcorrplot::ggcorrplot**: Draws each correlation matrix (one per
  `grvar` level in grouped mode)
- **jjstatsplot’s correlation engine**: coefficients, p-values and CIs
  (Pearson as
  [`stats::cor.test()`](https://rdrr.io/r/stats/cor.test.html), Spearman
  with AS 89 p-values, 20% Winsorized Pearson as
  [`WRS2::wincor()`](https://rdrr.io/pkg/WRS2/man/pbcor.html) with a
  seeded bootstrap CI, exact partial-correlation degrees of freedom)
- **BayesFactor** and **parameters**: Bayes factors, posterior medians
  and HDI credible intervals for the Bayesian method
- **jmvcore**: For data handling

## Conclusion

Report the method, complete sample size, adjustment variables, interval
level and multiplicity correction for each comparison of interest. A
large correlation between measurements does not establish that the two
methods agree.

## Session Information

``` r

sessionInfo()
```

    ## R version 4.6.2 (2026-10-29)
    ## Platform: x86_64-pc-linux-gnu
    ## Running under: Ubuntu 26.04.1 LTS
    ## 
    ## Matrix products: default
    ## BLAS:   /usr/lib/x86_64-linux-gnu/openblas-pthread/libblas.so.3 
    ## LAPACK: /usr/lib/x86_64-linux-gnu/openblas-pthread/libopenblasp-r0.3.32.so;  LAPACK version 3.12.0
    ## 
    ## locale:
    ##  [1] LC_CTYPE=C.UTF-8       LC_NUMERIC=C           LC_TIME=C.UTF-8       
    ##  [4] LC_COLLATE=C.UTF-8     LC_MONETARY=C.UTF-8    LC_MESSAGES=C.UTF-8   
    ##  [7] LC_PAPER=C.UTF-8       LC_NAME=C              LC_ADDRESS=C          
    ## [10] LC_TELEPHONE=C         LC_MEASUREMENT=C.UTF-8 LC_IDENTIFICATION=C   
    ## 
    ## time zone: UTC
    ## tzcode source: system (glibc)
    ## 
    ## attached base packages:
    ## [1] stats     graphics  grDevices utils     datasets  methods   base     
    ## 
    ## loaded via a namespace (and not attached):
    ##  [1] digest_0.6.39     desc_1.4.3        R6_2.6.1          fastmap_1.2.0    
    ##  [5] xfun_0.64         cachem_1.1.0      knitr_1.53        htmltools_0.5.9  
    ##  [9] rmarkdown_2.33    lifecycle_1.0.5   cli_3.6.6         sass_0.5.0       
    ## [13] pkgdown_2.2.1     textshaping_1.1.0 jquerylib_0.1.4   systemfonts_1.3.6
    ## [17] compiler_4.6.2    tools_4.6.2       ragg_1.6.0        bslib_0.12.0     
    ## [21] evaluate_1.0.5    yaml_2.3.12       otel_0.3.0        jsonlite_2.1.0   
    ## [25] rlang_1.3.0       fs_2.1.0          htmlwidgets_1.6.4
