# Histogram

Wrapper function for ggstatsplot::gghistostats and
ggstatsplot::grouped_gghistostats to generate statistical histograms
with optional clinical interpretation and ggpubr diagnostic plots.

## Usage

``` r
jjhistostats(
  data,
  dep,
  grvar = NULL,
  typestatistics = "parametric",
  seed = 20250101,
  centralityline = FALSE,
  changebinwidth = FALSE,
  binwidth = 1.1,
  resultssubtitle = FALSE,
  showInterpretation = FALSE,
  clinicalPreset = "custom",
  enableOneSampleTest = FALSE,
  testValue = 0,
  alternative = "two.sided",
  trimlevel = 0.2,
  bfprior = 0.707,
  confLevel = 0.95,
  bfMessage = FALSE,
  digits = 2,
  xlab = "",
  title = "",
  subtitle = "",
  caption = "",
  centralitytype = "default",
  binfill = "skyblue",
  bincolor = "black",
  binalpha = 0.7,
  centralitylinecolor = "blue",
  centralitylinewidth = 1,
  centralitylinetype = "dashed",
  plotwidth = 600,
  plotheight = 450,
  addGGPubrPlot = FALSE,
  ggpubrPalette = "#0073C2FF",
  ggpubrAddDensity = FALSE,
  ggpubrAddMean = FALSE,
  addDistributionDiagnostics = FALSE,
  ggpubrDensityColor = "#0073C2FF",
  ggpubrShowQQ = FALSE,
  ggpubrShowECDF = FALSE,
  originaltheme = FALSE
)
```

## Arguments

- data:

  The data as a data frame.

- dep:

  One or more continuous numeric variables for which histograms will be
  created. Multiple variables will be displayed in separate panels.

- grvar:

  Optional grouping variable to create separate histograms for each
  level of this variable (grouped analysis).

- typestatistics:

  Which ONE-SAMPLE LOCATION TEST is reported in the plot subtitle,
  comparing the variable against the Test Value. 'parametric' is a
  one-sample t-test, 'nonparametric' a Wilcoxon signed-rank test,
  'robust' a bootstrap-t test on a trimmed mean, and 'bayes' a Bayesian
  one-sample t-test. This option does NOT perform a normality test - it
  selects the location test shown in the subtitle (a separate
  Shapiro-Wilk normality check is reported in clinical warnings for
  parametric tests and when Clinical interpretation is enabled).

- seed:

  Random seed for statistics computed by resampling or posterior
  sampling (robust bootstrap-t tests, Bayesian posterior estimates, and
  parametric Bayes factor captions). The plot caption names the seed
  whenever it affected the numbers shown. The default reproduces the
  previous fixed behavior.

- centralityline:

  Whether to display a vertical line indicating the measure of central
  tendency (mean for parametric, median for nonparametric).

- changebinwidth:

  Whether to manually specify the bin width. If FALSE, automatic bin
  width calculation will be used.

- binwidth:

  Manual bin width for histogram. Only used when changebinwidth is TRUE.
  When left automatic, the width is (max(x) - min(x)) / sqrt(N). Smaller
  values create more bins, larger values create fewer bins.

- resultssubtitle:

  Whether to display statistical test results as subtitle in the plot,
  including the selected one-sample location test and descriptive
  statistics.

- showInterpretation:

  Generate clinical interpretation of histogram results including
  distribution shape, normality assessment, and practical implications
  for clinical data. Note: Uses simplified heuristics (skewness
  threshold and sample size) as initial screening guidance, not formal
  diagnostic criteria. Should be supplemented with formal normality
  tests and expert judgment.

- clinicalPreset:

  Presets fill default-valued settings for R callers: every option a
  preset owns (typestatistics, centralityline, centralitytype,
  showInterpretation, bfMessage, changebinwidth, binwidth) that still
  holds its default value is replaced by the preset's value, even when
  that default was passed explicitly (clinicalPreset = "biomarkers",
  typestatistics = "parametric" runs the nonparametric test). Only a
  non-default value survives. Use clinicalPreset = "custom" to set those
  options yourself. In jamovi, editing a preset-owned control
  automatically selects Custom. Predefined configurations optimized for
  common clinical data types. Automatically sets appropriate statistical
  methods and visualization options.

- enableOneSampleTest:

  Whether the Test Value below is used as the null value of the
  one-sample test. IMPORTANT: this does not control whether a test is
  run. The test appears whenever 'Statistical Results' (resultssubtitle)
  is enabled; leaving this option off simply means the test uses
  ggstatsplot's own default null of 0, which is rarely a meaningful
  comparison for clinical data. To suppress the test entirely, turn off
  'Statistical Results'.

