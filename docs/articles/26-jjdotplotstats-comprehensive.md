# jjdotplotstats: Comprehensive Dot Plot Analysis

## Overview

The `jjdotplotstats` function provides a powerful interface for creating
statistical dot plots that compare continuous variables across different
groups. Despite its name, it does not call
[`ggstatsplot::ggdotplotstats()`](https://rdrr.io/pkg/ggstatsplot/man/ggdotplotstats.html):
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

\
`# install.packages("remotes"); remotes::install_github("sbalci/jjstatsplot")`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`ggplot2`](https://ggplot2.tidyverse.org)`)`

## Quick Start

### Basic Dot Plot

\
`# Simulated example data used throughout this vignette`\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``2026``)`\
`n`` ``<-`` ``240`\
`jjdotplotstats_test_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  disease_severity ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`[`sample`](https://rdrr.io/r/base/sample.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Healthy"``, ``"Mild"``, ``"Moderate"``, ``"Severe"``)``, ``n``, replace ``=`` ``TRUE``)``,`\
`                            levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Healthy"``, ``"Mild"``, ``"Moderate"``, ``"Severe"``)``)``,`\
`  treatment_center ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`[`sample`](https://rdrr.io/r/base/sample.html)`(`[`paste`](https://rdrr.io/r/base/paste.html)`(``"Center"``, ``LETTERS``[``1``:``4``]``)``, ``n``, replace ``=`` ``TRUE``)``)``,`\
`  gender ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`[`sample`](https://rdrr.io/r/base/sample.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Male"``, ``"Female"``)``, ``n``, replace ``=`` ``TRUE``)``)``,`\
`  comorbidity_status ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`[`sample`](https://rdrr.io/r/base/sample.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"None"``, ``"Present"``)``, ``n``, replace ``=`` ``TRUE``)``)``,`\
`  treatment_response ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`[`sample`](https://rdrr.io/r/base/sample.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Responder"``, ``"Non-responder"``, ``"N/A"``)``, ``n``, replace ``=`` ``TRUE``)``)`\
`)`\
`sev`` ``<-`` `[`as.integer`](https://rdrr.io/r/base/integer.html)`(``jjdotplotstats_test_data``$``disease_severity``)`\
`jjdotplotstats_test_data``$``crp_level`` ``<-`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`rlnorm`](https://rdrr.io/r/stats/Lognormal.html)`(``n``, meanlog ``=`` ``0.5`` ``+`` ``0.6`` ``*`` ``sev``, sdlog ``=`` ``0.6``)``, ``1``)`\
`jjdotplotstats_test_data``$``esr_level`` ``<-`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n``, ``10`` ``+`` ``8`` ``*`` ``sev``, ``6``)``, ``0``)`\
`jjdotplotstats_test_data``$``platelet_count`` ``<-`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n``, ``250`` ``+`` ``20`` ``*`` ``sev``, ``50``)``, ``0``)`\
`jjdotplotstats_test_data``$``hemoglobin_level`` ``<-`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n``, ``14.5`` ``-`` ``0.6`` ``*`` ``sev``, ``1.2``)``, ``1``)`\
\
`# Basic dot plot comparing CRP levels across disease severity`\
`result`` ``<-`` `[`jjdotplotstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)`(`\
`  data ``=`` ``jjdotplotstats_test_data``,`\
`  dep ``=`` ``"crp_level"``,`\
`  group ``=`` ``"disease_severity"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
\
`# View the plot`\
`result``$``plot`

### Grouped Dot Plot

\
`# Grouped dot plot by treatment center`\
`result_grouped`` ``<-`` `[`jjdotplotstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)`(`\
`  data ``=`` ``jjdotplotstats_test_data``,`\
`  dep ``=`` ``"esr_level"``,`\
`  group ``=`` ``"disease_severity"``,`\
`  grvar ``=`` ``"treatment_center"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  centralityplotting ``=`` ``TRUE`\
`)`\
\
`# View the grouped plot`\
`result_grouped``$``plot2`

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
    - Effect size: explanatory measure of effect size (xi)
4.  **“bayes”**: Bayesian t-test / ANOVA
    - Reports Bayes factors (BF01 = evidence for the null relative to
      the alternative; BF10 = 1/BF01)
    - Uses ggstatsplot’s default JZS (Cauchy) prior; user priors are not
      supported

### Effect Size Options

The `effsizetype` parameter controls effect size calculations:

- **“biased”** (default): Cohen’s d with 2 groups, eta-squared with 3+
  groups
- **“unbiased”**: Hedges’ g with 2 groups (small-sample correction),
  omega-squared with 3+ groups
- **“eta”**: Eta-squared with 3+ groups (Cohen’s d with 2 groups)
- **“omega”**: Omega-squared with 3+ groups (Hedges’ g with 2 groups)

These apply to the parametric test only.

### Centrality Measures

When `centralityplotting = TRUE`, the `centralitytype` parameter
controls the measure displayed:

- **“parametric”**: Mean
- **“nonparametric”**: Median
- **“robust”**: Trimmed mean
- **“bayes”**: MAP (Maximum A Posteriori) estimate

## Advanced Usage Examples

### Multiple Statistical Methods Comparison

\
`# Compare different statistical methods`\
`methods`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"parametric"``, ``"nonparametric"``, ``"robust"``, ``"bayes"``)`\
\
`results`` ``<-`` `[`list`](https://rdrr.io/r/base/list.html)`(``)`\
`for`` ``(``method`` ``in`` ``methods``)`` ``{`\
`  ``results``[[``method``]``]`` ``<-`` `[`jjdotplotstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)`(`\
`    data ``=`` ``jjdotplotstats_test_data``,`\
`    dep ``=`` ``"crp_level"``,`\
`    group ``=`` ``"disease_severity"``,`\
`    typestatistics ``=`` ``method`\
`  ``)`\
`}`\
\
`# Each result contains the dot plot with method-specific statistics`\
`# results$parametric$plot`\
`# results$nonparametric$plot`\
`# etc.`

### Clinical Biomarker Analysis

\
`# Comprehensive biomarker analysis`\
`biomarkers`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"crp_level"``, ``"esr_level"``, ``"platelet_count"``, ``"hemoglobin_level"``)`\
\
`# Analyze each biomarker across disease severity groups`\
`biomarker_results`` ``<-`` `[`list`](https://rdrr.io/r/base/list.html)`(``)`\
\
`for`` ``(``biomarker`` ``in`` ``biomarkers``)`` ``{`\
`  ``biomarker_results``[[``biomarker``]``]`` ``<-`` `[`do.call`](https://rdrr.io/r/base/do.call.html)`(``jjdotplotstats``, `[`list`](https://rdrr.io/r/base/list.html)`(`\
`    data ``=`` ``jjdotplotstats_test_data``,`\
`    dep ``=`` ``biomarker``,`\
`    group ``=`` ``"disease_severity"``,`\
`    typestatistics ``=`` ``"parametric"``,`\
`    effsizetype ``=`` ``"unbiased"``,`\
`    centralityplotting ``=`` ``TRUE``,`\
`    centralitytype ``=`` ``"parametric"``,`\
`    mytitle ``=`` `[`paste`](https://rdrr.io/r/base/paste.html)`(``"Distribution of"``, ``biomarker``, ``"by Disease Severity"``)``,`\
`    xtitle ``=`` ``biomarker``,`\
`    ytitle ``=`` ``"Disease Severity"`\
`  ``)``)`\
`}`

### Gender-Stratified Analysis

\
`# Analyze hemoglobin levels by disease severity, stratified by gender`\
`hgb_gender_analysis`` ``<-`` `[`jjdotplotstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)`(`\
`  data ``=`` ``jjdotplotstats_test_data``,`\
`  dep ``=`` ``"hemoglobin_level"``,`\
`  group ``=`` ``"disease_severity"``,`\
`  grvar ``=`` ``"gender"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  effsizetype ``=`` ``"unbiased"``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Hemoglobin Levels by Disease Severity and Gender"``,`\
`  xtitle ``=`` ``"Hemoglobin Level (g/dL)"``,`\
`  ytitle ``=`` ``"Disease Severity"`\
`)`

### Treatment Response Analysis

\
`# Analyze biomarker levels by treatment response`\
`# (excluding healthy patients who don't have treatment)`\
`treated_patients`` ``<-`` `[`subset`](https://rdrr.io/r/base/subset.html)`(``jjdotplotstats_test_data``, `\
`                          ``treatment_response`` ``!=`` ``"N/A"``)`\
\
`response_analysis`` ``<-`` `[`jjdotplotstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)`(`\
`  data ``=`` ``treated_patients``,`\
`  dep ``=`` ``"crp_level"``,`\
`  group ``=`` ``"treatment_response"``,`\
`  grvar ``=`` ``"comorbidity_status"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  centralitytype ``=`` ``"nonparametric"``,`\
`  mytitle ``=`` ``"CRP Levels by Treatment Response and Comorbidity Status"``,`\
`  xtitle ``=`` ``"CRP Level (mg/L)"``,`\
`  ytitle ``=`` ``"Treatment Response"`\
`)`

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

\
`# Structure of the simulated data`\
[`str`](https://rdrr.io/r/utils/str.html)`(``jjdotplotstats_test_data``)`\
\
`# Key variables:`\
`# - crp_level: C-reactive protein levels (mg/L)`\
`# - esr_level: Erythrocyte sedimentation rate (mm/hr)  `\
`# - platelet_count: Platelet count (×10³/μL)`\
`# - hemoglobin_level: Hemoglobin levels (g/dL)`\
`# - disease_severity: Ordered factor (Healthy, Mild, Moderate, Severe)`\
`# - treatment_center: Factor (Center A, B, C, D)`\
`# - gender: Factor (Male, Female)`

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
  - 0.5: Medium effect\
  - 0.8: Large effect
- **Eta-squared / Omega-squared**:
  - 0.01: Small effect (1% variance explained)
  - 0.06: Medium effect (6% variance explained)
  - 0.14: Large effect (14% variance explained)

A non-significant p-value does not show that groups are equivalent.

### Customization Tips

\
`# Highly customized dot plot`\
`custom_plot`` ``<-`` `[`jjdotplotstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)`(`\
`  data ``=`` ``jjdotplotstats_test_data``,`\
`  dep ``=`` ``"crp_level"``,`\
`  group ``=`` ``"disease_severity"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  effsizetype ``=`` ``"unbiased"``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  centralitytype ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"C-Reactive Protein Levels Across Disease Severity Groups"``,`\
`  xtitle ``=`` ``"CRP Level (mg/L)"``,`\
`  ytitle ``=`` ``"Disease Severity"``,`\
`  originaltheme ``=`` ``FALSE``,  ``# Use jamovi theme`\
`  resultssubtitle ``=`` ``TRUE``  ``# Show statistical results`\
`)`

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

\
`# Example error handling`\
[`tryCatch`](https://rdrr.io/r/base/conditions.html)`(``{`\
`  ``result`` ``<-`` `[`jjdotplotstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)`(`\
`    data ``=`` ``my_data``,`\
`    dep ``=`` ``"continuous_var"``,`\
`    group ``=`` ``"group_var"``,`\
`    typestatistics ``=`` ``"parametric"`\
`  ``)`\
`}``, error ``=`` ``function``(``e``)`` ``{`\
`  `[`message`](https://rdrr.io/r/base/message.html)`(``"Error in dot plot analysis: "``, ``e``$``message``)`\
`  `[`message`](https://rdrr.io/r/base/message.html)`(``"Check your data structure and variable types"``)`\
`}``)`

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
