# Introduction to jjstatsplot: Statistical Visualizations for jamovi

## Introduction

**jjstatsplot** (part of the ClinicoPath ecosystem) brings
publication-ready statistical visualizations based on `ggstatsplot` and
modern ggplot2 extensions to jamovi and R. It integrates hypothesis
tests, effect sizes, confidence intervals, sample sizes, and
distribution diagnostics directly into figures through a point-and-click
interface or reproducible R calls.

### Module Overview (19 Shipped Analyses)

All 19 analyses appear under the **JJStatsPlot** ribbon in jamovi,
organized into seven submenus (Distribution, Categorical vs Continuous,
Continuous vs Continuous, Categorical vs Categorical, Lines, Network,
All-In-One):

#### 1. Distribution

- **Histogram** (`jjhistostats`): Optional one-sample location test
  against a test value (Student’s t, Wilcoxon signed-rank, trimmed-mean
  bootstrap, or Bayesian t) with centrality lines and optional ggpubr
  diagnostic panels.
- **Advanced Ridge Plot** (`jjridges`): Multi-group density ridgeline
  plots with quantiles, summary indicators, and pairwise tests.
- **Waffle Charts** (`jwaffle`): Proportions displayed as unit-square
  grids with optional faceting.

#### 2. Categorical vs Continuous

- **Box-Violin Plots to Compare Between Groups** (`jjbetweenstats`):
  Independent-group violin/box/point plots with ANOVA, Kruskal-Wallis,
  trimmed-means, or Bayesian comparisons and pairwise post-hoc tests.
- **Box-Violin Plots to Compare Within Groups** (`jjwithinstats`):
  Repeated-measures comparisons (wide format: 2–4 measurement columns)
  with paired trajectories and parametric, nonparametric, robust, or
  Bayesian tests.
- **Horizontal Box-Violin Comparison** (`jjdotplotstats`): Horizontal
  group comparisons with one-way statistical annotations and effect
  sizes.
- **Dot Chart (Summary vs Reference Value)** (`jjdotchart`): Cleveland
  dot charts with within-group intervals. The benchmark test uses one
  summary per group and gives each group equal weight.
- **Raincloud Plot** (`raincloud`): Half-density clouds, boxplots, and
  jittered raw observations with normality, Brown-Forsythe variance
  homogeneity, and outlier diagnostics.
- **Advanced Raincloud Plot** (`advancedraincloud`): Longitudinal and
  clinical raincloud plots with baseline/follow-up change scores, MCID
  bands, and native summary tables.
- **Lollipop Chart** (`lollipop`): Clean ranked category comparisons
  with aggregation, sorting, highlighting, and clinical threshold
  coloring.

#### 3. Continuous vs Continuous

- **Scatter Plot** (`jjscatterstats`): Bivariate scatter plots with
  Pearson, Spearman, robust (20% Winsorized), or Bayesian correlation
  and optional marginal histograms.
- **Correlation Matrix** (`jjcorrmat`): Zero-order or partial
  correlation matrices with significance cross-outs and confidence
  intervals.
