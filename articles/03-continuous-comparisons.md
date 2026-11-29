# Comparing Paired Data with Within-Subject Plots

This guide explains how to analyze paired or repeated-measures data
using `jjwithinstats` (**Box-Violin Plots to Compare Within Groups**).

## Important Data Format Requirement: Wide Format

`jjwithinstats` expects **wide-format** data where each row is one
subject/patient and each repeated measurement is its own numeric column
(`dep1`, `dep2`, and optionally `dep3` and `dep4`).

If your data is in long format (one row per observation with a subject
ID and timepoint column), either pivot it to wide format first or use
**Advanced Raincloud Plot** (`advancedraincloud`) / **Automatic Plot
Selection** (`statsplot2`).

## Clinical Scenario

We compare two paired measurements (`Measurement1` and `Measurement2`)
recorded on the same patients in the bundled `histopathology` dataset,
as well as a simulated before-and-after biomarker study.

## Example 1: Using the Bundled `histopathology` Dataset

``` r

data("histopathology", package = "jjstatsplot")

# In jamovi: JJStatsPlot -> Categorical vs Continuous -> Box-Violin Plots to Compare Within Groups
jjwithinstats(
  data = histopathology,
  dep1 = "Measurement1",
  dep2 = "Measurement2",
  typestatistics = "parametric",
  resultssubtitle = TRUE,
  mytitle = "Paired Measurements (Measurement 1 vs Measurement 2)",
  ytitle = "Measurement Value"
)
```

## Example 2: Simulated 3-Timepoint Repeated Measures (Wide Format)

``` r

set.seed(20250101)
baseline <- rnorm(25, mean = 100, sd = 15)
wide_data <- data.frame(
  Baseline = baseline,
  Month1 = baseline - rnorm(25, mean = 12, sd = 8),
  Month3 = baseline - rnorm(25, mean = 22, sd = 10)
)

jjwithinstats(
  data = wide_data,
  dep1 = "Baseline",
  dep2 = "Month1",
  dep3 = "Month3",
  typestatistics = "parametric",
  pairwisecomparisons = TRUE,
  padjustmethod = "holm",
  resultssubtitle = TRUE,
  mytitle = "Biomarker Trajectory Across Follow-Up",
  ytitle = "Biomarker Concentration"
)
```

## Step-by-Step in jamovi

1.  Load your wide-format dataset into jamovi (one row per subject).
2.  Click **JJStatsPlot -\> Categorical vs Continuous -\> Box-Violin
    Plots to Compare Within Groups**.
3.  Place the first measurement column in **1st Measurement (`dep1`)**
    and the second in **2nd Measurement (`dep2`)** (and optionally
    3rd/4th measurements in `dep3`/`dep4`).
4.  Choose **Parametric** (paired $`t`$-test / repeated-measures ANOVA),
    **Nonparametric** (Wilcoxon signed-rank / Friedman test), **Robust**
    (Yuen trimmed-means), or **Bayesian** (Bayesian paired $`t`$ /
    RM-ANOVA).
5.  Enable **Display Individual Trajectories** (`pointpath`) and
    **Mean/Centrality Path** (`centralitypath`) to inspect subject-level
    changes.

## Statistical & Clinical Notes

- **Complete cases**: Only subjects with finite observations across all
  selected measurements enter the paired comparison; excluded rows are
  reported in the notices panel.
- **Constant differences**: When all paired differences are identical
  (or zero), `jjwithinstats` handles the degenerate variance cleanly and
  reports the exact status without printing misleading test statistics
  or Bayes factors.
- **Additional diagnostic plot**: Enabling `addGGPubrPlot` provides a
  companion paired boxplot or line plot synchronized with the selected
  statistical paradigm.
