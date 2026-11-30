# jjscatterstats: Comprehensive Scatter Plot Analysis

## Introduction to jjscatterstats

The `jjscatterstats` function is a powerful wrapper around
[`ggstatsplot::ggscatterstats()`](https://www.indrapatil.com/ggstatsplot/reference/ggscatterstats.html)
and
[`ggstatsplot::grouped_ggscatterstats()`](https://www.indrapatil.com/ggstatsplot/reference/grouped_ggscatterstats.html)
that provides comprehensive scatter plot analysis with statistical
testing capabilities. This function is particularly useful for exploring
relationships between continuous variables in clinical and research
settings.

### Key Features

- **Statistical Analysis**: Automatic correlation analysis with multiple
  statistical approaches
- **Flexible Grouping**: Support for grouped analysis across categorical
  variables
- **Multiple Statistical Types**: Parametric, non-parametric, robust,
  and Bayesian statistics
- **Customizable Visualization**: Extensive theming and labeling options
- **Optional extras**: marginal distributions, rug plots, ggpubr scatter
  plot, clinical presets and plain-language summaries

### Loading Required Libraries

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`ggplot2`](https://ggplot2.tidyverse.org)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`dplyr`](https://dplyr.tidyverse.org)`)`\
\
`# Load example datasets`\
[`data`](https://rdrr.io/r/utils/data.html)`(``iris``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``mtcars``)`

## Basic Scatter Plot Analysis

### Simple Correlation Analysis

Let’s start with a basic scatter plot analyzing the relationship between
sepal length and petal length in the iris dataset:

\
`# Basic scatter plot with parametric correlation`\
`result_basic`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` ``"Sepal.Length"``,`\
`  group ``=`` ``"Petal.Length"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"Sepal Length vs Petal Length"``,`\
`  xtitle ``=`` ``"Sepal Length (cm)"``,`\
`  ytitle ``=`` ``"Petal Length (cm)"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_basic``)`\
`#> `\
`#>  SCATTER PLOT`\
`#> `\
`#>  You have selected to use a scatter plot with correlation analysis.`\
`#> `\
`#>  Completed Pearson correlation on 150 complete pairs.`

![](31-jjscatterstats-comprehensive_files/figure-html/basic-example-1.png)

### Different Statistical Approaches

#### Non-parametric Analysis

\
`# Non-parametric correlation (Spearman's rho)`\
`result_nonparam`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` ``"Sepal.Length"``,`\
`  group ``=`` ``"Petal.Width"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  mytitle ``=`` ``"Non-parametric Correlation Analysis"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_nonparam``)`\
`#> `\
`#>  SCATTER PLOT`\
`#> `\
`#>  Methodological notes apply to this scatter plot; review the Warnings`\
`#>  section below for details.`\
`#> `\
`#>  You have selected to use a scatter plot with correlation analysis.`\
`#> `\
`#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px`\
`#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color:`\
`#>  inherit;'>Heavy ties in 'Petal.Width': only 22 distinct values across`\
`#>  150 observations. Spearman's p-value then uses a Student-t`\
`#>  approximation rather than an exact permutation test, and coarse`\
`#>  discretization attenuates the correlation. For a variable with this`\
`#>  few levels, a test designed for ordered categories is usually the`\
`#>  better choice.`\
`#> `\
`#>  Completed Spearman correlation on 150 complete pairs.`

![](31-jjscatterstats-comprehensive_files/figure-html/nonparametric-1.png)

#### Robust Statistics

\
`# Robust correlation analysis`\
`result_robust`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` ``"Sepal.Width"``,`\
`  group ``=`` ``"Petal.Length"``,`\
`  typestatistics ``=`` ``"robust"``,`\
`  mytitle ``=`` ``"Robust Correlation Analysis"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_robust``)`\
`#> `\
`#>  SCATTER PLOT`\
`#> `\
`#>  Important data or statistical assumption cautions were detected for`\
`#>  this correlation; review the Warnings section below before`\
`#>  interpreting the coefficient.`\
`#> `\
`#>  You have selected to use a scatter plot with correlation analysis.`\
`#> `\
`#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px`\
`#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color: inherit;'>The`\
`#>  relationship is not a straight line: a curved fit explains 38% of the`\
`#>  variation where a straight one explains 18%. This correlation measures`\
`#>  only the linear part, so it understates a real association here - a`\
`#>  coefficient near zero does NOT mean the two variables are unrelated.`\
`#>  Read the scatter plot itself before concluding anything.`\
`#> `\
`#>  Completed Winsorized Pearson correlation on 150 complete pairs.`

![](31-jjscatterstats-comprehensive_files/figure-html/robust-1.png)

#### Bayesian Analysis

\
`# Bayesian correlation analysis`\
`result_bayes`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` ``"Sepal.Length"``,`\
`  group ``=`` ``"Sepal.Width"``,`\
`  typestatistics ``=`` ``"bayes"``,`\
`  mytitle ``=`` ``"Bayesian Correlation Analysis"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_bayes``)`\
`#> `\
`#>  SCATTER PLOT`\
`#> `\
`#>  You have selected to use a scatter plot with correlation analysis.`\
`#> `\
`#>  Completed Bayesian Pearson correlation on 150 complete pairs.`

![](31-jjscatterstats-comprehensive_files/figure-html/bayesian-1.png)

## Grouped Analysis

### Scatter Plot by Species

One of the most powerful features is the ability to create grouped
scatter plots:

\
`# Grouped scatter plot by species`\
`result_grouped`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` ``"Sepal.Length"``,`\
`  group ``=`` ``"Petal.Length"``,`\
`  grvar ``=`` ``"Species"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"Correlation Analysis by Species"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_grouped``)`\
`#> `\
`#>  SCATTER PLOT`\
`#> `\
`#>  Methodological notes apply to this scatter plot; review the Warnings`\
`#>  section below for details.`\
`#> `\
`#>  You have selected to use a scatter plot with correlation analysis.`\
`#> `\
`#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px`\
`#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color: inherit;'>One`\
`#>  test per group, unadjusted. Each of the 3 panels shows its own`\
`#>  correlation tested at the nominal level, with no correction for the`\
`#>  fact that 3 tests are being read together. If you are screening groups`\
`#>  rather than testing one pre-specified comparison, adjust the p-values`\
`#>  yourself (Holm or FDR over the 3 values) before drawing conclusions.`\
`#> `\
`#>  Completed Pearson correlation on 150 complete pairs across 3 groups.`

![](31-jjscatterstats-comprehensive_files/figure-html/grouped-analysis-1.png)![](31-jjscatterstats-comprehensive_files/figure-html/grouped-analysis-2.png)

### Multiple Group Analysis with mtcars

\
`# Prepare mtcars data`\
`mtcars_modified`` ``<-`` ``mtcars`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`mutate`](https://dplyr.tidyverse.org/reference/mutate.html)`(`\
`    transmission ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``am``, levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0``, ``1``)``, labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Automatic"``, ``"Manual"``)``)``,`\
`    cylinders ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``cyl``)`\
`  ``)`\
\
`# Grouped analysis of mpg vs horsepower by transmission type`\
`result_mtcars`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``mtcars_modified``,`\
`  dep ``=`` ``"hp"``,`\
`  group ``=`` ``"mpg"``,`\
`  grvar ``=`` ``"transmission"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"MPG vs Horsepower by Transmission Type"``,`\
`  xtitle ``=`` ``"Horsepower"``,`\
`  ytitle ``=`` ``"Miles per Gallon"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_mtcars``)`\
`#> `\
`#>  SCATTER PLOT`\
`#> `\
`#>  Important data or statistical assumption cautions were detected for`\
`#>  this correlation; review the Warnings section below before`\
`#>  interpreting the coefficient.`\
`#> `\
`#>  You have selected to use a scatter plot with correlation analysis.`\
`#> `\
`#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px`\
`#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color: inherit;'>One`\
`#>  test per group, unadjusted. Each of the 2 panels shows its own`\
`#>  correlation tested at the nominal level, with no correction for the`\
`#>  fact that 2 tests are being read together. If you are screening groups`\
`#>  rather than testing one pre-specified comparison, adjust the p-values`\
`#>  yourself (Holm or FDR over the 2 values) before drawing conclusions.`\
`#> `\
`#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px`\
`#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color: inherit;'>The`\
`#>  relationship is not a straight line: a curved fit explains 76% of the`\
`#>  variation where a straight one explains 60%. This correlation measures`\
`#>  only the linear part, so it understates a real association here - a`\
`#>  coefficient near zero does NOT mean the two variables are unrelated.`\
`#>  Read the scatter plot itself before concluding anything.`\
`#> `\
`#>  Completed Pearson correlation on 32 complete pairs across 2 groups.`

![](31-jjscatterstats-comprehensive_files/figure-html/mtcars-grouped-1.png)![](31-jjscatterstats-comprehensive_files/figure-html/mtcars-grouped-2.png)

## Clinical Research Applications

### Using Clinical Test Data

\
`# Example with clinical data (if available)`\
`# This demonstrates typical clinical research scenarios`\
\
`# Load clinical test data (ships with the ClinicoPath umbrella package, not with`\
`# jjstatsplot: remotes::install_github("sbalci/ClinicoPathJamoviModule"))`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjscatterstats_clinical"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Analyze tumor size vs Ki67 percentage`\
`clinical_result`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``jjscatterstats_clinical``,`\
`  dep ``=`` ``"tumor_size_mm"``,`\
`  group ``=`` ``"ki67_percentage"``,`\
`  grvar ``=`` ``"stage"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"Tumor Size vs Ki67 by Cancer Stage"``,`\
`  xtitle ``=`` ``"Tumor Size (mm)"``,`\
`  ytitle ``=`` ``"Ki67 Percentage (%)"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``clinical_result``)`

### Biomarker Correlation Analysis

\
`# Biomarker correlation analysis`\
`biomarker_result`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``jjscatterstats_clinical``,`\
`  dep ``=`` ``"mutation_count"``,`\
`  group ``=`` ``"survival_months"``,`\
`  grvar ``=`` ``"histology"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  mytitle ``=`` ``"Mutation Count vs Survival by Histology"``,`\
`  xtitle ``=`` ``"Mutation Count"``,`\
`  ytitle ``=`` ``"Survival (months)"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``biomarker_result``)`

## Advanced Customization

### Theme Customization

\
`# Using original ggstatsplot theme`\
`result_original_theme`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` ``"Sepal.Length"``,`\
`  group ``=`` ``"Petal.Length"``,`\
`  originaltheme ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Original ggstatsplot Theme"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_original_theme``)`\
`#> `\
`#>  SCATTER PLOT`\
`#> `\
`#>  You have selected to use a scatter plot with correlation analysis.`\
`#> `\
`#>  Completed Pearson correlation on 150 complete pairs.`

![](31-jjscatterstats-comprehensive_files/figure-html/theme-custom-1.png)

### Custom Labels and Titles

\
`# Comprehensive labeling`\
`result_labeled`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` ``"wt"``,`\
`  group ``=`` ``"mpg"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"Vehicle Weight vs Fuel Efficiency"``,`\
`  xtitle ``=`` ``"Weight (1000 lbs)"``,`\
`  ytitle ``=`` ``"Miles per Gallon"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_labeled``)`\
`#> `\
`#>  SCATTER PLOT`\
`#> `\
`#>  You have selected to use a scatter plot with correlation analysis.`\
`#> `\
`#>  Completed Pearson correlation on 32 complete pairs.`

![](31-jjscatterstats-comprehensive_files/figure-html/custom-labels-1.png)

### Controlling Statistical Results Display

\
`# Hide statistical results subtitle`\
`result_no_stats`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` ``"Sepal.Width"``,`\
`  group ``=`` ``"Petal.Width"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"Clean Plot Without Statistics"``,`\
`  resultssubtitle ``=`` ``FALSE`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_no_stats``)`\
`#> `\
`#>  SCATTER PLOT`\
`#> `\
`#>  Important data or statistical assumption cautions were detected for`\
`#>  this correlation; review the Warnings section below before`\
`#>  interpreting the coefficient.`\
`#> `\
`#>  You have selected to use a scatter plot with correlation analysis.`\
`#> `\
`#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px`\
`#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color: inherit;'>The`\
`#>  relationship is not a straight line: a curved fit explains 38% of the`\
`#>  variation where a straight one explains 13%. This correlation measures`\
`#>  only the linear part, so it understates a real association here - a`\
`#>  coefficient near zero does NOT mean the two variables are unrelated.`\
`#>  Read the scatter plot itself before concluding anything.`\
`#> `\
`#>  Completed Pearson correlation on 150 complete pairs.`

