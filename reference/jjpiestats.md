# Pie Charts

Pie charts of a categorical outcome, alone or by a grouping variable,
with statistical analysis. Wraps ggstatsplot::ggpiestats; with Split By,
one ggpiestats panel is drawn per level and the panels are combined.

## Usage

``` r
jjpiestats(
  data,
  dep = NULL,
  group = NULL,
  grvar = NULL,
  typestatistics = "parametric",
  seed = 20250101,
  originaltheme = FALSE,
  counts = NULL,
  ratio = "",
  paired = FALSE,
  label = "percentage",
  digits = 2,
  digitsperc = 0,
  conflevel = 0.95,
  proportiontest = FALSE,
  bfmessage = FALSE,
  messages = FALSE,
  clinicalpreset = "custom",
  showexplanations = FALSE,
  resultssubtitle = FALSE,
  showAbout = FALSE,
  showReport = FALSE,
  showSummary = FALSE,
  showAssumptions = FALSE,
  showInterpretation = FALSE,
  addGGPubrDonut = FALSE,
  ggpubrDonutPalette = "jco"
)
```

## Arguments

- data:

  The data as a data frame.

- dep:

  The categorical variable to display in the pie chart. This variable
  will be used to create pie slices representing the proportion of each
  category. Must be a factor variable.

- group:

  Optional grouping variable for creating contingency table analysis.
  When specified, cross-tabulates it against the outcome (any r x c
  table) and tests the association: Pearson's chi-squared, Fisher's
  exact test on a sparse 2x2 table, McNemar's test for paired data, or a
  Bayesian contingency analysis.

- grvar:

  Optional variable to create separate pie charts for each level of this
  grouping variable. Creates a panel of pie charts, one for each group
  level (e.g., separate charts by treatment center or study site).

- typestatistics:

  Type of statistical test for categorical association analysis. For
  categorical count data, 'parametric', 'nonparametric', and 'robust'
  all compute frequentist Pearson's chi-squared tests (with Fisher's
  exact test automatically substituted on sparse unpaired 2x2 tables
  when statistical results are shown), while 'bayes' provides Bayesian
  contingency table and proportion analysis with Bayes factors.

- seed:

  Random seed for the statistics computed by posterior sampling (the
  Bayesian contingency test, and the Bayes factor caption of a
  frequentist test). The plot caption names the seed whenever it
  affected the numbers shown. Earlier versions did not seed these
  statistics, so their results are not reproduced exactly; with a fixed
  seed the same analysis now gives the same numbers on every run.

- originaltheme:

  Whether to apply the original ggstatsplot theme layer to the plot. If
  TRUE, uses ggstatsplot's default styling. If FALSE, uses jamovi's
  default ggplot2 theme for consistency with other analyses.

- counts:

  A variable in data containing counts, or NULL if each row represents a
  single observation. Use this when your data is already
  aggregated/tabulated.

- ratio:

  A comma-separated list of expected proportions for the goodness-of-fit
  and proportion tests (positive values, rescaled to sum to 1). For
  example: '0.5,0.5' for two equal groups or '0.25,0.25,0.25,0.25' for
  four equal groups. Leave empty for equal theoretical proportions.

- paired:

  Logical indicating whether data came from a within-subjects or
  repeated measures design study (Default: FALSE). If TRUE, McNemar's
  test will be used. If FALSE, Pearson's chi-square test will be used.

- label:

  What information needs to be displayed on the label in each pie slice.

- digits:

  Number of digits after decimal point for statistical results.

- digitsperc:

  Number of decimal places for percentage labels.

- conflevel:

  Confidence/credible interval level.

- proportiontest:

  Decides whether proportion test for x variable is to be carried out
  for each level of y.

- bfmessage:

  Display Bayes Factor in favor of the null hypothesis in the plot
  caption during frequentist analyses.

- messages:

  Show the effective statistical method, pairing setting, and confidence
  level in a results notice.

- clinicalpreset:

  Predefined configurations for common clinical scenarios. In jamovi,
  choosing a preset sets the related options in the panel, which can
  then be changed individually. From R, set those options directly.

- showexplanations:

  Display detailed explanations of statistical methods, assumptions, and
  clinical interpretations to guide analysis and result interpretation.

- resultssubtitle:

  Whether to display statistical test results as subtitle in the pie
  chart. Shows test statistics, p-values, effect sizes, and confidence
  intervals for categorical association tests. Provides detailed
  statistical summary.

- showAbout:

  Display the optional analysis guide. Also enabled by Clinical
  explanations.

- showReport:

  Display the optional report template. Also enabled by Clinical
  explanations.

- showSummary:

  Display natural-language summary paragraph with key findings suitable
  for copying into reports and publications.

- showAssumptions:

  Display statistical assumptions panel with detected violations,
  warnings about chi-square expected counts, and Fisher exact test
  recommendations.

- showInterpretation:

  Display effect size interpretation guidelines (Cramér's V thresholds),
  clinical context based on analysis preset, and methodological notes.

- addGGPubrDonut:

  Add modern donut chart variant using ggpubr.

- ggpubrDonutPalette:

  Color palette for donut chart.

## Value

A results object containing:

|                          |     |     |     |     |          |
|--------------------------|-----|-----|-----|-----|----------|
| `results$about`          |     |     |     |     | a html   |
| `results$summary`        |     |     |     |     | a html   |
| `results$assumptions`    |     |     |     |     | a html   |
| `results$interpretation` |     |     |     |     | a html   |
| `results$report`         |     |     |     |     | a html   |
| `results$todo`           |     |     |     |     | a html   |
| `results$plot4`          |     |     |     |     | an image |
| `results$plot2`          |     |     |     |     | an image |
| `results$plot1`          |     |     |     |     | an image |
| `results$donutPlot`      |     |     |     |     | an image |

## Examples

``` r
if (FALSE) { # \dontrun{
# Load bundled dataset
data(histopathology)

# Basic pie chart
jjpiestats(
  data = histopathology,
  dep = "Grade_Level",
  typestatistics = "parametric"
)

# Pie chart with grouping
jjpiestats(
  data = histopathology,
  dep = "LVI",
  group = "Group",
  resultssubtitle = TRUE
)

# Grouped pie charts by split variable
jjpiestats(
  data = histopathology,
  dep = "LVI",
  group = "Group",
  grvar = "Sex",
  typestatistics = "nonparametric"
)
} # }
```
