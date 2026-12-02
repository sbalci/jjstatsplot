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

``` r

library(jjstatsplot)
library(ggplot2)
library(dplyr)

# Load example datasets
data(iris)
data(mtcars)
```

## Basic Scatter Plot Analysis

### Simple Correlation Analysis

Let’s start with a basic scatter plot analyzing the relationship between
sepal length and petal length in the iris dataset:

``` r

# Basic scatter plot with parametric correlation
result_basic <- jjscatterstats(
  data = iris,
  dep = "Sepal.Length",
  group = "Petal.Length",
  typestatistics = "parametric",
  mytitle = "Sepal Length vs Petal Length",
  xtitle = "Sepal Length (cm)",
  ytitle = "Petal Length (cm)"
)

print(result_basic)
#> 
#>  SCATTER PLOT
#> 
#>  You have selected to use a scatter plot with correlation analysis.
#> 
#>  Completed Pearson correlation on 150 complete pairs.
```

![](31-jjscatterstats-comprehensive_files/figure-html/basic-example-1.png)

### Different Statistical Approaches

#### Non-parametric Analysis

``` r

# Non-parametric correlation (Spearman's rho)
result_nonparam <- jjscatterstats(
  data = iris,
  dep = "Sepal.Length",
  group = "Petal.Width",
  typestatistics = "nonparametric",
  mytitle = "Non-parametric Correlation Analysis"
)

print(result_nonparam)
#> 
#>  SCATTER PLOT
#> 
#>  Methodological notes apply to this scatter plot; review the Warnings
#>  section below for details.
#> 
#>  You have selected to use a scatter plot with correlation analysis.
#> 
#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px
#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color:
#>  inherit;'>Heavy ties in 'Petal.Width': only 22 distinct values across
#>  150 observations. Spearman's p-value uses a Student-t approximation.
#>  Coarse grouping can affect the correlation.
#> 
#>  Completed Spearman correlation on 150 complete pairs.
```

![](31-jjscatterstats-comprehensive_files/figure-html/nonparametric-1.png)

#### Robust Statistics

``` r

# Robust correlation analysis
result_robust <- jjscatterstats(
  data = iris,
  dep = "Sepal.Width",
  group = "Petal.Length",
  typestatistics = "robust",
  mytitle = "Robust Correlation Analysis"
)

print(result_robust)
#> 
#>  SCATTER PLOT
#> 
#>  Important data or statistical assumption cautions were detected for
#>  this correlation; review the Warnings section below before
#>  interpreting the coefficient.
#> 
#>  You have selected to use a scatter plot with correlation analysis.
#> 
#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px
#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color: inherit;'>The
#>  relationship is not a straight line: a curved fit explains 38% of the
#>  variation where a straight one explains 18%. This correlation measures
#>  only the linear part, so it understates a real association here - a
#>  coefficient near zero does NOT mean the two variables are unrelated.
#>  Read the scatter plot itself before concluding anything.
#> 
#>  Completed Winsorized Pearson correlation on 150 complete pairs.
```

![](31-jjscatterstats-comprehensive_files/figure-html/robust-1.png)

#### Bayesian Analysis

``` r

# Bayesian correlation analysis
result_bayes <- jjscatterstats(
  data = iris,
  dep = "Sepal.Length",
  group = "Sepal.Width",
  typestatistics = "bayes",
  mytitle = "Bayesian Correlation Analysis"
)

print(result_bayes)
#> 
#>  SCATTER PLOT
#> 
#>  You have selected to use a scatter plot with correlation analysis.
#> 
#>  Completed Bayesian Pearson correlation on 150 complete pairs.
```

![](31-jjscatterstats-comprehensive_files/figure-html/bayesian-1.png)

## Grouped Analysis

### Scatter Plot by Species

One of the most powerful features is the ability to create grouped
scatter plots:

