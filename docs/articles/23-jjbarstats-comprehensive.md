# Comprehensive Bar Chart Analysis with jjbarstats

\
`# Load required packages`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`ggplot2`](https://ggplot2.tidyverse.org)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`dplyr`](https://dplyr.tidyverse.org)`)`\
\
`# These extended examples use teaching datasets from the ClinicoPath R package.`\
`# Install it before calling data() for those datasets:`\
`# remotes::install_github("sbalci/ClinicoPathJamoviModule")`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"medical_study_data"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"patient_satisfaction_data"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"clinical_trial_data"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"diagnostic_test_data"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"quality_improvement_data"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`

## Introduction to jjbarstats

The `jjbarstats` function wraps
[`ggstatsplot::ggbarstats()`](https://rdrr.io/pkg/ggstatsplot/man/ggbarstats.html)
(and `grouped_ggbarstats()` for split plots) to create stacked bar
charts of one categorical variable across the levels of another, with an
optional statistical test in the plot subtitle. In jamovi it is found
under **JJStatsPlot → Categorical vs Categorical → Bar Charts**.

### Key Features

- **Statistical testing (optional)**: with `resultssubtitle = TRUE` the
  subtitle reports Pearson’s chi-squared test of independence with
  Cramér’s V. On an unpaired 2×2 table with any expected count below 5
  the subtitle reports Fisher’s exact test instead. With `paired = TRUE`
  it reports McNemar’s test with Cohen’s g. With
  `typestatistics = "bayes"` it reports a Bayesian contingency-table
  analysis. The subtitle is **off by default**.
- **Multiple Variable Support**: select one or more outcome variables
  (`dep`); each gets its own chart
- **Grouped Analysis**: repeat the chart for each level of a split
  variable (`grvar`)
- **Two statistical approaches**: frequentist (`"parametric"`, the
  default) or Bayesian (`"bayes"`)
- **Proportion tests**: optional goodness-of-fit test of the outcome
  within each group (`proportiontest`), against equal or user-specified
  proportions (`ratio`)
- **Pre-aggregated data**: supply a `counts` variable when each row is a
  cell count rather than one observation
- **Clinical presets and report panels**: summary, assumptions and
  interpretation panels, plus an optional ggpubr balloon plot

### When to Use jjbarstats

Use `jjbarstats` when you need to:

- Compare proportions across different groups
- Analyze treatment response in clinical trials
- Examine associations between categorical variables
- Create publication-ready visualizations with statistical tests
- Perform quality improvement analysis
- Analyze survey responses and patient feedback

## Basic Usage

### Single Dependent Variable Analysis

Let’s start with a basic example using medical study data to compare
treatment responses across different treatment groups:

\
`# Basic bar chart comparing treatment response across groups`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``medical_study_data``,`\
`  dep ``=`` ``response``,`\
`  group ``=`` ``treatment_group``,`\
`  grvar ``=`` ``NULL``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

This creates a bar chart showing the distribution of treatment responses
(Complete Response, Partial Response, No Response) across the treatment
groups (Control, Treatment A, Treatment B). Because
`resultssubtitle = TRUE`, the subtitle reports Pearson’s chi-squared
test of independence and Cramér’s V.

### Multiple Dependent Variables

You can analyze multiple dependent variables simultaneously:

\
`# Analyze multiple outcomes in clinical trial`\
`# jjbarstats(`\
`#   data = clinical_trial_data,`\
`#   dep = c(primary_outcome, side_effects),`\
`#   group = drug_dosage,`\
`#   grvar = NULL`\
`# )`

## Advanced Statistical Options

### Statistical Methods

`typestatistics` takes two values. (Unlike the continuous-variable
analyses, there are no “nonparametric” or “robust” choices for
contingency tables.)

#### Frequentist Analysis (Default)

\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``patient_satisfaction_data``,`\
`  dep ``=`` ``satisfaction_level``,`\
`  group ``=`` ``service_type``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

Pearson’s chi-squared test with Cramér’s V; Fisher’s exact test replaces
it in the subtitle on an unpaired 2×2 table with an expected count below
5.

#### Bayesian Analysis

\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``medical_study_data``,`\
`  dep ``=`` ``severity``,`\
`  group ``=`` ``treatment_group``,`\
`  typestatistics ``=`` ``"bayes"``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  seed ``=`` ``20250101`\
`)`

The Bayesian contingency-table analysis reports a Bayes factor and a
posterior estimate of Cramér’s V with its credible interval. These are
computed by posterior sampling, so the `seed` makes them reproducible;
the caption names the seed when it affected the numbers.

#### Bayes Factor Caption for the Frequentist Test

\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``medical_study_data``,`\
`  dep ``=`` ``response``,`\
`  group ``=`` ``treatment_group``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  bfmessage ``=`` ``TRUE`\
`)`

