# Bar Charts

Bar charts of one or more categorical outcomes by a grouping variable,
with the test in the subtitle: Pearson's chi-squared, Fisher's exact
test on a sparse 2x2 table, McNemar's test for paired data, or a
Bayesian contingency analysis. Wraps ggstatsplot::ggbarstats; with Split
By, one ggbarstats panel is drawn per level and the panels are combined.

## Usage

``` r
jjbarstats(
  data,
  dep = NULL,
  group = NULL,
  grvar = NULL,
  counts = NULL,
  typestatistics = "parametric",
  seed = 20250101,
  originaltheme = FALSE,
  palette = "Dark2",
  resultssubtitle = FALSE,
  paired = FALSE,
  label = "percentage",
  digits = 2,
  digitsperc = 0,
  proportiontest = FALSE,
  bfmessage = FALSE,
  conflevel = 0.95,
  ratio = "",
  clinicalpreset = "custom",
  showexplanations = FALSE,
  showSummary = TRUE,
  showAssumptions = TRUE,
  showInterpretation = FALSE,
  addGGPubrBalloon = FALSE,
  ggpubrBalloonPalette = "jco"
)
```

## Arguments

- data:

  The data as a data frame.

- dep:

  One or more categorical outcome variables; each gets its own chart.

- group:

  Categorical grouping variable shown on the x axis.

- grvar:

  Optional categorical variable; the chart is repeated for each of its
  levels.

- counts:

  A variable in data containing counts, or NULL if each row represents a
  single observation.

- typestatistics:

  Frequentist (Pearson's chi-squared; Fisher's exact test on a sparse
  2x2 table; McNemar's test when paired) or Bayesian contingency
  analysis.

- seed:

  Random seed for the statistics computed by posterior sampling (the
  Bayesian contingency test, and the Bayes factor caption of a
  frequentist test). The plot caption names the seed whenever it
  affected the numbers shown. Earlier versions did not seed these
  statistics, so their results are not reproduced exactly; with a fixed
  seed the same analysis now gives the same numbers on every run.

- originaltheme:

  Use the ggstatsplot theme instead of the jamovi theme.

- palette:

  Palette for the bar segments: an RColorBrewer palette, or gdoc, the
  ggstatsplot default.

- resultssubtitle:

  Display statistical test results in plot subtitle. Disabling improves
  performance significantly.

- paired:

  Logical indicating whether data came from a within-subjects or
  repeated measures design study. If TRUE, McNemar's test will be used
  (frequentist analyses only; the Bayesian analysis has no paired
  version). If FALSE, Pearson's chi-square test will be used.

- label:

  What information needs to be displayed on the label in each bar
  segment.

- digits:

  Number of digits after decimal point for statistical results.

- digitsperc:

  Number of decimal places for percentage labels.

- proportiontest:

  Decides whether proportion test for x variable is to be carried out
  for each level of y.

- bfmessage:

  Display a Bayes factor in favor of the null hypothesis as a caption.
  Shown only for an unpaired, non-Bayesian analysis with the statistical
  results subtitle switched on.

- conflevel:

  Confidence/credible interval level.

- ratio:

  A comma-separated list of expected proportions for the proportion test
  (should sum to 1). For example: '0.5,0.5' for two equal groups or
  '0.25,0.25,0.25,0.25' for four equal groups. Leave empty for equal
  theoretical proportions.

- clinicalpreset:

  Tailors the interpretation guide to a common clinical scenario. The
  diagnostic preset flags a rare observed outcome category. In jamovi,
  choosing a preset also switches on the statistics subtitle (and, for
  risk factor analysis, the proportion tests); the R function leaves
  those options as given.

- showexplanations:

  Display detailed explanations of statistical methods, assumptions, and
  clinical interpretations to guide analysis and result interpretation.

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

- addGGPubrBalloon:

  Add balloon plot for contingency table visualization using ggpubr.

- ggpubrBalloonPalette:

  Color palette for balloon plot.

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
| `results$plot2`          |     |     |     |     | an image |
| `results$plot`           |     |     |     |     | an image |
| `results$balloonPlot`    |     |     |     |     | an image |

## Examples

``` r
if (FALSE) { # \dontrun{
# jjbarstats(
#     data = jjbarstats_test,
#     dep = "response",
#     group = "treatment",
#     resultssubtitle = TRUE
# )
} # }
```
