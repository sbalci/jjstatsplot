# Hull Plot

Creates Hull plots to visualize clusters and groups in scatter plots
using ggforce. Hull plots draw polygonal boundaries around data points
grouped by categorical variables, making it easy to identify customer
segments, group membership, and data clusters. Based on the
geom_mark_hull() function from ggforce package.

## Usage

``` r
hullplot(
  data,
  x_var = NULL,
  y_var = NULL,
  group_var = NULL,
  color_var = NULL,
  size_var = NULL,
  hull_concavity = 2,
  hull_alpha = 0.3,
  show_labels = TRUE,
  point_size = 2,
  point_alpha = 0.7,
  color_palette = "default",
  plot_theme = "minimal",
  plot_title = "Hull Plot - Group Visualization",
  x_label = "",
  y_label = "",
  hull_expand = 0.05,
  show_statistics = FALSE,
  outlier_detection = FALSE,
  confidence_ellipses = FALSE,
  show_summary = FALSE,
  show_assumptions = FALSE,
  show_interpretation = FALSE
)
```

## Arguments

- data:

  The data as a data frame.

- x_var:

  Continuous variable for the X-axis of the scatter plot.

- y_var:

  Continuous variable for the Y-axis of the scatter plot.

- group_var:

  Categorical variable that defines the groups for hull boundaries. Each
  group will have its own hull polygon.

- color_var:

  Optional variable for coloring points. If not specified, uses the
  grouping variable.

- size_var:

  Optional continuous variable for sizing points based on values.

- hull_concavity:

  Controls the concavity of hull polygons. A value of 1 gives the most
  concave hull, which follows the point cloud closely; the hull
  approaches the convex hull as the value grows. The default of 2
  matches ggforce. ggforce documents the scale from 1 (very concave)
  upwards, so values below 1 are not permitted, and the upper bound of
  20 is close enough to a convex hull for practical purposes. ggforce
  0.5.0 and later compute the hull with their own implementation of the
  concaveman algorithm, so neither the concaveman package nor V8 is
  needed.

- hull_alpha:

  Transparency level for hull polygons. 0 = completely transparent, 1 =
  opaque.

- show_labels:

  If TRUE, displays group labels inside hull regions.

- point_size:

  Size of scatter plot points. Ignored when a Size Variable is selected,
  because point size is then mapped to that variable's values.

- point_alpha:

  Transparency level for scatter plot points.

- color_palette:

  Color palette for hulls and points.

- plot_theme:

  Overall visual theme for the plot.

- plot_title:

  Custom title for the hull plot.

- x_label:

  Custom label for X-axis. If empty, uses variable name.

- y_label:

  Custom label for Y-axis. If empty, uses variable name.

- hull_expand:

  Padding added around each hull, as a fraction of the panel width (0 =
  no padding, 1 = one full panel width; values between 0.02 and 0.15 are
  typical). Corners are rounded with radius equal to the expansion
  margin so sharp concave vertices do not protrude past the hull
  boundary.

- show_statistics:

  If TRUE, displays summary statistics for each group in the output.

- outlier_detection:

  If TRUE, reports the number of potential outliers in each group using
  the 1.5 x IQR rule applied separately to the X and Y variables. Groups
  with fewer than 5 observations are reported as too small rather than
  given a count. Outliers are counted, not marked on the plot.

- confidence_ellipses:

  If TRUE, adds model-based 95 percent data ellipses, assuming a
  multivariate t distribution. These describe data dispersion, not
  uncertainty in group means. Spelled out rather than written with a
  per-cent sign: jmvtools writes the sign into the .h.R roxygen as an
  escaped backslash-per-cent, roxygen2 escapes the backslash again, and
  the resulting live per-cent sign starts an Rd comment that silently
  eats the rest of that line of help text.

- show_summary:

  If TRUE, displays a plain-language summary of the results with
  copy-ready text.

- show_assumptions:

  If TRUE, displays data requirements, assumptions, and usage
  guidelines.

- show_interpretation:

  If TRUE, displays guidance on reading hull plots and their
  applications.

## Value

A results object containing:

|                          |     |     |     |     |          |
|--------------------------|-----|-----|-----|-----|----------|
| `results$notices`        |     |     |     |     | a html   |
| `results$todo`           |     |     |     |     | a html   |
| `results$plot`           |     |     |     |     | an image |
| `results$statistics`     |     |     |     |     | a table  |
| `results$outliers`       |     |     |     |     | a html   |
| `results$interpretation` |     |     |     |     | a html   |
| `results$summary`        |     |     |     |     | a html   |
| `results$assumptions`    |     |     |     |     | a html   |

