# Troubleshooting Guide for jjstatsplot

## Troubleshooting Guide

This guide addresses common issues when using **jjstatsplot** in jamovi
or directly from R.

### Check a saved example before reporting

Start with [the Data Library
exercises](https://www.serdarbalci.com/jjstatsplot/articles/00-guided-workbooks.md)
and keep a copy of the original workbook. If the result changes, compare
the variable assignments, measure types, category order, missing rows
and frequency counts first.

#### Why are there fewer dots than observations?

Repeated values can overlap. In Scatter Plot check the notice if some
complete X and Y pairs lack Shape or Size. The companion plot uses a
fixed symbol or size for the affected mapping so the pairs stay visible.
In Hull Plot, compare the analyzed and plotted counts. Missing optional
fields can remove points from that display.

#### Why did Automatic Plot Selection stop at a visit?

Count usable scores by visit and ID. If no usable scores remain for an
observed condition, review the named visit and panel. Correct data entry
errors before rerunning the intended analysis. An unused ID level is
harmless. One person assigned to multiple sites still requires review.

#### Why is a pie test missing in a panel?

Check whether a category is absent. For equal-proportion comparisons the
split display retains the pooled outcome levels and colors. A custom
vector may be incompatible with the observed categories in a panel.
Check its warning and verify the planned categories. Consider whether a
zero represents an eligible outcome that happened to be absent or an
impossible combination.

#### Why is the kernel mode or its interval blank?

Tied separated density peaks have no unique mode. The Dot Chart keeps
the group’s size and SD while omitting its point and withholding the
affected benchmark. An ambiguous bootstrap resample can also prevent
calculation of an interval for an otherwise visible point. Inspect the
distribution before choosing a different summary.

#### How do I check a reported result?

Check the requested confidence level against the display, including
decimal places. For Bayesian pairwise brackets, read the direction and
scale of the Bayes factors. Holm adjustment applies to families of
p-values. For a perfect Spearman association with tied ranks, the Line
Chart reports the conditional permutation probability. With five pairs
that probability can be as large as 0.1 even when the sample correlation
equals one.

### Common Problems in jamovi

#### “My plot is blank or only shows instructions”

1.  **Required variable slots**: Confirm all required boxes are filled
    (for example, both **Dependent Variable** and **Grouping Variable**,
    or at least two columns for `jjcorrmat` and `jjwithinstats`).
2.  **Variable measure types**: In jamovi’s Data tab, double-click a
    column header to verify its measure type (`Continuous` for numeric
    measurements, `Nominal` or `Ordinal` for categorical factors). A
    numeric column imported as `Text` will be rejected by continuous
    analyses.
3.  **Filtered or missing rows**: Check the notices and the sample size.
    A valid pair needs both selected measurements on the same retained
    row. If no complete pairs remain, Scatter Plot shows a notice and
    leaves the figure and correlation empty.
4.  **Detection-limit labels**: A category labelled `<LOD` is still a
    label. The module does not interpret it as a quantitative
    measurement or automatically substitute a limit. Decide how to
    handle censored measurements before fitting a test and document that
    choice.

#### “I get an error about insufficient observations, zero variance, or sparse tables”

- **Group size & variance**: The minimum sample size and variance
  requirements depend on the selected method. For example, the Welch
  one-way ANOVA is undefined when a group has zero variance. The plot
  can still show its descriptive distribution. A single observation at a
  Line Chart visit has a value but supplies no within-visit variability
  for a confidence interval.
- **Paired 2x2 tests (`jjbarstats`, `jjpiestats`)**: Use the same two
  labels in each column. For individual records use one row per pair.
  For a count table assign the number of pairs to **Frequency Counts**.
  In **Paired categorical readings**, four rows represent 80 pairs and
  only the 18 discordant pairs enter the statistic.
- **Within-subjects format (`jjwithinstats`)**: Supply repeated
  measurements in **wide format** (one numeric column per timepoint in
  `dep1`, `dep2`, …), not stacked long format.
- **Network weights (`jjarcdiagram`)**: Edge weights must be
  non-negative; in **Distance** mode, edge lengths must be strictly
  positive for the weighted shortest-path calculation.

#### “Labels are overlapping or text looks crowded”

- **Adjust Plot Dimensions**: Most `jjstatsplot` analyses provide
  explicit **Plot Width** and **Plot Height** controls (capped at 4096
  px per side). Increasing height for horizontal charts or width for
  many groups resolves most label collisions.
- **Export vector graphics**: Right-click the figure and choose an
  available export format. Check a PDF or SVG export for the resolution
  and text quality required by your intended use.

#### “Saved `.omv` file from an older `jjhistostats` version”

In `jjstatsplot 1.1.6`, three dotted `jjhistostats` options were renamed
to camelCase (`test.value` -\> `testValue`, `conf.level` -\>
`confLevel`, `bf.message` -\> `bfMessage`). Values saved under the old
names are not carried over when an older `.omv` file is opened: the
options return to their defaults, so re-enter the test value, confidence
level and Bayes-factor setting once and re-save the file.

### Common Issues When Calling jjstatsplot in R

- **`object '...' not found`**: Check `names(your_data)` for exact
  capitalization and spaces, and pass column names as character strings
  (e.g., `dep = "Age"`).
- **Split plots**: Result names vary by analysis. Use the exported call
  from **Syntax Mode** and inspect the returned object or the R help for
  the relevant plot name. Compare the displayed sample sizes before
  interpreting pooled and split results.
- **Reproducibility of resampled or Bayesian intervals**: Pass an
  explicit integer `seed` (named `bayesseed` in `jjcorrmat`) to verify
  that borderline intervals or Bayes factors are stable across
  resamples.
- **Required `highlight` argument in
  [`lollipop()`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)**:
  Because `highlight` is a jamovi `Level` option, pass
  `highlight = NULL` when highlighting is disabled in R scripts.

### Reporting Issues

Report bugs or request features on the umbrella issue tracker:

<https://github.com/sbalci/ClinicoPathJamoviModule/issues>

Please include:

1.  Your jamovi version (**Help -\> About**) or `R.version.string`.
2.  Your `jjstatsplot` version (`packageVersion("jjstatsplot")`).
3.  A minimal reproducible synthetic dataset and the exact options
    selected (jamovi **Syntax Mode** output is ideal). Remove patient
    identifiers and replace sensitive labels before sharing a workbook
    or screenshot.
4.  The exact error or notice message displayed.
