# High-Performance Violin Plot Analysis with jjbetweenstats

\
\
`# Load required packages`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`ggplot2`](https://ggplot2.tidyverse.org)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`dplyr`](https://dplyr.tidyverse.org)`)`\
\
`# Load datasets. All except histopathology ship with the ClinicoPath umbrella package`\
`# (remotes::install_github("sbalci/ClinicoPathJamoviModule")), not with jjstatsplot.`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"clinical_lab_data"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"biomarker_expression_data"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"pharmacokinetics_data"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"psychological_assessment_data"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"exercise_physiology_data"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``)`

## Introduction to jjbetweenstats

The `jjbetweenstats` function is a wrapper around
[`ggstatsplot::ggbetweenstats()`](https://rdrr.io/pkg/ggstatsplot/man/ggbetweenstats.html)
that creates publication-ready box-violin plots comparing a continuous
variable between independent groups (jamovi menu: JJStatsPlot \>
Categorical vs Continuous \> Box-Violin Plots to Compare Between
Groups).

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
  Yuen, or Bayesian t-tests depending on `typestatistics`) with p-value
  adjustment
- **Professional Output**: Publication-ready plots with statistical
  annotations; optional ggpubr alternative plot (`addGGPubrPlot`)
- **Reproducibility**: `seed` fixes the random seed used for
  Bayesian/resampled results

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

\
`# Basic violin plot comparing hemoglobin levels across treatment groups`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``clinical_lab_data``,`\
`  dep ``=`` ``hemoglobin``,`\
`  group ``=`` ``treatment_group``,`\
`  grvar ``=`` ``NULL`\
`)`

This creates a violin plot showing the distribution of hemoglobin levels
across different treatment groups, complete with appropriate statistical
testing and effect size calculations.

### Multiple Dependent Variables

Multiple dependent variables are analysed one at a time, each with its
own plot:

\
`# Analyze multiple lab parameters simultaneously`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``clinical_lab_data``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``hemoglobin``, ``white_blood_cells``, ``platelet_count``)``,`\
`  group ``=`` ``treatment_group``,`\
`  grvar ``=`` ``NULL`\
`)`

## Advanced Statistical Options

### Statistical Methods Comparison

The function supports four different statistical approaches:

#### Parametric Analysis (Default)

\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``biomarker_expression_data``,`\
`  dep ``=`` ``protein_a_expression``,`\
`  group ``=`` ``tissue_type``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`

#### Non-parametric Analysis

\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``pharmacokinetics_data``,`\
`  dep ``=`` ``peak_concentration``,`\
`  group ``=`` ``dose_level``,`\
`  typestatistics ``=`` ``"nonparametric"`\
`)`

#### Robust Analysis

\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``psychological_assessment_data``,`\
`  dep ``=`` ``quality_of_life``,`\
`  group ``=`` ``intervention_group``,`\
`  typestatistics ``=`` ``"robust"`\
`)`

#### Bayesian Analysis

\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``exercise_physiology_data``,`\
`  dep ``=`` ``vo2_max``,`\
`  group ``=`` ``training_regimen``,`\
`  typestatistics ``=`` ``"bayes"`\
`)`

## Grouped Analysis

### Using the grvar Parameter

The `grvar` parameter draws a separate panel for each level of a
splitting variable:

\
`# Analyze hemoglobin by treatment group, split by disease severity`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``clinical_lab_data``,`\
`  dep ``=`` ``hemoglobin``,`\
`  group ``=`` ``treatment_group``,`\
`  grvar ``=`` ``disease_severity`\
`)`

### Complex Multi-level Grouping

\
`# Biomarker expression by tissue type, grouped by tumor grade`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``biomarker_expression_data``,`\
`  dep ``=`` ``protein_a_expression``,`\
`  group ``=`` ``tissue_type``,`\
`  grvar ``=`` ``tumor_grade`\
`)`

## Pairwise Comparisons and Effect Sizes

### Enabling Pairwise Comparisons

When comparing multiple groups, pairwise comparisons provide detailed
insights:

\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``pharmacokinetics_data``,`\
`  dep ``=`` ``peak_concentration``,`\
`  group ``=`` ``dose_level``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  padjustmethod ``=`` ``"holm"`\
`)`

### Effect Size Options

`effsizetype` selects the parametric effect size: `"biased"` = Cohen’s d
(2 groups) / partial eta-squared (3+ groups); `"unbiased"` = Hedges’ g /
partial omega-squared; `"eta"` and `"omega"` name the ANOVA effect sizes
directly. Non-parametric tests report rank-biserial correlation (2
groups) or epsilon-squared (3+ groups); robust tests report the
explanatory measure of effect size (xi).