- testValue:

  Value to compare the sample against in one-sample test. Only used when
  enableOneSampleTest is TRUE. Note: Testing against 0 is rarely
  clinically meaningful for most biomedical data. Consider using a
  clinically relevant threshold (e.g., reference range limit, treatment
  cutoff, or population norm) for meaningful hypothesis testing.

- alternative:

  Direction of the one-sample test. 'two.sided' asks whether the center
  differs from the test value in either direction; 'greater' and 'less'
  are one-sided. Two-sided is the conventional default and the
  conservative choice - only pick a one-sided test if the direction was
  specified before seeing the data.

- trimlevel:

  Proportion trimmed from EACH tail for the robust test and the robust
  centrality measure. The default of 0.2 discards the highest and lowest
  20 percent of observations. Only used when 'Type of statistic' is
  Robust, or when the centrality measure is Robust.

- bfprior:

  Scale of the Cauchy prior on effect size for the Bayesian test (the
  'r' scale). The default 0.707 is JASP/BayesFactor's medium prior. A
  Bayes factor cannot be interpreted or reproduced without knowing this
  value, so it is reported alongside the result. Larger values place
  more prior mass on large effects, which lowers the Bayes factor for
  small observed effects.

- confLevel:

  Confidence level for the interval reported in the plot subtitle,
  between 0.5 and 0.999. The old bounds allowed 1, at which the entire
  statistical subtitle disappeared with no message, and 0, which printed
  a zero-width "0 percent CI".

- bfMessage:

  Whether to display a Bayes factor caption beneath the plot when using
  parametric analysis with statistical results enabled. In Bayesian
  mode, the Bayes factor is always displayed in the subtitle regardless
  of this setting.

- digits:

  Number of decimal places for displaying statistics in the subtitle.

- xlab:

  Custom label for the x-axis. If empty, variable name will be used.

- title:

  Title for the plot.

- subtitle:

  Custom subtitle for the plot. Only shown when Statistical results
  (resultssubtitle) is switched off; otherwise statistical results
  occupy the subtitle.

- caption:

  Caption text to display at the bottom of the plot.

- centralitytype:

  Type of central tendency measure to display. 'Default' uses the
  appropriate measure based on the statistical test type selected.

- binfill:

  Fill color for histogram bins.

- bincolor:

  Border color for histogram bins.

- binalpha:

  Transparency level for histogram bins (0 = fully transparent, 1 =
  opaque).

- centralitylinecolor:

  Color of the vertical centrality line.

- centralitylinewidth:

  Width of the vertical centrality line.

- centralitylinetype:

  Line type for the vertical centrality line.

- plotwidth:

  Width of each plot in pixels. Default is 600.

- plotheight:

  Height of each plot in pixels. Default is 450.

- addGGPubrPlot:

  Add publication-ready histogram using ggpubr package.

- ggpubrPalette:

  Fill color for ggpubr histogram (hex code).

- ggpubrAddDensity:

  Add density curve overlay to ggpubr histogram.

- ggpubrAddMean:

  Add vertical line at mean for ggpubr histogram.

- addDistributionDiagnostics:

  Add density plot, ECDF, and QQ plot for distribution assessment using
  ggpubr.

- ggpubrDensityColor:

  Fill color for density plot (hex code).

- ggpubrShowQQ:

  Show QQ plot for normality assessment.

- ggpubrShowECDF:

  Show empirical cumulative distribution function plot.

- originaltheme:

  Use the original ggstatsplot theme rather than jamovi's default.

## Value

A results object containing:

|                          |     |     |     |     |          |
|--------------------------|-----|-----|-----|-----|----------|
| `results$todo`           |     |     |     |     | a html   |
| `results$plot2`          |     |     |     |     | an image |
| `results$plot`           |     |     |     |     | an image |
| `results$interpretation` |     |     |     |     | a html   |
| `results$ggpubrPlot`     |     |     |     |     | an image |
| `results$ggpubrPlot2`    |     |     |     |     | an image |
| `results$densityPlot`    |     |     |     |     | an image |
| `results$qqPlot`         |     |     |     |     | an image |
| `results$ecdfPlot`       |     |     |     |     | an image |

## Examples

``` r
if (FALSE) { # \dontrun{
# Load bundled dataset
data(histopathology)

# Basic histogram with parametric one-sample test
jjhistostats(
  data = histopathology,
  dep = "Age",
  typestatistics = "parametric",
  resultssubtitle = TRUE
)

# Multiple histograms with centrality line
jjhistostats(
  data = histopathology,
  dep = c("Age", "OverallTime", "MeasurementA"),
  centralityline = TRUE,
  resultssubtitle = TRUE
)

# Grouped histogram by study group
jjhistostats(
  data = histopathology,
  dep = "Age",
  grvar = "Group",
  typestatistics = "nonparametric",
  changebinwidth = TRUE,
  binwidth = 5.0
)
} # }
```
