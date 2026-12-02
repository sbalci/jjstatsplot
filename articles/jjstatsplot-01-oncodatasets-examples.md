# jjstatsplot: Statistical Visualization with Oncology Data

## Introduction

This vignette demonstrates the jjstatsplot module’s visualization
capabilities using oncology datasets from the `OncoDataSets` package.
We’ll create publication-ready statistical plots that combine beautiful
visualizations with rigorous statistical testing.

## Loading Required Packages

``` r

library(jjstatsplot)
library(OncoDataSets)
library(dplyr)
library(ggplot2)
```

## Example 1: Melanoma - Comparing Thickness by Ulceration

``` r

data("Melanoma_df")

# Prepare data
Melanoma_df$ulcer_status <- factor(Melanoma_df$ulcer,
                                  levels = c(0, 1),
                                  labels = c("No Ulceration", "Ulceration"))

# Log transform thickness for better visualization
Melanoma_df$log_thickness <- log(Melanoma_df$thickness + 0.1)
```

### Box-Violin Plot with Statistics

``` r

# In jamovi:
# 1. Select JJStatsPlot → Categorical vs Continuous →
#    Box-Violin Plots to Compare Between Groups
# 2. Set 'log_thickness' as dependent variable
# 3. Set 'ulcer_status' as grouping variable
# 4. Options:
#    - Type: "parametric" (Welch t-test by default) or "nonparametric" (Mann-Whitney)
#    - Centrality plotting (adds the mean/median point)
#    - Group sample sizes appear in the x-axis labels
#    - Pairwise comparisons apply only with 3+ groups (Games-Howell for parametric)
#    - Effect size: Cohen's d ("biased") or Hedges' g ("unbiased")
# 5. Customization:
#    - Title: "Tumor Thickness by Ulceration Status"
#    - X-axis: "Ulceration Status"
#    - Y-axis: "Log Tumor Thickness (mm)"
```

### Grouped Analysis by Sex

``` r

# In jamovi:
# 1. Same as above but add 'sex' to "Split By (Optional)"
# 2. This creates separate panels for males and females
# 3. Compare patterns across sexes (each panel has its own test)
```

## Example 2: Breast Cancer Wisconsin - Multiple Group Comparisons

``` r

data("BreastCancerWI_df")

# Create radius categories for visualization
BreastCancerWI_df$diagnosis_label <- factor(BreastCancerWI_df$diagnosis,
                                           levels = c("0", "1"),
                                           labels = c("Benign", "Malignant"))

# Select key measurements
bc_subset <- BreastCancerWI_df %>%
  select(diagnosis_label, radius_mean, texture_mean, perimeter_mean, area_mean)
```

### Correlation Matrix

``` r

# In jamovi:
# 1. Select JJStatsPlot → Continuous vs Continuous → Correlation Matrix
# 2. Add continuous variables:
#    - radius_mean
#    - texture_mean  
#    - perimeter_mean
#    - area_mean
# 3. Options:
#    - Correlation method: parametric (Pearson) or nonparametric (Spearman)
#    - Non-significant cells are crossed out (significance level, default 0.05)
#    - Adjust p-values: Holm (default)
# 4. Put diagnosis_label in "Split By" for separate matrices
```

### Scatter Plot with Marginal Distributions

``` r

# In jamovi:
# 1. Select JJStatsPlot → Continuous vs Continuous → Scatter Plot
# 2. X-axis: radius_mean
# 3. Y-axis: texture_mean
# 4. Split By: diagnosis_label (one panel per diagnosis)
# 5. Options:
#    - Regression line (lm, loess or gam) with confidence band
#    - Marginal distributions: density (single-panel plot)
#    - Correlation coefficient in each panel's subtitle
```

## Example 3: Smoking and Lung Cancer - Categorical Analysis

``` r

data("SmokingLungCancer_df")

# Examine structure
str(SmokingLungCancer_df)
```

### Pie Chart with Chi-square Test

``` r

# In jamovi:
# 1. Select JJStatsPlot → Categorical vs Categorical → Pie Charts
# 2. Dependent Variable: cancer_status
# 3. Grouping Variable: smoking_status
# 4. Options:
#    - Slice labels: percentage, counts or both
#    - Chi-square test of association in the subtitle
#      (Fisher's exact test is substituted for sparse 2x2 tables)
#    - Optional ggpubr donut chart as a second plot
#    - McNemar's test only for paired/matched data
```

### Bar Chart of the Contingency Table

``` r

# In jamovi:
# 1. Select JJStatsPlot → Categorical vs Categorical → Bar Charts
# 2. Dependent Variable: cancer_status
# 3. Grouping Variable: smoking_status
# 4. Statistics:
#    - Pearson chi-square test (Fisher's exact test for sparse 2x2 tables)
#    - Cramer's V effect size with confidence interval
# 5. Visual options:
#    - Percentage / count labels
#    - Optional ggpubr balloon plot
# For standardized residuals use Segmented Total Bar Charts with
# statistical tests enabled. Mosaic/association plots are not provided.
```

## Example 4: Survival Data Visualization

``` r

data("LeukemiaSurvival_df")

# Create categories for visualization
LeukemiaSurvival_df$wbc_category <- cut(LeukemiaSurvival_df$logWBC,
                                        breaks = quantile(LeukemiaSurvival_df$logWBC),
                                        labels = c("Q1", "Q2", "Q3", "Q4"))
```

### Dot Plot with Summary Statistics