`bfmessage = TRUE` adds a caption with the Bayes factor in favour of the
null hypothesis (BF01). BF01 \> 1 means the data are more likely under
independence than under association; BF01 \< 1 favours association.

## Grouped Analysis with Splitting Variables

### Using the grvar Parameter

The `grvar` parameter allows you to split your analysis by an additional
grouping variable, creating separate plots for each level:

\
`# Analyze treatment response by treatment group, split by gender`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``medical_study_data``,`\
`  dep ``=`` ``response``,`\
`  group ``=`` ``treatment_group``,`\
`  grvar ``=`` ``gender``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

This creates separate bar charts for male and female patients. Note that
a significant test in one panel and a non-significant test in the other
is **not** evidence that the treatment effect differs by gender; that
question needs a formal test of interaction (e.g. a log-linear or
logistic model).

### Complex Grouped Analysis

\
`# Patient satisfaction by service type, split by department`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``patient_satisfaction_data``,`\
`  dep ``=`` ``satisfaction_level``,`\
`  group ``=`` ``service_type``,`\
`  grvar ``=`` ``department`\
`)`

## Paired Data, Proportion Tests and Labels

### Paired / Matched Data (McNemar’s Test)

When the same subjects are classified twice (before/after, two raters,
matched case-control pairs), set `paired = TRUE`. The outcome and the
group variable must then be the two paired classifications in wide
format (one row per pair). Use the same two category labels in both
measurements. McNemar’s test uses only the discordant pairs and is
reported without continuity correction; the effect size is Cohen’s g.

\
`# Hypothetical paired data: test result before and after re-staining`\
`paired_df`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  before ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(`[`rep`](https://rdrr.io/r/base/rep.html)`(``"Positive"``, ``30``)``, `[`rep`](https://rdrr.io/r/base/rep.html)`(``"Negative"``, ``70``)``)``)``,`\
`  after  ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(`[`rep`](https://rdrr.io/r/base/rep.html)`(``"Positive"``, ``25``)``, `[`rep`](https://rdrr.io/r/base/rep.html)`(``"Negative"``, ``5``)``,`\
`                    `[`rep`](https://rdrr.io/r/base/rep.html)`(``"Positive"``, ``15``)``, `[`rep`](https://rdrr.io/r/base/rep.html)`(``"Negative"``, ``55``)``)``)`\
`)`\
\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``paired_df``,`\
`  dep ``=`` ``after``,`\
`  group ``=`` ``before``,`\
`  paired ``=`` ``TRUE``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

### Proportion Tests Within Each Group

`proportiontest = TRUE` adds a goodness-of-fit test of the outcome
distribution inside each bar. By default the expected proportions are
equal; `ratio` takes a comma-separated set of expected proportions (one
positive value per outcome level). The entries can be probabilities,
such as `0.5,0.3,0.2`, or relative weights, such as `5,3,2`. The
analysis normalizes the values and matches them in factor-level order.
Compare the named category-to-probability mapping in the output with
your prespecified null distribution.

\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``diagnostic_test_data``,`\
`  dep ``=`` ``test_result``,            ``# 3 levels`\
`  group ``=`` ``laboratory``,`\
`  proportiontest ``=`` ``TRUE``,`\
`  ratio ``=`` ``"0.45,0.45,0.10"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

### Bar Labels, Digits and Confidence Level

\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``quality_improvement_data``,`\
`  dep ``=`` ``priority_level``,`\
`  group ``=`` ``department_involved``,`\
`  label ``=`` ``"both"``,        ``# "percentage" (default), "counts" or "both"`\
`  digits ``=`` ``3``,            ``# decimals for statistics`\
`  digitsperc ``=`` ``1``,        ``# decimals for percentage labels`\
`  conflevel ``=`` ``0.90``,      ``# level of the CI for Cramér's V`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

### Pre-aggregated Counts

