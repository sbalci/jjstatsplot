# Troubleshooting Guide for jjstatsplot

## Troubleshooting Guide

This guide addresses common issues when using **jjstatsplot** in jamovi
or directly from R.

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
- **Paired 2x2 tests (`jjbarstats`, `jjpiestats`)**: Use one row per
  matched pair and the same two category labels in each column. The test
  uses only discordant pairs.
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
  explicit integer `seed` (named `bayesseed` in `jjcorrmat` and
  `jitter_seed` in `advancedraincloud`) to verify that borderline
  intervals or Bayes factors are stable across resamples.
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
