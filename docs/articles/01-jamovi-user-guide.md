# jamovi User Guide for jjstatsplot

## A Clinician’s Guide to Statistical Visualization in jamovi

This guide introduces statistical visualization in jamovi using
**jjstatsplot** (a module in the ClinicoPath project). jamovi provides a
point-and-click spreadsheet interface that updates statistical figures
and diagnostic notices in real time as you adjust options.

### Installation in jamovi

1.  Open **jamovi** (\>= 2.7.27).
2.  Click the **Modules** button (`+`) in the top-right corner of the
    ribbon.
3.  Select **jamovi library**.
4.  Search for **jjstatsplot** and click **Install**.
5.  Once installed, the **JJStatsPlot** icon appears in the main
    analysis ribbon.

### Practice with the Data Library

Choose **Open → Data Library → jjstatsplot**. Open a workbook and click
a saved result to inspect the assigned variables and settings. Change
one option at a time and use **Save As** to keep your own copy. [Guided
workbook
index](https://github.com/sbalci/jjstatsplot/blob/master/GUI_EXAMPLES.md)

### Complete Clinical Walkthrough

#### Clinical Scenario

Using the bundled `histopathology` dataset (also available as an example
`.omv` workbook `histopathologyGraphsPlots.omv` inside the module), we
can practice answering this descriptive research question:

> **Does patient age differ across tumor grade levels (`Grade_Level`:
> low, moderate, high)?**

#### Step 1: Open the Example Dataset in jamovi

1.  Open the menu (☰) in the top-left corner and choose **Open -\> Data
    Library -\> jjstatsplot**.
2.  Open **histopathology including analysis** (the
    `histopathologyGraphsPlots.omv` workbook; or load your own `.csv`,
    `.xlsx`, or `.omv` file).
3.  Verify that continuous variables (`Age`, `OverallTime`,
    `MeasurementA`) have the **Continuous** (ruler) measure type and
    categorical variables (`Group`, `Grade_Level`, `Sex`, `LVI`) have
    the **Nominal** or **Ordinal** measure type.

#### Step 2: Run a Between-Groups Box-Violin Comparison

1.  On the main ribbon, click **JJStatsPlot -\> Categorical vs
    Continuous -\> Box-Violin Plots to Compare Between Groups**.
2.  Drag `Age` into **Dependent Variables**.
3.  Drag `Grade_Level` into **Grouping Variable**.
4.  Under **Statistical Analysis**, select the test paradigm:
    - **Parametric** (Welch’s one-way ANOVA by default, or Fisher’s
      ANOVA if equal variances are assumed)
    - **Nonparametric** (Kruskal-Wallis omnibus test with Dunn pairwise
      comparisons)
    - **Robust** (heteroscedastic trimmed-means ANOVA with trimmed-mean
      pairwise comparisons)
    - **Bayesian** (Bayesian one-way ANOVA with Bayes factor and
      Bayesian $`R^2`$)
5.  Under **Pairwise Comparisons**, enable pairwise comparisons. For the
    parametric three-group comparison, the plot uses Games–Howell. The
    adjustment selector applies to methods that support a separate
    adjustment.

#### Equivalent R Call (Syntax Mode)

You can inspect or reproduce the exact jamovi call by turning on
**Syntax Mode** in jamovi’s top-right menu (`⋮ -> Syntax mode`):

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"Age"``,`\
`  group ``=`` ``"Grade_Level"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  padjustmethod ``=`` ``"holm"``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Patient Age Across Tumor Grade Levels"``,`\
`  xtitle ``=`` ``"Tumor Grade"``,`\
`  ytitle ``=`` ``"Age (years)"`\
`)`

#### Step 3: Interpreting Output & Notices

- **Plot Elements**: The violin shows the kernel density distribution,
  the embedded boxplot summarizes the median and interquartile range
  (IQR), raw jittered points show individual observations, and, when
  **Centrality markers** is enabled, a marker displays the group mean
  (or median/trimmed mean/MAP estimate depending on the centrality
  type).
- **Subtitle Statistics**: When **Statistical results**
  (`resultssubtitle`, under Annotations and Guides) is enabled, the
  subtitle reports the omnibus test statistic, degrees of freedom,
  $`p`$-value, effect size ($`\hat{\omega}_p^2`$ / $`\hat{\eta}_p^2`$ /
  $`\hat{\varepsilon}^2`$ / $`\hat{\xi}`$ / $`R^2_{\text{Bayes}}`$) with
  its confidence or credible interval, and complete-case sample size. A
  non-significant omnibus test gives insufficient evidence for a
  difference under the stated test. Use a prespecified clinical
  difference and its interval to assess practical importance.
- **Reproducibility Caption**: Whenever resampling or Bayesian
  estimation affects displayed numbers, the plot caption prints
  `Random seed: <N>` so colleagues can reproduce the calculation with
  the same data, settings, and software versions.
- **Notices Panel**: Any missing-data exclusions, small group sizes, or
  statistical assumption caveats are reported directly in the notices
  panel above or below the plot.

#### Step 4: Exporting Publication-Ready Figures

1.  Right-click any plot in the jamovi Results pane and choose **Image
    -\> Export…**.
2.  Choose **SVG** or **PDF** for vector publication figures, or **PNG**
    at 300+ DPI for slides and manuscripts.
3.  Adjust plot width and height inside the analysis **Plot Dimensions**
    options if labels need more room.

### Getting Help

- **Module website**: <https://www.serdarbalci.com/jjstatsplot/>
- **Upstream `ggstatsplot` docs**:
  <https://www.indrapatil.com/ggstatsplot/>
- **jamovi community forum**: <https://forum.jamovi.org>
- **Bug reports & feature requests**:
  <https://github.com/sbalci/ClinicoPathJamoviModule/issues>
