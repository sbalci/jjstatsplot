# Box-Violin Plots to Compare Between Groups

Wrapper function for ggstatsplot::ggbetweenstats and
ggstatsplot::grouped_ggbetweenstats to generate box-violin plots for
comparing continuous variables between independent groups with
statistical annotations.

## Usage

``` r
jjbetweenstats(
  data,
  dep,
  group,
  grvar = NULL,
  centralityplotting = FALSE,
  centralitytype = "parametric",
  typestatistics = "parametric",
  seed = 20250101,
  pairwisecomparisons = FALSE,
  pairwisedisplay = "significant",
  padjustmethod = "holm",
  effsizetype = "biased",
  mytitle = "Between Group Comparison",
  xtitle = "",
  ytitle = "",
  originaltheme = FALSE,
  resultssubtitle = FALSE,
  bfmessage = FALSE,
  k = 2,
  conflevel = 0.95,
  varequal = FALSE,
  multiEndpointCorrection = "none",
  plotwidth = 650,
  plotheight = 450,
  colorblindSafe = FALSE,
  showexplanations = FALSE,
  addGGPubrPlot = FALSE,
  ggpubrPlotType = "boxplot",
  ggpubrPalette = "jco",
  ggpubrAddStats = FALSE,
  ggpubrAddPoints = FALSE
)
```

## Arguments

- data:

  The data as a data frame.

- dep:

  One or more continuous numeric variables to compare across independent
  groups. When multiple variables are supplied, each variable is
  analyzed separately using its own non-missing observations.

- group:

  Categorical variable defining two or more independent comparison
  groups.

- grvar:

  Optional categorical variable used to stratify the between-group
  comparison into separate subgroup panels via grouped_ggbetweenstats.

- centralityplotting:

  Whether to plot group centrality points and value labels on the
  box-violin plot.

- centralitytype:

  Centrality measure displayed when centralityplotting is enabled:
  parametric mean, nonparametric median, robust 20 percent trimmed mean,
  or Bayesian MAP estimate.

- typestatistics:

  Statistical framework used for group comparisons: parametric (Welch or
  Student t-test / one-way ANOVA), nonparametric (Mann-Whitney U /
  Kruskal-Wallis), robust (Yuen trimmed-mean test / heteroscedastic
  trimmed-mean ANOVA), or Bayesian (Jeffreys-Zellner-Siow Bayes factor).

- seed:

  Random seed for statistics computed by resampling or posterior
  sampling (robust tests, Bayesian estimates, and some nonparametric
  effect-size intervals). Each dependent variable starts from this seed
  independently, and the plot caption names the seed whenever it
  affected the numbers shown.

- pairwisecomparisons:

  Whether to compute and display post-hoc pairwise comparison brackets
  when comparing three or more groups.

- pairwisedisplay:

  Which pairwise comparison brackets to draw when pairwisecomparisons is
  enabled: significant pairs only, non-significant pairs only, or all
  pairs.

- padjustmethod:

  Multiple-comparison p-value adjustment method for post-hoc pairwise
  tests. For three or more parametric groups, Games-Howell uses its
  single-step studentized-range family-wise error rate adjustment unless
  'none' is selected.

- effsizetype:

  Effect size reported for parametric tests: Cohen's d or partial
  eta-squared ('biased'), small-sample corrected Hedges' g or partial
  omega-squared ('unbiased'), or explicit ANOVA 'eta' / 'omega' options.

- mytitle:

  Main title displayed above the plot. Pass an empty string to omit the
  title.

- xtitle:

  Custom label for the horizontal grouping axis. Defaults to the
  grouping variable name when empty.

- ytitle:

  Custom label for the vertical outcome axis. Defaults to the dependent
  variable name when empty.

- originaltheme:

  Whether to use ggstatsplot::theme_ggstatsplot() instead of the active
  jamovi plot theme.

- resultssubtitle:

  Whether to compute and display the omnibus test statistic, p-value,
  effect size, confidence interval, and sample size in the plot
  subtitle.

- bfmessage:

  Whether to display a Bayes factor caption (log_e BF_01) beneath a
  parametric plot (a Bayesian t-test for two groups, a JZS Bayesian
  one-way ANOVA for three or more) when Statistical results is enabled.

- k:

  Number of decimal places for displaying statistics in the subtitle.

- conflevel:

  Confidence or credible level for effect-size intervals.

- varequal:

  Whether to assume equal variances across groups for parametric tests.

- multiEndpointCorrection:

  Adjust p-values across dependent variables in the copy-ready report
  and display matching multiple-testing guidance. The report's
  significance statements use the selected correction. Plot subtitles
  retain their original per-endpoint p-values; apply the displayed
  correction guidance when interpreting those plot p-values. This
  setting is separate from within-endpoint pairwise-comparison
  adjustment.

- plotwidth:

  Width of the plot in pixels. Default is 650.

- plotheight:

  Height of the plot in pixels. Default is 450.

- colorblindSafe:

  Whether to apply a colorblind-safe Viridis palette to plot elements.

- showexplanations:

  Display additional explanatory content including about section,
  summary, assumptions, interpretation guide, and copy-ready report
  template.

- addGGPubrPlot:

  Display a companion publication-ready plot panel with journal
  palettes.

- ggpubrPlotType:

  Type of companion plot to display when addGGPubrPlot is enabled.

- ggpubrPalette:

  Color palette for the companion publication plot. A journal palette
  with fewer colors than groups (JAMA 7, NEJM 8, Lancet 9,
  JCO/NPG/AAAS 10) falls back to the jamovi palette.

- ggpubrAddStats:

  Display omnibus statistical comparison p-values on the companion plot.

- ggpubrAddPoints:

  Overlay jittered individual data points on the companion plot.

## Value

A results object containing:

|                           |     |     |     |     |          |
|---------------------------|-----|-----|-----|-----|----------|
| `results$todo`            |     |     |     |     | a html   |
| `results$mecGuidance`     |     |     |     |     | a html   |
| `results$diagnostics`     |     |     |     |     | a html   |
| `results$clinicalSummary` |     |     |     |     | a html   |
| `results$about`           |     |     |     |     | a html   |
| `results$summary`         |     |     |     |     | a html   |
| `results$assumptions`     |     |     |     |     | a html   |
| `results$interpretation`  |     |     |     |     | a html   |
| `results$report`          |     |     |     |     | a html   |
| `results$plot2`           |     |     |     |     | an image |
| `results$plot`            |     |     |     |     | an image |
| `results$ggpubrPlot`      |     |     |     |     | an image |
| `results$ggpubrPlot2`     |     |     |     |     | an image |
