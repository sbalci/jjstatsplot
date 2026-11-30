# jjpiestats: Pie Charts with Performance Optimization and Visualization Best Practices

## Overview

The `jjpiestats` function provides a comprehensive interface for
creating pie charts with statistical analysis of categorical data. This
function is a wrapper around
[`ggstatsplot::ggpiestats`](https://www.indrapatil.com/ggstatsplot/reference/ggpiestats.html)
and
[`ggstatsplot::grouped_ggpiestats`](https://www.indrapatil.com/ggstatsplot/reference/grouped_ggpiestats.html),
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
`# Instead of pie charts, consider:`\
\
`# 1. Bar charts (jjbarstats function; requires a grouping variable)`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``your_data``,`\
`  dep ``=`` ``"outcome_variable"``,`\
`  group ``=`` ``"grouping_variable"`\
`)`\
\
`# 2. Stacked bar charts`\
`# 3. Cleveland dot plots`\
`# 4. Horizontal bar charts for long category names`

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
`param_result`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``variable_of_interest``,`\
`  group ``=`` ``grouping_variable``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
\
`# Bayesian approach`\
`bayes_result`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``jjpiestats_test_data``,`\
`  dep ``=`` ``variable_of_interest``,`\
`  group ``=`` ``grouping_variable``,`\
`  typestatistics ``=`` ``"bayes"`\
`)`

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
`# Step 1: Create pie chart if required`\
`pie_result`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep ``=`` ``"primary_outcome"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
\
`# Step 2: ALSO create bar chart alternative (jjbarstats needs a grouping variable)`\
`bar_result`` ``<-`` `[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`` ``# Recommended alternative`\
`  data ``=`` ``clinical_data``,`\
`  dep ``=`` ``"primary_outcome"``,`\
`  group ``=`` ``"treatment_arm"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
\
`# Step 3: Present both, emphasizing bar chart advantages`\
`# Step 4: With the same dep/group pair, both report Pearson's chi-squared test of independence`

## Troubleshooting

### Common Issues

1.  **“Data contains no (complete) rows”**
    - Check for missing values in categorical variables
    - Ensure factor variables have valid levels
    - Consider excluding incomplete cases
2.  **Empty pie slices**
    - Combine rare categories (frequency \<5%)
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
    - Consider category combination

### Error Handling

\
`# Example error handling`\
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
`    `[`message`](https://rdrr.io/r/base/message.html)`(``"2. Combine rare categories"``)`\
`    `[`message`](https://rdrr.io/r/base/message.html)`(``"3. Use bar charts instead (jjbarstats)"``)`\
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
