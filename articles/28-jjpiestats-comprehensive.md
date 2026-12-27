# jjpiestats: Pie Charts with Performance Optimization and Visualization Best Practices

## Overview

The `jjpiestats` function provides a comprehensive interface for
creating pie charts with statistical analysis of categorical data. This
function is a wrapper around
[`ggstatsplot::ggpiestats`](https://www.indrapatil.com/ggstatsplot/reference/ggpiestats.html)
(with Split By, one panel per level, combined into one figure), offering
single and grouped pie chart visualizations with advanced statistical
testing.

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

## Which rows and expected counts enter the test?

With **Split By** assigned, a missing split label excludes a record from
the panels. The pooled pie keeps it when the other required fields are
complete. Bar Charts exclude it from both displays. Check the pooled
totals and use a common filter to compare the two analyses on the same
cases.

For a single pie compare category counts with the specified composition.
For a grouped pie distinguish the association test from the optional
within-group proportion tests. Each expected count is the tested total
times its normalized null proportion. If any expected count falls below
five, review the affected group or panel before interpreting Pearson’s
approximation. In a two-category example with independent cases, an
[exact binomial
test](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/binom.test.html)
can answer the same composition question separately. The automatic
Fisher option addresses a sparse two-by-two association table.

## Installation and Setup

``` r

# install.packages("remotes"); remotes::install_github("sbalci/jjstatsplot")
library(jjstatsplot)
library(ggplot2)
```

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

``` r

# Example demonstrating comparison difficulties
# These values are hard to distinguish in pie charts:
similar_values <- c(23, 25, 22, 30) # Very close values
# But easy to compare in bar charts

# Multiple pie charts are nearly impossible to compare
# Bar charts allow direct comparison across groups
```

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

``` r

# Compare the same categorical outcomes in bars.
data("histopathology", package = "jjstatsplot")
jjbarstats(
  data = histopathology,
  dep = "Grade_Level",
  group = "Group"
)
```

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
    - With `paired = TRUE`: McNemar’s test without continuity correction
      for eligible paired binary classifications. Use the same two
      labels in both variables. The test is unavailable with fewer than
      ten pairs or no discordant pairs.
    - Chi-squared p-values rely on adequate expected cell counts
      (conventionally \>= 5)
2.  **“bayes”**: Bayesian contingency-table / proportion analysis
    - Reports the Bayes factor on the natural-log scale, log_(e)(BF₀₁):
      positive values favour independence (or equal proportions),
      negative values favour the alternative (BF₁₀ = 1/BF₀₁)
    - Uses default priors; user-specified priors are not supported

### Which comparison does each p-value describe?

For an independent grouped pie, set `proportiontest = TRUE` and
`resultssubtitle = FALSE`. Each displayed test compares the counts in
one pie with its expected composition. Two groups can both differ from
an equal split and still have identical proportions. Restore the
subtitle to examine the association across groups.

For paired readings, open **Paired categorical readings** and check the
off-diagonal counts. Here 14 pairs changed one way and four changed the
other. Only these 18 pairs contribute to McNemar’s statistic. If all
pairs agree, report the observed agreement and the absence of discordant
pairs. The expected proportion setting for a goodness-of-fit test is
inactive in this paired comparison.

## Quick Start Examples

### Basic Pie Chart

``` r

# Example data ship with jjstatsplot
data("jjpiestats_test_data", package = "jjstatsplot")

# Basic pie chart with statistical testing
result <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "treatment_response",
  typestatistics = "parametric",
  resultssubtitle = TRUE
)

# View the plot
result$plot1
```

### Prespecified expected proportions

Without a grouping variable, the goodness-of-fit test compares observed
counts with a prespecified distribution. Enter one positive probability
or relative weight per outcome in factor-level order. Pie Charts divides
each entry by the sum. Check the category names and probabilities in the
notice.

Open **Categorical displays with frequency counts** in the jamovi Data
Library. In the saved pie chart, *Outcome* is the dependent variable,
*Count* supplies frequencies and the group is empty. The nine rows pool
to 90 complete, 30 partial and 18 unresolved specimens. Expected
proportions of `1,1,1` give equal thirds, or 46 expected in each
category. Change the percentage precision and compare the donut with the
pie. The test still uses all 138 specimens.

``` r

response <- data.frame(
  status = factor(
    rep(c("Complete", "Partial", "Stable"), c(25, 24, 11)),
    levels = c("Complete", "Partial", "Stable")
  )
)

jjstatsplot::jjpiestats(
  data = response,
  dep = "status",
  ratio = "0.4,0.35,0.25",
  proportiontest = TRUE,
  resultssubtitle = TRUE
)
```

### Contingency Table Analysis

``` r

# Pie chart with grouping for association testing
result_grouped <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "treatment_response",
  group = "treatment_arm",
  typestatistics = "parametric",
  resultssubtitle = TRUE
)

# View the grouped analysis
result_grouped$plot2
```

### Split Panel Analysis

Split panels use the pooled outcome levels for slice colors and one-way
tests, including levels with no observations in a panel. With both a
group and a split variable, leave expected proportions blank to test
equal shares across the pooled levels within each group. For example, a
group with counts of 0, 25 and 25 for A, B and C still tests equal
thirds. Its goodness-of-fit statistic is $`\chi^2(2) = 25`$.

For a **supplied** distribution, a two-way panel missing an entire
outcome level omits the within-group tests and names the panel in a
warning. This guard also applies to an explicit `1,1,1`. The separate
association test uses only nonempty rows and columns and requires at
least two of each.

``` r

# Separate pie charts by hospital site
result_split <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "disease_severity",
  group = "gender",
  grvar = "hospital_site",
  typestatistics = "parametric"
)

# View the split panel plot
result_split$plot4
```

## Advanced Usage Examples

### Clinical Trial Response Analysis

``` r

# Primary endpoint analysis
primary_response <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "treatment_response",
  typestatistics = "parametric",
  resultssubtitle = TRUE
)

# Response by treatment arm (association testing)
response_by_treatment <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "treatment_response",
  group = "treatment_arm",
  typestatistics = "parametric",
  resultssubtitle = TRUE
)

# Multi-site analysis
response_by_site <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "treatment_response",
  group = "treatment_arm",
  grvar = "hospital_site",
  typestatistics = "parametric"
)
```

### Safety Analysis

``` r

# Adverse event distribution
adverse_events <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "adverse_event_grade",
  typestatistics = "parametric",
  resultssubtitle = TRUE
)

# Safety by treatment group
safety_by_treatment <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "adverse_event_grade",
  group = "treatment_arm",
  typestatistics = "parametric"
)

# Regional safety differences
safety_by_region <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "adverse_event_grade",
  grvar = "region",
  typestatistics = "parametric"
)
```

### Biomarker Analysis

``` r

# Biomarker prevalence
biomarker_prevalence <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "biomarker_status",
  typestatistics = "parametric",
  resultssubtitle = TRUE
)

# Biomarker by demographic
biomarker_by_gender <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "biomarker_status",
  group = "gender",
  typestatistics = "parametric"
)

# Response by biomarker status
response_by_biomarker <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "treatment_response",
  group = "biomarker_status",
  typestatistics = "parametric"
)
```

### Statistical Method Comparison

``` r

# Compare different statistical approaches
variable_of_interest <- "tumor_grade"
grouping_variable <- "treatment_arm"

# Frequentist approach (Pearson's chi-squared; Fisher's exact on sparse 2x2 tables)
param_result <- do.call(jjpiestats, list(
  data = jjpiestats_test_data,
  dep = variable_of_interest,
  group = grouping_variable,
  typestatistics = "parametric"
))

# Bayesian approach
bayes_result <- do.call(jjpiestats, list(
  data = jjpiestats_test_data,
  dep = variable_of_interest,
  group = grouping_variable,
  typestatistics = "bayes"
))
```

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

``` r

# Structure of test data
str(jjpiestats_test_data)

# Key variables for pie chart analysis include treatment_response,
# disease_severity, tumor_grade, treatment_arm, hospital_site, gender,
# biomarker_status, adverse_event_grade and region (all factors)
```

## Best Practices (Given Pie Chart Limitations)

### Data Preparation

1.  **Limit categories**: Maximum 5 categories for readability
2.  **Review rare categories.** Combine levels only when the merged
    outcome has a defensible interpretation. Preserve clinically
    distinct outcomes even if rare.
3.  **Order meaningfully**: For ordinal data, maintain natural order
4.  **Handle missing data**: Decide whether to exclude or show as
    category

### Statistical Considerations

- **Sample size**: Ensure adequate power for detecting associations
- **Expected cell counts**: Check assumptions for Chi-square tests
- **Multiple testing**: Consider correction for multiple comparisons
- **Effect size.** Report the estimate and interval shown for the test.
  One-way goodness-of-fit gives Pearson’s C, Pearson’s association test
  gives bias-corrected Cramér’s V, and McNemar’s test gives Cohen’s g.
  For Fisher’s exact test, report the conditional odds ratio and its
  interval where estimable. The interpretation panel explains the Fisher
  subtitle when it is used.
- **Interpretation**: A significant chi-squared test shows an
  association, not causation; a non-significant one does not prove
  independence

Fisher’s two-sided exact $`p`$-value and the equal-tailed exact
confidence interval can cross their conventional cutoffs differently.
For example, the Satellite panel in **Sparse categorical tables by
laboratory site** gives $`p = 0.0339`$ and an odds ratio interval of
approximately 0.0012 to 1.1543 at 95% confidence. Report both
quantities. The chart adds precision when a positive limit would round
to zero.

### Visualization Guidelines

``` r

# Recommended practices when using pie charts:

# 1. Limit to 3-5 categories maximum
jjpiestats(
  data = subset(
    jjpiestats_test_data,
    disease_severity %in% c("Mild", "Moderate", "Severe")
  ),
  dep = "disease_severity"
)

# 2. Use when part-to-whole relationship is key
# (Total adds to 100%)

# 3. Ensure clear category differences
# (Each slice should be >10% ideally)

# 4. Consider accessibility
# (Color patterns, not just colors)
```

### When to Use Alternatives

Consider `jjbarstats` instead when: - Comparing values across categories
is important - You have \>5 categories - Precise value reading is
needed - Comparing multiple groups - Publishing in scientific journals

``` r

# Use bar charts for these scenarios:
# - Multiple time points
# - Precise comparisons needed
# - >5 categories
# - Scientific publications
# - Accessibility requirements

# jjstatsplot provides jjbarstats as the recommended alternative
```

## Technical Details

### Underlying Functions

The `jjpiestats` function is built on:

- **ggstatsplot::ggpiestats**: For single pie charts with statistical
  testing (`plot1`, `plot2`)
- **ggstatsplot::ggpiestats per level + combine_plots**: For split
  analyses (`plot4`, when `grvar` is set)
- **jmvcore**: For data handling and option processing

### Statistical Tests Performed

``` r

# Tests performed based on typestatistics:

# Parametric, nonparametric and robust (identical for count data):
# - Pearson's chi-squared goodness-of-fit test (dep only)
# - Pearson's chi-squared test of independence (dep + group)
# - Fisher's exact subtitle on sparse unpaired 2x2 tables when enabled
# - McNemar's test when paired = TRUE

# Bayesian:
# - Bayes factors for independence / equal proportions
# - Posterior estimates with credible intervals
```

## Clinical Applications

### Research Scenarios Where Pie Charts Might Be Used

Despite their limitations, pie charts are sometimes requested in:

1.  **Executive summaries**: High-level overview for non-technical
    audiences
2.  **Patient education**: Simple prevalence communication
3.  **Grant applications**: General population distribution overviews
4.  **Regulatory submissions**: When specifically required by guidelines

### Recommended Workflow

``` r

# Use the same variables to compare how the two charts display the data.
pie_result <- jjpiestats(
  data = jjpiestats_test_data,
  dep = "treatment_response",
  group = "treatment_arm",
  typestatistics = "parametric",
  resultssubtitle = TRUE
)

bar_result <- jjbarstats(
  data = jjpiestats_test_data,
  dep = "treatment_response",
  group = "treatment_arm",
  typestatistics = "parametric",
  resultssubtitle = TRUE
)
```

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

``` r

# This template intentionally uses an invalid example to illustrate diagnostics.
my_data <- data.frame(categorical_var = factor(rep("One category", 8)))
tryCatch(
  {
    result <- jjpiestats(
      data = my_data,
      dep = "categorical_var",
      typestatistics = "parametric"
    )
  },
  error = function(e) {
    message("Error in pie chart analysis: ", e$message)
    message("Consider these alternatives:")
    message("1. Check factor levels in your data")
    message("2. Verify the number of observed categories")

    # Diagnostic information
    cat("Data structure:\n")
    str(my_data)
    cat("\nVariable summary:\n")
    summary(my_data$categorical_var)
  }
)
```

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
dep-by-group association the test is the same (`jjbarstats` additionally
accepts several outcomes at once and a separate precision for percentage
labels; with no grouping variable `jjpiestats` runs a goodness-of-fit
test instead), but bar charts provide superior readability, comparison
ability, and accessibility.

The `jjpiestats` function is best used when pie charts are specifically
required by external stakeholders, while always providing bar chart
alternatives when possible.

## Session Information

``` r

cat(trimws(capture.output(sessionInfo()), which = "right"), sep = "\n")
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