``` r

# Grouped scatter plot by species
result_grouped <- jjscatterstats(
  data = iris,
  dep = "Sepal.Length",
  group = "Petal.Length",
  grvar = "Species",
  typestatistics = "parametric",
  mytitle = "Correlation Analysis by Species"
)

print(result_grouped)
#> 
#>  SCATTER PLOT
#> 
#>  Methodological notes apply to this scatter plot; review the Warnings
#>  section below for details.
#> 
#>  You have selected to use a scatter plot with correlation analysis.
#> 
#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px
#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color: inherit;'>One
#>  test per group, unadjusted. Each of the 3 panels shows its own
#>  correlation tested at the nominal level, with no correction for the
#>  fact that 3 tests are being read together. If you are screening groups
#>  rather than testing one pre-specified comparison, adjust the p-values
#>  yourself (Holm or FDR over the 3 values) before drawing conclusions.
#> 
#>  Completed Pearson correlation on 150 complete pairs across 3 groups.
```

![](31-jjscatterstats-comprehensive_files/figure-html/grouped-analysis-1.png)![](31-jjscatterstats-comprehensive_files/figure-html/grouped-analysis-2.png)

### Multiple Group Analysis with mtcars

``` r

# Prepare mtcars data
mtcars_modified <- mtcars %>%
  mutate(
    transmission = factor(am, levels = c(0, 1), labels = c("Automatic", "Manual")),
    cylinders = factor(cyl)
  )

# Grouped analysis of mpg vs horsepower by transmission type
result_mtcars <- jjscatterstats(
  data = mtcars_modified,
  dep = "hp",
  group = "mpg",
  grvar = "transmission",
  typestatistics = "parametric",
  mytitle = "MPG vs Horsepower by Transmission Type",
  xtitle = "Horsepower",
  ytitle = "Miles per Gallon"
)

print(result_mtcars)
#> 
#>  SCATTER PLOT
#> 
#>  Important data or statistical assumption cautions were detected for
#>  this correlation; review the Warnings section below before
#>  interpreting the coefficient.
#> 
#>  You have selected to use a scatter plot with correlation analysis.
#> 
#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px
#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color: inherit;'>One
#>  test per group, unadjusted. Each of the 2 panels shows its own
#>  correlation tested at the nominal level, with no correction for the
#>  fact that 2 tests are being read together. If you are screening groups
#>  rather than testing one pre-specified comparison, adjust the p-values
#>  yourself (Holm or FDR over the 2 values) before drawing conclusions.
#> 
#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px
#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color: inherit;'>The
#>  relationship is not a straight line: a curved fit explains 76% of the
#>  variation where a straight one explains 60%. This correlation measures
#>  only the linear part, so it understates a real association here - a
#>  coefficient near zero does NOT mean the two variables are unrelated.
#>  Read the scatter plot itself before concluding anything.
#> 
#>  Completed Pearson correlation on 32 complete pairs across 2 groups.
```

![](31-jjscatterstats-comprehensive_files/figure-html/mtcars-grouped-1.png)![](31-jjscatterstats-comprehensive_files/figure-html/mtcars-grouped-2.png)

## Clinical Research Applications

### Using Clinical Test Data

``` r

# Example with clinical data (if available)
# This demonstrates typical clinical research scenarios

# Load clinical test data (ships with jjstatsplot)
data("jjscatterstats_clinical", package = "jjstatsplot")

# Examine two measurements of glycemia within diagnosis categories.
clinical_result <- jjscatterstats(
  data = jjscatterstats_clinical,
  dep = "glucose",
  group = "hemoglobin_a1c",
  grvar = "diagnosis",
  typestatistics = "parametric",
  resultssubtitle = TRUE,
  mytitle = "Glucose and HbA1c by Diagnosis",
  xtitle = "Glucose",
  ytitle = "HbA1c"
)

print(clinical_result)
```

### Biomarker Correlation Analysis

``` r

# Biomarker correlation analysis
biomarker_result <- jjscatterstats(
  data = jjscatterstats_clinical,
  dep = "triglycerides",
  group = "hdl_cholesterol",
  grvar = "diagnosis",
  typestatistics = "nonparametric",
  resultssubtitle = TRUE,
  mytitle = "Triglycerides and HDL Cholesterol by Diagnosis",
  xtitle = "Triglycerides",
  ytitle = "HDL cholesterol"
)

print(biomarker_result)
```

## Advanced Customization

### Theme Customization

