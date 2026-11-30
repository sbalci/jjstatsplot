# jjstatsplot: Statistical Visualization with Oncology Data

## Introduction

This vignette demonstrates the jjstatsplot module’s visualization
capabilities using oncology datasets from the `OncoDataSets` package.
We’ll create publication-ready statistical plots that combine beautiful
visualizations with rigorous statistical testing.

## Loading Required Packages

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`OncoDataSets`](https://github.com/lightbluetitan/oncodatasets)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`dplyr`](https://dplyr.tidyverse.org)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`ggplot2`](https://ggplot2.tidyverse.org)`)`

## Example 1: Melanoma - Comparing Thickness by Ulceration

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"Melanoma_df"``)`\
\
`# Prepare data`\
`Melanoma_df``$``ulcer_status`` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``Melanoma_df``$``ulcer``,`\
`                                  levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0``, ``1``)``,`\
`                                  labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"No Ulceration"``, ``"Ulceration"``)``)`\
\
`# Log transform thickness for better visualization`\
`Melanoma_df``$``log_thickness`` ``<-`` `[`log`](https://rdrr.io/r/base/Log.html)`(``Melanoma_df``$``thickness`` ``+`` ``0.1``)`

### Box-Violin Plot with Statistics

\
`# In jamovi:`\
`# 1. Select JJStatsPlot → Categorical vs Continuous →`\
`#    Box-Violin Plots to Compare Between Groups`\
`# 2. Set 'log_thickness' as dependent variable`\
`# 3. Set 'ulcer_status' as grouping variable`\
`# 4. Options:`\
`#    - Type: "parametric" (Welch t-test by default) or "nonparametric" (Mann-Whitney)`\
`#    - Centrality plotting (adds the mean/median point)`\
`#    - Group sample sizes appear in the x-axis labels`\
`#    - Pairwise comparisons apply only with 3+ groups (Games-Howell for parametric)`\
`#    - Effect size: Cohen's d ("biased") or Hedges' g ("unbiased")`\
`# 5. Customization:`\
`#    - Title: "Tumor Thickness by Ulceration Status"`\
`#    - X-axis: "Ulceration Status"`\
`#    - Y-axis: "Log Tumor Thickness (mm)"`

### Grouped Analysis by Sex

\
`# In jamovi:`\
`# 1. Same as above but add 'sex' to "Split By (Optional)"`\
`# 2. This creates separate panels for males and females`\
`# 3. Compare patterns across sexes (each panel has its own test)`

## Example 2: Breast Cancer Wisconsin - Multiple Group Comparisons

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"BreastCancerWI_df"``)`\
\
`# Create radius categories for visualization`\
`BreastCancerWI_df``$``diagnosis_label`` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``BreastCancerWI_df``$``diagnosis``,`\
`                                           levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"0"``, ``"1"``)``,`\
`                                           labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Benign"``, ``"Malignant"``)``)`\
\
`# Select key measurements`\
`bc_subset`` ``<-`` ``BreastCancerWI_df`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`select`](https://dplyr.tidyverse.org/reference/select.html)`(``diagnosis_label``, ``radius_mean``, ``texture_mean``, ``perimeter_mean``, ``area_mean``)`

### Correlation Matrix

\
`# In jamovi:`\
`# 1. Select JJStatsPlot → Continuous vs Continuous → Correlation Matrix`\
`# 2. Add continuous variables:`\
`#    - radius_mean`\
`#    - texture_mean  `\
`#    - perimeter_mean`\
`#    - area_mean`\
`# 3. Options:`\
`#    - Correlation method: parametric (Pearson) or nonparametric (Spearman)`\
`#    - Non-significant cells are crossed out (significance level, default 0.05)`\
`#    - Adjust p-values: Holm (default)`\
`# 4. Put diagnosis_label in "Split By" for separate matrices`

### Scatter Plot with Marginal Distributions

\
`# In jamovi:`\
`# 1. Select JJStatsPlot → Continuous vs Continuous → Scatter Plot`\
`# 2. X-axis: radius_mean`\
`# 3. Y-axis: texture_mean`\
`# 4. Split By: diagnosis_label (one panel per diagnosis)`\
`# 5. Options:`\
`#    - Regression line (lm, loess or gam) with confidence band`\
`#    - Marginal distributions: density (single-panel plot)`\
`#    - Correlation coefficient in each panel's subtitle`

## Example 3: Smoking and Lung Cancer - Categorical Analysis

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"SmokingLungCancer_df"``)`\
\
`# Examine structure`\
[`str`](https://rdrr.io/r/utils/str.html)`(``SmokingLungCancer_df``)`\
`#> 'data.frame':    63 obs. of  4 variables:`\
`#>  $ yrs_smk : Factor w/ 9 levels "15-19","20-24",..: 1 2 3 4 5 6 7 8 9 1 ...`\
`#>  $ pys     : num  10366 8162 5969 4496 3512 ...`\
`#>  $ num_cigs: Factor w/ 7 levels "0","1-9","10-14",..: 1 1 1 1 1 1 1 1 1 2 ...`\
`#>  $ deaths  : num  1 0 0 0 0 0 0 0 2 0 ...`

### Pie Chart with Chi-square Test

\
`# In jamovi:`\
`# 1. Select JJStatsPlot → Categorical vs Categorical → Pie Charts`\
`# 2. Dependent Variable: cancer_status`\
`# 3. Grouping Variable: smoking_status`\
`# 4. Options:`\
`#    - Slice labels: percentage, counts or both`\
`#    - Chi-square test of association in the subtitle`\
`#      (Fisher's exact test is substituted for sparse 2x2 tables)`\
`#    - Optional ggpubr donut chart as a second plot`\
`#    - McNemar's test only for paired/matched data`

### Bar Chart of the Contingency Table

\
`# In jamovi:`\
`# 1. Select JJStatsPlot → Categorical vs Categorical → Bar Charts`\
`# 2. Dependent Variable: cancer_status`\
`# 3. Grouping Variable: smoking_status`\
`# 4. Statistics:`\
`#    - Pearson chi-square test (Fisher's exact test for sparse 2x2 tables)`\
`#    - Cramer's V effect size with confidence interval`\
`# 5. Visual options:`\
`#    - Percentage / count labels`\
`#    - Optional ggpubr balloon plot`\
`# For standardized residuals use Segmented Total Bar Charts with`\
`# statistical tests enabled. Mosaic/association plots are not provided.`

## Example 4: Survival Data Visualization

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"LeukemiaSurvival_df"``)`\
\
`# Create categories for visualization`\
`LeukemiaSurvival_df``$``wbc_category`` ``<-`` `[`cut`](https://rdrr.io/r/base/cut.html)`(``LeukemiaSurvival_df``$``logWBC``,`\
`                                        breaks ``=`` `[`quantile`](https://rdrr.io/r/stats/quantile.html)`(``LeukemiaSurvival_df``$``logWBC``)``,`\
`                                        labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Q1"``, ``"Q2"``, ``"Q3"``, ``"Q4"``)``)`

### Dot Plot with Summary Statistics

\
`# In jamovi:`\
`# 1. Select JJStatsPlot → Categorical vs Continuous →`\
`#    Horizontal Box-Violin Comparison`\
`# 2. Dependent Variable: time (survival time)`\
`# 3. Grouping Variable: wbc_category`\
`# 4. Options:`\
`#    - Centrality display: mean or median`\
`#    - Test: Welch ANOVA (parametric) or Kruskal-Wallis (nonparametric)`\
`#    - Pairwise comparisons: Games-Howell (parametric) or Dunn (nonparametric),`\
`#      with p-value adjustment (Tukey HSD is not offered)`\
`# CAUTION: survival times include censored patients (no event yet). Means,`\
`# medians and tests of observed times ignore censoring and are biased; use`\
`# Kaplan-Meier / log-rank (e.g. the jsurvival module) for time-to-event data.`

## Example 5: Paired Data - Before/After Treatment

\
`# Simulate paired data (before/after treatment)`\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``123``)`\
`paired_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  patient_id ``=`` ``1``:``30``,`\
`  before ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``30``, mean ``=`` ``10``, sd ``=`` ``2``)``,`\
`  after ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``30``, mean ``=`` ``8``, sd ``=`` ``2``)`\
`)`

### Paired Box-Violin Plot

\
`# In jamovi:`\
`# 1. Select JJStatsPlot → Categorical vs Continuous →`\
`#    Box-Violin Plots to Compare Within Groups`\
`# 2. Keep data in WIDE format (one row per patient):`\
`#    - First Measurement: before`\
`#    - Second Measurement: after`\
`#    (up to four measurement columns; no long format / ID variable needed)`\
`# 3. Statistics:`\
`#    - Paired t-test or Wilcoxon signed-rank test`\
`#    - Effect size: Cohen's d or Hedges' g for paired data`\
`#    - Individual change lines ("point path")`

