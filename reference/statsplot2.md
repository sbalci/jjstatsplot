# Automatic Plot Selection

Automatically selects and generates the most appropriate statistical
visualization based on variable data types. Features enhanced error
messages with contextual guidance, robust data validation, and
comprehensive fallback options. Supports both independent and repeated
measures designs with various plot types including violin plots, scatter
plots, bar charts, and alluvial diagrams.

## Usage

``` r
statsplot2(
  data,
  dep = NULL,
  group = NULL,
  grvar = NULL,
  subjectID = NULL,
  direction = "independent",
  distribution = "p",
  forceContinuous = FALSE,
  alluvsty = "t1",
  showSummary = FALSE,
  showExplanations = FALSE,
  excl = FALSE,
  sampleLarge = FALSE,
  sampleThreshold = 10000,
  sampleSize = 5000,
  seed = 42,
  originaltheme = FALSE
)
```

## Arguments

- data:

  The data as a data frame.

- dep:

  The dependent variable (y-axis, 1st measurement). Can be continuous or
  categorical.

- group:

  The grouping variable (x-axis, 2nd measurement). Can be continuous or
  categorical.

- grvar:

  Optional grouping variable for creating grouped plots across multiple
  panels.

- subjectID:

  Subject identifier for long-format repeated measures (required for
  repeated continuous outcomes; optional for long-format repeated
  categorical data, which is automatically reshaped across all
  timepoints into wide format for alluvial diagrams). Leave NULL when
  categorical repeated data is already in wide format.

- direction:

  Measurement design type. "independent" for between-subjects
  comparisons, "repeated" for within-subjects/repeated measures
  comparisons.

- distribution:

  Statistical approach: "p" = parametric, "np" = nonparametric, "r" =
  robust, "bf" = Bayes factor.

- forceContinuous:

  If TRUE, every numeric variable is treated as continuous. By default a
  numeric variable with 15 or fewer distinct whole-number values is
  treated as categorical (a notice reports this), which changes the plot
  type and the test used.

- alluvsty:

  Style for alluvial diagrams: "t1" = ggalluvial with stratum labels,
  "t2" = easyalluvial with automatic variable selection.

- showSummary:

  If TRUE, a plain-language result sentence with the test statistic,
  p-value, effect size and sample size is added to the output.

- showExplanations:

  If TRUE, an explanation panel describing the selected plot, its
  clinical interpretation and the assumptions of the statistical
  approach is shown.

- excl:

  If TRUE, excludes rows with missing values before analysis.

- sampleLarge:

  If TRUE, randomly samples large datasets for plotting speed (by
  default those above 10,000 rows are reduced to 5,000; see
  sampleThreshold and sampleSize). Statistics are computed on the
  retained rows only.

- sampleThreshold:

  Row count above which sampling is applied, when 'Sample large
  datasets' is enabled. Datasets at or below this size are always
  analyzed in full.

- sampleSize:

  Number of rows to retain when sampling. Larger values keep more
  statistical power at the cost of plotting speed. Statistics are
  computed on the retained rows only.

- seed:

  Random seed used for the sampling of large datasets (when 'Sample
  large datasets' is enabled) and for any resampling inside the plot
  statistics (robust and Bayesian approaches). Change it to draw a
  different sample; the default (42) reproduces the previous fixed
  behavior.

- originaltheme:

  Use the original ggstatsplot theme rather than jamovi's default.

## Value

A results object containing:

|                              |     |     |     |     |                |
|------------------------------|-----|-----|-----|-----|----------------|
| `results$notices`            |     |     |     |     | a preformatted |
| `results$summary`            |     |     |     |     | a html         |
| `results$todo`               |     |     |     |     | a html         |
| `results$ExplanationMessage` |     |     |     |     | a html         |
| `results$plot`               |     |     |     |     | an image       |

## Examples

``` r
# \donttest{
# Continuous outcome across groups: Grade is stored as the numbers
# 1-3, so it is read as categorical (a notice says so) and a violin
# plot with a nonparametric comparison is drawn.
statsplot2(
    data = histopathology,
    dep = "Age",
    group = "Grade",
    distribution = "np",
    showSummary = TRUE
)
#> 
#>  AUTOMATIC PLOT SELECTION BASED ON VARIABLE TYPES
#> WARNING: Numeric variable analysed as categorical
#> 'Grade' has 3 distinct whole-number values and is analysed as categorical, which changes the plot type and the test. Enable 'Treat all numeric variables as continuous' to compare it as a continuous measure.
#> 
#> Analysis Summary
#> Analysis completed successfully.
#>  - Plot type: independent_factor_continuous
#>  - Observations used: 248 of 250
#>  - 2 row(s) carried a missing value in the analysed variables and are omitted from the statistics.
#>  - Statistical approach: np
#>  - Study design: independent
#>  <div style='padding: 12px; border-left: 4px solid #1976d2;
#>  background-color: rgba(33, 152, 239, 0.08); color: inherit;'><p
#>  style='margin-top: 0;'>Result sentence
#> 
#>  Age by Grade: Kruskal-Wallis rank sum test; test statistic = 1.81 (df
#>  = 2), p = 0.405; Epsilon2 (rank) = 0.00732 (95% CI 0.000975 to 1); n =
#>  248.


# One panel per level of a third variable
statsplot2(
    data = histopathology,
    dep = "Age",
    group = "Grade",
    grvar = "Sex"
)
#> 
#>  AUTOMATIC PLOT SELECTION BASED ON VARIABLE TYPES
#> WARNING: Numeric variable analysed as categorical
#> 'Grade' has 3 distinct whole-number values and is analysed as categorical, which changes the plot type and the test. Enable 'Treat all numeric variables as continuous' to compare it as a continuous measure.
#> 
#> Multi-panel multiplicity adjustment
#> Across 2 split panels, Holm-Bonferroni and Benjamini-Hochberg FDR adjusted p-values are: Female (p_Holm = 1.000, p_FDR = 0.566); Male (p_Holm = 1.000, p_FDR = 0.566).
#> 
#> Analysis Summary
#> Analysis completed successfully.
#>  - Plot type: independent_factor_continuous
#>  - Observations used: 247 of 250
#>  - 3 row(s) carried a missing value in the analysed variables and are omitted from the statistics.
#>  - Statistical approach: p
#>  - Study design: independent


# Long-format repeated continuous outcomes need a Subject ID:
# statsplot2(data = long, dep = "score", group = "visit",
#            subjectID = "patient_id", direction = "repeated")
# }
```