``` r

# Using original ggstatsplot theme
result_original_theme <- jjscatterstats(
  data = iris,
  dep = "Sepal.Length",
  group = "Petal.Length",
  originaltheme = TRUE,
  mytitle = "Original ggstatsplot Theme"
)

print(result_original_theme)
#> 
#>  SCATTER PLOT
#> 
#>  You have selected to use a scatter plot with correlation analysis.
#> 
#>  Completed Pearson correlation on 150 complete pairs.
```

![](31-jjscatterstats-comprehensive_files/figure-html/theme-custom-1.png)

### Custom Labels and Titles

``` r

# Comprehensive labeling
result_labeled <- jjscatterstats(
  data = mtcars,
  dep = "wt",
  group = "mpg",
  typestatistics = "parametric",
  mytitle = "Vehicle Weight vs Fuel Efficiency",
  xtitle = "Weight (1000 lbs)",
  ytitle = "Miles per Gallon",
  resultssubtitle = TRUE
)

print(result_labeled)
#> 
#>  SCATTER PLOT
#> 
#>  You have selected to use a scatter plot with correlation analysis.
#> 
#>  Completed Pearson correlation on 32 complete pairs.
```

![](31-jjscatterstats-comprehensive_files/figure-html/custom-labels-1.png)

### Controlling Statistical Results Display

``` r

# Hide statistical results subtitle
result_no_stats <- jjscatterstats(
  data = iris,
  dep = "Sepal.Width",
  group = "Petal.Width",
  typestatistics = "parametric",
  mytitle = "Clean Plot Without Statistics",
  resultssubtitle = FALSE
)

print(result_no_stats)
#> 
#>  SCATTER PLOT
#> 
#>  Important data or statistical assumption cautions were detected for
#>  this correlation; review the Warnings section below before
#>  interpreting the coefficient.
#> 
#>  You have selected to use a scatter plot with correlation analysis.
#> 
#>  <p style='background-color: rgba(255, 193, 7, 0.14); border-left: 4px
#>  solid #ffc107; padding: 8px 12px; margin: 6px 0; color: inherit;'>The
#>  relationship is not a straight line: a curved fit explains 38% of the
#>  variation where a straight one explains 13%. This correlation measures
#>  only the linear part, so it understates a real association here - a
#>  coefficient near zero does NOT mean the two variables are unrelated.
#>  Read the scatter plot itself before concluding anything.
#> 
#>  Completed Pearson correlation on 150 complete pairs.
```

![](31-jjscatterstats-comprehensive_files/figure-html/results-control-1.png)

## Performance Considerations

### Large Dataset Handling

``` r

# Performance test with a larger simulated dataset
set.seed(1)
jjscatterstats_performance <- data.frame(
  measurement_1 = rnorm(5000),
  lab_id = factor(sample(paste0("Lab", 1:5), 5000, replace = TRUE))
)
jjscatterstats_performance$measurement_2 <- 0.5 * jjscatterstats_performance$measurement_1 + rnorm(5000)

start_time <- Sys.time()
performance_result <- jjscatterstats(
  data = jjscatterstats_performance,
  dep = "measurement_1",
  group = "measurement_2",
  grvar = "lab_id",
  typestatistics = "parametric",
  mytitle = "Performance Test - Large Dataset"
)
end_time <- Sys.time()

cat("Rendering time:", difftime(end_time, start_time, units = "secs"), "seconds\n")
print(performance_result)
```

## Edge Cases and Data Validation

### Handling Missing Values

``` r

# Create data with missing values
iris_with_na <- iris
iris_with_na[1:10, "Sepal.Length"] <- NA
iris_with_na[15:20, "Petal.Length"] <- NA

# Rows with a missing value in either variable are excluded (complete pairs only)
result_na <- jjscatterstats(
  data = iris_with_na,
  dep = "Sepal.Length",
  group = "Petal.Length",
  typestatistics = "parametric",
  mytitle = "Handling Missing Values"
)

print(result_na)
#> 
#>  SCATTER PLOT
#> 
#>  You have selected to use a scatter plot with correlation analysis.
#> 
#>  Completed Pearson correlation on 134 complete pairs.
```

