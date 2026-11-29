# Segmented Total Bar Charts

Create segmented total bar charts (100 percent stacked bars) that show
proportional breakdowns within categories. Designed for displaying
composition data where each bar represents 100 percent and segments show
relative proportions.

## Usage

``` r
jjsegmentedtotalbar(
  data,
  analysis_preset = "custom",
  x_var = NULL,
  y_var = NULL,
  fill_var = NULL,
  facet_var = NULL,
  show_plot = FALSE,
  plot_type = "stacked",
  chart_style = "clinical",
  color_palette = "clinical",
  show_percentages = FALSE,
  percentage_format = "integer",
  show_counts = FALSE,
  label_threshold = 5,
  orientation = "vertical",
  sort_categories = "none",
  plot_title = "",
  x_title = "",
  y_title = "Percentage",
  legend_title = "",
  legend_position = "right",
  bar_width = 0.8,
  plot_width = 10,
  plot_height = 6,
  add_outline = FALSE,
  outline_color = "white",
  export_ready = FALSE,
  flerlage_show_labels = FALSE,
  flerlage_label_size = 4,
  flerlage_label_color = "black",
  flerlage_alpha = 0.3,
  flerlage_box_color = "lightgrey",
  y_is_count = FALSE,
  show_statistical_tests = FALSE,
  fisher_exact = FALSE,
  confidence_level = 0.95,
  exclude_missing = TRUE,
  showInterpretation = FALSE,
  showSummary = FALSE,
  showExplanations = FALSE
)
```

## Arguments

- data:

  The data as a data frame.

- analysis_preset:

  Predefined clinical analysis configurations.

- x_var:

  Categorical variable for x-axis categories.

- y_var:

  Numeric variable for segment values.

- fill_var:

  Categorical variable for bar segment colors and composition.

- facet_var:

  Optional variable for creating multiple panels.

- show_plot:

  Show segmented total bar chart.

- plot_type:

  Type of visualization - traditional 100 percent stacked bars or
  Flerlage-style segmented total bars.

- chart_style:

  Overall visual style for the chart.

- color_palette:

  Color palette for segment fills.

- show_percentages:

  Whether to display percentage labels on segments.

- percentage_format:

  Format for percentage display.

- show_counts:

  Whether to display raw count values on segments.

- label_threshold:

  Minimum percentage for showing labels (0-50 percent).

- orientation:

  Orientation of the bars.

- sort_categories:

  How to sort the categories.

- plot_title:

  Main title for the plot.

- x_title:

  Title for x-axis.

- y_title:

  Title for y-axis.

- legend_title:

  Title for the legend.

- legend_position:

  Position of the legend.

- bar_width:

  Width of the bars (0.1 to 1.0).

- plot_width:

  Width of the plot in inches.

- plot_height:

  Height of the plot in inches.

- add_outline:

  Whether to add white outlines around segments.

- outline_color:

  Color for segment outlines.

- export_ready:

  Whether to optimize plot for high-quality export.

- flerlage_show_labels:

  Show value labels on Flerlage-style plots.

- flerlage_label_size:

  Size of value labels in Flerlage plots.

- flerlage_label_color:

  Color of value labels in Flerlage plots.

- flerlage_alpha:

  Transparency of background boxes (0=transparent, 1=opaque).

- flerlage_box_color:

  Color of background boxes in Flerlage plots.

- y_is_count:

  Affirm that the Value Variable is a frequency (a number of cases), not
  a measurement. Required before a chi-square test can be run, because
  the test treats the summed values as cell counts.

- show_statistical_tests:

  Whether to perform chi-square tests for proportion differences.

- fisher_exact:

  Whether to perform an exact Fisher contingency test (recommended when
  expected cell counts are below 5).

- confidence_level:

  Confidence level for statistical tests (0.80-0.99).

- exclude_missing:

  Whether to exclude rows with missing values in key variables.

- showInterpretation:

  Show plain-language chart interpretation panel.

- showSummary:

  Show natural-language clinical summary and copy-ready manuscript
  sentence.

- showExplanations:

  Show explanations of the statistical results.

## Value

A results object containing:

|                             |     |     |     |     |          |
|-----------------------------|-----|-----|-----|-----|----------|
| `results$instructions`      |     |     |     |     | a html   |
| `results$warnings`          |     |     |     |     | a html   |
| `results$plot`              |     |     |     |     | an image |
| `results$summary`           |     |     |     |     | a table  |
| `results$composition_table` |     |     |     |     | a table  |
| `results$detailed_stats`    |     |     |     |     | a table  |
| `results$interpretation`    |     |     |     |     | a html   |
| `results$clinical_summary`  |     |     |     |     | a html   |
| `results$statistical_tests` |     |     |     |     | a table  |
| `results$preset_guidance`   |     |     |     |     | a html   |
| `results$explanations`      |     |     |     |     | a html   |

Tables can be converted to data frames with `asDF` or
[`as.data.frame`](https://rdrr.io/r/base/as.data.frame.html). For
example:

`results$summary$asDF`

`as.data.frame(results$summary)`

## Examples

``` r
# \donttest{
# Basic 100 percent stacked bar chart of clinical response counts
response_df <- data.frame(
    treatment = rep(c("Control", "Drug A", "Drug B"), each = 3),
    response = rep(c("Complete", "Partial", "No Response"), times = 3),
    patients = c(8, 17, 25, 22, 18, 10, 28, 15, 7)
)
jjsegmentedtotalbar(
    data = response_df,
    x_var = "treatment",
    y_var = "patients",
    fill_var = "response",
    show_plot = TRUE,
    show_percentages = TRUE
)
#> 
#>  SEGMENTED TOTAL BAR CHARTS
#> 
#>  <div style='margin: 10px 0; color: inherit;'><div role='status'
#>  style='background-color: rgba(234, 88, 12, 0.08); border-left: 4px
#>  solid #ea580c; padding: 12px; margin: 8px 0; border-radius: 4px;
#>  color: inherit;'><strong style='color: inherit;'>Important: Small
#>  Sample Size
#>  <span style='color: inherit;'>Some categories have fewer than 5
#>  observations. Results may be unreliable for small groups: Control,
#>  Drug A, Drug B<div role='status' style='background-color: rgba(37, 99,
#>  235, 0.08); border-left: 4px solid #2563eb; padding: 12px; margin: 8px
#>  0; border-radius: 4px; color: inherit;'><strong style='color:
#>  inherit;'>Note: Analysis Info
#>  <span style='color: inherit;'>Analyzed 9 rows across 3 categories and
#>  3 segments. The bars total 150 of 'patients' - a summed quantity,
#>  which is the sample size only if that variable counts cases.
#> 
#>  Chart Summary                                                                                     
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Categories    Segments    Rows Analyzed    Summed Value    Chart Type                           
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#>             3           3                9           150.0    Segmented Total Bar (100% Stacked)   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Summed Value is the total of 'patients' across all bars. It equals the number of
#>    cases only when that variable counts cases.
#> 
#> 
#>  Composition Analysis                                                                              
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Category    Segment        Count     Group Percentage    Overall Percentage    Category Total   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Control     Complete        8.000             16.00 %                5.33 %             50.00   
#>    Control     No Response    25.000             50.00 %               16.67 %             50.00   
#>    Control     Partial        17.000             34.00 %               11.33 %             50.00   
#>    Drug A      Complete       22.000             44.00 %               14.67 %             50.00   
#>    Drug A      No Response    10.000             20.00 %                6.67 %             50.00   
#>    Drug A      Partial        18.000             36.00 %               12.00 %             50.00   
#>    Drug B      Complete       28.000             56.00 %               18.67 %             50.00   
#>    Drug B      No Response     7.000             14.00 %                4.67 %             50.00   
#>    Drug B      Partial        15.000             30.00 %               10.00 %             50.00   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#> 
#> 
#>  Detailed Statistics                   
#>  ───────────────────────────────────── 
#>    Measure                  Value      
#>  ───────────────────────────────────── 
#>    Total Categories         3          
#>    Total Segments           3          
#>    Total Summed Value       150        
#>    Min Percentage           14%        
#>    Max Percentage           56%        
#>    Mean Percentage          33.3%      
#>    Most Variable Segment    Complete   
#>  ───────────────────────────────────── 
#>    Note. Most Variable Segment is
#>    ranked by the across-category
#>    standard deviation (SD) of
#>    within-category percentages
#>    (including 0% cells); reported
#>    as N/A when fewer than two
#>    non-empty categories are
#>    present.
#> 


# Count-affirmed contingency chi-square test on the same counts
jjsegmentedtotalbar(
    data = response_df,
    x_var = "treatment",
    y_var = "patients",
    fill_var = "response",
    y_is_count = TRUE,
    show_statistical_tests = TRUE
)
#> 
#>  SEGMENTED TOTAL BAR CHARTS
#> 
#>  <div style='margin: 10px 0; color: inherit;'><div role='status'
#>  style='background-color: rgba(37, 99, 235, 0.08); border-left: 4px
#>  solid #2563eb; padding: 12px; margin: 8px 0; border-radius: 4px;
#>  color: inherit;'><strong style='color: inherit;'>Note: Analysis Info
#>  <span style='color: inherit;'>Analyzed 9 rows across 3 categories and
#>  3 segments. The bars total 150 of 'patients' - a summed quantity,
#>  which is the sample size only if that variable counts cases.
#> 
#>  Chart Summary                                                                                     
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Categories    Segments    Rows Analyzed    Summed Value    Chart Type                           
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#>             3           3                9           150.0    Segmented Total Bar (100% Stacked)   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Summed Value is the total of 'patients' across all bars. It equals the number of
#>    cases only when that variable counts cases.
#> 
#> 
#>  Composition Analysis                                                                              
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Category    Segment        Count     Group Percentage    Overall Percentage    Category Total   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Control     Complete        8.000             16.00 %                5.33 %             50.00   
#>    Control     No Response    25.000             50.00 %               16.67 %             50.00   
#>    Control     Partial        17.000             34.00 %               11.33 %             50.00   
#>    Drug A      Complete       22.000             44.00 %               14.67 %             50.00   
#>    Drug A      No Response    10.000             20.00 %                6.67 %             50.00   
#>    Drug A      Partial        18.000             36.00 %               12.00 %             50.00   
#>    Drug B      Complete       28.000             56.00 %               18.67 %             50.00   
#>    Drug B      No Response     7.000             14.00 %                4.67 %             50.00   
#>    Drug B      Partial        15.000             30.00 %               10.00 %             50.00   
#>  ───────────────────────────────────────────────────────────────────────────────────────────────── 
#> 
#> 
#>  Detailed Statistics                   
#>  ───────────────────────────────────── 
#>    Measure                  Value      
#>  ───────────────────────────────────── 
#>    Total Categories         3          
#>    Total Segments           3          
#>    Total Summed Value       150        
#>    Min Percentage           14%        
#>    Max Percentage           56%        
#>    Mean Percentage          33.3%      
#>    Most Variable Segment    Complete   
#>  ───────────────────────────────────── 
#>    Note. Most Variable Segment is
#>    ranked by the across-category
#>    standard deviation (SD) of
#>    within-category percentages
#>    (including 0% cells); reported
#>    as N/A when fewer than two
#>    non-empty categories are
#>    present.
#> 
#> 
#>  Statistical Tests                                                                                                                           
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Test                      Statistic    df    p-value    Cramer's V    Interpretation                                                      
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Pearson's Chi-square         24.462     4     < .001        0.2856    Significant association between treatment and response (p < 0.05)   
#>    Standardized Residuals        4.243                                   Highest positive association: Control → No Response                 
#>  ─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────── 
#>    Note. Cells are the summed Value Variable, treated as independent case frequencies. Valid only if that variable counts cases; on a
#>    measurement the statistic scales with the unit of measurement and <b>overstates</b> significance.
#>    Note. Standardized Residuals reports the largest Haberman (1973) adjusted residual (chisq.test()$stdres), asymptotically N(0, 1)
#>    under independence (Bonferroni-adjusted critical |z| = 2.77 across 9 cells).
#> 
# }
```