![](31-jjscatterstats-comprehensive_files/figure-html/results-control-1.png)

## Performance Considerations

### Large Dataset Handling

\
`# Performance test with a larger simulated dataset`\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``1``)`\
`jjscatterstats_performance`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  measurement_1 ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``5000``)``,`\
`  lab_id ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`[`sample`](https://rdrr.io/r/base/sample.html)`(`[`paste0`](https://rdrr.io/r/base/paste.html)`(``"Lab"``, ``1``:``5``)``, ``5000``, replace ``=`` ``TRUE``)``)`\
`)`\
`jjscatterstats_performance``$``measurement_2`` ``<-`` ``0.5`` ``*`` ``jjscatterstats_performance``$``measurement_1`` ``+`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``5000``)`\
\
`start_time`` ``<-`` `[`Sys.time`](https://rdrr.io/r/base/Sys.time.html)`(``)`\
`performance_result`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``jjscatterstats_performance``,`\
`  dep ``=`` ``"measurement_1"``,`\
`  group ``=`` ``"measurement_2"``,`\
`  grvar ``=`` ``"lab_id"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"Performance Test - Large Dataset"`\
`)`\
`end_time`` ``<-`` `[`Sys.time`](https://rdrr.io/r/base/Sys.time.html)`(``)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Rendering time:"``, `[`difftime`](https://rdrr.io/r/base/difftime.html)`(``end_time``, ``start_time``, units ``=`` ``"secs"``)``, ``"seconds\n"``)`\
[`print`](https://rdrr.io/r/base/print.html)`(``performance_result``)`

## Edge Cases and Data Validation

### Handling Missing Values

\
`# Create data with missing values`\
`iris_with_na`` ``<-`` ``iris`\
`iris_with_na``[``1``:``10``, ``"Sepal.Length"``]`` ``<-`` ``NA`\
`iris_with_na``[``15``:``20``, ``"Petal.Length"``]`` ``<-`` ``NA`\
\
`# Rows with a missing value in either variable are excluded (complete pairs only)`\
`result_na`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``iris_with_na``,`\
`  dep ``=`` ``"Sepal.Length"``,`\
`  group ``=`` ``"Petal.Length"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"Handling Missing Values"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_na``)`\
`#> `\
`#>  SCATTER PLOT`\
`#> `\
`#>  You have selected to use a scatter plot with correlation analysis.`\
`#> `\
`#>  Completed Pearson correlation on 134 complete pairs.`

![](31-jjscatterstats-comprehensive_files/figure-html/missing-values-1.png)

### Input Validation

\
`# Example of error handling`\
[`try`](https://rdrr.io/r/base/try.html)`(``{`\
`  ``result_error`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`    data ``=`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(``)``,  ``# Empty dataset`\
`    dep ``=`` ``"nonexistent"``,`\
`    group ``=`` ``"variable"``,`\
`    typestatistics ``=`` ``"parametric"`\
`  ``)`\
`}``)`\
`#> Error : Argument 'dep' contains 'nonexistent' which is not present in the dataset`

## Best Practices and Recommendations

### Statistical Type Selection

- **Parametric**: Pearson correlation; assumes a linear relationship and
  is sensitive to outliers
- **Non-parametric**: Spearman’s rank correlation; for monotonic
  relationships, ordinal or skewed data
- **Robust**: 20% Winsorized Pearson correlation; reduces the influence
  of outliers
- **Bayesian**: Bayesian Pearson correlation with a default (not
  user-elicited) prior; reports a Bayes factor and posterior estimate
  with a credible interval

A non-significant correlation does not show that the variables are
unrelated (the study may be underpowered, or the relationship
non-monotonic), and a correlation alone does not establish causation.

### Visualization Guidelines

1.  **Choose appropriate variables**: Both x and y should be continuous
2.  **Consider grouping**: Use grouping variables to reveal subgroup
    patterns
3.  **Label clearly**: Always provide meaningful titles and axis labels
4.  **Statistical reporting**: Include statistical results unless
    specifically hiding them

### Performance Tips

1.  **Large datasets**: Very large datasets render slowly (every point
    is drawn); consider sampling for exploration
2.  **Grouping variables**: Limit grouping variables to reasonable
    numbers of levels (\< 10)

## Troubleshooting Common Issues

### Variable Type Issues

\
`# Ensure variables are numeric`\
[`str`](https://rdrr.io/r/utils/str.html)`(``iris``[`[`c`](https://rdrr.io/r/base/c.html)`(``"Sepal.Length"``, ``"Petal.Length"``)``]``)`\
`#> 'data.frame':    150 obs. of  2 variables:`\
`#>  $ Sepal.Length: num  5.1 4.9 4.7 4.6 5 5.4 4.6 5 4.4 4.9 ...`\
`#>  $ Petal.Length: num  1.4 1.4 1.3 1.5 1.4 1.7 1.4 1.5 1.4 1.5 ...`\
\
`# Both variables should be numeric (continuous); check types before the analysis`

### Memory and Performance

\
`# For very large datasets, consider:`\
`# 1. Sampling your data first`\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``123``)`\
`sampled_data`` ``<-`` ``iris``[`[`sample`](https://rdrr.io/r/base/sample.html)`(`[`nrow`](https://rdrr.io/r/base/nrow.html)`(``iris``)``, ``100``)``, ``]`\
\
`result_sampled`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``sampled_data``,`\
`  dep ``=`` ``"Sepal.Length"``,`\
`  group ``=`` ``"Petal.Length"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
\
`# 2. Using simpler statistical methods for initial exploration`\
`result_simple`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` ``"Sepal.Length"``,`\
`  group ``=`` ``"Petal.Length"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``FALSE``  ``# Faster rendering`\
`)`

## Summary

The `jjscatterstats` function provides a comprehensive solution for
scatter plot analysis with:

- Multiple statistical testing approaches
- Flexible grouping capabilities
- Extensive customization options
- Robust error handling and validation

This makes it an excellent choice for exploratory data analysis,
clinical research, and statistical reporting in the jamovi environment.

### Function Reference

For complete parameter documentation, see:

- [ggstatsplot::ggscatterstats](https://indrajeetpatil.github.io/ggstatsplot/reference/ggscatterstats.html)
- [ggstatsplot::grouped_ggscatterstats](https://indrajeetpatil.github.io/ggstatsplot/reference/grouped_ggscatterstats.html)

\
`# Session information`\
[`sessionInfo`](https://rdrr.io/r/utils/sessionInfo.html)`(``)`\
`#> R version 4.6.0 (2026-04-24)`\
`#> Platform: aarch64-apple-darwin23`\
`#> Running under: macOS 27.2.1`\
`#> `\
`#> Matrix products: default`\
`#> BLAS:   /Library/Frameworks/R.framework/Versions/4.6/Resources/lib/libRblas.0.dylib `\
`#> LAPACK: /Library/Frameworks/R.framework/Versions/4.6/Resources/lib/libRlapack.dylib;  LAPACK version 3.12.1`\
`#> `\
`#> locale:`\
`#> [1] C.UTF-8/C.UTF-8/C.UTF-8/C/C.UTF-8/C.UTF-8`\
`#> `\
`#> time zone: Europe/Istanbul`\
`#> tzcode source: internal`\
`#> `\
`#> attached base packages:`\
`#> [1] stats     graphics  grDevices utils     datasets  methods   base     `\
`#> `\
`#> other attached packages:`\
`#> [1] dplyr_1.2.1       ggplot2_4.0.3     jjstatsplot_1.1.7`\
`#> `\
`#> loaded via a namespace (and not attached):`\
`#>   [1] ggstatsplot_1.1.1         splines_4.6.0            `\
`#>   [3] later_1.4.8               tibble_3.3.1             `\
`#>   [5] ggpp_0.6.1                jmvcore_2.7.38           `\
`#>   [7] polyclip_1.10-7           datawizard_1.4.0         `\
`#>   [9] hardhat_1.4.3             rpart_4.1.27             `\
`#>  [11] ggExtra_0.11.0            lifecycle_1.0.5          `\
`#>  [13] rstatix_1.1.0             globals_0.19.1           `\
`#>  [15] lattice_0.23-1            MASS_7.3-66              `\
`#>  [17] insight_1.5.4             ggdist_3.3.3             `\
`#>  [19] backports_1.5.1           magrittr_2.0.5           `\
`#>  [21] sass_0.4.10               rmarkdown_2.32           `\
`#>  [23] jquerylib_0.1.4           yaml_2.3.12              `\
`#>  [25] httpuv_1.6.17             otel_0.2.0               `\
`#>  [27] cowplot_1.2.0             pbapply_1.7-5            `\
`#>  [29] RColorBrewer_1.1-3        easyalluvial_0.4.1       `\
`#>  [31] lubridate_1.9.5           multcomp_1.4-32          `\
`#>  [33] abind_1.4-8               purrr_1.2.2              `\
`#>  [35] nnet_7.3-21               TH.data_1.1-5            `\
`#>  [37] tweenr_2.0.3              sandwich_3.1-3           `\
`#>  [39] ipred_0.9-16              lava_1.9.3               `\
`#>  [41] ggrepel_0.9.8             listenv_1.0.0            `\
`#>  [43] correlation_0.8.8         moments_0.14.1           `\
`#>  [45] MatrixModels_0.5-4        parallelly_1.48.0        `\
`#>  [47] pkgdown_2.2.1             codetools_0.2-20         `\
`#>  [49] DT_0.34.0                 ggforce_0.5.0            `\
`#>  [51] tidyselect_1.2.1          farver_2.1.2             `\
`#>  [53] viridis_0.6.5             effectsize_1.0.3         `\
`#>  [55] WRS2_1.1-7                jsonlite_2.0.0           `\
`#>  [57] progressr_1.0.0           Formula_1.2-6            `\
`#>  [59] ggridges_0.5.7            ggalluvial_0.12.6        `\
`#>  [61] survival_3.8-12           emmeans_2.0.4            `\
`#>  [63] systemfonts_1.3.2         tools_4.6.0              `\
`#>  [65] waffle_1.0.2              ragg_1.5.2               `\
`#>  [67] Rcpp_1.1.2                glue_1.8.1               `\
`#>  [69] prodlim_2026.03.11        gridExtra_2.3.1          `\
`#>  [71] Rttf2pt1_1.3.14           xfun_0.61                `\
`#>  [73] mgcv_1.9-4                distributional_0.9.0     `\
`#>  [75] ggsegmentedtotalbar_0.1.0 withr_3.0.3              `\
`#>  [77] fastmap_1.2.0             boot_1.3-32              `\
`#>  [79] digest_0.6.39             timechange_0.4.0         `\
`#>  [81] R6_2.6.1                  mime_0.13                `\
`#>  [83] estimability_2.0.0        ggprism_1.0.7            `\
`#>  [85] textshaping_1.0.5         ggrain_0.1.2             `\
`#>  [87] tidyr_1.3.2               generics_0.1.4           `\
`#>  [89] data.table_1.18.6.1       recipes_1.4.0            `\
`#>  [91] class_7.3-24              htmlwidgets_1.6.4        `\
`#>  [93] parameters_0.29.3         pkgconfig_2.0.3          `\
`#>  [95] gtable_0.3.6              timeDate_4052.112        `\
`#>  [97] statsExpressions_2.1.1    S7_0.2.2                 `\
`#>  [99] BayesFactor_0.9.12-4.8    htmltools_0.5.9          `\
`#> [101] carData_3.0-6             scales_1.4.0             `\
`#> [103] gower_1.0.2               knitr_1.52               `\
`#> [105] coda_0.19-4.1             nlme_3.1-171             `\
`#> [107] curl_8.0.0                ggcorrplot_0.3.0         `\
`#> [109] cachem_1.1.0              zoo_1.9-0                `\
`#> [111] stringr_1.6.0             parallel_4.6.0           `\
`#> [113] miniUI_0.1.2              extrafont_0.20           `\
`#> [115] desc_1.4.3                pillar_1.11.1            `\
`#> [117] grid_4.6.0                reshape_0.8.10           `\
`#> [119] vctrs_0.7.3               promises_1.5.0           `\
`#> [121] ggpubr_1.0.0              car_3.1-5                `\
`#> [123] xtable_1.8-8              extrafontdb_1.1          `\
`#> [125] paletteer_1.7.0           evaluate_1.0.5           `\
`#> [127] mvtnorm_1.4-2             cli_3.6.6                `\
`#> [129] compiler_4.6.0            rlang_1.3.0              `\
`#> [131] rstantools_2.7.1          future.apply_1.20.2      `\
`#> [133] ggsignif_0.6.4            labeling_0.4.3           `\
`#> [135] rematch2_2.1.2            plyr_1.8.9               `\
`#> [137] forcats_1.0.1             fs_2.1.0                 `\
`#> [139] stringi_1.8.9             viridisLite_0.4.3        `\
`#> [141] bayestestR_0.19.0         Matrix_1.7-6             `\
`#> [143] hms_1.1.4                 patchwork_1.3.2          `\
`#> [145] future_1.75.0             shiny_1.14.0             `\
`#> [147] haven_2.5.5               igraph_2.3.3             `\
`#> [149] broom_1.0.13              RcppParallel_6.2.1       `\
`#> [151] bslib_0.12.0              polynom_1.4-1`
