# Advanced Distribution Visualization with Raincloud Plots

A raincloud plot is a modern and informative way to visualize the
distribution of data. It combines a violin plot, a box plot, and the raw
data points into a single figure, providing a great deal of information
at a glance.

## The Clinical Scenario

A researcher is comparing the effectiveness of two different therapies.
They have collected a “score” from patients in two groups: a control
group and a treatment group. They want to answer the question:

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

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
`histopathology``$``Group`` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``histopathology``$``Group``)`\
\
[`advancedraincloud`](https://www.serdarbalci.com/jjstatsplot/reference/advancedraincloud.md)`(`\
`  data ``=`` ``histopathology``,`\
`  y_var ``=`` ``"MeasurementA"``,`\
`  x_var ``=`` ``"Group"``,`\
`  plot_title ``=`` ``"Measurement A Distribution by Study Group"`\
`)`

## Step 3: Interpreting the Plot

The raincloud plot has three components:

1.  **The “Cloud” (half-violin)**: The shaded density shows the
    distribution of the data (by default on the left; see **Raincloud
    Position**, `rain_side`). The wider the cloud, the more data points
    there are at that score.
2.  **The “Rain” (Data Points)**: The individual jittered dots are the
    actual data points for each patient. This helps you to see the
    spread of the data and identify any potential outliers.
3.  **The “Box” (Box Plot)**: The narrow box plot summarizes the data.
    The line in the middle of the box is the median, the box represents
    the interquartile range, and the whiskers extend to the most extreme
    values within 1.5 × IQR of the box (points beyond are potential
    outliers).

Compare the clouds and boxes: if one group’s distribution sits higher
than the other’s, that is a visual impression only. The plot alone does
not tell you whether the difference is larger than chance; enable
**Group comparisons** (`show_comparisons`) or run a formal test.

## Advanced Feature: Longitudinal Connections

The advanced raincloud plot has a powerful feature for visualizing
paired or repeated-measures data. If you have data from the same
patients at two different time points, you can connect the dots to see
the individual change for each patient.

To do this, you would need your data in a long format with a patient ID
variable. Assign the ID variable to **Longitudinal ID (Optional)**
(`id_var`) and turn on **Longitudinal connections**
(`show_longitudinal`):

\
`# long_df: one row per patient per time point (columns: patient, time, score)`\
[`advancedraincloud`](https://www.serdarbalci.com/jjstatsplot/reference/advancedraincloud.md)`(`\
`  data ``=`` ``long_df``,`\
`  y_var ``=`` ``"score"``,`\
`  x_var ``=`` ``"time"``,`\
`  id_var ``=`` ``"patient"``,`\
`  show_longitudinal ``=`` ``TRUE`\
`)`

If you also request change scores (`show_change_scores`, with
`baseline_group`), change from baseline is computed per patient against
the follow-up level(s) that come **after** the baseline in the
factor-level order of the time variable. Make sure the time levels are
in chronological order: alphabetical ordering such as “Screening,
Week12, Week4” would pick the wrong follow-up. The app names the
follow-up level it used and warns when the ordering is not numeric.

## Step 4: Reporting the Results

When reporting the results of a raincloud plot, you should describe the
visual findings and supplement them with the appropriate statistical
test (e.g., a t-test or ANOVA).

> A raincloud plot was used to visualize the distribution of scores in
> the control and treatment groups. \[Describe the visual finding,
> e.g. the treatment group had a higher median score and a distribution
> shifted towards higher values.\] A Welch two-sample t-test \[gave /
> did not give\] evidence of a difference in means (*t*(\[df\]) =
> \[value\], *p* = \[value\]; mean difference \[value\], 95% CI \[lower,
> upper\]).

A non-significant test should be reported as “no evidence of a
difference”, not as evidence that the groups are the same.