\
`agg`` ``<-`` `[`as.data.frame`](https://rdrr.io/r/base/as.data.frame.html)`(`[`table`](https://rdrr.io/r/base/table.html)`(`\
`  treatment ``=`` ``medical_study_data``$``treatment_group``,`\
`  response ``=`` ``medical_study_data``$``response`\
`)``)`\
\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``agg``,`\
`  dep ``=`` ``response``,`\
`  group ``=`` ``treatment``,`\
`  counts ``=`` ``Freq``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

## Real-World Clinical Applications

### Treatment Efficacy Analysis

Analyzing treatment effectiveness across different patient subgroups:

\
`# Comprehensive treatment analysis`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``medical_study_data``,`\
`  dep ``=`` ``response``,`\
`  group ``=`` ``treatment_group``,`\
`  grvar ``=`` ``severity``,`\
`  clinicalpreset ``=`` ``"treatment"``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  showInterpretation ``=`` ``TRUE`\
`)`

### Quality Improvement Analysis

Tracking implementation status across different improvement categories:

\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``quality_improvement_data``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``implementation_status``, ``priority_level``)``,`\
`  group ``=`` ``improvement_category``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

### Diagnostic Test Evaluation

Comparing test results across different methods and laboratories:

\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``diagnostic_test_data``,`\
`  dep ``=`` ``test_result``,`\
`  group ``=`` ``test_method``,`\
`  grvar ``=`` ``laboratory``,`\
`  clinicalpreset ``=`` ``"diagnostic"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

### Patient Satisfaction Survey Analysis

Analyzing satisfaction levels across different service types and
departments:

\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``patient_satisfaction_data``,`\
`  dep ``=`` ``satisfaction_level``,`\
`  group ``=`` ``service_type``,`\
`  grvar ``=`` ``department``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  addGGPubrBalloon ``=`` ``TRUE`\
`)`

## Working with Real Histopathology Data

Using the histopathology dataset that comes with jjstatsplot:

\
`# Analyze lymphovascular invasion by treatment group`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``LVI``,`\
`  group ``=`` ``Group``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

\
`# Multiple outcome analysis`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``LVI``, ``PNI``)``,`\
`  group ``=`` ``Grade_Level``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

\
`# Grouped analysis by sex`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``LymphNodeMetastasis``,`\
`  group ``=`` ``Grade_Level``,`\
`  grvar ``=`` ``Sex``,`\
`  typestatistics ``=`` ``"bayes"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

## Customization and Theming

### Using Original ggstatsplot Theme

\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``medical_study_data``,`\
`  dep ``=`` ``response``,`\
`  group ``=`` ``treatment_group``,`\
`  originaltheme ``=`` ``TRUE``,`\
`  palette ``=`` ``"Set2"``     ``# "Dark2" (default), "Set2", "Paired" or "gdoc"`\
`)`

### Custom Theming

The function respects jamovi’s theming system when
`originaltheme = FALSE` (default), allowing for consistent styling
across analyses.

## Best Practices and Recommendations

### Statistical Method Selection

1.  **Frequentist (`"parametric"`)**: Pearson’s chi-squared test of
    independence. Its approximation needs adequate expected counts (a
    common rule: all expected counts ≥ 1 and no more than 20% below 5).
    On an unpaired 2×2 table with an expected count below 5 the subtitle
    reports Fisher’s exact test instead.
2.  **Paired (`paired = TRUE`)**: McNemar’s test, for two matched
    classifications of the same subjects.
3.  **Bayesian (`"bayes"`)**: when you want a Bayes factor (evidence for
    association versus independence) and a credible interval rather than
    a p-value.

### Sample Size Considerations

- The chi-squared approximation is unreliable when expected counts are
  small; the assumptions panel (`showAssumptions`) reports how many
  cells have expected counts below 5
- Fisher’s exact test is substituted automatically only for unpaired 2×2
  tables; for larger sparse tables consider combining categories
- Consider effect sizes (Cramér’s V and its confidence interval), not
  just p-values

### Data Preparation Tips