Tables can be converted to data frames with `asDF` or
[`as.data.frame`](https://rdrr.io/r/base/as.data.frame.html). For
example:

`results$statistics$asDF`

`as.data.frame(results$statistics)`

## Examples

``` r
# \donttest{
# Basic hull plot: two continuous axes plus a grouping variable.
data(hullplot_clinical_data)
hullplot(
    data = hullplot_clinical_data,
    x_var = "biomarker_x",
    y_var = "biomarker_y",
    group_var = "disease_subtype"
)
#> 
#>  HULL PLOT
#> 
#> character(0)
#> 
#> character(0)


# Color points by a second categorical variable and size them by a
# continuous one, with optional explanatory panels enabled.
# hull_concavity ranges from 1 (most concave) upwards toward a convex hull.
hullplot(
    data = hullplot_clinical_data,
    x_var = "biomarker_x",
    y_var = "biomarker_y",
    group_var = "disease_subtype",
    color_var = "treatment_response",
    size_var = "severity_score",
    hull_concavity = 2,
    color_palette = "clinical",
    plot_theme = "clinical",
    show_statistics = TRUE,
    outlier_detection = TRUE,
    show_summary = TRUE
)
#> 
#>  HULL PLOT
#> 
#> character(0)
#> 
#> character(0)
#> 
#>  Group Statistics                                         
#>  ──────────────────────────────────────────────────────── 
#>    Group      N      Mean      SD       Mean      SD      
#>  ──────────────────────────────────────────────────────── 
#>    Control    103     78.82    21.49     50.17    11.92   
#>    Type A     101    148.58    28.37     76.15    14.23   
#>    Type B      86    198.78    25.62    121.11    18.13   
#>    Type C     110    101.25    34.95     89.08    20.07   
#>  ──────────────────────────────────────────────────────── 
#>    Note. Statistics calculated for 400 complete
#>    observations across 4 groups.
#> 
#> 
#>  <div style='background-color: rgba(255, 202, 33, 0.23); padding: 20px;
#>  border-radius: 8px; margin-bottom: 20px; color: inherit;'><h3
#>  style='color: inherit; margin-top: 0;'> Outlier Detection (IQR Method)
#> 
#>  Control: 5 potential outliers detectedType A: 1 potential outlier
#>  detectedType B: 7 potential outliers detectedType C: 2 potential
#>  outliers detected
#> 
#>  Total potential outliers in assessed groups: 15
#> 
#>  <p style='font-size: 12px; color: inherit; margin-top:
#>  15px;'>*Outliers are points beyond 1.5 × IQR from Q1/Q3 (R type-7
#>  quartiles). The rule is applied to each axis separately and the two
#>  results are combined, so it finds points with an extreme X value or an
#>  extreme Y value. It does not test the X-Y combination: a point that
#>  sits far off the pattern the other points follow - visibly outside its
#>  hull - is not flagged if both of its coordinates are individually
#>  unremarkable. Note also that under normality, combining two marginal
#>  1.5 × IQR rules routinely flags roughly 1-2% of observations by chance
#>  (so 1-2 flagged points in a 50-observation group is common even
#>  without true outliers). Read the plot alongside these counts, and
#>  consider investigating flagged points for data quality or interesting
#>  patterns.*
#> 
#>  <div style='background-color: rgba(33, 159, 33, 0.1); border-left: 4px
#>  solid #28a745; padding: 20px; margin-bottom: 20px; border-radius: 4px;
#>  color: inherit;'><h3 style='color: inherit; margin-top: 0;'> Natural
#>  Language Summary
#> 
#>  <div style='background-color: rgba(255, 202, 33, 0.23); border-left:
#>  3px solid #ffc107; padding: 10px; margin: 10px 0; color: inherit;'><p
#>  style='margin: 0; font-size: 13px;'> Note on 'Separation' Assessment:
#>  The descriptor 'moderately separated' is based on a descriptive
#>  heuristic (discriminability index = 1.85; cutoffs: ≤ 1.5 overlapping,
#>  > 1.5 to 3.0 moderately separated, > 3.0 well-separated), defined as
#>  the smallest centroid distance between any two groups, after dividing
#>  each axis by its mean within-group SD. It therefore describes the
#>  worst-separated pair, not the average pair, and ignores X-Y
#>  correlation. This is NOT a formal statistical test. Thresholds are
#>  arbitrary descriptive categories, not validated clinical cutoffs. For
#>  formal inference about group differences, use appropriate statistical
#>  tests (MANOVA, discriminant analysis, etc.).
#> 
#>  <div style='background-color: rgba(255, 255, 255, 0.06); padding:
#>  15px; border-radius: 6px; margin: 15px 0; border: 1px solid #c3e6cb;
#>  color: inherit;'><h4 style='color: inherit; margin-top: 0;'>Copy-Ready
#>  Text:
#> 
#>  <p style='font-family: "Times New Roman", serif; line-height: 1.6;
#>  margin: 0;'>Hull plot analysis visualized 4 groups defined by
#>  disease_subtype. The visualization shows the relationship between
#>  biomarker_x and biomarker_y across 400 observations. The closest pair
#>  of group centroids, measured in within-group SD units (index = 1.85),
#>  is described as moderately separated; this describes centroid
#>  distance, not hull overlap, with each hull drawn through its group's
#>  outermost points.
#> 
#>  <h4 style='color: inherit;'>Key Findings:
#> 
#>  <ul style='color: inherit;'>: 103 observations (25.8% of total): 101
#>  observations (25.2% of total): 86 observations (21.5% of total): 110
#>  observations (27.5% of total)<h4 style='color: inherit;'>Clinical
#>  Interpretation:
#> 
#>  <p style='color: inherit;'>Hull plots are particularly valuable for
#>  identifying patient subgroups, treatment response patterns, and
#>  biomarker relationships. Separation of sample centroids does not
#>  establish biological differences, treatment response, or diagnostic
#>  discrimination. Interpret the axes and group definitions in context
#>  and validate any clinical claim independently.
#> 
#>  <p style='font-size: 11px; color: inherit; opacity: 0.75; margin-top:
#>  20px; font-style: italic;'>This summary is generated automatically
#>  based on the hull plot visualization. Copy the text above for use in
#>  reports, presentations, or publications.

# }
```