## Example 6: Multi-Panel Visualizations

### Histogram Matrix by Groups

\
`# Using Melanoma data:`\
`# 1. Select JJStatsPlot → Distribution → Histogram`\
`# 2. Variable: age`\
`# 3. Split by: status (one histogram panel per level)`\
`# 4. Options:`\
`#    - Bin width: automatic or manual`\
`#    - Centrality line (mean/median)`\
`#    - Optional one-sample test against a test value`\
`#    - Distribution diagnostics (density, Q-Q and ECDF plots) and an optional`\
`#      ggpubr histogram with density overlay`

### Advanced Customization

\
`# Most jjstatsplot visualizations support (options differ per analysis):`\
`# 1. Themes:`\
`#    - jamovi theme or the original ggstatsplot theme`\
`#    - Analysis-specific color palettes`\
`# 2. Annotations:`\
`#    - Custom titles and subtitles`\
`#    - Caption with statistical results`\
`#    - Sample size annotations`\
`# 3. Export options (jamovi's own plot export):`\
`#    - PNG, PDF, SVG and other formats`\
`#    - Plot width/height options in many analyses`

## Example 7: Complex Relationships

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"BrainCancerCases_df"``)`\
[`str`](https://rdrr.io/r/utils/str.html)`(``BrainCancerCases_df``)`\
`#> 'data.frame':    1175 obs. of  5 variables:`\
`#>  $ county  : Factor w/ 31 levels "Bernalillo","Catron",..: 9 23 1 7 30 22 31 7 31 1 ...`\
`#>  $ cases   : int  1 1 1 1 1 1 1 1 1 1 ...`\
`#>  $ year    : int  1977 1974 1977 1977 1977 1977 1977 1977 1977 1975 ...`\
`#>  $ agegroup: int  2 8 13 14 16 11 17 11 7 13 ...`\
`#>  $ sex     : int  2 2 1 2 2 1 1 2 2 1 ...`