``` r

# In jamovi:
# 1. Select JJStatsPlot → Categorical vs Continuous →
#    Horizontal Box-Violin Comparison
# 2. Dependent Variable: time (survival time)
# 3. Grouping Variable: wbc_category
# 4. Options:
#    - Centrality display: mean or median
#    - Test: Welch ANOVA (parametric) or Kruskal-Wallis (nonparametric)
#    - Pairwise comparisons: Games-Howell (parametric) or Dunn (nonparametric),
#      with p-value adjustment (Tukey HSD is not offered)
# CAUTION: survival times include censored patients (no event yet). Means,
# medians and tests of observed times ignore censoring and are biased; use
# Kaplan-Meier / log-rank (e.g. the jsurvival module) for time-to-event data.
```

## Example 5: Paired Data - Before/After Treatment

``` r

# Simulate paired data (before/after treatment)
set.seed(123)
paired_data <- data.frame(
  patient_id = 1:30,
  before = rnorm(30, mean = 10, sd = 2),
  after = rnorm(30, mean = 8, sd = 2)
)
```

### Paired Box-Violin Plot

``` r

# In jamovi:
# 1. Select JJStatsPlot → Categorical vs Continuous →
#    Box-Violin Plots to Compare Within Groups
# 2. Keep data in WIDE format (one row per patient):
#    - First Measurement: before
#    - Second Measurement: after
#    (up to four measurement columns; no long format / ID variable needed)
# 3. Statistics:
#    - Paired t-test or Wilcoxon signed-rank test
#    - Effect size: Cohen's d or Hedges' g for paired data
#    - Individual change lines ("point path")
```

## Example 6: Multi-Panel Visualizations

### Histogram Matrix by Groups

``` r

# Using Melanoma data:
# 1. Select JJStatsPlot → Distribution → Histogram
# 2. Variable: age
# 3. Split by: status (one histogram panel per level)
# 4. Options:
#    - Bin width: automatic or manual
#    - Centrality line (mean/median)
#    - Optional one-sample test against a test value
#    - Distribution diagnostics (density, Q-Q and ECDF plots) and an optional
#      ggpubr histogram with density overlay
```

### Advanced Customization

``` r

# Most jjstatsplot visualizations support (options differ per analysis):
# 1. Themes:
#    - jamovi theme or the original ggstatsplot theme
#    - Analysis-specific color palettes
# 2. Annotations:
#    - Custom titles and subtitles
#    - Caption with statistical results
#    - Sample size annotations
# 3. Export options (jamovi's own plot export):
#    - PNG, PDF, SVG and other formats
#    - Plot width/height options in many analyses
```

## Example 7: Complex Relationships

``` r

data("BrainCancerCases_df")
str(BrainCancerCases_df)
```

### Correlation Matrix of Several Variables

``` r

# jjstatsplot has no scatter-plot matrix. Instead:
# 1. Select JJStatsPlot → Continuous vs Continuous → Correlation Matrix
#    and add several continuous variables (optionally Split By a factor)
# 2. Inspect individual pairs with Scatter Plot (regression line + CI band)
```

## Best Practices for Statistical Visualization

### 1. Choose Appropriate Plot Types

- **Continuous vs. Categorical**: Box plots, violin plots
- **Two Continuous**: Scatter plots with regression
- **Multiple Groups**: Faceted plots
- **Correlations**: Heatmaps with significance

### 2. Statistical Rigor

- Always show confidence intervals
- Report exact p-values
- Include effect sizes
- Adjust for multiple comparisons

### 3. Visual Clarity

- Use color-blind friendly palettes
- Add clear labels and titles
- Include sample sizes
- Highlight significant findings

### 4. Reproducibility

``` r

# Document your choices:
# - Statistical test used
# - Assumptions checked
# - Data transformations
# - Outlier handling
```

## Integration with Research Workflow

### Publication Pipeline

``` r

# 1. Exploratory Analysis
#    - Use jjstatsplot for initial visualization
#    - Identify patterns and outliers
#    
# 2. Statistical Testing
#    - Integrated tests in all plots
#    - Effect sizes automatically calculated
#    
# 3. Publication Preparation
#    - Export high-quality figures
#    - Extract statistical results
#    - Create supplementary materials
#
# 4. Presentation
#    - Use consistent themes
#    - Create plot series
#    - Generate summary slides
```

### Combining with Other Modules

``` r

# Workflow example:
# 1. Data cleaning with ClinicoPathDescriptives
# 2. Survival analysis with jsurvival
#    (Kaplan-Meier curves, hazard ratios and time-dependent ROC are in jsurvival)
# 3. Visualize distributions and associations with jjstatsplot
```

## Advanced Features

### Custom Statistical Tests

``` r

# jjstatsplot supports:
# 1. Parametric tests (t-test, ANOVA)
# 2. Non-parametric alternatives
# 3. Robust statistics
# 4. Bayesian approaches
# 5. Bootstrap confidence intervals
```

### Interactive Features

``` r

# jjstatsplot plots are static images in jamovi; there is no hover, click or
# zoom interaction. Change options in the analysis panel to update a plot.
```

## Conclusion

The jjstatsplot module transforms statistical analysis into
publication-ready visualizations by:

- Combining beautiful plots with rigorous statistics
- Providing appropriate tests for each data type
- Including effect sizes and confidence intervals
- Supporting complex multi-group comparisons
- Offering extensive customization options

Used with `OncoDataSets`, researchers can quickly create compelling
visualizations that effectively communicate their findings while
maintaining statistical integrity.

## References

- OncoDataSets package:
  <https://cran.r-project.org/package=OncoDataSets>
- jjstatsplot documentation: <https://www.serdarbalci.com/jjstatsplot/>
- ggstatsplot (underlying package):
  <https://indrajeetpatil.github.io/ggstatsplot/>
