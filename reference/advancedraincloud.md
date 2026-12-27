# Advanced Raincloud Plot

Creates advanced raincloud plots with longitudinal connections using
ggrain package. This module complements the existing Raincloud Plot
module by providing advanced features including longitudinal data
connections, Likert scale support, and flexible raincloud positioning.
Perfect for repeated measures data, survey analysis, and complex
distribution visualization in clinical research. Uses the ggrain package
for enhanced customization and connectivity features.

## Usage

``` r
advancedraincloud(
  data,
  y_var = NULL,
  x_var = NULL,
  fill_var = NULL,
  id_var = NULL,
  cov_var = NULL,
  rain_side = "l",
  likert_mode = FALSE,
  show_longitudinal = FALSE,
  point_size = 1.5,
  point_alpha = 0.7,
  violin_alpha = 0.7,
  boxplot_width = 0.1,
  jitter_seed = 42,
  color_palette = "clinical",
  plot_title = "Advanced Raincloud Plot",
  x_label = "",
  y_label = "",
  show_statistics = FALSE,
  show_comparisons = FALSE,
  show_interpretation = FALSE,
  show_clinical_cutoff = FALSE,
  clinical_cutoff = 0,
  show_reference_range = FALSE,
  reference_range_min = 0,
  reference_range_max = 0,
  show_mcid = FALSE,
  mcid_value = 0,
  show_effect_size = FALSE,
  effect_size_type = "cohens_d",
  show_change_scores = FALSE,
  baseline_group = "",
  responder_threshold = 20,
  show_sample_size = FALSE,
  show_missing_info = FALSE,
  trial_arms = "",
  time_labels = "",
  population_type = "itt",
  log_transform = FALSE,
  outlier_method = "none",
  show_cv_bands = FALSE,
  cv_band_1 = 15,
  cv_band_2 = 20,
  p_value_position = "above",
  journal_style = "default",
  generate_report = FALSE,
  include_methods = FALSE
)
```

## Arguments

- data:

  The data as a data frame.

- y_var:

  Continuous variable for distribution visualization on Y-axis.

- x_var:

  Grouping variable for X-axis categories.

- fill_var:

  Optional variable for color filling different groups.

- id_var:

  Optional ID variable for connecting longitudinal observations across
  groups.

- cov_var:

  Optional variable for remapping point colors based on covariate
  values.

- rain_side:

  Position of the raincloud relative to the data points. 'Left' (l):
  Density on left, points on right. 'Right' (r): Density on right,
  points on left. 'Flanking' (f): Density on both sides. 'Flanking 1x1'
  (f1x1): Paired flanking for 1x1 comparisons. 'Flanking 2x2' (f2x2):
  Grouped flanking for 2x2 comparisons. 'Flanking 1x1' needs exactly two
  X-axis groups; 'Flanking' and 'Flanking 2x2' need two X-axis groups
  split by a Fill variable with exactly two levels. Any other design is
  drawn with the left layout and a note says so.

- likert_mode:

  If TRUE, adds Y-axis jittering for Likert scale or ordinal data.

- show_longitudinal:

  If TRUE, connects repeated observations using the ID variable.

- point_size:

  Size of individual data points.

- point_alpha:

  Transparency level for data points.

- violin_alpha:

  Transparency level for violin plots.

- boxplot_width:

  Width of the boxplot component.

- jitter_seed:

  Random seed for consistent point jittering across plot updates.

- color_palette:

  Color palette for different groups.

- plot_title:

  Title for the raincloud plot.

- x_label:

  Custom label for X-axis. If empty, uses variable name.

- y_label:

  Custom label for Y-axis. If empty, uses variable name.

- show_statistics:

  If TRUE, displays summary statistics table.

- show_comparisons:

  If TRUE, performs statistical tests between groups.

- show_interpretation:

  If TRUE, displays interpretation and feature guide.

- show_clinical_cutoff:

  Display horizontal line for clinical threshold or decision boundary.

- clinical_cutoff:

  Add horizontal line for clinical threshold or decision boundary.

- show_reference_range:

  Display shaded area for normal reference range.

- reference_range_min:

  Lower bound of normal reference range (shaded area).

- reference_range_max:

  Upper bound of normal reference range (shaded area).

- show_mcid:

  Display Minimal Clinically Important Difference band.

- mcid_value:

  Size of the Minimal Clinically Important Difference.

- show_effect_size:

  Show effect size calculations between groups.

- effect_size_type:

  Method for calculating effect size.

- show_change_scores:

  Display change from baseline analysis for longitudinal data.

- baseline_group:

  Name or level of the baseline/reference group.

- responder_threshold:

  Percentage change threshold for responder classification.

- show_sample_size:

  Show sample size (N) for each group on the plot.

- show_missing_info:

  Display information about missing data and exclusions.

- trial_arms:

  Custom labels for treatment arms (comma-separated).

- time_labels:

  Custom labels for time points (comma-separated).

- population_type:

  Label for the analysis population (Intention-to-Treat, Per-Protocol,
  Modified ITT, As-Treated). It only labels the plot and report and adds
  a disclosure note; it does not select, exclude or reweight any
  participant.

- log_transform:

  Analyse and plot the natural log of the Y-axis values, log(y), or
  log(y + 0.01) when the variable contains zeros. Negative values are
  rejected. Change scores and responder percentages still use the
  original values.

- outlier_method:

  Method for handling outliers in the data.

- show_cv_bands:

  Display user-defined limits around each group mean. With log
  transformation, back-transform the mean and subtract any offset for
  zeros before applying the percentage in the original units. These
  bands do not estimate variability or establish clinical acceptance
  criteria.

- cv_band_1:

  Half-width of the first band as a percentage of the absolute mean
  (typically 15 percent for analytical variability).

- cv_band_2:

  Half-width of the second band as a percentage of the absolute mean
  (typically 20 percent for biological variability).

- p_value_position:

  Where to show the group-comparison p-value: above the plot, in the
  plot caption, only in the comparison table, or nowhere. The label
  names the test that produced it.

- journal_style:

  Approximate journal-like plot styling (base theme and font sizes
  only). It does not implement any journal's full figure guidelines;
  check the target journal's instructions.

- generate_report:

  Add a short English summary report (sample size, group summaries and
  the test result).

- include_methods:

  Include methods section text for publications.

## Value

A results object containing:

|                              |     |     |     |     |          |
|------------------------------|-----|-----|-----|-----|----------|
| `results$todo`               |     |     |     |     | a html   |
| `results$plot`               |     |     |     |     | an image |
| `results$summaryTable`       |     |     |     |     | a table  |
| `results$comparisonTable`    |     |     |     |     | a table  |
| `results$effectSizeTable`    |     |     |     |     | a table  |
| `results$changeSummaryTable` |     |     |     |     | a table  |
| `results$responseTable`      |     |     |     |     | a table  |
| `results$missingDataTable`   |     |     |     |     | a table  |
| `results$statistics`         |     |     |     |     | a html   |
| `results$comparisons`        |     |     |     |     | a html   |
| `results$interpretation`     |     |     |     |     | a html   |
| `results$effect_sizes`       |     |     |     |     | a html   |
| `results$change_analysis`    |     |     |     |     | a html   |
| `results$clinical_report`    |     |     |     |     | a html   |
| `results$methods_text`       |     |     |     |     | a html   |

Tables can be converted to data frames with `asDF` or
[`as.data.frame`](https://rdrr.io/r/base/as.data.frame.html). For
example:

`results$summaryTable$asDF`

`as.data.frame(results$summaryTable)`
