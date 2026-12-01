# jjcorrmat: Comprehensive Correlation Matrix Analysis

## Overview

The `jjcorrmat` function provides a comprehensive interface for creating
correlation matrices with advanced statistical analysis capabilities. It
follows the
[`ggstatsplot::ggcorrmat()`](https://rdrr.io/pkg/ggstatsplot/man/ggcorrmat.html)
approach (coefficients from the `correlation` package, matrix drawn with
`ggcorrplot`), offering both single and grouped (`grvar`) correlation
matrix visualizations.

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

\
`# install.packages("remotes"); remotes::install_github("sbalci/jjstatsplot")`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`ggplot2`](https://ggplot2.tidyverse.org)`)`

## Quick Start

### Basic Correlation Matrix

\
`# Example data ship with the ClinicoPath umbrella package`\
`# (remotes::install_github("sbalci/ClinicoPathJamoviModule")), not with jjstatsplot`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjcorrmat_test"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Basic correlation matrix`\
`result`` ``<-`` `[`jjcorrmat`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md)`(`\
`  data ``=`` ``jjcorrmat_test``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"ki67_index"``, ``"mitotic_count"``, ``"necrosis_percent"``, ``"tumor_size"``)``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
\
`# View the plot`\
`result``$``plot`

### Grouped Correlation Matrix

\
`# Grouped correlation matrix by tumor stage`\
`result_grouped`` ``<-`` `[`jjcorrmat`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md)`(`\
`  data ``=`` ``jjcorrmat_test``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"ki67_index"``, ``"mitotic_count"``, ``"necrosis_percent"``)``,`\
`  grvar ``=`` ``"tumor_stage"``,`\
`  typestatistics ``=`` ``"nonparametric"`\
`)`\
\
`# View the grouped plot`\
`result_grouped``$``plot2`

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

\
`# Compare different correlation methods`\
`methods`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"parametric"``, ``"nonparametric"``, ``"robust"``, ``"bayes"``)`\
`variables`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"ki67_index"``, ``"mitotic_count"``, ``"necrosis_percent"``)`\
\
`results`` ``<-`` `[`list`](https://rdrr.io/r/base/list.html)`(``)`\
`for`` ``(``method`` ``in`` ``methods``)`` ``{`\
`  ``results``[[``method``]``]`` ``<-`` `[`do.call`](https://rdrr.io/r/base/do.call.html)`(``jjcorrmat``, `[`list`](https://rdrr.io/r/base/list.html)`(`\
`    data ``=`` ``jjcorrmat_test``,`\
`    dep ``=`` ``variables``,`\
`    typestatistics ``=`` ``method`\
`  ``)``)`\
`}`\
\
`# Each result contains the correlation matrix plot`\
`# results$parametric$plot`\
`# results$nonparametric$plot`\
`# etc.`

### Clinical Research Example

\
`# Analyze pathology marker correlations`\
`biomarkers`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"ki67_index"``, ``"mitotic_count"``, ``"necrosis_percent"``, ``"tumor_size"``, ``"age"``)`\
\
`# Overall correlation matrix`\
`overall_corr`` ``<-`` `[`do.call`](https://rdrr.io/r/base/do.call.html)`(``jjcorrmat``, `[`list`](https://rdrr.io/r/base/list.html)`(`\
`  data ``=`` ``jjcorrmat_test``,`\
`  dep ``=`` ``biomarkers``,`\
`  typestatistics ``=`` ``"parametric"`\
`)``)`\
\
`# Stratified by tumor stage`\
`stratified_corr`` ``<-`` `[`do.call`](https://rdrr.io/r/base/do.call.html)`(``jjcorrmat``, `[`list`](https://rdrr.io/r/base/list.html)`(`\
`  data ``=`` ``jjcorrmat_test``,`\
`  dep ``=`` ``biomarkers``,`\
`  grvar ``=`` ``"tumor_stage"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)``)`\
\
`# Rank-based correlations across tumor stages`\
`stage_corr`` ``<-`` `[`jjcorrmat`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md)`(`\
`  data ``=`` ``jjcorrmat_test``,`\
`  dep ``=`` ``biomarkers``[``1``:``4``]``,  ``# Exclude age for clarity`\
`  grvar ``=`` ``"tumor_stage"``,`\
`  typestatistics ``=`` ``"nonparametric"`\
`)`

## Data Requirements

### Input Data Structure

The input data should be a data frame with:

- **Continuous variables**: Numeric columns for correlation analysis
- **Grouping variables**: Factor or character columns for stratified
  analysis
- **Missing values**: `naHandling = "listwise"` (default) drops rows
  with any missing selected variable; `"pairwise"` uses all available
  data for each pair

### Example Data Structure

\
`# Structure of the example data`\
[`str`](https://rdrr.io/r/utils/str.html)`(``jjcorrmat_test``)`\
\
`# Variables: patient_id, tumor_size, ki67_index, mitotic_count,`\
`# necrosis_percent, age, bmi (numeric) and tumor_stage (factor)`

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

- **Use parametric** when variables are approximately normal
- **Use nonparametric** for ordinal data or non-normal distributions
- **Use robust** when there are outliers but you want parametric-like
  interpretation
- **Use Bayesian** when you want to quantify evidence for/against
  correlations

### Interpretation Guidelines

- **Correlation strength** (a rough convention, not a fixed rule; bands
  vary by field):
  - \|r\| \< 0.30: weak

  - 0.30-0.70: moderate

  - > 0.70: strong
- **Statistical significance**: Consider both p-values and the size/CI
  of r; a non-significant r is not evidence of no association
- **Clinical significance**: A statistically significant correlation may
  be too weak to be clinically meaningful
- **Association is not causation**: correlations may reflect confounding
  (consider `partial = TRUE`)
- **Multiple testing**: matrix p-values are adjusted with
  `padjustmethod` (Holm by default)

## Troubleshooting

### Common Issues

1.  **“Data contains no (complete) rows”**
    - Check for missing values in your variables
    - Ensure at least some complete cases exist
2.  **No plot generated**
    - Verify that you have at least 2 continuous variables
    - Check that variables are properly formatted as numeric
3.  **Slow performance**
    - Bayesian and robust (bootstrap CI) methods are slower
    - For very large datasets, consider sampling

### Error Messages

\
`# Example error handling`\
[`tryCatch`](https://rdrr.io/r/base/conditions.html)`(``{`\
`  ``result`` ``<-`` `[`jjcorrmat`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md)`(`\
`    data ``=`` ``my_data``,`\
`    dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"var1"``, ``"var2"``)``,`\
`    typestatistics ``=`` ``"parametric"`\
`  ``)`\
`}``, error ``=`` ``function``(``e``)`` ``{`\
`  `[`message`](https://rdrr.io/r/base/message.html)`(``"Error in correlation analysis: "``, ``e``$``message``)`\
`  `[`message`](https://rdrr.io/r/base/message.html)`(``"Check your data structure and variable types"``)`\
`}``)`

## Technical Details

### Underlying Functions

The `jjcorrmat` function is built on:

- **ggcorrplot::ggcorrplot**: Draws each correlation matrix (one per
  `grvar` level in grouped mode)
- **correlation** (easystats): For the correlation coefficients,
  p-values and CIs
- **jmvcore**: For data handling

## Conclusion

The `jjcorrmat` function provides:

- **Flexibility**: Multiple statistical methods and grouping options
- **Reliability**: Comprehensive error handling and validation
- **Usability**: Clear documentation and examples

The function is well-suited for clinical research, biomarker analysis,
and any scenario requiring robust correlation matrix visualization.

## Session Information

\
[`sessionInfo`](https://rdrr.io/r/utils/sessionInfo.html)`(``)`

    ## R version 4.6.0 (2026-04-24)
    ## Platform: aarch64-apple-darwin23
    ## Running under: macOS 27.2.1
    ## 
    ## Matrix products: default
    ## BLAS:   /Library/Frameworks/R.framework/Versions/4.6/Resources/lib/libRblas.0.dylib 
    ## LAPACK: /Library/Frameworks/R.framework/Versions/4.6/Resources/lib/libRlapack.dylib;  LAPACK version 3.12.1
    ## 
    ## locale:
    ## [1] C.UTF-8/C.UTF-8/C.UTF-8/C/C.UTF-8/C.UTF-8
    ## 
    ## time zone: Europe/Istanbul
    ## tzcode source: internal
    ## 
    ## attached base packages:
    ## [1] stats     graphics  grDevices utils     datasets  methods   base     
    ## 
    ## loaded via a namespace (and not attached):
    ##  [1] digest_0.6.39     desc_1.4.3        R6_2.6.1          fastmap_1.2.0    
    ##  [5] xfun_0.61         cachem_1.1.0      knitr_1.52        htmltools_0.5.9  
    ##  [9] rmarkdown_2.32    lifecycle_1.0.5   cli_3.6.6         sass_0.4.10      
    ## [13] pkgdown_2.2.1     textshaping_1.0.5 jquerylib_0.1.4   systemfonts_1.3.2
    ## [17] compiler_4.6.0    tools_4.6.0       ragg_1.5.2        bslib_0.12.0     
    ## [21] evaluate_1.0.5    yaml_2.3.12       otel_0.2.0        jsonlite_2.0.0   
    ## [25] rlang_1.3.0       fs_2.1.0          htmlwidgets_1.6.4
