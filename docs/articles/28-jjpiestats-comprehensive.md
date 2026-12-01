# jjpiestats: Pie Charts with Performance Optimization and Visualization Best Practices

## Overview

The `jjpiestats` function provides a comprehensive interface for
creating pie charts with statistical analysis of categorical data. This
function is a wrapper around
[`ggstatsplot::ggpiestats`](https://rdrr.io/pkg/ggstatsplot/man/ggpiestats.html)
and
[`ggstatsplot::grouped_ggpiestats`](https://rdrr.io/pkg/ggstatsplot/man/grouped_ggpiestats.html),
offering single and grouped pie chart visualizations with advanced
statistical testing.

**⚠️ Important Note on Pie Chart Usage**: While this function provides
pie chart functionality, the visualization community strongly recommends
considering alternatives like bar charts for most applications. This
vignette explains both the functionality and the limitations of pie
charts.

## Key Features

- **Statistical analysis**: Pearson’s chi-squared goodness-of-fit (one
  variable) or test of independence (with `group`), Fisher’s exact test
  substituted on sparse unpaired 2x2 tables, McNemar’s test for paired
  2x2 data (`paired = TRUE`), and Bayesian contingency-table analysis
- **Multiple visualization modes**: Single pie charts, grouped analysis,
  split panels
- **Effect sizes**: Cramér’s V (test of independence), Cohen’s g
  (McNemar), and Pearson’s C (goodness of fit)
- **Reproducibility**: `seed` fixes the Bayesian results

## Installation and Setup

\
`# install.packages("remotes"); remotes::install_github("sbalci/jjstatsplot")`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`ggplot2`](https://ggplot2.tidyverse.org)`)`

## ⚠️ Pie Chart Limitations and Visualization Best Practices

### Why the Visualization Community Discourages Pie Charts

Before demonstrating the functionality, it’s crucial to understand the
well-documented limitations of pie charts:

#### 1. **Human Perception Issues**

- **Angle estimation**: Humans are poor at accurately judging angles and
  arc lengths
- **Area comparison**: Difficult to compare slice sizes, especially
  similar-sized slices
- **Ranking problems**: Hard to order categories by value from pie
  charts

#### 2. **Comparison Difficulties**

\
`# Example demonstrating comparison difficulties`\
`# These values are hard to distinguish in pie charts:`\
`similar_values`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``23``, ``25``, ``22``, ``30``)`` ``# Very close values`\
`# But easy to compare in bar charts`\
\
`# Multiple pie charts are nearly impossible to compare`\
`# Bar charts allow direct comparison across groups`

#### 3. **Accessibility Issues**

- **Color blindness**: Reliance on color distinction creates
  accessibility barriers
- **Small slices**: Tiny categories become invisible or unlabeled
- **Label overlap**: Text labels often overlap or become unreadable

#### 4. **Scientific Publication Standards**

Most high-impact journals and style guides recommend: - **Bar charts**
for categorical data comparison - **Stacked bar charts** for
part-to-whole relationships - **Dot plots** for precise value
communication - **Cleveland dot plots** for ranking categories

### When Pie Charts Might Be Acceptable

Pie charts may be considered only when: 1. **Few categories** (3-5
maximum) 2. **Clear differences** between values (each slice \>10% of
total) 3. **Part-to-whole emphasis** is specifically needed 4. **Single
time point** (not comparing across groups)

### Recommended Alternatives

\
`# Compare the same categorical outcomes in bars.`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"Grade_Level"``,`\
`  group ``=`` ``"Group"`\
`)`

## Function Parameters

### Core Parameters

- **`data`**: Input data frame containing categorical variables
- **`dep`**: Categorical variable for pie chart creation (factor
  required)
- **`group`**: Optional grouping variable for contingency table analysis
- **`grvar`**: Optional split variable for creating separate pie charts

### Statistical Methods

The `typestatistics` parameter accepts four values, but for categorical
counts only two analyses exist:

1.  **“parametric”** (default), **“nonparametric”** and **“robust”**:
    all compute the same frequentist test
    - Pearson’s chi-squared goodness-of-fit test (dep only) or test of
      independence (dep + `group`)
    - Fisher’s exact test is substituted automatically on sparse
      unpaired 2x2 tables when statistical results are shown
    - With `paired = TRUE`: McNemar’s test (2x2 paired data)
    - Chi-squared p-values rely on adequate expected cell counts
      (conventionally \>= 5)
2.  **“bayes”**: Bayesian contingency-table / proportion analysis
    - Reports Bayes factors (BF01 = evidence for independence/equal
      proportions relative to the alternative; BF10 = 1/BF01)
    - Uses default priors; user-specified priors are not supported

## Quick Start Examples

### Basic Pie Chart

\
`# Example data ship with the ClinicoPath umbrella package`\
`# (remotes::install_github("sbalci/ClinicoPathJamoviModule")), not with jjstatsplot`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjpiestats_test_data"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Basic pie chart with statistical testing`\
`result`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"treatment_response"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
`# View the plot`\
`result``$``plot1`

