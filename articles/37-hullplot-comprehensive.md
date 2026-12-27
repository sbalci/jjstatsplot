# Hull Plots with hullplot

## Overview

[`hullplot()`](https://www.serdarbalci.com/jjstatsplot/reference/hullplot.md)
draws boundaries around **predefined groups** on two continuous axes
using
[`ggforce::geom_mark_hull`](https://ggforce.data-imaginist.com/reference/geom_mark_hull.html).
Each observation already has a group label. The outlines provide a
visual description and cannot establish that the variables classify new
specimens accurately.

### Reading the result

**Check which groups contribute.** A singleton can appear as a point but
cannot supply a within-group SD. Read the eligible group count beside
the closest-centroid result. Distance alone cannot establish diagnostic
separation.

### Try the saved hulls in jamovi

Open **Scatter plots and correlation matrices** in the Data Library
(`jjstatsplot_relationships.omv`). Select **Observed workflow groups**.
The axes show **Marker score** and **Specimen volume** for 120 synthetic
specimens. Check the group statistics table for 40 specimens per
workflow. Change **Hull shape** from 2 to 10, then back to 2. The
outlines can change while the group sizes and means stay fixed. The
centroid index describes the distance between group centres in units of
within-group variability. It cannot tell you how much the outlines
overlap.

### Check which observations appear

The saved example leaves **Color Variable** and **Size Variable** empty.
When either is used, missing or non-finite display values can hide
points or even an entire group. The analytic table still includes those
observations if their coordinates and group are valid. The summary and
guide report plotted and analyzed counts separately when they differ.
The centroid index uses the analyzed groups. Clear the optional fields
to view all eligible observations before interpreting the outlines.

### Key Features

- **Adjustable concavity (`hull_concavity`, 1–20)**: Switch between
  tight concave boundaries and broader convex-like enclosures.
- **Descriptive group statistics (`show_statistics`)**: Reports
  per-group sample sizes, means, and SDs (blank when n = 1).
- Use `outlier_detection` to flag observations using the IQR rule.
  Verify flagged observations before considering exclusions.
- `confidence_ellipses` draws 95% multivariate-*t* data ellipses to
  describe dispersion. The observed share inside can vary. These
  ellipses do not estimate uncertainty in the group mean.
- `show_summary` and `show_assumptions` display the summary and
  assumptions guide.
- **jamovi safety**: Excludes empty/whitespace group labels and
  non-finite coordinates before hull computation and warns when
  separation heuristics are descriptive rather than inferential.

### Example

``` r

library(jjstatsplot)
data(hullplot_clinical_data, package = "jjstatsplot")

res <- hullplot(
  data = hullplot_clinical_data,
  x_var = "biomarker_x",
  y_var = "biomarker_y",
  group_var = "disease_subtype",
  hull_concavity = 5,
  show_statistics = TRUE,
  show_summary = TRUE
)

res$statistics$asDF
#>             group   n    x_mean     x_sd    y_mean     y_sd
#> "Control" Control 103  78.82467 21.48994  50.16531 11.92296
#> "Type A"   Type A 101 148.58077 28.36555  76.15192 14.22543
#> "Type B"   Type B  86 198.78083 25.62265 121.10770 18.12772
#> "Type C"   Type C 110 101.24756 34.95028  89.07749 20.07234
```

### Menu Path in jamovi

**JJStatsPlot → Continuous vs Continuous → Hull Plot**
