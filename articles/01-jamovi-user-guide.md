# jamovi User Guide for jjstatsplot

## A Clinician’s Guide to Statistical Visualization in jamovi

This guide introduces statistical visualization in jamovi using
**jjstatsplot** (a module in the ClinicoPath project). jamovi provides a
point-and-click spreadsheet interface that updates statistical figures
and diagnostic notices in real time as you adjust options.

### Installation in jamovi

1.  Open **jamovi** (\>= 28.0.0).
2.  Click the **Modules** button (`+`) in the top-right corner of the
    ribbon.
3.  Select **jamovi library**.
4.  Search for **jjstatsplot** and click **Install**.
5.  Once installed, the **JJStatsPlot** icon appears in the main
    analysis ribbon.

### Practice with the Data Library

Choose **Open → Data Library → jjstatsplot**. Open a workbook and
double-click a saved result to inspect the assigned variables and
settings. Change one option at a time and use **Save As** to keep your
own copy. [Guided workbook
index](https://github.com/sbalci/jjstatsplot/blob/master/GUI_EXAMPLES.md)

### Complete Clinical Walkthrough

#### Clinical Scenario

Use the bundled `histopathology` data to explore this question in the
teaching sample.

> **Does patient age differ across tumor grade levels (`Grade`, coded 1,
> 2 and 3)?**

#### Step 1: Open the Example Dataset in jamovi

1.  Open the menu (☰) in the top-left corner and choose **Open -\> Data
    Library -\> jjstatsplot**.
2.  Open **Histopathology graph examples**
    (`histopathologyGraphsPlots.omv`). For the guided synthetic
    independent-group examples, open **Independent groups with skew and
    outliers**.
3.  Verify that continuous variables (`Age`, `OverallTime`,
    `MeasurementA`) have the **Continuous** (ruler) measure type and
    categorical variables (`Group`, `Grade`, `Sex`, `LVI`) have the
    **Nominal** or **Ordinal** measure type.

Double-click **Age by histologic grade with pairwise tests**. Check that
74, 75 and 99 ages contribute to grades 1, 2 and 3, respectively. The
separate field `Grade_Level` assigns different groups. Changing to that
field changes the question.

#### Step 2: Run a Between-Groups Box-Violin Comparison

1.  On the main ribbon, click **JJStatsPlot -\> Categorical vs
    Continuous -\> Box-Violin Plots to Compare Between Groups**.
2.  Drag `Age` into **Dependent Variables**.
3.  Drag `Grade` into **Grouping Variable**.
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
    adjustment. If you compare several outcomes or split the data into
    panels, identify which tests belong to the same family before
    interpreting the p-values.

#### Reproduce the comparison in R

The example below adds axis labels. For the exact settings in the
workbook, turn on **Syntax Mode** in jamovi’s top-right menu.

``` r

data("histopathology", package = "jjstatsplot")

histopathology$Grade <- factor(histopathology$Grade)
table(histopathology$Grade[!is.na(histopathology$Age)])

jjbetweenstats(
  data = histopathology,
  dep = "Age",
  group = "Grade",
  typestatistics = "parametric",
  pairwisecomparisons = TRUE,
  padjustmethod = "holm",
  resultssubtitle = TRUE,
  mytitle = "Patient Age Across Tumor Grade Levels",
  xtitle = "Tumor Grade",
  ytitle = "Age (years)"
)
```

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
- **Notices Panel**: Review any warnings and check the included group
  sizes against the source data. The observed association alone cannot
  establish that grade causes an age difference.

#### Step 4: Exporting Publication-Ready Figures

1.  Right-click any plot in the jamovi Results pane and choose **Image
    -\> Export…**.
2.  Choose **SVG** or **PDF** for vector publication figures, or **PNG**
    at 300+ DPI for slides and manuscripts.
3.  Adjust plot width and height inside the analysis **Plot Dimensions**
    options if labels need more room.

### Before reporting results from clinical data

Check the sampling unit and the case counts after filtering. Two
readings of the same specimen require pairing. Several specimens from
one patient can still be dependent. A point or line in a figure does not
account for this dependence by itself. The **Lines** menu summarizes
trends under its stated model assumptions, while Advanced Raincloud can
connect subject IDs and summarize observed changes. For a fixed
follow-up estimand, restrict the comparison to the intended baseline and
follow-up and report the number of complete pairs.

Identify the comparison and units in any caption or report. Separate
observed differences from claims about diagnostic performance or
treatment effects. An odds ratio depends on the outcome and reference
categories. A correlation between assays addresses association. Use an
agreement analysis to evaluate interchangeability. Keep outcome,
category, and reference labels with exported figures and report any
exclusions, multiplicity adjustments, and user-supplied clinical
cutoffs. [Bland and Altman on method
agreement](https://pubmed.ncbi.nlm.nih.gov/2868172/)

### Getting Help

- **Module website**: <https://www.serdarbalci.com/jjstatsplot/>
- **Upstream `ggstatsplot` docs**:
  <https://www.indrapatil.com/ggstatsplot/>
- **jamovi community forum**: <https://forum.jamovi.org>
- **Bug reports & feature requests**:
  <https://github.com/sbalci/ClinicoPathJamoviModule/issues>