- **Hull Plot** (`hullplot`): Bivariate scatter plots with concave or
  convex polygonal hulls
  ([`ggforce::geom_mark_hull`](https://rdrr.io/pkg/ggforce/man/geom_mark_hull.html))
  and cluster diagnostics.

#### 4. Categorical vs Categorical

- **Bar Charts** (`jjbarstats`): Stacked/grouped bar charts with Pearson
  chi-squared, Fisher’s exact (sparse 2x2), McNemar’s paired test, or
  Bayesian contingency tests.
- **Pie Charts** (`jjpiestats`): Pie and optional donut charts with
  goodness-of-fit, independence, paired McNemar, or Bayesian tests.
- **Segmented Total Bar Charts** (`jjsegmentedtotalbar`): 100% stacked
  composition charts (plus Flerlage style) with optional chi-squared,
  Fisher’s exact, or stratified CMH tests for counts.

#### 5. Lines, Network & All-In-One

- **Line Chart** (`linechart`): Time-series and trend plots supporting
  numeric, categorical, and R `Date`/`POSIXct` x-axes (jamovi text date
  columns are treated as categories), confidence ribbons, and smoothers.
- **Arc Diagram** (`jjarcdiagram`): Weighted or unweighted network arc
  diagrams with degree/strength and betweenness centrality.
- **Automatic Plot Selection** (`statsplot2`): Selects a visualization
  by variable types and the design you choose. Check the displayed
  method and unit of analysis.

### Getting Started in R

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`dplyr`](https://dplyr.tidyverse.org)`)`\
\
`# Load the bundled histopathology dataset`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
\
`clinical_data`` ``<-`` ``histopathology`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`mutate`](https://rdrr.io/pkg/dplyr/man/mutate.html)`(`\
`    Grade_Factor ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``Grade``, levels ``=`` ``1``:``3``, labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Grade 1"``, ``"Grade 2"``, ``"Grade 3"``)``)``,`\
`    TStage_Factor ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``TStage``)``,`\
`    Group ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``Group``)``,`\
`    LVI ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``LVI``)``,`\
`    Sex ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``Sex``)`\
`  ``)`

### Core Examples

#### 1. Bar Charts (`jjbarstats`)

\
`# In jamovi: JJStatsPlot -> Categorical vs Categorical -> Bar Charts`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep ``=`` ``"Grade_Factor"``,`\
`  group ``=`` ``"Group"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

#### 2. Pie Charts (`jjpiestats`)

\
`# In jamovi: JJStatsPlot -> Categorical vs Categorical -> Pie Charts`\
[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep ``=`` ``"Grade_Factor"``,`\
`  group ``=`` ``"Group"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

#### 3. Between-Group Box-Violin Plots (`jjbetweenstats`)

\
`# In jamovi: JJStatsPlot -> Categorical vs Continuous -> Box-Violin Plots to Compare Between Groups`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep ``=`` ``"Age"``,`\
`  group ``=`` ``"Group"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Patient Age by Study Group"``,`\
`  xtitle ``=`` ``"Study Group"``,`\
`  ytitle ``=`` ``"Age (years)"`\
`)`

#### 4. Histograms (`jjhistostats`)

\
`# In jamovi: JJStatsPlot -> Distribution -> Histogram`\
[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep ``=`` ``"Age"``,`\
`  enableOneSampleTest ``=`` ``TRUE``,   ``# without this, testValue is ignored and the test is against 0`\
`  testValue ``=`` ``50``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  centralityline ``=`` ``TRUE``,`\
`  xlab ``=`` ``"Age (years)"``,`\
`  changebinwidth ``=`` ``TRUE``,`\
`  binwidth ``=`` ``5`\
`)`

#### 5. Scatter Plots (`jjscatterstats`)

\
`# In jamovi: JJStatsPlot -> Continuous vs Continuous -> Scatter Plot`\
[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep ``=`` ``"MeasurementA"``,`\
`  group ``=`` ``"MeasurementB"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  conflevel ``=`` ``0.95``,`\
`  mytitle ``=`` ``"Measurement A vs Measurement B"``,`\
`  xtitle ``=`` ``"Measurement A"``,`\
`  ytitle ``=`` ``"Measurement B"`\
`)`

#### 6. Within-Subject Comparison (`jjwithinstats`)

\
`# In jamovi: JJStatsPlot -> Categorical vs Continuous -> Box-Violin Plots to Compare Within Groups`\
`# Note: jjwithinstats takes repeated measurements in WIDE format (one column per condition)`\
[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep1 ``=`` ``"Measurement1"``,`\
`  dep2 ``=`` ``"Measurement2"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Paired Biomarker Measurements"``,`\
`  ytitle ``=`` ``"Measurement Value"`\
`)`

#### 7. Hull Plot (`hullplot`)

\
`# In jamovi: JJStatsPlot -> Continuous vs Continuous -> Hull Plot`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"hullplot_clinical_data"``, package ``=`` ``"jjstatsplot"``)`\
\
[`hullplot`](https://www.serdarbalci.com/jjstatsplot/reference/hullplot.md)`(`\
`  data ``=`` ``hullplot_clinical_data``,`\
`  x_var ``=`` ``"biomarker_x"``,`\
`  y_var ``=`` ``"biomarker_y"``,`\
`  group_var ``=`` ``"disease_subtype"``,`\
`  show_statistics ``=`` ``TRUE`\
`)`

### Choosing a Statistical Paradigm

Most statistical plot analyses in `jjstatsplot` let you choose among
four paradigms (the categorical analyses `jjbarstats`/`jjpiestats` offer
only frequentist and Bayesian tests):

- **Parametric**: Classical mean-based tests (Welch’s $`t`$, one-way
  ANOVA, Pearson $`r`$, Pearson $`\chi^2`$).
- **Nonparametric**: Rank-based tests (Mann-Whitney $`U`$,
  Kruskal-Wallis, Friedman, Spearman $`\rho`$).
- **Robust**: Trimmed-mean / Winsorized procedures (Yuen’s $`t`$,
  heteroscedastic one-way trimmed ANOVA, Winsorized correlation) that
  resist outliers.
- **Bayesian**: Bayes factors ($`\mathrm{BF}_{10}`$ = evidence for the
  alternative relative to the null;
  $`\mathrm{BF}_{01} = 1/\mathrm{BF}_{10}`$) and credible intervals,
  with explicit random seeds for reproducibility.

Choose the method for the study design and the quantity you want to
estimate. A non-significant difference or association leaves uncertainty
about its magnitude. Interpret observational associations alongside the
design and possible confounding.