### Prespecified expected proportions

Without a grouping variable, the goodness-of-fit test checks the
category proportions against the supplied distribution. Set the factor
levels explicitly and enter the probabilities in that order. Check the
named mapping in the notice before using the test result. Pie Charts
rescales accepted rounded probabilities whose sum is within 0.001 of
one. In a one-way split analysis, the null distribution still includes a
category absent from an individual panel. In a two-way panel missing an
entire outcome category, the custom within-group proportion tests are
omitted for that panel and a notice identifies it.

\
`response`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  status ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`\
`    `[`rep`](https://rdrr.io/r/base/rep.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Complete"``, ``"Partial"``, ``"Stable"``)``, `[`c`](https://rdrr.io/r/base/c.html)`(``25``, ``24``, ``11``)``)``,`\
`    levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Complete"``, ``"Partial"``, ``"Stable"``)`\
`  ``)`\
`)`\
\
`jjstatsplot``::`[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``response``,`\
`  dep ``=`` ``"status"``,`\
`  ratio ``=`` ``"0.4,0.35,0.25"``,`\
`  proportiontest ``=`` ``TRUE``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

### Contingency Table Analysis

\
`# Pie chart with grouping for association testing`\
`result_grouped`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"treatment_response"``,`\
`  group ``=`` ``"treatment_arm"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
`# View the grouped analysis`\
`result_grouped``$``plot2`

### Split Panel Analysis

\
`# Separate pie charts by hospital site`\
`result_split`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"disease_severity"``,`\
`  group ``=`` ``"gender"``,`\
`  grvar ``=`` ``"hospital_site"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
\
`# View the split panel plot`\
`result_split``$``plot4`

## Advanced Usage Examples

### Clinical Trial Response Analysis

\
`# Primary endpoint analysis`\
`primary_response`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"treatment_response"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
`# Response by treatment arm (association testing)`\
`response_by_treatment`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"treatment_response"``,`\
`  group ``=`` ``"treatment_arm"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
`# Multi-site analysis`\
`response_by_site`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"treatment_response"``,`\
`  group ``=`` ``"treatment_arm"``,`\
`  grvar ``=`` ``"hospital_site"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`

### Safety Analysis

\
`# Adverse event distribution`\
`adverse_events`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"adverse_event_grade"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
`# Safety by treatment group`\
`safety_by_treatment`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"adverse_event_grade"``,`\
`  group ``=`` ``"treatment_arm"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
\
`# Regional safety differences`\
`safety_by_region`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"adverse_event_grade"``,`\
`  grvar ``=`` ``"region"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`

### Biomarker Analysis

\
`# Biomarker prevalence`\
`biomarker_prevalence`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"biomarker_status"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
`# Biomarker by demographic`\
`biomarker_by_gender`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"biomarker_status"``,`\
`  group ``=`` ``"gender"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
\
`# Response by biomarker status`\
`response_by_biomarker`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"treatment_response"``,`\
`  group ``=`` ``"biomarker_status"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`

### Statistical Method Comparison

\
`# Compare different statistical approaches`\
`variable_of_interest`` ``<-`` ``"tumor_grade"`\
`grouping_variable`` ``<-`` ``"treatment_arm"`\
\
`# Frequentist approach (Pearson's chi-squared; Fisher's exact on sparse 2x2 tables)`\
`param_result`` ``<-`` `[`do.call`](https://rdrr.io/r/base/do.call.html)`(``jjpiestats``, `[`list`](https://rdrr.io/r/base/list.html)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``variable_of_interest``,`\
`  group ``=`` ``grouping_variable``,`\
`  typestatistics ``=`` ``"parametric"`\
`)``)`\
\
`# Bayesian approach`\
`bayes_result`` ``<-`` `[`do.call`](https://rdrr.io/r/base/do.call.html)`(``jjpiestats``, `[`list`](https://rdrr.io/r/base/list.html)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``variable_of_interest``,`\
`  group ``=`` ``grouping_variable``,`\
`  typestatistics ``=`` ``"bayes"`\
`)``)`

## Data Requirements

### Input Data Structure

The input data should be a data frame with:

- **Categorical variables**: Factor columns for pie chart analysis
- **Proper factor levels**: Well-defined categories with meaningful
  names
- **Reasonable sample size**: enough observations that expected cell
  counts are adequate for the chi-squared test
- **Balanced groups**: Avoid extremely rare categories (\<5% of total)

### Example Data Structure

\
`# Structure of test data`\
[`str`](https://rdrr.io/r/utils/str.html)`(``jjpiestats_test_data``)`\
\
`# Key variables for pie chart analysis include treatment_response,`\
`# disease_severity, tumor_grade, treatment_arm, hospital_site, gender,`\
`# biomarker_status, adverse_event_grade and region (all factors)`

## Best Practices (Given Pie Chart Limitations)

### Data Preparation

1.  **Limit categories**: Maximum 5 categories for readability
2.  **Combine rare categories**: Merge categories with \<5% frequency
3.  **Order meaningfully**: For ordinal data, maintain natural order
4.  **Handle missing data**: Decide whether to exclude or show as
    category

### Statistical Considerations

- **Sample size**: Ensure adequate power for detecting associations
- **Expected cell counts**: Check assumptions for Chi-square tests
- **Multiple testing**: Consider correction for multiple comparisons
- **Effect size**: Report Cramér’s V (or Cohen’s g / Pearson’s C) with
  its CI, not just p-values
- **Interpretation**: A significant chi-squared test shows an
  association, not causation; a non-significant one does not prove
  independence

### Visualization Guidelines

\
`# Recommended practices when using pie charts:`\
\
`# 1. Limit to 3-5 categories maximum`\
[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` `[`subset`](https://rdrr.io/r/base/subset.html)`(`\
`    ``jjpiestats_test_data``,`\
`    ``disease_severity`` `[`%in%`](https://rdrr.io/r/base/match.html)` `[`c`](https://rdrr.io/r/base/c.html)`(``"Mild"``, ``"Moderate"``, ``"Severe"``)`\
`  ``)``,`\
`  dep ``=`` ``"disease_severity"`\
`)`\
\
`# 2. Use when part-to-whole relationship is key`\
`# (Total adds to 100%)`\
\
`# 3. Ensure clear category differences`\
`# (Each slice should be >10% ideally)`\
\
`# 4. Consider accessibility`\
`# (Color patterns, not just colors)`

### When to Use Alternatives

Consider `jjbarstats` instead when: - Comparing values across categories
is important - You have \>5 categories - Precise value reading is
needed - Comparing multiple groups - Publishing in scientific journals

\
`# Use bar charts for these scenarios:`\
`# - Multiple time points`\
`# - Precise comparisons needed`\
`# - >5 categories`\
`# - Scientific publications`\
`# - Accessibility requirements`\
\
`# jjstatsplot provides jjbarstats as the recommended alternative`

## Technical Details

### Underlying Functions

The `jjpiestats` function is built on:

- **ggstatsplot::ggpiestats**: For single pie charts with statistical
  testing (`plot1`, `plot2`)
- **ggstatsplot::grouped_ggpiestats**: For split analyses (`plot4`, when
  `grvar` is set)
- **jmvcore**: For data handling and option processing

### Statistical Tests Performed

\
`# Tests performed based on typestatistics:`\
\
`# Parametric, nonparametric and robust (identical for count data):`\
`# - Pearson's chi-squared goodness-of-fit test (dep only)`\
`# - Pearson's chi-squared test of independence (dep + group)`\
`# - Fisher's exact test substituted on sparse unpaired 2x2 tables`\
`# - McNemar's test when paired = TRUE`\
\
`# Bayesian:`\
`# - Bayes factors for independence / equal proportions`\
`# - Posterior estimates with credible intervals`

## Clinical Applications

### Research Scenarios Where Pie Charts Might Be Used

Despite their limitations, pie charts are sometimes requested in:

1.  **Executive summaries**: High-level overview for non-technical
    audiences
2.  **Patient education**: Simple prevalence communication
3.  **Grant applications**: General population distribution overviews
4.  **Regulatory submissions**: When specifically required by guidelines

### Recommended Workflow

\
`# Use the same variables to compare how the two charts display the data.`\
`pie_result`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"treatment_response"``,`\
`  group ``=`` ``"treatment_arm"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
`bar_result`` ``<-`` `[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``"treatment_response"``,`\
`  group ``=`` ``"treatment_arm"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

## Troubleshooting

### Common Issues

1.  **“Data contains no (complete) rows”**
    - Check for missing values in categorical variables
    - Ensure factor variables have valid levels
    - Consider excluding incomplete cases
2.  **Empty pie slices**
    - If categories cannot be read, use a bar chart or a frequency table
    - Check factor level definitions
    - Verify data coding consistency
3.  **Overlapping labels**
    - Reduce number of categories
    - Consider horizontal bar chart alternative
    - Check for extremely small slices
4.  **Statistical test warnings**
    - Check expected cell counts for Chi-square tests
    - Fisher’s exact test is used automatically only for sparse unpaired
      2x2 tables
    - Combine categories only when that grouping was planned or is
      substantively justified

### Error Handling

\
`# This template intentionally uses an invalid example to illustrate diagnostics.`\
`my_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(``categorical_var ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`[`rep`](https://rdrr.io/r/base/rep.html)`(``"One category"``, ``8``)``)``)`\
[`tryCatch`](https://rdrr.io/r/base/conditions.html)`(`\
`  ``{`\
`    ``result`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`      data ``=`` ``my_data``,`\
`      dep ``=`` ``"categorical_var"``,`\
`      typestatistics ``=`` ``"parametric"`\
`    ``)`\
`  ``}``,`\
`  error ``=`` ``function``(``e``)`` ``{`\
`    `[`message`](https://rdrr.io/r/base/message.html)`(``"Error in pie chart analysis: "``, ``e``$``message``)`\
`    `[`message`](https://rdrr.io/r/base/message.html)`(``"Consider these alternatives:"``)`\
`    `[`message`](https://rdrr.io/r/base/message.html)`(``"1. Check factor levels in your data"``)`\
`    `[`message`](https://rdrr.io/r/base/message.html)`(``"2. Verify the number of observed categories"``)`\
\
`    ``# Diagnostic information`\
`    `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Data structure:\n"``)`\
`    `[`str`](https://rdrr.io/r/utils/str.html)`(``my_data``)`\
`    `[`cat`](https://rdrr.io/r/base/cat.html)`(``"\nVariable summary:\n"``)`\
`    `[`summary`](https://rdrr.io/r/base/summary.html)`(``my_data``$``categorical_var``)`\
`  ``}`\
`)`

## Recommendations and Conclusion

### Key Takeaways

1.  **Functionality**: Comprehensive statistical testing with multiple
    approaches
2.  **Limitations**: Pie charts have well-documented visualization
    problems
3.  **Alternatives**: Consider `jjbarstats` for most categorical data
    visualization needs

### Decision Framework

Use pie charts only when: - ✅ Specifically requested by stakeholders -
✅ Part-to-whole relationship is crucial - ✅ \<=5 categories with clear
differences - ✅ Single time point analysis - ⚠️ **Always provide bar
chart alternative**

Use bar charts when: - ✅ Comparing values across categories - ✅ \>5
categories present - ✅ Scientific publication intended - ✅
Accessibility is important - ✅ Precise value reading needed

### Final Recommendation

**While the `jjpiestats` function provides feature-rich pie chart
functionality, we strongly recommend considering the `jjbarstats`
function for most categorical data visualization needs.** For a
dep-by-group association the statistical analysis is the same, but bar
charts provide superior readability, comparison ability, and
accessibility.

The `jjpiestats` function is best used when pie charts are specifically
required by external stakeholders, while always providing bar chart
alternatives when possible.

## Session Information

\
[`cat`](https://rdrr.io/r/base/cat.html)`(`[`trimws`](https://rdrr.io/r/base/trimws.html)`(`[`capture.output`](https://rdrr.io/r/utils/capture.output.html)`(`[`sessionInfo`](https://rdrr.io/r/utils/sessionInfo.html)`(``)``)``, which ``=`` ``"right"``)``, sep ``=`` ``"\n"``)`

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
    ##  [1] vctrs_0.7.3       cli_3.6.6         knitr_1.52        rlang_1.3.0
    ##  [5] xfun_0.61         otel_0.2.0        purrr_1.2.2       textshaping_1.0.5
    ##  [9] jsonlite_2.0.0    glue_1.8.1        htmltools_0.5.9   ragg_1.5.2
    ## [13] sass_0.4.10       rmarkdown_2.32    jquerylib_0.1.4   evaluate_1.0.5
    ## [17] tibble_3.3.1      fastmap_1.2.0     yaml_2.3.12       lifecycle_1.0.5
    ## [21] memoise_2.0.1     whisker_0.4.1     compiler_4.6.0    fs_2.1.0
    ## [25] htmlwidgets_1.6.4 downlit_0.4.5     pkgconfig_2.0.3   rstudioapi_0.19.0
    ## [29] systemfonts_1.3.2 digest_0.6.39     R6_2.6.1          pillar_1.11.1
    ## [33] magrittr_2.0.5    bslib_0.12.0      tools_4.6.0       withr_3.0.3
    ## [37] pkgdown_2.2.1     xml2_1.6.0        cachem_1.1.0      desc_1.4.3