### Correlation Matrix of Several Variables

\
`# jjstatsplot has no scatter-plot matrix. Instead:`\
`# 1. Select JJStatsPlot → Continuous vs Continuous → Correlation Matrix`\
`#    and add several continuous variables (optionally Split By a factor)`\
`# 2. Inspect individual pairs with Scatter Plot (regression line + CI band)`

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

\
`# Document your choices:`\
`# - Statistical test used`\
`# - Assumptions checked`\
`# - Data transformations`\
`# - Outlier handling`

## Integration with Research Workflow

### Publication Pipeline

\
`# 1. Exploratory Analysis`\
`#    - Use jjstatsplot for initial visualization`\
`#    - Identify patterns and outliers`\
`#    `\
`# 2. Statistical Testing`\
`#    - Integrated tests in all plots`\
`#    - Effect sizes automatically calculated`\
`#    `\
`# 3. Publication Preparation`\
`#    - Export high-quality figures`\
`#    - Extract statistical results`\
`#    - Create supplementary materials`\
`#`\
`# 4. Presentation`\
`#    - Use consistent themes`\
`#    - Create plot series`\
`#    - Generate summary slides`

### Combining with Other Modules

\
`# Workflow example:`\
`# 1. Data cleaning with ClinicoPathDescriptives`\
`# 2. Survival analysis with jsurvival`\
`#    (Kaplan-Meier curves, hazard ratios and time-dependent ROC are in jsurvival)`\
`# 3. Visualize distributions and associations with jjstatsplot`

## Advanced Features

### Custom Statistical Tests

\
`# jjstatsplot supports:`\
`# 1. Parametric tests (t-test, ANOVA)`\
`# 2. Non-parametric alternatives`\
`# 3. Robust statistics`\
`# 4. Bayesian approaches`\
`# 5. Bootstrap confidence intervals`

### Interactive Features

\
`# jjstatsplot plots are static images in jamovi; there is no hover, click or`\
`# zoom interaction. Change options in the analysis panel to update a plot.`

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
