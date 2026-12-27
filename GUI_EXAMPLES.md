# Guided jamovi workbooks

In jamovi with jjstatsplot installed, open **File → Open → Data
Library** and search for the workbook title below. The links open each
`.omv` on GitHub, where you can download it and open it directly in
jamovi. Double-click a result to open its settings, then expand the
section with the option you want to change. The note at the top of each
workbook explains the data layout and the saved analyses. Save a copy
before experimenting.

## Start with one question

The 12 files contain 50 saved analyses across 19 tools. The workbook
titles below match the Data Library. Start with a copy so you can
compare your changes with the saved results.

| Change one setting | What to check |
|----|----|
| In [Paired readings](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_paired_categories.omv), compare the bar with the grouped pie. | Both use `Specimens` as counts and the same two labels. The bar rounds the statistic to two decimals and the pie uses four. Both analyze 80 pairs and use 18 switches. |
| In [Distributions](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv), compare the last histogram ridges with density ridges. | The histogram uses `binwidth = 0` for automatic width, about 2.66 hours here. Try 4 hours. Each workflow still has 40 observations. |
| In [Scatter and correlations](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_relationships.omv), compare the two zero-order matrices. | Pearson uses the values and Spearman uses their ranks. Both use the same three variables, complete rows and Holm adjustment. The partial matrix changes several settings at once. |
| In [Workflow transfer network](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_transfer_network.omv), compare the two diagrams. | The second uses alphabetical order and fixed node size. Both retain 12 directed links and 134 transfers. In each summary, Review has degree 7 and weighted strength 61. |
| In [Long-format trajectories](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_longitudinal.omv), increase the response threshold from 10% to 15%. | The number meeting the rule can fall. The 84 paired changes and their mean of +6.73 points stay the same. Restore 10% to recover 52 of 84. Remove Score, check that the old report clears, then restore Score and verify the result. |

## Check a result after changing a setting

- In [Scatter and
  correlations](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_relationships.omv),
  open a copy of the partial matrix. Remove controls one at a time and
  check the method and number of complete rows. A reduction to two
  usable variables gives a zero-order result. Compare the same rows if
  you change the missing-data option.
- In [Laboratory
  benchmarks](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_lab_benchmark.omv),
  switch the Dot Chart to the nonparametric analysis. Each point now
  represents a laboratory median. A median equal to the reference
  remains visible but contributes no signed rank. Compare the group
  count with the number of nonzero differences.
- In [Sparse categorical
  tables](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_sparse_tables.omv),
  enable the summary of the segmented chart. The stratified test uses an
  approximation. Inspect the warning and each site’s exact test before
  copying the conclusion. A site result addresses a different question
  from a common association across sites.
- In [Long-format
  trajectories](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_longitudinal.omv),
  check that the order in the categorical chart matches the order of the
  visit levels. The numeric chart uses the actual time gaps.

## Choose a workbook

