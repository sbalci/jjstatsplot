# Guided jamovi workbooks

In jamovi with jjstatsplot installed, open **File → Open → Data Library** and
search for the workbook title below. You can also download the linked `.omv`
file and open it directly. Click an analysis heading to show its settings.
The note at the top of each workbook explains the data layout, what the saved
options do, and one change to try. Save a copy before experimenting.

| Workbook | Saved analyses and options |
| --- | --- |
| [Distributions and independent groups](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv) | Compare a descriptive histogram with a one-sided one-sample test against 30 hours. Inspect bin width, split panels, density, Q–Q and ECDF. Compare Welch groups and Games–Howell brackets, the horizontal display reference, ridges, a raincloud plot, and Automatic Plot Selection. |
| [Scatter plots and correlation matrices](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_relationships.omv) | Add marginal histograms to a scatter plot. Compare a zero-order Pearson matrix with a 20% Winsorized partial matrix and see how a sparse variable can drop out. Inspect group hulls and their concavity. |
| [Paired and repeated measurements](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_repeated_measurements.omv) | Use one row per specimen. Compare two visits with paired mean changes and three visits with Friedman tests, Holm-adjusted pairwise comparisons and bootstrap median changes. |
| [Long-format trajectories and changes](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_longitudinal.omv) | Use one row per specimen and visit. Connect observations by specimen ID, choose the baseline and a fictional responder threshold, then compare with a line chart of group means and pointwise intervals. |
| [Categorical displays with frequency counts](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_category_counts.omv) | Use the same frequency table for bar, pie, donut, segmented bar and waffle plots. Compare counts with percentages, and try an equal-thirds goodness-of-fit null. |
| [Paired categorical readings](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_paired_categories.omv) | Set the initial and repeat readings, frequency counts and the Paired switch. Inspect the discordant pairs used by McNemar's test. |
| [Laboratory benchmarks and ranked summaries](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_lab_benchmark.omv) | Compare equally weighted laboratory means with a fictional benchmark, inspect the weighting sensitivity table, and contrast those results with a lollipop ranking of medians. |
| [Workflow transfer network](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_transfer_network.omv) | Set source, target and transfer counts for a directed arc diagram. Compare degree with betweenness and see how connection strength differs from path distance. |
| [Histopathology graph examples](https://github.com/sbalci/jjstatsplot/blob/master/data/histopathologyGraphsPlots.omv) | Revisit the legacy dataset with current saved examples of histograms, correlations, scatter, horizontal comparison, paired measurements, independent groups, pie, bar and automatic plots. |

The eight focused workbooks use synthetic data. Their thresholds are fictional.
The independent-group examples use one observation per case. The repeated
examples preserve the pairing through either columns on the same row or a
specimen ID. In the frequency examples, the count column has the **Continuous**
measure type and contains whole-number case counts.