![](31-jjscatterstats-comprehensive_files/figure-html/missing-values-1.png)

### Input Validation

``` r

# Example of error handling
try({
  result_error <- jjscatterstats(
    data = data.frame(),  # Empty dataset
    dep = "nonexistent",
    group = "variable",
    typestatistics = "parametric"
  )
})
#> Error : Argument 'dep' contains 'nonexistent' which is not present in the dataset
```

## Best Practices and Recommendations

The optional ggpubr panel has a separate correlation-method selector.
When you choose Spearman in both panels, the annotations use the same
inference for the same observations, including the exact permutation
test for perfectly aligned tied ranks.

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

``` r

# Ensure variables are numeric
str(iris[c("Sepal.Length", "Petal.Length")])
#> 'data.frame':    150 obs. of  2 variables:
#>  $ Sepal.Length: num  5.1 4.9 4.7 4.6 5 5.4 4.6 5 4.4 4.9 ...
#>  $ Petal.Length: num  1.4 1.4 1.3 1.5 1.4 1.7 1.4 1.5 1.4 1.5 ...

# Both variables should be numeric (continuous); check types before the analysis
```

### Memory and Performance

``` r

# For very large datasets, consider:
# 1. Sampling your data first
set.seed(123)
sampled_data <- iris[sample(nrow(iris), 100), ]

result_sampled <- jjscatterstats(
  data = sampled_data,
  dep = "Sepal.Length",
  group = "Petal.Length",
  typestatistics = "parametric"
)

# 2. Using simpler statistical methods for initial exploration
result_simple <- jjscatterstats(
  data = iris,
  dep = "Sepal.Length",
  group = "Petal.Length",
  typestatistics = "parametric",
  resultssubtitle = FALSE  # Faster rendering
)
```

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

