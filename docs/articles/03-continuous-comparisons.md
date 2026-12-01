# Continuous Variable Comparisons: Between Groups, Distributions and Paired Data

This vignette demonstrates functions for analyzing and visualizing
continuous variables in the jjstatsplot package. These functions provide
comprehensive statistical analyses alongside publication-ready plots:

- [`jjbetweenstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)
  compares independent groups,
- [`jjhistostats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)
  shows the distribution of a single variable,
- [`jjwithinstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)
  compares paired or repeated measurements on the same subjects,
- [`jjdotplotstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)
  draws a horizontal between-groups comparison.

Each function has its own in-depth article:
`24-jjbetweenstats-comprehensive`, `27-jjhistostats-comprehensive`,
`34-jjwithinstats-comprehensive` and `26-jjdotplotstats-comprehensive`.

## Between-group comparisons with `jjbetweenstats()`

The
[`jjbetweenstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)
function creates box-violin plots to compare continuous variables
between independent groups. Select a parametric, rank-based, robust, or
Bayesian method based on the study design and the quantity you want to
estimate.

\
`# Underlying function that jjbetweenstats() wraps`\
`ggstatsplot``::`[`ggbetweenstats`](https://rdrr.io/pkg/ggstatsplot/man/ggbetweenstats.html)`(`\
`  data ``=`` ``mtcars``,`\
`  x ``=`` ``cyl``,`\
`  y ``=`` ``mpg``,`\
`  type ``=`` ``"parametric"``,`\
`  pairwise.display ``=`` ``"significant"``,`\
`  centrality.plotting ``=`` ``TRUE``,`\
`  title ``=`` ``"Fuel Efficiency by Number of Cylinders"``,`\
`  xlab ``=`` ``"Number of Cylinders"``,`\
`  ylab ``=`` ``"Miles per Gallon"`\
`)`

![](03-continuous-comparisons_files/figure-html/between-parametric-1.png)

### Customizing the analysis type

You can choose different types of statistical analyses:

\
`# Non-parametric analysis with Kruskal-Wallis test`\
`ggstatsplot``::`[`ggbetweenstats`](https://rdrr.io/pkg/ggstatsplot/man/ggbetweenstats.html)`(`\
`  data ``=`` ``mtcars``,`\
`  x ``=`` ``gear``,`\
`  y ``=`` ``hp``,`\
`  type ``=`` ``"nonparametric"``,`\
`  centrality.plotting ``=`` ``TRUE``,`\
`  centrality.type ``=`` ``"nonparametric"``,`\
`  title ``=`` ``"Horsepower Distribution by Number of Gears (Non-parametric)"``,`\
`  xlab ``=`` ``"Number of Gears"``,`\
`  ylab ``=`` ``"Horsepower"`\
`)`

![](03-continuous-comparisons_files/figure-html/between-nonparametric-1.png)

## Histograms with `jjhistostats()`

The
[`jjhistostats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)
function creates histograms with an optional one-sample test of location
against a specified test value (shown in the subtitle). A density
overlay is available in jjhistostats through its optional ggpubr
companion plot.

\
`# Underlying function that jjhistostats() wraps`\
`ggstatsplot``::`[`gghistostats`](https://rdrr.io/pkg/ggstatsplot/man/gghistostats.html)`(`\
`  data ``=`` ``mtcars``,`\
`  x ``=`` ``mpg``,`\
`  type ``=`` ``"parametric"``,`\
`  test.value ``=`` ``20``,`\
`  binwidth ``=`` ``2``,`\
`  title ``=`` ``"Distribution of Fuel Efficiency"``,`\
`  xlab ``=`` ``"Miles per Gallon"`\
`)`

![](03-continuous-comparisons_files/figure-html/histogram-1.png)

### Grouped histograms

You can also create histograms split by a grouping variable:

\
`# Grouped histogram`\
`ggstatsplot``::`[`grouped_gghistostats`](https://rdrr.io/pkg/ggstatsplot/man/grouped_gghistostats.html)`(`\
`  data ``=`` ``mtcars``,`\
`  x ``=`` ``mpg``,`\
`  grouping.var ``=`` ``am``,`\
`  binwidth ``=`` ``3`\
`)`

![](03-continuous-comparisons_files/figure-html/histogram-grouped-1.png)

## Within-group comparisons with `jjwithinstats()`

The
[`jjwithinstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)
function (**Box-Violin Plots to Compare Within Groups**) is designed for
repeated measures or paired comparisons. It reshapes the data
internally, can show individual trajectories, and runs the selected
paired or repeated-measures method.

### Data format requirement: wide format

`jjwithinstats` expects **wide-format** data where each row is one
subject/patient and each repeated measurement is its own numeric column
(`dep1`, `dep2`, and optionally `dep3` and `dep4`).

If your data is in long format (one row per observation with a subject
ID and timepoint column), either pivot it to wide format first or use
**Advanced Raincloud Plot** (`advancedraincloud`) / **Automatic Plot
Selection** (`statsplot2`).

### Clinical scenario

We compare two paired measurements (`Measurement1` and `Measurement2`)
recorded on the same patients in the bundled `histopathology` dataset,
as well as a simulated before-and-after biomarker study.

### Example 1: two paired measurements (`histopathology`)

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
\
`# In jamovi: JJStatsPlot -> Categorical vs Continuous -> Box-Violin Plots to Compare Within Groups`\
[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep1 ``=`` ``"Measurement1"``,`\
`  dep2 ``=`` ``"Measurement2"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Paired Measurements (Measurement 1 vs Measurement 2)"``,`\
`  ytitle ``=`` ``"Measurement Value"`\
`)`

![](03-continuous-comparisons_files/figure-html/within-histopathology-1.png)

### Example 2: simulated three-timepoint repeated measures (wide format)

\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``20250101``)`\
`baseline`` ``<-`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, mean ``=`` ``100``, sd ``=`` ``15``)`\
`wide_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  Baseline ``=`` ``baseline``,`\
`  Month1 ``=`` ``baseline`` ``-`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, mean ``=`` ``12``, sd ``=`` ``8``)``,`\
`  Month3 ``=`` ``baseline`` ``-`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, mean ``=`` ``22``, sd ``=`` ``10``)`\
`)`\
\
[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``wide_data``,`\
`  dep1 ``=`` ``"Baseline"``,`\
`  dep2 ``=`` ``"Month1"``,`\
`  dep3 ``=`` ``"Month3"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  padjustmethod ``=`` ``"holm"``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Biomarker Trajectory Across Follow-Up"``,`\
`  ytitle ``=`` ``"Biomarker Concentration"`\
`)`

![](03-continuous-comparisons_files/figure-html/within-three-timepoints-1.png)

### The underlying `ggwithinstats()` call (long format)

The underlying `ggwithinstats()` call below uses long format with a
subject identifier;
[`jjwithinstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)
builds this structure from the wide columns for you.

\
`# Simulate paired measurements (e.g., before and after treatment)`\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``20250101``)`\
`paired_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  id ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(``1``:``16``, ``2``)``,`\
`  condition ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Before"``, ``"After"``)``, each ``=`` ``16``)``,`\
`  value ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``mtcars``$``mpg``[``1``:``16``]``, ``mtcars``$``mpg``[``1``:``16``]`` ``+`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``16``, mean ``=`` ``2``, sd ``=`` ``1``)``)`\
`)`\
\
`# Underlying function that jjwithinstats() wraps`\
`ggstatsplot``::`[`ggwithinstats`](https://rdrr.io/pkg/ggstatsplot/man/ggwithinstats.html)`(`\
`  data ``=`` ``paired_data``,`\
`  x ``=`` ``condition``,`\
`  y ``=`` ``value``,`\
`  subject.id ``=`` ``id``,`\
`  type ``=`` ``"parametric"``,`\
`  title ``=`` ``"Paired Comparison of Fuel Efficiency"``,`\
`  xlab ``=`` ``"Measurement Time"``,`\
`  ylab ``=`` ``"Miles per Gallon"`\
`)`

![](03-continuous-comparisons_files/figure-html/within-ggwithinstats-1.png)

### Notes for paired data

- **Complete cases**: Only subjects with finite observations across all
  selected measurements enter the paired comparison; excluded rows are
  reported in the notices panel.
- **Constant differences**: When all paired differences are identical
  (or zero), `jjwithinstats` handles the degenerate variance cleanly and
  reports the exact status without printing misleading test statistics
  or Bayes factors.
- **Additional diagnostic plot**: Enable `addGGPubrPlot` for a companion
  view of the same complete cases. The paired style shows subject-level
  points and can connect visits with `ggpubrShowLines`. The line style
  displays the mean at each visit.

## Horizontal comparisons with `jjdotplotstats()`

Despite its name,
[`jjdotplotstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)
(jamovi: **Horizontal Box-Violin Comparison**) does not wrap
`ggdotplotstats()`. It draws a between-groups box-violin comparison (the
same statistics as `ggbetweenstats()`) with the axes flipped, so long
group labels read horizontally, and it can add a reference line at a
test value. For Cleveland dot charts of group summaries against a
reference value, use
[`jjdotchart()`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotchart.md)
(**Dot Chart (Summary vs Reference Value)**).

\
`# Roughly what jjdotplotstats() draws`\
`ggstatsplot``::`[`ggbetweenstats`](https://rdrr.io/pkg/ggstatsplot/man/ggbetweenstats.html)`(`\
`  data ``=`` `[`transform`](https://rdrr.io/r/base/transform.html)`(``mtcars``, cyl ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``cyl``)``)``,`\
`  x ``=`` ``cyl``,`\
`  y ``=`` ``hp``,`\
`  type ``=`` ``"parametric"``,`\
`  centrality.plotting ``=`` ``TRUE``,`\
`  title ``=`` ``"Horsepower by Number of Cylinders"``,`\
`  xlab ``=`` ``"Number of Cylinders"``,`\
`  ylab ``=`` ``"Horsepower"`\
`)`` ``+`` ``ggplot2``::`[`coord_flip`](https://rdrr.io/pkg/ggplot2/man/coord_flip.html)`(``)`

![](03-continuous-comparisons_files/figure-html/dotplot-horizontal-1.png)

## Statistical details

All these functions provide:

1.  **Automatic statistical testing**: The `typestatistics` setting
    selects the test family. Within each family, the number of groups or
    measurements determines the method:
    - Parametric: Welch’s t-test / Welch’s ANOVA by default
      (Student’s/Fisher’s when equal variances are assumed), paired
      t-test, repeated-measures ANOVA
    - Non-parametric: Mann-Whitney U, Kruskal-Wallis, Wilcoxon
      signed-rank, Friedman
    - Robust: Yuen’s trimmed-means test, heteroscedastic one-way ANOVA
      for trimmed means; for paired data, Yuen’s paired trimmed-means
      test / trimmed-means repeated-measures ANOVA
    - Bayesian: Bayes factors with posterior estimates and credible
      intervals
2.  **Effect sizes**: Appropriate effect size measures are computed and
    displayed:
    - Cohen’s d or Hedges’ g (for t-tests)
    - (Partial) eta-squared or omega-squared (for ANOVA)
    - Rank-biserial correlation (Mann-Whitney, Wilcoxon),
      epsilon-squared (Kruskal-Wallis), Kendall’s W (Friedman)
    - Trimmed-mean-based robust effect sizes (robust tests)
3.  **Pairwise comparisons**: When comparing multiple groups, post-hoc
    pairwise comparisons are available with p-value adjustment methods.

## Usage in jamovi

These functions are integrated into the jamovi interface where they
provide:

- Point-and-click variable selection
- Interactive options for customizing plots
- Automatic handling of missing data
- Export options for plots and results

To use these in jamovi:

1.  Install the jjstatsplot module from the jamovi library
2.  Load your dataset
3.  Navigate to JJStatsPlot → Categorical vs Continuous (group
    comparisons) or JJStatsPlot → Distribution (histograms)
4.  Select the appropriate analysis
5.  Configure options through the user-friendly interface

### Step by step: paired data with Box-Violin Plots to Compare Within Groups

1.  Load your wide-format dataset into jamovi (one row per subject).
2.  Click **JJStatsPlot -\> Categorical vs Continuous -\> Box-Violin
    Plots to Compare Within Groups**.
3.  Place the first measurement column in **First Measurement** (`dep1`)
    and the second in **Second Measurement** (`dep2`) (and optionally
    **Third/Fourth Measurement** in `dep3`/`dep4`).
4.  Choose **Parametric** (paired $`t`$-test / repeated-measures ANOVA),
    **Nonparametric** (Wilcoxon signed-rank / Friedman test), **Robust**
    (Yuen paired trimmed-means test / trimmed-means repeated-measures
    ANOVA), or **Bayesian** (Bayesian paired $`t`$ / RM-ANOVA).
5.  Enable **Point path** (`pointpath`) to connect each subject’s
    measurements, and **Average values** (`centralityplotting`) with its
    child **Centrality path** (`centralitypath`) to connect the group
    centres. Tick **Statistical results** (`resultssubtitle`) to show
    the test in the subtitle (off by default).

## Advanced customization

While the jamovi interface provides the most common options, R users can
access additional customization through the underlying ggstatsplot
functions:

\
`# Example with extensive customization`\
`ggstatsplot``::`[`ggbetweenstats`](https://rdrr.io/pkg/ggstatsplot/man/ggbetweenstats.html)`(`\
`  data ``=`` ``mtcars``,`\
`  x ``=`` ``am``,`\
`  y ``=`` ``mpg``,`\
`  type ``=`` ``"parametric"``,`\
`  ``# Visual customization`\
`  violin.args ``=`` `[`list`](https://rdrr.io/r/base/list.html)`(``width ``=`` ``0.5``, alpha ``=`` ``0.2``)``,`\
`  boxplot.args ``=`` `[`list`](https://rdrr.io/r/base/list.html)`(``width ``=`` ``0.2``, alpha ``=`` ``0.5``)``,`\
`  point.args ``=`` `[`list`](https://rdrr.io/r/base/list.html)`(``alpha ``=`` ``0.5``, size ``=`` ``3``, position ``=`` ``ggplot2``::`[`position_jitter`](https://rdrr.io/pkg/ggplot2/man/position_jitter.html)`(``width ``=`` ``0.1``)``)``,`\
`  ``# Statistical options`\
`  conf.level ``=`` ``0.99``,`\
`  ``# Theming`\
`  ggtheme ``=`` ``ggplot2``::`[`theme_minimal`](https://rdrr.io/pkg/ggplot2/man/ggtheme.html)`(``)``,`\
`  ``# Labels`\
`  title ``=`` ``"Fuel Efficiency: Manual vs Automatic Transmission"``,`\
`  xlab ``=`` ``"Transmission Type"``,`\
`  ylab ``=`` ``"Miles per Gallon"``,`\
`  caption ``=`` ``"Data: Motor Trend Car Road Tests"`\
`)`

![](03-continuous-comparisons_files/figure-html/advanced-customization-1.png)

## Summary

The continuous comparison functions in jjstatsplot provide:

- Comprehensive statistical analyses with minimal code
- Publication-ready visualizations
- Selection among methods for independent or repeated measurements
- Integration with jamovi’s graphical interface
- Flexibility for advanced R users

These tools make it easy to perform rigorous statistical comparisons
while creating informative visualizations suitable for both exploration
and presentation.
