# Guided jamovi workbooks

In jamovi with jjstatsplot installed, open **File → Open → Data Library** and
search for the workbook title below. The links open each `.omv` on GitHub, where
you can download it and open it directly in jamovi. Click an analysis heading in the results to open
its settings, then expand the section with the option you want to change.
The note at the top of each workbook explains the data layout and the saved
analyses. Save a copy before experimenting.

## Choose a workbook

| Workbook | Saved analyses and options |
| --- | --- |
| [Distributions and independent groups][distributions] | Compare a descriptive histogram with a one-sided one-sample test against 30 hours. Inspect bin width, split panels, density, Q–Q and ECDF. Explore Welch tests and Games–Howell brackets, a horizontal comparison with a reference line, ridges, rainclouds, and Automatic Plot Selection. |
| [Independent groups with skew and outliers][independent-methods] | Compare Welch, Mann–Whitney, and Yuen tests on the same 44 specimens, including two delayed by repeat testing. Change a displayed group summary without changing the test. |
| [Scatter plots and correlation matrices][relationships] | Add marginal histograms to a scatter plot. Compare a zero-order Pearson matrix with a 20% Winsorized partial matrix and see how a sparse variable can drop out. Inspect group hulls and their concavity. |
| [Automatic Plot Selection by data type and design][automatic-designs] | Explore a split scatter plot, a horizontal group comparison, a bar chart, and an alluvial chart of paired quality-control ratings using one dataset of 144 slides. |
| [Paired and repeated measurements][repeated] | Use one row per specimen. Compare two visits with paired mean changes and three visits with Friedman tests, Holm-adjusted pairwise comparisons and bootstrap median changes. |
| [Long-format trajectories and changes][longitudinal] | Use one row per specimen and visit. Connect observations by specimen ID, choose the baseline and a fictional responder threshold, then compare visit-mean intervals with a fitted trend band. |
| [Categorical displays with frequency counts][counts] | Use the same frequency table for bar, pie, donut, segmented bar and waffle plots. Compare counts with percentages and try a goodness-of-fit null with equal thirds. |
| [Sparse categorical tables by laboratory site][sparse] | Compare pooled and site-specific displays of repeat-stain counts. Inspect the balloon plot and see where Pearson's chi-square and Fisher's exact test appear. |
| [Paired categorical readings][paired] | Set the initial and repeat readings and frequency counts. Inspect the discordant pairs used by McNemar's test. |
| [Laboratory benchmarks and ranked summaries][benchmark] | Compare equally weighted laboratory means with a fictional benchmark, inspect the weighted sensitivity table, and compare with a lollipop ranking of medians. |
| [Workflow transfer network][network] | Set source, target and transfer counts for a directed arc diagram. Compare degree with betweenness and see how connection strength differs from path distance. |
| [Histopathology graph examples](https://github.com/sbalci/jjstatsplot/blob/master/data/histopathologyGraphsPlots.omv) | Revisit the legacy dataset with saved examples of histograms, correlations, scatter, horizontal comparison, paired measurements, independent groups, pie, bar and automatic plots. |

The workbooks use synthetic teaching data. Their thresholds are fictional.
The independent-group examples use one observation per case. The repeated
examples preserve the pairing through either columns on the same row or a
specimen ID. In the frequency examples, the count column has the **Continuous**
measure type and contains whole-number case counts.

Use these workbooks to compare methods and practice reading sample sizes,
references, and uncertainty. Keep the initial and follow-up measurements paired
when changing a repeated analysis. A result from a single workbook is an
illustration of that configuration and its data, so check the assumptions for
your own study separately.

## Find an analysis

| Analysis | Workbook | Variables and settings to inspect |
| --- | --- | --- |
| Advanced Raincloud Plot | [Long-format trajectories][longitudinal] | Set **Y-Axis** to `Score`, **X-Axis** to `Visit`, and **Longitudinal ID** to `Specimen`. Toggle **Longitudinal connections** to see how the same specimen is tracked. Under **Longitudinal Change Analysis**, inspect the `Baseline` reference and the fictional 10% response threshold. |
| Advanced Ridge Plot | [Distributions][distributions] | Set the **X Variable** to `Turnaround hours` and the **Y Variable** to `Workflow`. Under **Advanced Features**, toggle **Quantile lines** and **Data points** to compare the density with the observed values. |
| Arc Diagram | [Workflow transfer network][network] | Assign `Source`, `Target`, `Transfers`, and `Source phase` to **Source node**, **Target node**, **Edge weight**, and **Node categories**. The example treats counts as connection strength. Compare degree and betweenness under **Network statistics**. |
| Automatic Plot Selection | [Distributions][distributions] and [Automatic plots][automatic-designs] | The distributions workbook uses a continuous outcome and a grouping category to produce a violin plot. In the slide workbook compare `Focus score` by `Scan minutes` with the categorical examples. Inspect **Study Design** and **Alluvial Plot Style** for `Review QC rating` and `Initial QC rating` on the same row. |
| Bar Charts | [Categorical displays][counts], [Paired readings][paired], and [Sparse tables][sparse] | Assign **Frequency Counts** and compare count and percentage labels with **Bar label type**. The paired workbook uses **Paired/matched data (McNemar's test)**. The sparse workbook uses **Subgroup Analysis** by `Laboratory site` and adds a balloon plot. Read the expected-count warning alongside the subgroup subtitles. |
| Box-Violin Plots to Compare Between Groups | [Distributions][distributions] and [Independent methods][independent-methods] | Assign the measurements to **Dependent Variables** and `Workflow` to **Grouping Variable**. The distributions workbook shows Welch tests, Games–Howell brackets, and manual Holm guidance across two outcomes. In the independent methods workbook change **Centrality type** and **Statistical approach** separately to see which affects the test. |
| Box-Violin Plots to Compare Within Groups | [Paired and repeated measurements][repeated] | Match `Baseline`, `Week 4`, and optionally `Week 8` to the measurement slots. Under **Paired Changes**, compare a paired mean change and its t interval with a paired median change and its bootstrap interval. The three-visit example also displays Friedman and Holm-adjusted pairwise tests. |
| Correlation Matrix | [Scatter and correlations][relationships] | Place the continuous measurements under **Dependent Variables**. Compare the Pearson matrix with the **Robust** matrix with **Partial correlations** enabled. Inspect which pairs have estimates and what happens to `Sparse score` after Winsorizing. |
| Dot Chart (Summary vs Reference Value) | [Laboratory benchmarks][benchmark] | Use `Turnaround hours` as **Measurement**, `Laboratory` as **Groups (One Point Each)**, and 30 as **Reference value**. The one-sample test gives each laboratory mean equal weight. Inspect **Weighted sensitivity table** to compare with caseload and precision weighting. |
| Histogram | [Distributions][distributions] | Put `Turnaround hours` in **Variables**. In the descriptive example change **Bin width** and examine **Distribution diagnostics**. In the one-sample example inspect **Custom null value**, **Test direction**, and the panels by `Region`. |
| Horizontal Box-Violin Comparison | [Distributions][distributions] | Set the dependent variable to `Turnaround hours` and the grouping variable to `Workflow`. Toggle **Reference value line** at 30 hours. It marks a value on the horizontal axis while the test compares the workflows. |
| Hull Plot | [Scatter and correlations][relationships] | Set X to `Marker score`, Y to `Specimen volume`, and the grouping variable to `Workflow`. Try a different **Hull shape** value and compare how tightly the outline follows the points. |
| Line Chart | [Long-format trajectories][longitudinal] | Set the **Y-axis Variable** to `Score` and **Group By** to `Workflow`. The lines join group means. With categorical `Visit` on the X-axis, **Confidence intervals** shows a pointwise interval at each visit. With numeric `Week`, the shaded band describes a fitted linear trend. Toggle **Reference line** to show the fictional score reference of 50. |
| Lollipop Chart | [Laboratory benchmarks][benchmark] | Set the dependent variable to `Turnaround hours` and the grouping variable to `Laboratory`. Inspect **Data aggregation** (median), **Sort order**, and **Conditional coloring** at the fictional 30-hour threshold. Switch aggregation to mean and see whether the ranking changes. |
| Pie Charts | [Categorical displays][counts] and [Sparse tables][sparse] | In the first workbook, **Expected proportions** gives the one-way test its null distribution and the donut displays the same totals. In the sparse workbook, set **Split By** to `Laboratory site`. Compare the site panel that displays Pearson's chi-square with the sparse panel that displays Fisher's exact test. |
| Raincloud Plot | [Distributions][distributions] | Set the dependent variable to `Turnaround hours` and the grouping variable to `Workflow`. Toggle **Half-violin (density)**, **Box plot**, and **Data points** under **Plot Components** to see what information each layer adds. |
| Scatter Plot | [Scatter and correlations][relationships] | Set X to `Marker score` and Y to `Specimen volume`. Explore **Marginal Histograms** on the main plot and the separate **Plot with Aesthetics** colored by `Workflow`. The companion plot has its own marginal distribution control. |
| Segmented Total Bar Charts | [Categorical displays][counts] | Assign `Workflow` to the category, `Count` to the value, and `Outcome` to the segment. Keep **Value variable counts cases** selected for the chi-square test. Toggle **Percentages** and **Raw counts** to compare each workflow's composition and totals. |
| Waffle Charts | [Categorical displays][counts] | Set `Outcome` as **Groups**, `Workflow` as **Facet By**, and `Count` as **Counts**. Change **Number of rows** and compare the grid with the counts and percentages in the summary. |

[distributions]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv
[independent-methods]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_independent_methods.omv
[relationships]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_relationships.omv
[automatic-designs]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_automatic_designs.omv
[repeated]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_repeated_measurements.omv
[longitudinal]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_longitudinal.omv
[counts]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_category_counts.omv
[sparse]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_sparse_tables.omv
[paired]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_paired_categories.omv
[benchmark]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_lab_benchmark.omv
[network]: https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_transfer_network.omv