``` r

# Session information
sessionInfo()
#> R version 4.6.2 (2026-10-29)
#> Platform: x86_64-pc-linux-gnu
#> Running under: Ubuntu 26.04.1 LTS
#> 
#> Matrix products: default
#> BLAS:   /usr/lib/x86_64-linux-gnu/openblas-pthread/libblas.so.3 
#> LAPACK: /usr/lib/x86_64-linux-gnu/openblas-pthread/libopenblasp-r0.3.32.so;  LAPACK version 3.12.0
#> 
#> locale:
#>  [1] LC_CTYPE=C.UTF-8       LC_NUMERIC=C           LC_TIME=C.UTF-8       
#>  [4] LC_COLLATE=C.UTF-8     LC_MONETARY=C.UTF-8    LC_MESSAGES=C.UTF-8   
#>  [7] LC_PAPER=C.UTF-8       LC_NAME=C              LC_ADDRESS=C          
#> [10] LC_TELEPHONE=C         LC_MEASUREMENT=C.UTF-8 LC_IDENTIFICATION=C   
#> 
#> time zone: UTC
#> tzcode source: system (glibc)
#> 
#> attached base packages:
#> [1] stats     graphics  grDevices utils     datasets  methods   base     
#> 
#> other attached packages:
#> [1] dplyr_1.2.1       ggplot2_4.0.4     jjstatsplot_1.1.9
#> 
#> loaded via a namespace (and not attached):
#>   [1] RColorBrewer_1.1-3        ggrain_0.1.2             
#>   [3] jsonlite_2.0.0            datawizard_1.5.0         
#>   [5] correlation_0.8.8         magrittr_2.0.5           
#>   [7] farver_2.1.2              rmarkdown_2.32           
#>   [9] fs_2.1.0                  ragg_1.5.2               
#>  [11] vctrs_0.7.3               effectsize_1.0.3         
#>  [13] rstatix_1.1.0             htmltools_0.5.9          
#>  [15] forcats_1.0.1             polynom_1.4-1            
#>  [17] curl_8.2.0                distributional_0.9.0     
#>  [19] haven_2.5.5               broom_1.0.13             
#>  [21] Formula_1.2-6             sass_0.5.0               
#>  [23] parallelly_1.50.0         bslib_0.12.0             
#>  [25] htmlwidgets_1.6.4         desc_1.4.3               
#>  [27] plyr_1.8.9                lubridate_1.9.5          
#>  [29] cachem_1.1.0              igraph_2.3.4             
#>  [31] mime_0.13                 lifecycle_1.0.5          
#>  [33] pkgconfig_2.0.3           Matrix_1.7-6             
#>  [35] R6_2.6.1                  fastmap_1.2.0            
#>  [37] future_1.82.0             shiny_1.15.0             
#>  [39] BayesFactor_0.9.12-4.8    digest_0.6.39            
#>  [41] reshape_0.8.10            patchwork_1.3.2          
#>  [43] textshaping_1.1.0         ggpubr_1.0.0             
#>  [45] labeling_0.4.3            progressr_1.1.0          
#>  [47] WRS2_1.1-7                timechange_0.4.0         
#>  [49] mgcv_1.9-4                polyclip_1.10-7          
#>  [51] abind_1.4-8               compiler_4.6.2           
#>  [53] withr_3.0.3               S7_1.0.0                 
#>  [55] backports_1.5.1           ggcorrplot_0.3.0         
#>  [57] viridis_0.6.5             carData_3.0-6            
#>  [59] Rttf2pt1_1.3.14           ggforce_0.6.0            
#>  [61] ggsignif_0.6.4            MASS_7.3-66              
#>  [63] lava_1.11                 ggpp_0.6.1               
#>  [65] tools_4.6.2               otel_0.3.0               
#>  [67] extrafontdb_1.1           httpuv_1.6.17            
#>  [69] future.apply_1.21.0       statsExpressions_2.2.2   
#>  [71] nnet_7.3-21               glue_1.8.1               
#>  [73] nlme_3.1-171              promises_1.5.0           
#>  [75] grid_4.6.2                generics_0.1.4           
#>  [77] recipes_1.4.0             ggsegmentedtotalbar_0.1.0
#>  [79] gtable_0.3.6              class_7.3-24             
#>  [81] tidyr_1.3.2               hms_1.1.4                
#>  [83] data.table_1.18.6.1       car_3.1-5                
#>  [85] ggrepel_0.9.8             pillar_1.11.1            
#>  [87] ggdist_3.3.3              stringr_1.6.0            
#>  [89] ggExtra_0.11.0            ggprism_1.0.7            
#>  [91] later_1.4.8               splines_4.6.2            
#>  [93] tweenr_2.0.3              moments_0.14.1           
#>  [95] lattice_0.23-1            survival_3.8-12          
#>  [97] ggstatsplot_1.1.4         tidyselect_1.2.1         
#>  [99] easyalluvial_0.4.1        miniUI_0.1.2             
#> [101] pbapply_1.7-5             knitr_1.52               
#> [103] gridExtra_2.3.1           waffle_1.0.2             
#> [105] xfun_0.63                 hardhat_1.4.4            
#> [107] jmvcore_28.3              timeDate_4052.112        
#> [109] DT_0.34.0                 stringi_1.8.9            
#> [111] yaml_2.3.12               boot_1.3-32              
#> [113] evaluate_1.0.5            codetools_0.2-20         
#> [115] extrafont_0.20            tibble_3.3.1             
#> [117] cli_3.6.6                 RcppParallel_6.2.1       
#> [119] rpart_4.1.27              xtable_1.8-8             
#> [121] parameters_0.31.0         systemfonts_1.3.4        
#> [123] jquerylib_0.1.4           Rcpp_1.1.2               
#> [125] globals_0.20.0            coda_0.19-4.1            
#> [127] parallel_4.6.2            rstantools_2.7.1         
#> [129] MatrixModels_0.5-4        pkgdown_2.2.1            
#> [131] gower_1.0.2               bayestestR_0.20.0        
#> [133] ggalluvial_0.12.6         listenv_1.1.0            
#> [135] viridisLite_0.4.3         mvtnorm_1.5-0            
#> [137] ipred_0.9-16              scales_1.4.0             
#> [139] prodlim_2026.03.11        ggridges_0.5.7           
#> [141] insight_1.7.0             purrr_1.2.2              
#> [143] rlang_1.3.0               cowplot_1.2.0
```