| Workbook | Saved analyses and options |
|----|----|
| [Distributions and independent groups](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv) | Compare a descriptive histogram with a one-sided one-sample test against 30 hours. Inspect bin width, split panels, density, Q–Q and ECDF. Explore Games–Howell brackets, a horizontal comparison with a reference line, and Automatic Plot Selection. Compare the native Ridge and Raincloud test tables and their Holm adjustments. |
| [Independent groups with skew and outliers](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_independent_methods.omv) | Compare Welch, Mann–Whitney, and Yuen tests on the same 44 specimens, including two delayed by repeat testing. In Raincloud, compare the two workflow means with Welch’s t-test and read Cohen’s d in the native test table. |
| [Scatter plots and correlation matrices](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_relationships.omv) | Add marginal histograms to a scatter plot. Compare zero-order Pearson and Spearman matrices with a 20% Winsorized partial matrix and see how a sparse variable can drop out. Inspect group hulls and their concavity. |
| [Automatic Plot Selection by data type and design](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_automatic_designs.omv) | Use one dataset of 144 slides to explore a split scatter plot, a horizontal group comparison, and a bar chart. Compare detailed and simplified flow diagrams of the same paired quality-control ratings. |
| [Paired and repeated measurements](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_repeated_measurements.omv) | Use one row per specimen. Compare two visits with paired mean changes and three visits with Friedman tests, Holm-adjusted pairwise comparisons and bootstrap median changes. |
| [Long-format trajectories and changes](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_longitudinal.omv) | Use one row per specimen and visit. Connect observations by specimen ID. Compare pooled and workflow-specific changes from baseline using a fictional responder threshold. Compare the visit-specific mean intervals with weekly means drawn without a fitted band. |
| [Categorical displays with frequency counts](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_category_counts.omv) | Compare bar, pie, donut, segmented bar and waffle plots of the same frequency data. Read the count and percentage columns in the native Segmented Total Bar tables. Compare the expected weights `1,1,1` with `1,1,98`. Check the warning for two expected counts of 1.38 before restoring equal thirds. |
| [Sparse categorical tables by laboratory site](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_sparse_tables.omv) | Compare pooled and site-specific displays of repeat-stain counts. Inspect the balloon plot and use the Segmented Total Bar test table to compare stratified, Pearson and Fisher results. |
| [Paired categorical readings](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_paired_categories.omv) | Set the initial and repeat readings and frequency counts. Compare the two directions of change in the bar and pie charts. |
| [Laboratory benchmarks and ranked summaries](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_lab_benchmark.omv) | Compare equally weighted laboratory means with a fictional benchmark and inspect the weighted sensitivity table. Compare the lollipop rankings of means and medians at the same threshold. |
| [Workflow transfer network](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_transfer_network.omv) | Set source, target and transfer counts for a directed arc diagram. Compare degree with betweenness and see how connection strength differs from path distance. |
| [Histopathology graph examples](https://github.com/sbalci/jjstatsplot/blob/master/data/histopathologyGraphsPlots.omv) | Revisit the legacy dataset with saved examples of histograms, correlations, scatter, horizontal comparison, paired measurements, independent groups, pie, bar and automatic plots. |

The teaching data and thresholds are fictional. In the legacy workbook,
the grade comparisons use `Grade` (1, 2, 3). The similarly named
`Grade_Level` assigns different groups. The independent-group examples
use one observation per case. The repeated examples preserve the pairing
through either columns on the same row or a specimen ID. In the
frequency examples, the count column has the **Continuous** measure type
and contains whole-number case counts.

Use these workbooks to compare methods and practice reading sample
sizes, references, and uncertainty. Keep the initial and follow-up
measurements paired when changing a repeated analysis. A result from a
single workbook is an illustration of that configuration and its data,
so check the assumptions for your own study separately.

## Use the native result tables

1.  In [Distributions and independent
    groups](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv),
    open **Horizontal rainclouds by workflow** and expand **Statistical
    Analysis**. **Summary statistics**, **Test for normality**, and
    **Group comparison test** each display a table. **Comparison
    method** is **Welch’s ANOVA**. **Pairwise comparisons (p-value
    adjustment)** is **Holm**, which displays the **Pairwise
    Comparisons** table with adjusted p-values. Try **None** to hide the
    pairwise table, then restore **Holm**.
2.  Open a table’s context menu and choose **Copy** to paste its grid
    into a spreadsheet or document. Read the column headings and
    footnotes before using the numbers. A blank cell can mark an
    inapplicable statistic. In [Sparse categorical
    tables](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_sparse_tables.omv),
    for example, the Fisher rows leave Cramér’s V blank.
3.  Compare the integer counts, numeric values, percentages, and text
    columns where they appear. In [Categorical
    displays](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_category_counts.omv),
    **Composition Analysis** shows category counts and proportions. In
    [Long-format
    trajectories](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_longitudinal.omv)
    and [Laboratory
    benchmarks](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_lab_benchmark.omv),
    **Data Summary** puts counts and numeric summaries in separate
    columns.

## Find an analysis

| Analysis | Workbook | Variables and settings to inspect |
|----|----|----|
| Advanced Raincloud Plot | [Long-format trajectories](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_longitudinal.omv) | Assign `Score` to **Y-Axis Variable (Continuous)**, `Visit` to **X-Axis Variable (Groups)**, `Specimen` to **Longitudinal ID**, and `Workflow` to **Fill Variable**. **Longitudinal connections** tracks the same specimen and **Sample sizes** labels groups on the plot. Under **Longitudinal Change Analysis**, inspect **Baseline group identifier** (`Baseline`) and the fictional **Response threshold (%)** (`10`). In **Change Score Summary** and **Response Categories**, compare **All** with the workflow rows. The paired change uses each specimen’s last available visit after baseline in the **Visit** level order. Read the reported visit and denominator alongside the change. The response categories describe changes in the teaching scores. |
| Advanced Ridge Plot | [Distributions](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv) | Set **X Variable** to `Turnaround hours` and **Y Variable** to `Workflow`. Under **Statistical Analysis**, inspect **Statistics**, **Statistical test** (**Parametric**) and **P-value adjustment** (**Holm**). Compare the **Statistical Tests** table with the densities. Under **Advanced Features**, toggle **Quantile lines** and **Data points** to compare the density with the observations. |
| Arc Diagram | [Workflow transfer network](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_transfer_network.omv) | Assign `Source`, `Target`, `Transfers`, and `Source phase` to **Source node**, **Target node**, **Edge weight**, and **Node categories**. The example treats counts as connection strength. Compare degree and betweenness under **Network statistics**. In this example **By degree** scales the nodes by weighted connectivity. Compare **Fixed** with **Node order** set to **By name**. |
| Automatic Plot Selection | [Distributions](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv) and [Automatic plots](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_automatic_designs.omv) | The distributions workbook uses a continuous outcome and a grouping category to produce a violin plot. In the slide workbook, inspect the complete rows in eligible **Split By (Optional)** panels for `Focus score` by `Scan minutes` across `Site`. Compare the two saved alluvial diagrams using `Review QC rating` and `Initial QC rating` as paired columns. Both use **Repeated Measures (Within-Subjects)** under **Study design**. **Alluvial plot style** switches between **Detailed flow diagram** and **Simplified flow diagram**. Both layouts describe the same transitions. |
| Bar Charts | [Categorical displays](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_category_counts.omv), [Paired readings](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_paired_categories.omv), and [Sparse tables](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_sparse_tables.omv) | Assign **Frequency Counts** and compare count and percentage labels with **Bar label type**. The paired workbook uses **Paired/matched data (McNemar’s test)**. The sparse workbook uses **Subgroup Analysis** by `Laboratory site` and adds a balloon plot. Central uses Pearson’s chi-square and Satellite uses Fisher’s exact test. Compare the bar counts with the pie percentages, keeping each review route as its own denominator. |
| Box-Violin Plots to Compare Between Groups | [Distributions](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv) and [Independent methods](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_independent_methods.omv) | Assign the measurements to **Dependent Variables** and `Workflow` to **Grouping Variable**. The distributions workbook shows Welch tests, Games–Howell brackets, and manual Holm guidance across two outcomes. In the independent methods workbook change **Centrality type** and **Statistical approach** separately to see which affects the test. |
| Box-Violin Plots to Compare Within Groups | [Paired and repeated measurements](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_repeated_measurements.omv) | Match `Baseline`, `Week 4`, and optionally `Week 8` to the measurement slots. Under **Paired Changes**, compare a paired mean change and its t interval with a paired median change and its bootstrap interval. The three-visit example also displays Friedman and Holm-adjusted pairwise tests. |
| Correlation Matrix | [Scatter and correlations](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_relationships.omv) | Place the continuous measurements under **Dependent Variables**. Compare the Pearson and Spearman matrices with the **Robust** matrix with **Partial correlations** enabled. Inspect which pairs have estimates and what happens to `Sparse score` after Winsorizing. |
| Dot Chart (Summary vs Reference Value) | [Laboratory benchmarks](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_lab_benchmark.omv) | Use `Turnaround hours` as **Measurement**, `Laboratory` as **Groups (One Point Each)**, and 30 as **Reference value**. The one-sample test gives each laboratory mean equal weight. Inspect **Weighted sensitivity table** to compare with caseload and precision weighting. |
| Histogram | [Distributions](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv) | Put `Turnaround hours` in **Variables**. In the descriptive example change **Bin width** and examine **Distribution diagnostics**. In the one-sample example inspect **Custom null value**, **Test direction**, and the panels by `Region`. |
| Horizontal Box-Violin Comparison | [Distributions](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv) | Set the dependent variable to `Turnaround hours` and the grouping variable to `Workflow`. Toggle **Reference value line** at 30 hours. It marks a value on the horizontal axis while the test compares the workflows. |
| Hull Plot | [Scatter and correlations](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_relationships.omv) | Set X to `Marker score`, Y to `Specimen volume`, and the grouping variable to `Workflow`. Try a different **Hull shape** value and compare how tightly the outline follows the points. |
| Line Chart | [Long-format trajectories](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_longitudinal.omv) | Set **Y-axis Variable (Outcome)** to `Score` and **Group By (Optional)** to `Workflow`. The lines join group means. With categorical `Visit` on the X-axis, **Confidence intervals** shows a pointwise mean interval at each visit with enough observations. With numeric `Week`, **Confidence intervals** is off because the fitted trend band assumes independent rows. Inspect the native **Data Summary** in each example. **Linear trend analysis** is off in both examples. Use these figures to describe the repeated observations. **Reference line** marks a fictional score of 50. |
| Lollipop Chart | [Laboratory benchmarks](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_lab_benchmark.omv) | Use `Turnaround hours` by `Laboratory`. Open **Ranked laboratory medians** and **Ranked laboratory means for comparison**. Compare **Data aggregation**, **Sort order**, and the native **Data Summary**. Match **Chart orientation** to compare the layouts directly. **Conditional coloring** applies the fictional 30-hour threshold to the selected group summary. |
| Pie Charts | [Categorical displays](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_category_counts.omv), [Paired readings](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_paired_categories.omv) and [Sparse tables](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_sparse_tables.omv) | In [Paired readings](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_paired_categories.omv), check **Paired/matched data (McNemar’s test)** and `Specimens` as **Frequency Counts**. The grouped pie conditions on Repeat reading. In [Categorical displays](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_category_counts.omv), **Expected proportions** sets the one-way null and the donut shows the same totals. In the sparse workbook, set **Split By** to `Laboratory site`. Compare the site panel that displays Pearson’s chi-square with the sparse panel that displays Fisher’s exact test. |
| Raincloud Plot | [Distributions](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_distributions.omv) and [Independent methods](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_independent_methods.omv) | Use `Turnaround hours` by `Workflow`. The three-group example saves **Welch’s ANOVA** with **Holm** and all four native statistics tables. Open **Raincloud comparison with Cohen’s d** in the two-group workbook and inspect **Comparison method** (**Welch’s t-test**) and **Effect size (2 groups)**. Read the Welch’s t-test and Cohen’s d in **Group Comparison Test**. Use **Half-violin (density)**, **Box plot**, and **Data points** under **Plot Components** to compare the display layers. |
| Scatter Plot | [Scatter and correlations](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_relationships.omv) | Set X to `Marker score` and Y to `Specimen volume`. Explore **Marginal Histograms** on the main plot and the separate **Plot with Aesthetics** colored by `Workflow`. The companion plot has its own marginal distribution control. |
| Segmented Total Bar Charts | [Categorical displays](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_category_counts.omv) and [Sparse categorical tables](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_sparse_tables.omv) | In the first workbook, assign `Workflow` to the category, `Count` to the value, and `Outcome` to the segment. Keep **Value variable counts cases** selected to interpret the counts and run the test. Toggle **Percentages** and **Raw counts** to compare the composition and totals. In **Stratified proportions with exact tests**, assign `Review route` to the category, `Count` to the value, `Repeat stain` to the segment, and `Laboratory site` to **Panel Variable (Optional)**. **Chi-square test** and **Fisher’s exact test (for sparse counts)** are enabled. The native **Statistical Tests** table gives the site-stratified Cochran–Mantel–Haenszel test and the Pearson and Fisher rows for each site. At Satellite the repeat rates are 3/7 and 1/22. The conditional odds ratio compares No versus Yes for Extra versus Routine. Read the pie subtitle for the lower limit near 0.0012. Fisher’s two-sided p-value near 0.034 and the central interval spanning 1 use different tail conventions. |
| Waffle Charts | [Categorical displays](https://github.com/sbalci/jjstatsplot/blob/master/data/jjstatsplot_category_counts.omv) | Set `Outcome` as **Groups**, `Workflow` as **Facet By**, and `Count` as **Counts**. Change **Number of rows** and compare the grid with the counts and percentages in the summary. |
