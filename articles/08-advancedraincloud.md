# Advanced Distribution Visualization with Raincloud Plots

A raincloud plot is a modern and informative way to visualize the
distribution of data. It combines a violin plot, a box plot, and the raw
data points into a single figure, providing a great deal of information
at a glance.

## The Clinical Scenario

Use the bundled teaching data to compare the distribution of a score
across two groups:

> **Is there a difference in the distribution of scores between the
> control and treatment groups?**

A raincloud plot is an excellent way to visualize the answer to this
question.

## Step 1: The Analysis in jamovi

1.  Load the `histopathology` dataset into jamovi.
2.  From the main analysis ribbon, click **JJStatsPlot -\> Categorical
    vs Continuous -\> Advanced Raincloud Plot**.
3.  In the analysis panel:
    - Move `MeasurementA` to **Y-Axis Variable (Continuous)**.
    - Move `Group` to **X-Axis Variable (Groups)**.

## Step 2: Equivalent R Code

``` r

data("histopathology", package = "jjstatsplot")
histopathology$Group <- factor(histopathology$Group)

advancedraincloud(
  data = histopathology,
  y_var = "MeasurementA",
  x_var = "Group",
  plot_title = "Measurement A Distribution by Study Group"
)
```

## Step 3: Interpreting the Plot

The raincloud plot has three components:

1.  **The “Cloud” (half-violin)**: The shaded density shows the
    distribution of the data (by default on the left; see **Raincloud
    Position**, `rain_side`). Wider regions indicate higher estimated
    density. Use the individual dots and group counts to assess sample
    size.
2.  **The “Rain” (Data Points)**: The individual jittered dots are the
    actual data points for each patient. This helps you to see the
    spread of the data and identify any potential outliers.
3.  **The “Box” (Box Plot)**: The narrow box plot summarizes the data.
    The line in the middle of the box is the median, the box represents
    the interquartile range, and the whiskers extend to the most extreme
    values within 1.5 × IQR of the box (points beyond are potential
    outliers).

For independent rows, **Group comparisons** (`show_comparisons`) reports
a Wilcoxon rank-sum test for two groups or a Kruskal–Wallis omnibus test
for three or more. When **Fill Variable** is assigned, the test pools
observations by that variable. With repeated subject IDs supplied, the
module omits the independent-group test.

## Advanced Feature: Longitudinal Connections

The advanced raincloud plot has a powerful feature for visualizing
paired or repeated-measures data. If you have data from the same
patients at two different time points, you can connect the dots to see
the individual change for each patient.

To do this, you would need your data in a long format with a patient ID
variable. Assign the ID variable to **Longitudinal ID (Optional)**
(`id_var`) and turn on **Longitudinal connections**
(`show_longitudinal`):

``` r

# Synthetic measurements, one row per patient and visit.
long_df <- data.frame(
  patient = rep(paste0("P", 1:6), each = 3),
  time = factor(rep(c("Baseline", "Week4", "Week12"), times = 6),
                levels = c("Baseline", "Week4", "Week12"), ordered = TRUE),
  score = c(20, 19, 17, 24, 22, 20, 16, 14, 15,
            20, 17, 16, 22, 21, NA, 18, 16, 12)
)

advancedraincloud(
  data = long_df,
  y_var = "score",
  x_var = "time",
  id_var = "patient",
  show_longitudinal = TRUE,
  show_change_scores = TRUE,
  baseline_group = "Baseline",
  responder_threshold = -15
)
```

With **Change analysis** enabled, each participant contributes the last
available visit after baseline in factor order. In this example, the
participant missing Week12 contributes Week4. The table note lists the
visits used and their counts. If the intended endpoint is Week12 for
everyone, filter to Baseline and Week12 before calculating change.

The response threshold of −15% illustrates a decrease of at least 15% of
the baseline magnitude. The analysis calculates signed percentage change
as `(follow-up − baseline) / abs(baseline) × 100`. Participants with a
zero baseline contribute to absolute change and direction counts, and
are excluded from the percentage change and responder denominator.
Choose a threshold justified for your outcome and study.

## Step 4: Reporting the Results

Report the groups and counts, the distribution features you observed,
and the method named in the test output. A rank-sum result concerns the
ordering of observations. A location-shift interpretation requires
similarly shaped distributions. For the longitudinal example, report the
paired count, visit or visits used, and the definition and units of
change. The clinical cutoff, reference range, and MCID overlays display
values supplied by the analyst.