\
`# Cohen's d / partial eta-squared (biased)`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``clinical_lab_data``,`\
`  dep ``=`` ``creatinine``,`\
`  group ``=`` ``treatment_group``,`\
`  effsizetype ``=`` ``"biased"`\
`)`

\
`# Hedges' g / partial omega-squared (unbiased; less biased in small samples)`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``psychological_assessment_data``,`\
`  dep ``=`` ``depression_score``,`\
`  group ``=`` ``intervention_group``,`\
`  effsizetype ``=`` ``"unbiased"`\
`)`

## Visualization Customization

### Plot Type Combinations

The main plot always combines violins, box plots and raw points (there
are no options to switch these layers off). For a box-only or
violin-only figure, add the optional ggpubr plot:

\
`# Default box-violin-point plot plus a ggpubr box plot`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``exercise_physiology_data``,`\
`  dep ``=`` ``muscle_mass``,`\
`  group ``=`` ``training_regimen``,`\
`  addGGPubrPlot ``=`` ``TRUE``,`\
`  ggpubrPlotType ``=`` ``"boxplot"``  ``# or "violin", "boxviolin"`\
`)`

### Centrality Measures

Display central tendency measures:

\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``clinical_lab_data``,`\
`  dep ``=`` ``albumin``,`\
`  group ``=`` ``treatment_group``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  centralitytype ``=`` ``"parametric"``  ``# Shows means`\
`)`

\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``biomarker_expression_data``,`\
`  dep ``=`` ``gene_expression_score``,`\
`  group ``=`` ``tissue_type``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  centralitytype ``=`` ``"nonparametric"``  ``# Shows medians`\
`)`

## Real-World Clinical Applications

### Clinical Trial Analysis

Comprehensive analysis of treatment effectiveness:

\
`# Multi-parameter clinical trial analysis`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``clinical_lab_data``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``hemoglobin``, ``white_blood_cells``, ``creatinine``)``,`\
`  group ``=`` ``treatment_group``,`\
`  grvar ``=`` ``disease_severity``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  padjustmethod ``=`` ``"BH"``,`\
`  centralityplotting ``=`` ``TRUE`\
`)`

### Biomarker Discovery Study

Analyzing biomarker expression patterns:

\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``biomarker_expression_data``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``protein_a_expression``, ``protein_b_expression``, ``gene_expression_score``)``,`\
`  group ``=`` ``tissue_type``,`\
`  grvar ``=`` ``patient_sex``,`\
`  typestatistics ``=`` ``"robust"``,`\
`  effsizetype ``=`` ``"omega"``,`\
`  pairwisecomparisons ``=`` ``TRUE`\
`)`

### Pharmacokinetic Study

Dose-response relationship analysis:

\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``pharmacokinetics_data``,`\
`  dep ``=`` ``peak_concentration``,`\
`  group ``=`` ``dose_level``,`\
`  grvar ``=`` ``formulation``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  pairwisedisplay ``=`` ``"everything"``,`\
`  centralityplotting ``=`` ``TRUE`\
`)`

### Psychological Intervention Study

Mental health outcome analysis:

\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``psychological_assessment_data``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``depression_score``, ``anxiety_score``, ``quality_of_life``)``,`\
`  group ``=`` ``intervention_group``,`\
`  grvar ``=`` ``baseline_severity``,`\
`  typestatistics ``=`` ``"robust"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  padjustmethod ``=`` ``"BH"`\
`)`

### Exercise Physiology Research

Athletic performance comparison:

\
`# jjbetweenstats(`\
`#   data = exercise_physiology_data,`\
`#   dep = c(vo2_max, muscle_mass, lactate_threshold),`\
`#   group = training_regimen,`\
`#   grvar = experience_level,`\
`#   typestatistics = "parametric",`\
`#   effsizetype = "biased",`\
`#   centralityplotting = TRUE`\
`# )`

## Working with Histopathology Data

Using the classic histopathology dataset:

\
`# Age distribution by sex`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``Age``,`\
`  group ``=`` ``Sex``,`\
`  typestatistics ``=`` ``"nonparametric"`\
`)`

\
`# Multiple measurements analysis`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``Age``, ``MeasurementA``)``,`\
`  group ``=`` ``Group``,`\
`  typestatistics ``=`` ``"robust"`\
`)`

## Larger Datasets

\
`# Create larger dataset for demonstration`\
`large_clinical_data`` ``<-`` `[`do.call`](https://rdrr.io/r/base/do.call.html)`(``rbind``, `[`replicate`](https://rdrr.io/r/base/lapply.html)`(``10``, ``clinical_lab_data``, simplify ``=`` ``FALSE``)``)`\
`large_clinical_data``$``patient_id`` ``<-`` ``1``:`[`nrow`](https://rdrr.io/r/base/nrow.html)`(``large_clinical_data``)`\
\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``large_clinical_data``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``hemoglobin``, ``white_blood_cells``, ``platelet_count``)``,`\
`  group ``=`` ``treatment_group``,`\
`  grvar ``=`` ``disease_severity`\
`)`

## Advanced Configuration Options

### Multiple Comparison Corrections

Choose appropriate correction methods:

\
`# Conservative Bonferroni correction`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``pharmacokinetics_data``,`\
`  dep ``=`` ``clearance_rate``,`\
`  group ``=`` ``dose_level``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  padjustmethod ``=`` ``"bonferroni"`\
`)`

