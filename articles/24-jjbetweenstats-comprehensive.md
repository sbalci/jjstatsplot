# High-Performance Violin Plot Analysis with jjbetweenstats

``` r


# Load required packages
library(jjstatsplot)
library(ggplot2)
library(dplyr)

# Load example datasets (all ship with jjstatsplot).
data("clinical_lab_data", package = "jjstatsplot")
data("biomarker_expression_data", package = "jjstatsplot")
data("pharmacokinetics_data", package = "jjstatsplot")
data("psychological_assessment_data", package = "jjstatsplot")
data("exercise_physiology_data", package = "jjstatsplot")
data("histopathology")
```

## Introduction to jjbetweenstats

The `jjbetweenstats` function is a wrapper around
[`ggstatsplot::ggbetweenstats()`](https://www.indrapatil.com/ggstatsplot/reference/ggbetweenstats.html)
that creates publication-ready box-violin plots comparing a continuous
variable between independent groups (jamovi menu: JJStatsPlot \>
Categorical vs Continuous \> Box-Violin Plots to Compare Between
Groups).

### Reading the result

**Inspect the retained spread.** If every central value is identical
after trimming, a group can have positive raw variance and zero
Winsorized variance. A robust comparison may be unavailable. A rank test
can still be estimable even when its bootstrap effect interval is
unavailable.

### Key Features

- **Statistical Testing**: Parametric (Welch’s t-test / Welch’s ANOVA by
  default; Student/Fisher with `varequal = TRUE`), non-parametric
  (Mann-Whitney U / Kruskal-Wallis), robust (Yuen’s trimmed-means test /
  heteroscedastic trimmed-means ANOVA) and Bayesian (Bayes factor)
  methods
- **Multiple Variable Support**: Each dependent variable is analysed
  separately; `multiEndpointCorrection` adjusts p-values across
  endpoints in the copy-ready report (plot subtitles keep per-endpoint
  p-values)
- **Grouped Analysis**: Separate panels per level of `grvar`
- **Pairwise Comparisons**: Optional post-hoc tests (Games-Howell, Dunn,
  Yuen, or Bayesian t-tests depending on `typestatistics`). Dunn and
  Yuen p-values use the chosen adjustment method; Games-Howell p-values
  carry their own single-step studentized-range adjustment, so no second
  adjustment is applied
- **Professional Output**: Publication-ready plots with statistical
  annotations; optional ggpubr alternative plot (`addGGPubrPlot`)
- **Reproducibility.** Keep `seed` fixed to reproduce point jitter in
  the main chart and any resampling or Bayesian estimates. In the
  independent-groups workbook, change the seed on the Welch comparison
  to move the dots horizontally. The measured values and the Welch test
  stay the same.

If the values are constant within every group, the parametric comparison
has no within-group variance estimate above zero. Inspect the raw points
and check whether the data are already aggregated. The distribution can
still be displayed without a test subtitle or comparison brackets. With
split panels, read the notice about any shared bracket setting.

### When to Use jjbetweenstats

Use `jjbetweenstats` when you need to:

- Compare continuous variables between independent groups
- Analyze treatment effects in clinical trials
- Examine biomarker expression across conditions
- Perform pharmacokinetic comparisons
- Evaluate psychological intervention outcomes
- Create publication-ready statistical visualizations

## Basic Usage

### Single Dependent Variable Analysis

Let’s start with a basic example using clinical laboratory data:

``` r

# Basic violin plot comparing hemoglobin levels across treatment groups
jjbetweenstats(
  data = clinical_lab_data,
  dep = hemoglobin,
  group = treatment_group,
  resultssubtitle = TRUE
)
```

This creates a violin plot showing the distribution of hemoglobin levels
across different treatment groups, complete with appropriate statistical
testing and effect size calculations.

### Multiple Dependent Variables

Multiple dependent variables are analysed one at a time, each with its
own plot:

``` r

# Analyze multiple lab parameters simultaneously
jjbetweenstats(
  data = clinical_lab_data,
  dep = c(hemoglobin, white_blood_cells, platelet_count),
  group = treatment_group,
  resultssubtitle = TRUE,
  showexplanations = TRUE,
  multiEndpointCorrection = "holm"
)
```

Here the copy-ready report adjusts the three overall p-values using
Holm’s method. Plot subtitles retain the raw p-value for each outcome.
Check the sample size per outcome because missing values can change
which rows contribute.

## Advanced Statistical Options

### Statistical Methods Comparison

The function supports four different statistical approaches:

#### Parametric Analysis (Default)

``` r

jjbetweenstats(
  data = biomarker_expression_data,
  dep = protein_a_expression,
  group = tissue_type,
  typestatistics = "parametric",
  resultssubtitle = TRUE
)
```

#### Non-parametric Analysis

``` r

jjbetweenstats(
  data = pharmacokinetics_data,
  dep = peak_concentration,
  group = dose_level,
  typestatistics = "nonparametric",
  resultssubtitle = TRUE
)
```

#### Robust Analysis

``` r

jjbetweenstats(
  data = psychological_assessment_data,
  dep = quality_of_life,
  group = intervention_group,
  typestatistics = "robust",
  resultssubtitle = TRUE
)
```

#### Bayesian Analysis

``` r

jjbetweenstats(
  data = exercise_physiology_data,
  dep = vo2_max,
  group = training_regimen,
  typestatistics = "bayes",
  resultssubtitle = TRUE
)
```

For three or more groups, Bayesian pairwise brackets report log BF01. A
positive value favors the null and a negative value favors the
alternative. Report these pairwise Bayes factors on the natural-log
scale. The Holm adjustment applies only to p-values.

### Compare the same cases across methods

Open **Independent groups with skew and outliers** in the Data Library.
Keep all 44 specimens, including the two priority cases above 100 hours.
Welch’s test compares the arithmetic means of 38.50 and 40.65 hours for
Priority and Routine. Mann–Whitney compares ranks. The displayed medians
of 30.85 and 39.75 hours describe the groups, but differences in shape
can also affect the rank test. To check Yuen’s 20% trimmed means, sort
each group separately and omit the four smallest and four largest values
from each group of 24 and 20. Choose the quantity relevant to the study
before comparing p-values.

## Grouped Analysis

### Using the grvar Parameter

The `grvar` parameter draws a separate panel for each level of a
splitting variable:

``` r

# Analyze hemoglobin by treatment group, split by disease severity
jjbetweenstats(
  data = clinical_lab_data,
  dep = hemoglobin,
  group = treatment_group,
  grvar = disease_severity
)
```

### Complex Multi-level Grouping

``` r

# Biomarker expression by tissue type, grouped by tumor grade
jjbetweenstats(
  data = biomarker_expression_data,
  dep = protein_a_expression,
  group = tissue_type,
  grvar = tumor_grade
)
```

## Pairwise Comparisons and Effect Sizes

### Enabling Pairwise Comparisons

When comparing multiple groups, pairwise comparisons provide detailed
insights:

``` r

jjbetweenstats(
  data = pharmacokinetics_data,
  dep = peak_concentration,
  group = dose_level,
  pairwisecomparisons = TRUE,
  padjustmethod = "holm"
)
```

### Effect Size Options

`effsizetype` selects the parametric effect size: `"biased"` = Cohen’s d
(2 groups) / partial eta-squared (3+ groups); `"unbiased"` = Hedges’ g /
partial omega-squared; `"eta"` and `"omega"` name the ANOVA effect sizes
directly. Non-parametric tests report rank-biserial correlation (2
groups) or epsilon-squared (3+ groups); robust tests report the
explanatory measure of effect size (xi) for 3+ groups and, for 2 groups,
the Algina-Keselman-Penfield robust d with the pooled winsorized SD
(first minus second group; 2000-draw bootstrap CI at the chosen
confidence level).

``` r

# Cohen's d / partial eta-squared (biased)
jjbetweenstats(
  data = clinical_lab_data,
  dep = creatinine,
  group = treatment_group,
  effsizetype = "biased"
)
```

``` r

# Hedges' g / partial omega-squared (unbiased; less biased in small samples)
jjbetweenstats(
  data = psychological_assessment_data,
  dep = depression_score,
  group = intervention_group,
  effsizetype = "unbiased"
)
```

## Visualization Customization

### Plot Type Combinations

The main plot always combines violins, box plots and raw points (there
are no options to switch these layers off). For a box-only or
violin-only figure, add the optional ggpubr plot:

``` r

# Default box-violin-point plot plus a ggpubr box plot
jjbetweenstats(
  data = exercise_physiology_data,
  dep = muscle_mass,
  group = training_regimen,
  addGGPubrPlot = TRUE,
  ggpubrPlotType = "boxplot"  # or "violin", "boxviolin"
)
```

### Centrality Measures

Display central tendency measures:

``` r

jjbetweenstats(
  data = clinical_lab_data,
  dep = albumin,
  group = treatment_group,
  centralityplotting = TRUE,
  centralitytype = "parametric"  # Shows means
)
```

``` r

jjbetweenstats(
  data = biomarker_expression_data,
  dep = gene_expression_score,
  group = tissue_type,
  centralityplotting = TRUE,
  centralitytype = "nonparametric"  # Shows medians
)
```

## Real-World Clinical Applications

### Clinical Trial Analysis

Comprehensive analysis of treatment effectiveness:

``` r

# Multi-parameter clinical trial analysis
jjbetweenstats(
  data = clinical_lab_data,
  dep = c(hemoglobin, white_blood_cells, creatinine),
  group = treatment_group,
  grvar = disease_severity,
  typestatistics = "nonparametric",
  pairwisecomparisons = TRUE,
  padjustmethod = "BH",
  centralityplotting = TRUE
)
```

### Biomarker Discovery Study

Analyzing biomarker expression patterns:

``` r

jjbetweenstats(
  data = biomarker_expression_data,
  dep = c(protein_a_expression, protein_b_expression, gene_expression_score),
  group = tissue_type,
  grvar = patient_sex,
  typestatistics = "robust",
  effsizetype = "omega",
  pairwisecomparisons = TRUE
)
```

### Pharmacokinetic Study

Dose-response relationship analysis:

``` r

jjbetweenstats(
  data = pharmacokinetics_data,
  dep = peak_concentration,
  group = dose_level,
  grvar = formulation,
  typestatistics = "parametric",
  pairwisecomparisons = TRUE,
  pairwisedisplay = "everything",
  centralityplotting = TRUE
)
```

### Psychological Intervention Study

Mental health outcome analysis:

``` r

jjbetweenstats(
  data = psychological_assessment_data,
  dep = c(depression_score, anxiety_score, quality_of_life),
  group = intervention_group,
  grvar = baseline_severity,
  typestatistics = "robust",
  pairwisecomparisons = TRUE,
  padjustmethod = "BH"
)
```

### Exercise Physiology Research

Athletic performance comparison:

``` r

# jjbetweenstats(
#   data = exercise_physiology_data,
#   dep = c(vo2_max, muscle_mass, lactate_threshold),
#   group = training_regimen,
#   grvar = experience_level,
#   typestatistics = "parametric",
#   effsizetype = "biased",
#   centralityplotting = TRUE
# )
```

## Working with Histopathology Data

Using the classic histopathology dataset:

``` r

# Age distribution by sex
jjbetweenstats(
  data = histopathology,
  dep = Age,
  group = Sex,
  typestatistics = "nonparametric"
)
```

``` r

# Multiple measurements analysis
jjbetweenstats(
  data = histopathology,
  dep = c(Age, MeasurementA),
  group = Group,
  typestatistics = "robust"
)
```

## Larger Datasets

``` r

# Create larger dataset for demonstration
large_clinical_data <- do.call(rbind, replicate(10, clinical_lab_data, simplify = FALSE))
large_clinical_data$patient_id <- 1:nrow(large_clinical_data)

jjbetweenstats(
  data = large_clinical_data,
  dep = c(hemoglobin, white_blood_cells, platelet_count),
  group = treatment_group,
  grvar = disease_severity
)
```

## Advanced Configuration Options

### Multiple Comparison Corrections

In **Distributions and independent groups**, compare the two outcomes
for the same three workflows. The Welch tests compare means across
workflows. The Games–Howell brackets control family-wise error for
pairwise comparisons within each outcome. Apply Holm separately to the
two overall p-values when using the saved plots alone. The
multiple-outcome example above shows how to obtain this adjustment
directly in the report.

For three or more parametric groups, any `padjustmethod` except `"none"`
uses the Games–Howell procedure with its own adjustment. Choosing
`"none"` gives unadjusted pairwise *t*-tests. To see the named p-value
adjustments below, use Dunn’s rank comparisons after a Kruskal–Wallis
test.

``` r

# Conservative Bonferroni correction
jjbetweenstats(
  data = pharmacokinetics_data,
  dep = clearance_rate,
  group = dose_level,
  typestatistics = "nonparametric",
  resultssubtitle = TRUE,
  pairwisecomparisons = TRUE,
  padjustmethod = "bonferroni"
)
```

``` r

# False Discovery Rate control
jjbetweenstats(
  data = biomarker_expression_data,
  dep = protein_a_expression,
  group = tissue_type,
  typestatistics = "nonparametric",
  resultssubtitle = TRUE,
  pairwisecomparisons = TRUE,
  padjustmethod = "BH"
)
```

### Customizing Display Options

``` r

# Show all pairwise comparisons
jjbetweenstats(
  data = clinical_lab_data,
  dep = "albumin",
  group = treatment_group,
  pairwisecomparisons = TRUE,
  pairwisedisplay = "everything"
)
```

``` r

# The statistical subtitle is off by default (resultssubtitle = FALSE);
# this plot shows the distribution only
jjbetweenstats(
  data = exercise_physiology_data,
  dep = flexibility_score,
  group = sport_type,
  resultssubtitle = FALSE
)
```

## Troubleshooting and Best Practices

### Handling Missing Data

Rows with missing or non-finite values in the analysed variables are
excluded separately for each dependent variable, and a notice reports
how many rows were dropped:

``` r

# Create data with missing values for demonstration
demo_data <- clinical_lab_data
demo_data$hemoglobin[1:10] <- NA

jjbetweenstats(
  data = demo_data,
  dep = hemoglobin,
  group = treatment_group
)
```

### Choosing a Statistical Method

#### Guidelines for Method Selection:

1.  **Parametric** (default): compares means; reasonable when group
    distributions are roughly symmetric or samples are moderately large.
    The default Welch test does not assume equal variances
    (`varequal = TRUE` switches to Student’s t / Fisher’s ANOVA)
2.  **Non-parametric**: rank-based (Mann-Whitney U / Kruskal-Wallis);
    useful for skewed or ordinal outcomes, but it does not test equality
    of means
3.  **Robust**: trimmed-means tests (20% trimming); less influenced by
    outliers and heavy tails
4.  **Bayesian**: reports Bayes factors using ggstatsplot’s default
    (JZS/Cauchy) priors; user-specified priors are not supported

### Performance Tips

#### For Large Datasets:

- Use single dependent variables when possible
- Consider data sampling for exploratory analysis

#### For Multiple Comparisons:

- Choose appropriate correction methods
- Consider the balance between Type I and Type II errors
- Use effect sizes alongside p-values

### Common Issues and Solutions

#### Issue 1: Too Many Groups

``` r

# When you have many groups, consider grouping or filtering
filtered_data <- clinical_lab_data %>%
  filter(treatment_group %in% c("Control", "Treatment A"))

jjbetweenstats(
  data = filtered_data,
  dep = hemoglobin,
  group = treatment_group
)
```

#### Issue 2: Extreme Outliers

``` r

# Use robust methods for data with extreme outliers
jjbetweenstats(
  data = biomarker_expression_data,
  dep = protein_a_expression,
  group = tissue_type,
  typestatistics = "robust"
)
```

## Interpretation Guidelines

### Understanding the Statistical Output

1.  **Main Test Results**: Displayed in the plot subtitle when
    ‘Statistical results’ (`resultssubtitle = TRUE`) is ticked; it is
    off by default
2.  **Effect sizes**: Estimate the magnitude of a contrast. Interpret it
    against a threshold justified for the outcome and population
3.  **Confidence intervals** show precision. Preserve fractional
    percentages when reporting the level. For example,
    `conflevel = 0.975` requests a 97.5% interval.
4.  **Pairwise Comparisons**: Identify specific group differences

### Reporting Results

When reporting results from jjbetweenstats:

1.  Specify the statistical test used
2.  Report effect sizes and confidence intervals
3.  Mention multiple comparison corrections if applicable
4.  Include sample sizes for each group
5.  Describe the visualization type (violin, box, points)

### Clinical vs Statistical Significance

- Effect sizes help determine clinical relevance
- Consider confidence intervals for precision
- A large effect estimate with a non-significant p-value usually means
  the estimate is imprecise (wide CI); it is neither evidence of no
  difference nor proof of a difference
- Small effect sizes may not be clinically relevant despite statistical
  significance
- A non-significant result does not show that the groups are equivalent;
  equivalence needs a dedicated test (e.g. TOST)

## Advanced Examples

### Multi-stage Analysis Workflow

``` r

# Step 1: Overall group comparison
overall_analysis <- jjbetweenstats(
  data = psychological_assessment_data,
  dep = depression_score,
  group = intervention_group,
  typestatistics = "nonparametric"
)

# Step 2: Subgroup analysis by baseline severity
subgroup_analysis <- jjbetweenstats(
  data = psychological_assessment_data,
  dep = depression_score,
  group = intervention_group,
  grvar = baseline_severity,
  typestatistics = "nonparametric"
)
```

### Comparative Methods Analysis

``` r

# Compare the same data with different statistical methods
methods <- c("parametric", "nonparametric", "robust", "bayes")

for (method in methods) {
  cat("\n", method, "analysis:\n")
  print(jjbetweenstats(
    data = clinical_lab_data[1:100, ],  # Subset for demonstration
    dep = hemoglobin,
    group = treatment_group,
    typestatistics = method
  ))
}
```

## Integration with Other jjstatsplot Functions

### Complementary Analyses

``` r

# Use jjbetweenstats for continuous variables
jjbetweenstats(
  data = histopathology,
  dep = Age,
  group = Group
)

# Use jjbarstats for categorical variables
# jjbarstats(
#   data = histopathology,
#   dep = Sex,
#   group = Group
# )
```

## Conclusion

The `jjbetweenstats` function provides a solution for comparing
continuous variables between independent groups in clinical and research
settings.

### Research Applications

- Clinical trials and treatment comparisons
- Biomarker discovery and validation
- Pharmacokinetic and pharmacodynamic studies
- Psychological and behavioral interventions
- Exercise physiology and sports science

### Statistical Rigor

- Multiple statistical approaches (parametric, non-parametric, robust,
  Bayesian)
- Comprehensive effect size reporting
- Flexible multiple comparison corrections
- Publication-ready visualizations

The function’s combination of statistical annotation and visual appeal
makes it an excellent choice for both exploratory and confirmatory
analyses in healthcare and life sciences research.

### Further Resources

- [ggstatsplot
  documentation](https://indrajeetpatil.github.io/ggstatsplot/)
- [Statistical methods for continuous
  data](https://www.statmethods.net/)
- [jjstatsplot documentation](https://www.serdarbalci.com/jjstatsplot/)

### Session Information

``` r

sessionInfo()
```