\
`# Ensure categorical variables are properly formatted`\
`medical_study_clean`` ``<-`` ``medical_study_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`mutate`](https://rdrr.io/pkg/dplyr/man/mutate.html)`(`\
`    treatment_group ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``treatment_group``, `\
`                           levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Control"``, ``"Treatment A"``, ``"Treatment B"``)``)``,`\
`    response ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``response``,`\
`                     levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"No Response"``, ``"Partial Response"``, ``"Complete Response"``)``)`\
`  ``)`\
\
`# Verify factor levels`\
[`str`](https://rdrr.io/r/utils/str.html)`(``medical_study_clean``[`[`c`](https://rdrr.io/r/base/c.html)`(``"treatment_group"``, ``"response"``)``]``)`

## Troubleshooting Common Issues

### Issue 1: Empty Cells or Small Counts

With small expected counts the chi-squared p-value is unreliable. For an
unpaired 2×2 table the subtitle switches to Fisher’s exact test; for
larger tables the assumptions panel warns you and you should consider
combining sparse categories:

\
`# Create data with small counts`\
`small_sample`` ``<-`` ``medical_study_data``[``1``:``20``, ``]`\
\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``small_sample``,`\
`  dep ``=`` ``response``,`\
`  group ``=`` ``treatment_group``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  showAssumptions ``=`` ``TRUE`\
`)`

### Issue 2: Too Many Categories

When you have many categories, consider grouping or using different
visualization:

\
`# Example with multiple categories`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``patient_satisfaction_data``,`\
`  dep ``=`` ``satisfaction_level``,`\
`  group ``=`` ``department`\
`)`

### Issue 3: Missing Data

Rows with a missing value in any of the selected variables (outcomes,
group, split variable, counts) are removed before analysis (listwise
deletion), and the number of removed rows is reported in a notice:

\
`# Demonstrate missing data handling`\
`data_with_na`` ``<-`` ``medical_study_data`\
`data_with_na``$``response``[``1``:``5``]`` ``<-`` ``NA`\
\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``data_with_na``,`\
`  dep ``=`` ``response``,`\
`  group ``=`` ``treatment_group`\
`)`

## Interpretation Guidelines

### Understanding the Statistical Output

1.  **Chi-squared test**: Tests independence between the two categorical
    variables. A small p-value indicates evidence of association; a
    large p-value does **not** show that the variables are independent
    (absence of evidence is not evidence of absence).
2.  **Effect size (Cramér’s V)**: Strength of association, from 0 (no
    association) to 1 (perfect association). Benchmarks such as
    0.1/0.3/0.5 for small/medium/large are conventions and depend on the
    table’s degrees of freedom.
3.  **Confidence intervals**: Provide a range of values compatible with
    the data for the effect size
4.  **Association is not causation**: an observational association can
    reflect confounding or selection

### Clinical Significance vs Statistical Significance

- Always consider clinical relevance alongside statistical significance
- Effect sizes help interpret practical importance
- Confidence intervals provide information about precision

### Reporting Results

When reporting results from jjbarstats:

1.  Describe the statistical test used (chi-squared, Fisher’s exact,
    McNemar or Bayesian)
2.  Report the effect size (Cramér’s V, or Cohen’s g for McNemar) with
    its confidence interval
3.  Mention any correction for multiple testing you applied yourself
    across several outcomes
4.  Provide sample sizes for each group
5.  Include the actual plot in your publication

## Advanced Examples

### Multi-stage Analysis Workflow

\
`# Step 1: Overall analysis`\
`# overall_result <- jjbarstats(`\
`#   data = clinical_trial_data,`\
`#   dep = primary_outcome,`\
`#   group = drug_dosage,`\
`#   resultssubtitle = TRUE`\
`# )`\
\
`# Step 2: Subgroup analysis by study phase`\
`# subgroup_result <- jjbarstats(`\
`#   data = clinical_trial_data,`\
`#   dep = primary_outcome,`\
`#   group = drug_dosage,`\
`#   grvar = study_phase,`\
`#   resultssubtitle = TRUE`\
`# )`

### Comparative Analysis Across Different Outcomes

\
`# Compare primary and secondary outcomes`\
`# jjbarstats(`\
`#   data = clinical_trial_data,`\
`#   dep = c(primary_outcome, side_effects, baseline_condition),`\
`#   group = drug_dosage,`\
`#   typestatistics = "bayes",`\
`#   resultssubtitle = TRUE`\
`# )`

## Conclusion

The `jjbarstats` function provides a comprehensive solution for
categorical data analysis in clinical and research settings. Its
integration with the `ggstatsplot` ecosystem ensures both statistical
rigor and visual appeal, making it an excellent choice for:

- Clinical trial analysis
- Quality improvement studies\
- Survey research
- Diagnostic test evaluation
- Healthcare outcomes research

### Further Resources

- [ggstatsplot documentation](https://www.indrapatil.com/ggstatsplot/)
- [jjstatsplot documentation](https://www.serdarbalci.com/jjstatsplot/)
- Statistical methods references for categorical data analysis

### Session Information

\
[`sessionInfo`](https://rdrr.io/r/utils/sessionInfo.html)`(``)`
