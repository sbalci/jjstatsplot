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
    - Move `Group` to **X-Axis Variable (Grouping)**.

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

1.  **The “Cloud” (Violin Plot)**: The shaded area on the left shows the
    distribution of the data. The wider the cloud, the more data points
    there are at that score.
2.  **The “Rain” (Data Points)**: The individual dots on the right are
    the actual data points for each patient. This helps you to see the
    spread of the data and identify any potential outliers.
3.  **The “Box” (Box Plot)**: The box plot below the violin provides a
    summary of the data. The line in the middle of the box is the
    median, the box represents the interquartile range, and the whiskers
    show the range of the data.

From this plot, we can see that the treatment group appears to have
higher scores than the control group. The distribution of the treatment
group is shifted to the right.

## Advanced Feature: Longitudinal Connections

The advanced raincloud plot has a powerful feature for visualizing
paired or repeated-measures data. If you have data from the same
patients at two different time points, you can connect the dots to see
the individual change for each patient.

To do this, you would need your data in a long format with a patient ID
variable. You would then assign the ID variable to the `ID` box in the
analysis window and turn on the `Show Longitudinal` option.

------------------------------------------------------------------------

\[Image of a raincloud plot with longitudinal connections, showing lines
connecting the dots between two time points.\] \*\*\*

## Step 4: Reporting the Results

When reporting the results of a raincloud plot, you should describe the
visual findings and supplement them with the appropriate statistical
test (e.g., a t-test or ANOVA).

> A raincloud plot was used to visualize the distribution of scores in
> the control and treatment groups. The plot revealed that the treatment
> group had a higher median score and a distribution shifted towards
> higher values compared to the control group. A two-sample t-test
> confirmed that this difference was statistically significant (*t*(98)
> = -5.4, *p* \< 0.001).