\
`# False Discovery Rate control`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``biomarker_expression_data``,`\
`  dep ``=`` ``protein_a_expression``,`\
`  group ``=`` ``tissue_type``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  padjustmethod ``=`` ``"BH"`\
`)`

### Customizing Display Options

\
`# Show all pairwise comparisons`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``clinical_lab_data``,`\
`  dep ``=`` ``"albumin"``,`\
`  group ``=`` ``treatment_group``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  pairwisedisplay ``=`` ``"everything"`\
`)`

\
`# Remove statistical subtitle for cleaner plots`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``exercise_physiology_data``,`\
`  dep ``=`` ``flexibility_score``,`\
`  group ``=`` ``sport_type``,`\
`  resultssubtitle ``=`` ``FALSE`\
`)`

## Troubleshooting and Best Practices

### Handling Missing Data

Rows with missing or non-finite values in the analysed variables are
excluded separately for each dependent variable, and a notice reports
how many rows were dropped:

\
`# Create data with missing values for demonstration`\
`demo_data`` ``<-`` ``clinical_lab_data`\
`demo_data``$``hemoglobin``[``1``:``10``]`` ``<-`` ``NA`\
\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``demo_data``,`\
`  dep ``=`` ``hemoglobin``,`\
`  group ``=`` ``treatment_group`\
`)`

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

\
`# When you have many groups, consider grouping or filtering`\
`filtered_data`` ``<-`` ``clinical_lab_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`filter`](https://rdrr.io/pkg/dplyr/man/filter.html)`(``treatment_group`` `[`%in%`](https://rdrr.io/r/base/match.html)` `[`c`](https://rdrr.io/r/base/c.html)`(``"Control"``, ``"Treatment A"``)``)`\
\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``filtered_data``,`\
`  dep ``=`` ``hemoglobin``,`\
`  group ``=`` ``treatment_group`\
`)`

#### Issue 2: Extreme Outliers

\
`# Use robust methods for data with extreme outliers`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``biomarker_expression_data``,`\
`  dep ``=`` ``protein_a_expression``,`\
`  group ``=`` ``tissue_type``,`\
`  typestatistics ``=`` ``"robust"`\
`)`

## Interpretation Guidelines

### Understanding the Statistical Output

1.  **Main Test Results**: Displayed in the plot subtitle
2.  **Effect sizes**: Estimate the magnitude of a contrast. Interpret it
    against a threshold justified for the outcome and population
3.  **Confidence Intervals**: Show precision of estimates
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

\
`# Step 1: Overall group comparison`\
`overall_analysis`` ``<-`` `[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``psychological_assessment_data``,`\
`  dep ``=`` ``depression_score``,`\
`  group ``=`` ``intervention_group``,`\
`  typestatistics ``=`` ``"nonparametric"`\
`)`\
\
`# Step 2: Subgroup analysis by baseline severity`\
`subgroup_analysis`` ``<-`` `[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``psychological_assessment_data``,`\
`  dep ``=`` ``depression_score``,`\
`  group ``=`` ``intervention_group``,`\
`  grvar ``=`` ``baseline_severity``,`\
`  typestatistics ``=`` ``"nonparametric"`\
`)`

### Comparative Methods Analysis

\
`# Compare the same data with different statistical methods`\
`methods`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"parametric"``, ``"nonparametric"``, ``"robust"``, ``"bayes"``)`\
\
`for`` ``(``method`` ``in`` ``methods``)`` ``{`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"\n"``, ``method``, ``"analysis:\n"``)`\
`  `[`print`](https://rdrr.io/r/base/print.html)`(`[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`    data ``=`` ``clinical_lab_data``[``1``:``100``, ``]``,  ``# Subset for demonstration`\
`    dep ``=`` ``hemoglobin``,`\
`    group ``=`` ``treatment_group``,`\
`    typestatistics ``=`` ``method`\
`  ``)``)`\
`}`

## Integration with Other jjstatsplot Functions

### Complementary Analyses

\
`# Use jjbetweenstats for continuous variables`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``Age``,`\
`  group ``=`` ``Group`\
`)`\
\
`# Use jjbarstats for categorical variables`\
`# jjbarstats(`\
`#   data = histopathology,`\
`#   dep = Sex,`\
`#   group = Group`\
`# )`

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

\
[`sessionInfo`](https://rdrr.io/r/utils/sessionInfo.html)`(``)`
