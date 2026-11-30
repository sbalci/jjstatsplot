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
3.  **Filtered or missing rows**: If active row filters or missing
    values (`NA`) remove all complete cases, the analysis displays a
    validation message rather than an empty plot.

#### “I get an error about insufficient observations, zero variance, or sparse tables”

- **Group size & variance**: Parametric tests require at least 2
  observations per group and non-zero variance. Check group counts using
  **Exploration -\> Descriptives** or switch to **Nonparametric** when
  assumptions are violated.
- **Paired 2x2 tests (`jjbarstats`, `jjpiestats`)**: McNemar’s test
  requires a 2x2 table (two total distinct levels across the two paired
  variables) and at least one discordant pair.
- **Within-subjects format (`jjwithinstats`)**: Supply repeated
  measurements in **wide format** (one numeric column per timepoint in
  `dep1`, `dep2`, …), not stacked long format.
- **Network weights (`jjarcdiagram`)**: Edge weights must be
  non-negative; in **Distance** mode, zero-length edges are rejected
  because path length 0 is undefined.

#### “Labels are overlapping or text looks crowded”

- **Adjust Plot Dimensions**: Most `jjstatsplot` analyses provide
  explicit **Plot Width** and **Plot Height** controls (capped at 4096
  px per side). Increasing height for horizontal charts or width for
  many groups resolves most label collisions.
- **Export vector graphics**: Right-click the figure and export to
  **SVG** or **PDF** for crisp manuscript typography.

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
- **Grouped plots (`grvar`)**: When `grvar` is set, the grouped
  multi-panel figure is stored in `result$plot2` while `result$plot`
  holds the ungrouped view (or is hidden).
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
3.  A minimal reproducible dataset and the exact options selected
    (jamovi **Syntax Mode** output is ideal).
4.  The exact error or notice message displayed.
