# Scatter Plot

Wrapper Function for ggstatsplot::ggscatterstats and
ggstatsplot::grouped_ggscatterstats to generate scatter plots with
correlation analysis and optional marginal distributions.

## Usage

``` r
jjscatterstats(
  data,
  dep,
  group,
  grvar = NULL,
  colorvar = NULL,
  sizevar = NULL,
  shapevar = NULL,
  alphavar = NULL,
  labelvar = NULL,
  showRugPlot = FALSE,
  marginalType = "none",
  smoothMethod = "lm",
  typestatistics = "parametric",
  seed = 20250101,
  mytitle = "",
  xtitle = "",
  ytitle = "",
  originaltheme = FALSE,
  resultssubtitle = TRUE,
  conflevel = 0.95,
  bfmessage = FALSE,
  k = 2,
  marginal = FALSE,
  xsidefill = "#009E73",
  ysidefill = "#D55E00",
  pointsize = 3,
  pointalpha = 0.4,
  smoothlinesize = 1.5,
  smoothlinecolor = "blue",
  plotwidth = 600,
  plotheight = 450,
  addGGPubrPlot = FALSE,
  ggpubrPalette = "jco",
  ggpubrAddCorr = FALSE,
  ggpubrCorrMethod = "pearson",
  ggpubrAddSmooth = FALSE,
  showSummary = FALSE,
  showExplanations = FALSE,
  clinicalPreset = "custom"
)
```

## Arguments

- data:

  The data as a data frame.

- dep:

  First continuous variable for correlation analysis (e.g., biomarker
  levels, age, tumor size). This will appear on the horizontal axis. Use
  numeric variables like lab values, measurements, or scores.

- group:

  Second continuous variable for correlation analysis (e.g., expression
  levels, treatment response, tumor size). This will appear on the
  vertical axis. Use independent, uncensored numeric variables that you
  want to correlate with the x-axis variable (for right-censored
  survival time, use survival analysis instead).

- grvar:

  Optional categorical variable to create separate correlation plots for
  each group (e.g., by treatment group, tumor stage, or gender). Creates
  multiple panels for comparison.

- colorvar:

  Optional variable to map point colors. When specified, adds an
  enhanced scatter plot with ggplot2 aesthetic mappings alongside the
  main ggstatsplot correlation plot.

- sizevar:

  Optional continuous variable to map point sizes. When specified, adds
  an enhanced scatter plot with ggplot2 aesthetic mappings alongside the
  main ggstatsplot correlation plot.

- shapevar:

  Optional categorical variable to map point shapes. When specified,
  adds an enhanced scatter plot alongside the main plot. Works best with
  variables having 6 or fewer levels.

- alphavar:

  Optional continuous variable to map point transparency (alpha). When
  specified, adds an enhanced scatter plot alongside the main plot.

- labelvar:

  Optional variable to label points. Uses ggrepel to avoid overlapping
  labels.

- showRugPlot:

  Add rug plot along axes to show data distribution.

- marginalType:

  Add marginal distribution plots using the ggExtra package. Applies
  only to the Plot with Aesthetics panel; the main plot uses the
  Marginal histograms option.

- smoothMethod:

  Method for the fitted smooth trend line on the scatter plots.

- typestatistics:

  Choose based on your data distribution. Pearson assumes bivariate
  normality and a linear relationship (common for lab values after
  transformation). Spearman works for any monotonic relationship (tumor
  grades, symptom scores), using AS 89 p-values when untied (exact for n
  \< 10, Edgeworth-series approximation for 10 \<= n \< 1290) and
  Bonett-Wright confidence intervals. Robust uses a 20\\ PEARSON
  correlation (Wilcox df = n - 2g - 2 with seeded percentile-bootstrap
  confidence intervals), pulling extreme values in to the 20th and 80th
  percentiles before computing Pearson's r; report it by that name, not
  as a percentage-bend correlation. Bayesian analysis uses a shifted
  Beta(1.41, 1.41) prior (rscale = 0.707) and reports log_e(BF01)
  alongside the posterior median and highest-density credible interval
  at the selected confidence level.

- seed:

  Random seed for the statistics computed by resampling or posterior
  sampling (the robust bootstrap confidence interval and the Bayesian
  posterior estimates, including the Bayes factor caption). Spearman and
  Pearson results do not depend on it. The plot caption names the seed
  whenever it affected the numbers shown. The default reproduces the
  previous fixed behavior.

- mytitle:

  Optional custom plot title. When empty, a default title is constructed
  from the selected variable names.

