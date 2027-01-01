# Raincloud Plot

Creates Raincloud plots to visualize data distributions using the ggdist
package. Raincloud plots combine three visualization techniques:
half-violin plots showing distribution density, box plots showing
summary statistics, and dot plots showing individual data points. This
provides a comprehensive view of data distribution that reveals patterns
traditional box plots might miss, including multimodality and
distribution shape. Based on Allen et al. (2021) and the ggdist package.

## Usage

``` r
raincloud(
  data,
  dep_var,
  group_var,
  facet_var = NULL,
  color_var = NULL,
  show_violin = TRUE,
  show_boxplot = TRUE,
  show_dots = TRUE,
  dots_side = "left",
  violin_width = 0.7,
  box_width = 0.2,
  dots_size = 1.2,
  alpha_violin = 0.7,
  alpha_dots = 0.8,
  orientation = "horizontal",
  color_palette = "clinical",
  plot_theme = "clinical",
  plot_title = "Raincloud Plot - Distribution Visualization",
  x_label = "",
  y_label = "",
  show_statistics = FALSE,
  show_outliers = FALSE,
  outlier_method = "iqr",
  normality_test = FALSE,
  comparison_test = FALSE,
  comparison_method = "auto",
  adjust_method = "none",
  effect_size = FALSE,
  log_transform = FALSE,
  show_interpretation = FALSE
)
```

## Arguments

- data:

  The data as a data frame.

- dep_var:

  Continuous variable whose distribution will be visualized in the
  raincloud plot.

- group_var:

  Categorical variable for grouping. Each group will have its own
  raincloud visualization.

- facet_var:

  Optional variable for creating separate panels. Creates multiple
  raincloud plots in a grid layout.

- color_var:

  Optional variable for coloring different elements. If not specified,
  uses grouping variable.

- show_violin:

  If TRUE, displays half-violin plot showing probability density
  distribution.

- show_boxplot:

  If TRUE, displays box plot with median, quartiles, and outliers.

- show_dots:

  If TRUE, displays individual data points as dots.

- dots_side:

  Position of data point dots relative to the violin plot.

- violin_width:

  Width scaling factor for the violin plot component.

- box_width:

  Width of the box plot component.

- dots_size:

  Size of individual data point dots.

- alpha_violin:

  Transparency level for violin plot (0 = transparent, 1 = opaque).

- alpha_dots:

  Transparency level for data point dots.

- orientation:

  Orientation of the plot. Horizontal creates the classic "raincloud"
  appearance.

- color_palette:

  Color palette for different groups including GraphPad Prism palettes.

- plot_theme:

  Overall visual theme for the plot.

- plot_title:

  Custom title for the raincloud plot.

- x_label:

  Custom label for the horizontal axis (the value axis in the default
  horizontal orientation). If empty, uses the variable name.

- y_label:

  Custom label for the vertical axis (the group axis in the default
  horizontal orientation). If empty, uses the variable name.

- show_statistics:

  If TRUE, displays summary statistics table for each group.

- show_outliers:

  If TRUE, identifies and highlights outliers in the visualization.

- outlier_method:

  Method for detecting outliers when highlight outliers is enabled.

- normality_test:

  If TRUE, performs normality tests (Shapiro-Wilk) for each group.

- comparison_test:

  If TRUE, performs statistical tests to compare groups.

- comparison_method:

  Statistical test method for comparing groups.

- adjust_method:

  With three or more groups, a method other than None adds a pairwise
  comparisons table whose p-values are adjusted by this method (Holm,
  Bonferroni or Benjamini-Hochberg). The overall test p-value is never
  adjusted.

- effect_size:

  With exactly two groups and Welch's t-test (chosen directly or by
  Automatic), reports Cohen's d standardised by the average-variance SD,
  sqrt((s1^2 + s2^2) / 2), to match Welch's unpooled test. Not reported
  for Wilcoxon, ANOVA, Kruskal-Wallis or more than two groups.

- log_transform:

  Draw the dependent-variable axis on a log10 scale (the horizontal axis
  in the default horizontal orientation; requires all positive values).

- show_interpretation:

  If TRUE, explain how to read a raincloud plot and which distribution
  patterns to look for.

## Value

A results object containing:

|                            |     |     |     |     |          |
|----------------------------|-----|-----|-----|-----|----------|
| `results$todo`             |     |     |     |     | a html   |
| `results$plot`             |     |     |     |     | an image |
| `results$statistics`       |     |     |     |     | a table  |
| `results$outliers`         |     |     |     |     | a table  |
| `results$normality`        |     |     |     |     | a table  |
| `results$comparison`       |     |     |     |     | a table  |
| `results$pairwise`         |     |     |     |     | a table  |
| `results$comparisonReport` |     |     |     |     | a html   |
| `results$interpretation`   |     |     |     |     | a html   |

Tables can be converted to data frames with `asDF` or
[`as.data.frame`](https://rdrr.io/r/base/as.data.frame.html). For
example:

`results$statistics$asDF`

`as.data.frame(results$statistics)`
