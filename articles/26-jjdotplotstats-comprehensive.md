# jjdotplotstats: Comprehensive Dot Plot Analysis

## Overview

The `jjdotplotstats` function provides a powerful interface for creating
statistical dot plots that compare continuous variables across different
groups. Despite its name, it does not call
[`ggstatsplot::ggdotplotstats()`](https://www.indrapatil.com/ggstatsplot/reference/ggdotplotstats.html):
it wraps ggstatsplot’s between-group comparison (`ggbetweenstats`) and
draws it horizontally (values on the x axis, groups down the y axis)
with violins, boxplots and individual observations (jamovi menu:
JJStatsPlot \> Categorical vs Continuous \> Horizontal Box-Violin
Comparison). For a Cleveland dot chart with one summary point per group
tested against a reference value, use
[`jjdotchart()`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotchart.md)
instead.

## Key Features

- **Multiple statistical methods**: Parametric (Welch’s t-test / Welch’s
  ANOVA), nonparametric (Mann-Whitney U / Kruskal-Wallis), robust (Yuen
  / 20% trimmed-means ANOVA), and Bayesian (Bayes factors)
- **Grouped analysis**: Create separate plots for different subgroups
  (`grvar`)
- **Pairwise comparisons** for 3+ groups (`pairwisedisplay`,
  `padjustmethod`)
- **Optional reference line** (`testvalueline`, `testvalue`): draws a
  threshold only; no test against it is performed
- **Effect size calculations**: Cohen’s d / Hedges’ g (2 groups),
  eta-squared / omega-squared (3+ groups)
- **Centrality measures**: Optional display of mean, median, or robust
  centrality measures
- **Comprehensive customization**: Titles, labels, themes, and
  statistical results display

## Installation and Setup

``` r

# install.packages("remotes"); remotes::install_github("sbalci/jjstatsplot")
library(jjstatsplot)
library(ggplot2)
```

## Quick Start

### Basic Dot Plot

``` r

# Simulated example data used throughout this vignette
set.seed(2026)
n <- 240
jjdotplotstats_test_data <- data.frame(
  disease_severity = factor(sample(c("Healthy", "Mild", "Moderate", "Severe"), n, replace = TRUE),
                            levels = c("Healthy", "Mild", "Moderate", "Severe")),
  treatment_center = factor(sample(paste("Center", LETTERS[1:4]), n, replace = TRUE)),
  gender = factor(sample(c("Male", "Female"), n, replace = TRUE)),
  comorbidity_status = factor(sample(c("None", "Present"), n, replace = TRUE)),
  treatment_response = factor(sample(c("Responder", "Non-responder", "N/A"), n, replace = TRUE))
)
sev <- as.integer(jjdotplotstats_test_data$disease_severity)
jjdotplotstats_test_data$crp_level <- round(rlnorm(n, meanlog = 0.5 + 0.6 * sev, sdlog = 0.6), 1)
jjdotplotstats_test_data$esr_level <- round(rnorm(n, 10 + 8 * sev, 6), 0)
jjdotplotstats_test_data$platelet_count <- round(rnorm(n, 250 + 20 * sev, 50), 0)
jjdotplotstats_test_data$hemoglobin_level <- round(rnorm(n, 14.5 - 0.6 * sev, 1.2), 1)

# Basic dot plot comparing CRP levels across disease severity
result <- jjdotplotstats(
  data = jjdotplotstats_test_data,
  dep = "crp_level",
  group = "disease_severity",
  typestatistics = "parametric",
  resultssubtitle = TRUE,
  conflevel = 0.95
)

# View the plot
result$plot
```

### Grouped Dot Plot

``` r

# Grouped dot plot by treatment center
result_grouped <- jjdotplotstats(
  data = jjdotplotstats_test_data,
  dep = "esr_level",
  group = "disease_severity",
  grvar = "treatment_center",
  typestatistics = "nonparametric",
  resultssubtitle = TRUE,
  centralityplotting = TRUE,
  centralitytype = "nonparametric"
)

# View the grouped plot
result_grouped$plot2
```

## Function Parameters

### Core Parameters

- **`data`**: Input data frame containing the variables to analyze
- **`dep`**: Continuous numeric variable for the dot plot (dependent
  variable)
- **`group`**: Categorical variable defining the groups for comparison
- **`grvar`**: Optional grouping variable for creating separate plots
- **`typestatistics`**: Type of statistical analysis to perform

### Statistical Methods

The `typestatistics` parameter supports four different approaches:

1.  **“parametric”** (default): Welch’s t-test (2 groups) or Welch’s
    one-way ANOVA (3+ groups)
    - Compares means; does not assume equal variances
    - Effect sizes: Cohen’s d / Hedges’ g (2 groups) or eta-squared /
      omega-squared (3+ groups)
2.  **“nonparametric”**: Mann-Whitney U test or Kruskal-Wallis test
    - Rank-based; no normality assumption
    - Less sensitive to outliers
    - Effect sizes: rank-biserial correlation (2 groups) or
      epsilon-squared (3+ groups)
3.  **“robust”**: Yuen’s trimmed-means test (2 groups) or
    heteroscedastic one-way ANOVA on 20% trimmed means (3+ groups)
    - Less influenced by outliers and heavy tails
    - Effect size: explanatory measure of effect size (xi) with 3+
      groups; with 2 groups, the Algina-Keselman-Penfield robust d (AKP)
      standardized by the pooled winsorized SD (20% trimming), signed
      first group minus second like the Yuen t, with a 2000-draw
      percentile bootstrap interval at the chosen confidence level (not
      derived from the Yuen test); Split By panels use the same
      estimator
4.  **“bayes”**: Bayesian t-test / ANOVA
    - Reports Bayes factors (BF01 = evidence for the null relative to
      the alternative; BF10 = 1/BF01)
    - Uses ggstatsplot’s default JZS (Cauchy) prior; user priors are not
      supported

### Reading the reference line and brackets

In **Distributions and independent groups**, find the horizontal
comparison of turnaround time by workflow. Toggle the 30-hour reference
line. The test still compares workflows. To test a mean against 30
hours, inspect the one-sample histogram in the same workbook.

For three or more parametric groups in this horizontal chart, the
default `padjustmethod = "holm"` produces Games–Howell brackets with
their own family-wise adjustment. Bonferroni and FDR instead apply to
pairwise Welch *t*-tests. Selecting None leaves the pairwise p-values
unadjusted.

### Reading confidence intervals

With `conflevel = 0.95`, a 95% confidence procedure aims to cover the
true parameter in 95% of repeated samples under its assumptions. Keep
fractional levels such as 99.9% when reporting. For Kruskal–Wallis
effect sizes, the analysis flags an unavailable bootstrap interval if
estimation fails or resampling yields no spread. You can still report
the test and point estimate. Check the group sizes and within-group
variation before interpreting precision.

### Effect Size Options

The `effsizetype` parameter controls effect size calculations:

- **“biased”** (default): Cohen’s d with 2 groups, eta-squared with 3+
  groups
- **“unbiased”**: Hedges’ g with 2 groups (small-sample correction),
  omega-squared with 3+ groups
- **“eta”**: Eta-squared with 3+ groups (Cohen’s d with 2 groups)
- **“omega”**: Omega-squared with 3+ groups (Hedges’ g with 2 groups)

These apply to the parametric test only, in the single figure and in
every Split By panel. With 2 groups, Cohen’s d and Hedges’ g are
standardized by the square root of the average of the two group
variances (not the pooled SD), consistent with Welch’s test, and are
signed as the first group minus the second; the interpretation panel
names the order.

### Centrality Measures

When `centralityplotting = TRUE`, the `centralitytype` parameter
controls the measure displayed:

- **“parametric”**: Mean
- **“nonparametric”**: Median
- **“robust”**: Trimmed mean
- **“bayes”**: MAP (Maximum A Posteriori) estimate

## Advanced Usage Examples

### Multiple Statistical Methods Comparison

``` r

# Compare different statistical methods
methods <- c("parametric", "nonparametric", "robust", "bayes")

results <- list()
for (method in methods) {
  results[[method]] <- jjdotplotstats(
    data = jjdotplotstats_test_data,
    dep = "crp_level",
    group = "disease_severity",
    typestatistics = method,
    resultssubtitle = TRUE
  )
}

# Each result contains the dot plot with method-specific statistics
# results$parametric$plot
# results$nonparametric$plot
# etc.
```

### Clinical Biomarker Analysis

``` r

# Comprehensive biomarker analysis
biomarkers <- c("crp_level", "esr_level", "platelet_count", "hemoglobin_level")

# Analyze each biomarker across disease severity groups
biomarker_results <- list()

for (biomarker in biomarkers) {
  biomarker_results[[biomarker]] <- do.call(jjdotplotstats, list(
    data = jjdotplotstats_test_data,
    dep = biomarker,
    group = "disease_severity",
    typestatistics = "parametric",
    effsizetype = "unbiased",
    centralityplotting = TRUE,
    centralitytype = "parametric",
    mytitle = paste("Distribution of", biomarker, "by Disease Severity"),
    xtitle = biomarker,
    ytitle = "Disease Severity"
  ))
}
```

### Gender-Stratified Analysis

``` r

# Analyze hemoglobin levels by disease severity, stratified by gender
hgb_gender_analysis <- jjdotplotstats(
  data = jjdotplotstats_test_data,
  dep = "hemoglobin_level",
  group = "disease_severity",
  grvar = "gender",
  typestatistics = "parametric",
  effsizetype = "unbiased",
  centralityplotting = TRUE,
  mytitle = "Hemoglobin Levels by Disease Severity and Gender",
  xtitle = "Hemoglobin Level (g/dL)",
  ytitle = "Disease Severity"
)
```

### Treatment Response Analysis

``` r

# Analyze biomarker levels by treatment response
# (excluding healthy patients who don't have treatment)
treated_patients <- subset(jjdotplotstats_test_data, 
                          treatment_response != "N/A")

response_analysis <- jjdotplotstats(
  data = treated_patients,
  dep = "crp_level",
  group = "treatment_response",
  grvar = "comorbidity_status",
  typestatistics = "nonparametric",
  centralityplotting = TRUE,
  centralitytype = "nonparametric",
  mytitle = "CRP Levels by Treatment Response and Comorbidity Status",
  xtitle = "CRP Level (mg/L)",
  ytitle = "Treatment Response"
)
```

## Data Requirements

### Input Data Structure

The input data should be a data frame with:

- **Continuous variable**: Numeric column for the dot plot (dependent
  variable)
- **Grouping variable**: Factor or character column defining comparison
  groups
- **Optional grouping variable**: Additional factor for stratified
  analysis
- **Complete cases**: Rows with missing values in the analysed variables
  are excluded

### Example Data Structure

``` r

# Structure of the simulated data
str(jjdotplotstats_test_data)

# Key variables:
# - crp_level: C-reactive protein levels (mg/L)
# - esr_level: Erythrocyte sedimentation rate (mm/hr)  
# - platelet_count: Platelet count (×10³/μL)
# - hemoglobin_level: Hemoglobin levels (g/dL)
# - disease_severity: Factor (levels Healthy, Mild, Moderate, Severe; stored unordered)
# - treatment_center: Factor (Center A, B, C, D)
# - gender: Factor (Male, Female)
```

## Best Practices

### Variable Selection and Preparation

1.  **Choose appropriate variables**:
    - Dependent variable should be continuous and numeric
    - Grouping variables should be categorical with meaningful levels
2.  **Check distributions**:
    - Examine histograms and Q-Q plots
    - Consider transformations for highly skewed data
3.  **Handle missing data**:
    - Decide on complete case analysis vs. imputation
    - Document missing data patterns
4.  **Sample size considerations**:
    - Ensure adequate sample size within each group
    - Consider power analysis for effect size detection

### Statistical Method Selection

- **Use parametric** when group distributions are roughly symmetric (the
  Welch test does not need equal variances)
- **Use nonparametric** for ordinal or skewed data (it compares ranks,
  not means)
- **Use robust** when there are outliers but a mean-like (trimmed-mean)
  comparison is desired
- **Use Bayesian** when you want to quantify relative evidence for the
  null versus the alternative

### Effect Size Interpretation

Cohen’s benchmarks below are conventions, not facts; judge clinical
relevance on the original scale.

- **Cohen’s d / Hedges’ g**:
  - 0.2: Small effect
  - 0.5: Medium effect  
  - 0.8: Large effect
- **Eta-squared / Omega-squared**:
  - 0.01: Small effect (1% variance explained)
  - 0.06: Medium effect (6% variance explained)
  - 0.14: Large effect (14% variance explained)

A non-significant p-value does not show that groups are equivalent.

### Customization Tips

``` r

# Highly customized dot plot
custom_plot <- jjdotplotstats(
  data = jjdotplotstats_test_data,
  dep = "crp_level",
  group = "disease_severity",
  typestatistics = "parametric",
  effsizetype = "unbiased",
  centralityplotting = TRUE,
  centralitytype = "parametric",
  mytitle = "C-Reactive Protein Levels Across Disease Severity Groups",
  xtitle = "CRP Level (mg/L)",
  ytitle = "Disease Severity",
  originaltheme = FALSE,  # Use jamovi theme
  resultssubtitle = TRUE  # Show statistical results
)
```

## Troubleshooting

### Common Issues

1.  **“Data contains no (complete) rows”**
    - Check for missing values in your variables
    - Ensure at least some complete cases exist
    - Consider imputation or subset analysis
2.  **No plot generated**
    - Verify that you have specified both `dep` and `group`
    - Check that variables exist in your dataset
    - Ensure proper variable types (numeric for dep, factor for group)
3.  **Slow performance**
    - Bayesian tests are slower
    - For very large datasets, consider sampling
    - Check for memory constraints

### Error Handling

``` r

# Example error handling
tryCatch({
  result <- jjdotplotstats(
    data = my_data,
    dep = "continuous_var",
    group = "group_var",
    typestatistics = "parametric"
  )
}, error = function(e) {
  message("Error in dot plot analysis: ", e$message)
  message("Check your data structure and variable types")
})
```

## Technical Details

### Underlying Functions

The `jjdotplotstats` function is built on:

- **ggstatsplot::ggbetweenstats**: Statistical engine for the group
  comparison, drawn horizontally
- **jmvcore**: For data handling and option processing

## Clinical Applications

### Biomarker Studies

Dot plots are particularly useful for:

- **Diagnostic biomarker evaluation**: Comparing levels across disease
  groups
- **Treatment monitoring**: Comparing independent groups (for repeated
  measurements on the same patients use
  [`jjwithinstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md))
- **Cohort comparisons**: Analyzing differences between study
  populations
- **Quality control**: Identifying outliers and batch effects

### Research Scenarios

1.  **Drug Development**: Compare efficacy biomarkers across treatment
    arms
2.  **Epidemiology**: Analyze exposure-outcome relationships
3.  **Clinical Trials**: Assess treatment effects on continuous
    endpoints
4.  **Laboratory Medicine**: Compare reference ranges across populations

## Conclusion

The `jjdotplotstats` function provides:

- **Statistical rigor**: Multiple statistical methods with effect sizes
- **Flexibility**: Extensive customization and grouping options
- **Clinical relevance**: Designed for biomarker and clinical research
  applications
- **Usability**: Clear documentation and comprehensive examples

The function is well-suited for clinical research, biomarker analysis,
and any scenario requiring robust comparison of continuous variables
across groups.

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