- xtitle:

  Optional custom x-axis label. When empty, the x-axis variable name is
  used.

- ytitle:

  Optional custom y-axis label. When empty, the y-axis variable name is
  used.

- originaltheme:

  Use the original ggstatsplot theme layer instead of the active jamovi
  theme.

- resultssubtitle:

  Display the statistical correlation subtitle (coefficient, confidence
  or credible interval, p-value or Bayes factor, and sample size) on the
  plots.

- conflevel:

  Confidence level for confidence intervals (between 0.50 and 0.999).
  The Summary judges statistical significance at alpha = 1 - confidence
  level.

- bfmessage:

  Adds a caption below the plot reporting log(BF01), the Bayes factor in
  favor of the NULL hypothesis of no association. Note the direction:
  BF01 is the RECIPROCAL of the more commonly quoted BF10, so a large
  negative log(BF01) is strong evidence FOR an association, not against
  it. This applies to the parametric (Pearson) test only; under the
  Bayesian test type it has no effect, because the Bayes factor already
  appears in the subtitle.

- k:

  Number of decimal places for displaying statistics in the subtitle.

- marginal:

  Whether to display marginal histogram plots on the axes using ggside.

- xsidefill:

  Fill color for x-axis marginal histogram.

- ysidefill:

  Fill color for y-axis marginal histogram.

- pointsize:

  Size of the scatter plot points.

- pointalpha:

  Transparency level for scatter plot points.

- smoothlinesize:

  Width of the regression/smooth line.

- smoothlinecolor:

  Color of the regression/smooth line.

- plotwidth:

  Width of the plot in pixels. Default is 600.

- plotheight:

  Height of the plot in pixels. Default is 450.

- addGGPubrPlot:

  Add publication-ready scatter plot using ggpubr package.

- ggpubrPalette:

  Color palette for ggpubr scatter plot.

- ggpubrAddCorr:

  Add correlation statistics to ggpubr scatter plot.

- ggpubrCorrMethod:

  Method for correlation in ggpubr plot.

- ggpubrAddSmooth:

  Add smoothed trend line to ggpubr scatter plot.

- showSummary:

  Display a copy-ready plain-language summary paragraph reporting the
  correlation coefficient, confidence or credible interval, p-value or
  Bayes factor, sample size, and clinical magnitude/direction
  interpretation.

- showExplanations:

  Show explanations of the statistical results

- clinicalPreset:

  Clinical analysis preset. For R callers a preset other than "custom"
  overrides the options it owns, even when they are passed explicitly in
  the same call: "biomarker_correlation" sets typestatistics =
  "nonparametric"; "treatment_response_analysis" sets typestatistics =
  "robust" and marginal = TRUE; "publication_ready" sets originaltheme =
  TRUE and resultssubtitle = TRUE. Use clinicalPreset = "custom" to set
  those options yourself. In jamovi, editing a preset-owned control
  automatically selects Custom.

## Value

A results object containing:

|                        |     |     |     |     |          |
|------------------------|-----|-----|-----|-----|----------|
| `results$todo`         |     |     |     |     | a html   |
| `results$presetInfo`   |     |     |     |     | a html   |
| `results$summary`      |     |     |     |     | a html   |
| `results$explanations` |     |     |     |     | a html   |
| `results$plot2`        |     |     |     |     | an image |
| `results$plot`         |     |     |     |     | an image |
| `results$plot3`        |     |     |     |     | an image |
| `results$ggpubrPlot`   |     |     |     |     | an image |
| `results$ggpubrPlot2`  |     |     |     |     | an image |

## Examples

``` r
if (FALSE) { # \dontrun{
# Load test data
data("mtcars")

# Basic scatter plot with Pearson correlation
jjscatterstats(
  data = mtcars,
  dep = "mpg",
  group = "hp",
  typestatistics = "parametric",
  conflevel = 0.95,
  k = 2
)

# Scatter plot with marginal histograms
jjscatterstats(
  data = mtcars,
  dep = "mpg",
  group = "hp",
  marginal = TRUE,
  xsidefill = "#009E73",
  ysidefill = "#D55E00",
  pointsize = 4,
  pointalpha = 0.6,
  smoothlinesize = 2,
  smoothlinecolor = "red"
)

# Grouped scatter plot by number of cylinders
jjscatterstats(
  data = mtcars,
  dep = "mpg",
  group = "hp",
  grvar = "cyl",
  typestatistics = "nonparametric",
  bfmessage = FALSE,
  resultssubtitle = TRUE
)
} # }
```
