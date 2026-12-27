# jjridges: Ridgeline Plots

``` r

library(jjstatsplot)
data("histopathology", package = "jjstatsplot")

mydata <- data.frame(
  biomarker_expression = histopathology$MeasurementA,
  disease_stage = factor(histopathology$TStage),
  treatment_arm = factor(histopathology$Group),
  sex = factor(histopathology$Sex)
)
```

## What it does

[`jjridges()`](https://www.serdarbalci.com/jjstatsplot/reference/jjridges.md)
displays distributions as overlapping ridges. Compare the centre, spread
and shape of each group, then check the individual observations.

## Try the saved ridges in jamovi

Open **Distributions and independent groups** in the Data Library
(`jjstatsplot_distributions.omv`). In **Ridgelines with quartiles and
observations**, find the median of **Turnaround hours** for each
**Workflow**. Each workflow has 40 specimens. The saved Welch
comparisons with Holm adjustment test differences in means, even though
the plot marks quartiles.

Compare **Histogram ridges with automatic bin width**. Change
**Histogram bin width** from 0 to 2 hours, then restore 0. Check which
apparent peaks persist across both bin widths and the density display.
Both saved analyses use the same specimens. The histogram example has
**Statistics** switched off.

## The two required variables

The naming is the part people get wrong most often, because it is the
reverse of what a box plot uses:

- **`x_var`** — the **continuous** variable whose distribution is drawn.
- **`y_var`** — the **grouping** variable; one ridge per level.

``` r

jjridges(
  data  = mydata,
  x_var = "biomarker_expression",   # continuous - the distribution
  y_var = "disease_stage"           # groups     - one ridge each
)
```

## Choosing a plot type

`plot_type` accepts:

| Value                       | Draws                                    |
|-----------------------------|------------------------------------------|
| `"ridgeline"`               | Basic ridgeline                          |
| `"density_ridges"`          | Density ridges (the usual choice)        |
| `"density_ridges_gradient"` | Density ridges with a fill gradient      |
| `"histogram_ridges"`        | Histogram-style ridges (uses `binwidth`) |
| `"violin_ridges"`           | Violin-style ridges                      |

``` r

jjridges(
  data      = mydata,
  x_var     = "biomarker_expression",
  y_var     = "disease_stage",
  plot_type = "density_ridges_gradient",
  gradient_low  = "#2166AC",
  gradient_high = "#B2182B"
)
```

## Controlling the shape

`scale` sets ridge height (and therefore how much neighbouring ridges
overlap). Density estimation is governed by `bandwidth` with
`bandwidth_value` for a manual setting; `binwidth` applies when a
histogram-style ridge is drawn. It is in the units of `x_var`; the
default `0` chooses the width from the data (Freedman-Diaconis rule),
and a positive value is used as given (more than 500 bins are widened to
500).

A density peak reflects concentration of observations. A small, tightly
clustered group can look taller than a large group. Use
`add_sample_size = TRUE` to show each n.

``` r

jjridges(
  data            = mydata,
  x_var           = "biomarker_expression",
  y_var           = "disease_stage",
  scale           = 1.2,
  bandwidth       = "custom",
  bandwidth_value = 0.5,
  alpha           = 0.7
)
```

A bandwidth chosen too small invents structure; too large flattens real
bimodality. If a second mode matters clinically, vary `bandwidth_value`
and check the feature survives.

## Adding summaries on top of the ridges

``` r

jjridges(
  data          = mydata,
  x_var         = "biomarker_expression",
  y_var         = "disease_stage",
  add_boxplot   = TRUE,
  add_points    = TRUE,
  point_alpha   = 0.3,
  add_quantiles = TRUE,
  quantiles     = "0.25, 0.5, 0.75",
  add_median    = TRUE
)
```

## Statistics

`show_stats = TRUE` adds a Statistical Tests table of **pairwise**
two-group comparisons (every pair of ridges; no omnibus
ANOVA/Kruskal-Wallis is computed). Pick the test with `test_type`
(`parametric` = Welch t-test, `nonparametric` = Wilcoxon rank-sum,
`robust` = Yuen trimmed-means test, `bayes` = Bayes factor t-test), the
multiplicity correction with `p_adjust_method`, and the effect size with
`effsize_type` (`d`, `g`, `eta`, `omega` for mean-based tests;
`cliff_delta`, `hodges_lehmann` for the rank-based test). `seed` fixes
the Cliff’s delta bootstrap confidence interval and the jitter of the
data points.

``` r

jjridges(
  data            = mydata,
  x_var           = "biomarker_expression",
  y_var           = "disease_stage",
  show_stats      = TRUE,
  test_type       = "nonparametric",
  p_adjust_method = "holm",
  effsize_type    = "cliff_delta"
)
```

A ridgeline plot compares *distributions*; read the pairwise p-values
together with the effect sizes and the plot itself. With three or more
groups, set `p_adjust_method` (default `"none"`; an “Unadjusted
p-values” notice appears otherwise). For `test_type = "bayes"` the
Statistic column holds BF10 and there is no p-value. A non-significant
pair is not evidence that the two distributions are the same. All tests
treat the observations as independent. For formal paired inference use
`jjwithinstats` with one column per visit or a repeated-measures model.
Advanced Raincloud Plot with a longitudinal ID can visualize individual
trajectories.

## Splitting and colouring

`fill_var` colours the ridges by a second variable, `facet_var` splits
into panels, and `reverse_order` flips the y ordering.

When you split the display, compare the sample sizes within each panel.
A group with fewer than two observations or a pair with no variability
can leave an untestable comparison. The comparison label retains the
panel name even when the statistic and p-value are blank. Match the
label to the warning to see which observations to check. The chosen
p-value correction uses the available p-values across panels. Filtering
to one panel changes the family of comparisons.

``` r

jjridges(
  data          = mydata,
  x_var         = "biomarker_expression",
  y_var         = "disease_stage",
  fill_var      = "treatment_arm",
  facet_var     = "sex",
  color_palette = "clinical_colorblind",
  reverse_order = TRUE
)
```

`color_palette` includes `clinical_colorblind`, `viridis` and `plasma`;
prefer a colourblind-safe palette for anything destined for publication.

## Labels and output size

``` r

jjridges(
  data          = mydata,
  x_var         = "biomarker_expression",
  y_var         = "disease_stage",
  plot_title    = "Biomarker distribution by stage",
  plot_subtitle = "Compare the spread and right tail across stages",
  x_label       = "Expression (AU)",
  y_label       = "Disease stage",
  add_sample_size = TRUE,
  width  = 800,
  height = 600
)
```

`add_sample_size` annotates each ridge with its n, which is worth
switching on whenever the groups are unbalanced — a wide, smooth-looking
ridge built from eight observations should not be read the same way as
one built from four hundred.

## Full option list

`data`, `x_var`, `y_var`, `fill_var`, `facet_var`, `plot_type`, `scale`,
`bandwidth`, `bandwidth_value`, `binwidth`, `add_boxplot`, `add_points`,
`point_alpha`, `add_quantiles`, `quantiles`, `add_mean`, `add_median`,
`show_stats`, `test_type`, `p_adjust_method`, `effsize_type`, `seed`,
`alpha`, `color_palette`, `custom_colors`, `gradient_low`,
`gradient_high`, `fill_ridges`, `reverse_order`, `show_fill_legend`,
`show_facet_legend`, `theme_style`, `grid_lines`, `expand_panels`,
`legend_position`, `plot_title`, `plot_subtitle`, `plot_caption`,
`x_label`, `y_label`, `add_sample_size`, `add_density_values`,
`custom_annotations`, `width`, `height`, `clinicalPreset`,
`showClinicalSummary`, `showReportSummary`, `showInterpretation`,
`showAboutPanel`, `showAssumptions`.
