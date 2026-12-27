# jjstatsplot

Explore distributions, compare groups and follow repeated measurements
in jamovi. Start with a saved example in the Data Library or reproduce
it in R.

[![R-CMD-check](https://github.com/sbalci/jjstatsplot/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/sbalci/jjstatsplot/actions/workflows/R-CMD-check.yaml)
[![jamovi](https://img.shields.io/badge/jamovi-module-blue)](https://www.jamovi.org)
[![ggstatsplot-wrapper](https://img.shields.io/badge/ggstatsplot-wrapper-orange)](https://www.indrapatil.com/ggstatsplot/)
[![License: GPL (\>=
2)](https://img.shields.io/badge/license-GPL%20(%3E=%202)-blue.svg)](https://www.gnu.org/licenses/gpl-2.0.html)
[![Documentation](https://img.shields.io/badge/docs-pkgdown-blue.svg)](https://www.serdarbalci.com/jjstatsplot/)

## What the module does

**jjstatsplot** brings
[ggstatsplot](https://www.indrapatil.com/ggstatsplot/) and other R
plotting tools to [jamovi](https://www.jamovi.org). Depending on the
analysis and settings, the results can include hypothesis tests, effect
sizes, uncertainty intervals, sample sizes, and distribution
diagnostics.

The **19 analyses** cover distributions, independent and paired
comparisons, association, composition, trends, and networks.

------------------------------------------------------------------------

## Find an analysis

All analyses are in the **JJStatsPlot** menu of jamovi, under the
submenu shown below.

| Menu (JJStatsPlot →) | Analysis | Function | Statistical details |
|:---|:---|:---|:---|
| **Distribution** | **Histogram** | `jjhistostats` | Distribution histogram with an optional one-sample location test against a test value (Student’s t, Wilcoxon signed-rank, trimmed-mean bootstrap, or Bayesian t), centrality line, density overlay, and Q-Q/ECDF diagnostics. |
| **Distribution** | **Advanced Ridge Plot** | `jjridges` | Staggered multi-group density ridges (joyplots) for comparing biomarker distribution shifts across stages or cohorts, with optional pairwise tests and effect sizes. |
| **Distribution** | **Waffle Charts** | `jwaffle` | Approximate category proportions with an optional split. In a 100-square grid each square represents one percentage point. |
| **Continuous vs Continuous** | **Scatter Plot** | `jjscatterstats` | Pairwise association with Pearson, Spearman, robust (Winsorized) or Bayesian correlation, regression fits, and marginal distribution plots. |
| **Continuous vs Continuous** | **Correlation Matrix** | `jjcorrmat` | Zero-order and partial correlations with optional multiplicity adjustment and significance cross-outs for frequentist methods. |
| **Continuous vs Continuous** | **Hull Plot** | `hullplot` | Bivariate scatter with polygonal hulls and optional data ellipses for analyst-supplied groups. These overlays describe the observed spread. |
| **Categorical vs Continuous** | **Box-Violin Plots to Compare Between Groups** | `jjbetweenstats` | Independent-groups comparison with violin plots, boxplots and raw data points: Welch/Student t-test or ANOVA, Mann-Whitney/Kruskal-Wallis, Yuen trimmed-means, or Bayesian tests, pairwise post-hoc tests, and effect sizes. |
| **Categorical vs Continuous** | **Box-Violin Plots to Compare Within Groups** | `jjwithinstats` | Repeated measurements (2–4 time points or conditions): paired t-test/repeated-measures ANOVA, Wilcoxon signed-rank/Friedman, trimmed-means, or Bayesian tests with paired trajectory lines. |
| **Categorical vs Continuous** | **Horizontal Box-Violin Comparison** | `jjdotplotstats` | Horizontal box-violin comparison of a continuous variable across groups with parametric, nonparametric, robust, and Bayesian statistics. |
| **Categorical vs Continuous** | **Dot Chart (Summary vs Reference Value)** | `jjdotchart` | Cleveland-style dot charts of group summaries (mean, median, trimmed mean or kernel mode) using Student-t, bootstrap, or approximate trimmed-mean intervals (trimse) and a test across equally weighted group summaries against a reference value when estimable. |
| **Categorical vs Continuous** | **Lollipop Chart** | `lollipop` | Rank individual values or group means, medians and totals. The chart is descriptive. |
| **Categorical vs Continuous** | **Raincloud Plot** | `raincloud` | Integrated distribution display combining raw points, boxplot summary, and half-violin cloud, with optional normality, variance (Brown-Forsythe) and group-comparison tests. |
| **Categorical vs Continuous** | **Advanced Raincloud Plot** | `advancedraincloud` | Enhanced raincloud plot supporting longitudinal (subject-linked) data, clinical cutoffs, reference ranges, MCID bands, effect sizes, and change scores. |
| **Categorical vs Categorical** | **Bar Charts** | `jjbarstats` | Stacked bar charts with Pearson’s chi-squared test and Cramér’s V, Fisher’s exact test on eligible sparse 2×2 tables, McNemar’s test for paired binary data, or a Bayesian contingency analysis. Check the test named in each split panel. |
| **Categorical vs Categorical** | **Pie Charts** | `jjpiestats` | Proportions with optional goodness-of-fit, independence, paired McNemar, or Bayesian analysis. |
| **Categorical vs Categorical** | **Segmented Total Bar Charts** | `jjsegmentedtotalbar` | 100% stacked bars of segment composition within each category, with optional chi-squared/Fisher’s exact tests and standardized residuals. |
| **Network** | **Arc Diagram** | `jjarcdiagram` | Network arc diagrams displaying connections and their strength between discrete entities (genes, patients, comorbidities), with network statistics. |
| **Lines** | **Line Chart** | `linechart` | Trends over numeric, categorical or R `Date`/`POSIXct` x-values, with optional confidence bands and trend summaries. Trend inference assumes independent rows. |
| **All-In-One** | **Automatic Plot Selection** | `statsplot2` | Routes by the measure type (Continuous variables are analysed as continuous; Nominal and Ordinal variables as categories) and the user-selected design. Set the measure type of coded categories before running it, and check that the resulting method answers your research question. |

## Practice with the jamovi workbooks

Open **File → Open → Data Library → jjstatsplot**. The 12 workbooks
contain 50 saved analyses covering all 19 tools. Double-click a result
to open its settings. Change one option at a time and use **Save As** to
keep a separate copy. The [workbook
index](https://www.serdarbalci.com/jjstatsplot/GUI_EXAMPLES.md) lists
the variables and settings for every tool.

| Question | Workbook | First check |
|----|----|----|
| Do long delays change the group comparison? | Independent groups with skew and outliers | Compare Welch, Mann–Whitney and Yuen on the same 44 specimens. Only the last test compares trimmed means. |
| How many pairs changed? | Paired categorical readings | Compare McNemar’s test on the bar and pie charts. Four rows represent 80 pairs, of which 18 are discordant. |
| What is the denominator? | Categorical displays with frequency counts | Assign Count. Nine rows represent 138 specimens. The digital workflow has 36 complete cases out of 48. |
| How do visits relate to specimens? | Long-format trajectories and changes | Follow 84 IDs across 252 rows. The 52 meeting the example threshold are already included in the 78 increases. |

## Checks before reporting

- Check the plotted sample against the analysis sample. Scatter Plot
  keeps complete X and Y pairs when optional Shape, Size or Alpha
  (opacity) data are incomplete. Hull Plot reports any exclusions from
  its display.
- Check visit order and subject IDs. Automatic Plot Selection stops if
  all usable observations for a recorded visit disappear.
- Compare denominators before comparing charts. With **Subgroup
  Analysis** assigned in Bar Charts, a missing subgroup label excludes a
  row everywhere. With **Split By** assigned in Pie Charts, a missing
  split label excludes the row from panels only.
- For a goodness-of-fit test, multiply each expected proportion by the
  panel total. A sparse expected count can make the Pearson
  approximation unreliable even when the association test is well
  supported.
- For two continuous variables in Automatic Plot Selection,
  **Nonparametric** uses ranks and **Robust** uses 20% Winsorized
  Pearson correlation. The robust test and its percentile bootstrap
  interval use different methods and can disagree near a threshold.
- Check within-group variation before interpreting a parametric
  comparison. If every group is constant, use the displayed
  distributions and investigate the data source.
- In Bayesian analyses distinguish the reference value, group summary
  and posterior interval. Dot Chart uses empirical kernel modes. It
  withholds the affected benchmark when distinct peaks tie.

### Three settings worth checking

| Setting | Check before copying a result |
|----|----|
| **Partial correlations** | Count the remaining controls. A constant control supplies no adjustment. With none left, the result is a zero-order correlation on the retained rows. |
| **Proportion test** | Identify the reference percentages and the group being tested. Two groups can both differ from a 50/50 split and still have identical proportions. |
| **Confidence intervals** in Line Chart | Read the notice for each series. A fitted curve can be available even when its interval cannot be calculated. |

After changing an input, resolve any validation error before exporting.
Recheck the sample size, method and interval against the current
selections.

The [worked
examples](https://github.com/sbalci/jjstatsplot/blob/master/vignettes/00-guided-workbooks.Rmd)
show how to check the counts and reproduce selected tests in R.

## Reproduce the analysis

Use jamovi’s **Syntax Mode** to inspect the R call. Record the module
version, variable roles, filters, statistical approach, and seed when
the output uses resampling or posterior sampling.

## Interpret statistical and clinical results

- Identify the unit of analysis before you choose a test. For repeated
  measurements in separate columns, use the within-group comparison and
  keep one row per subject or specimen. Advanced Raincloud uses a
  subject ID to link long-format observations. Its change summary uses
  the last available eligible visit after baseline in the selected visit
  order. Use a common planned follow-up when that is your study
  endpoint.
- Enter frequency counts only when each row represents a defined number
  of independent cases or matched pairs. Split panels analyze their own
  subsets. A difference between subgroup p-values does not test whether
  effects differ between groups. Read the sample sizes and missing-data
  notices alongside the results.
- Interpret the estimate and uncertainty in their units and study
  context. Statistical significance establishes neither clinical
  importance nor treatment benefit. A correlation does not assess
  agreement between assays, and a hull or a data ellipse does not
  validate classification. [ASA statement on
  p-values](https://doi.org/10.1080/00031305.2016.1154108)
- Clinical reference lines, ranges, and response thresholds come from
  the analyst. The teaching workbooks use fictional cutoffs. Use the
  module for research visualization and exploratory analysis. Clinical
  decisions require a validated method and thresholds appropriate to the
  intended population and assay.

## 📦 Installation

### In jamovi (Recommended)

1.  Open **jamovi 28.0.0 or later**.
2.  Click **Modules** (top right) → **jamovi library**.
3.  Search for **jjstatsplot**.
4.  Click **Install**.

Check the version shown by jamovi when reproducing a saved analysis.

### As an R Package

``` r

# Install development version from GitHub
remotes::install_github("sbalci/jjstatsplot")

# The package loads as
library(jjstatsplot)
```

------------------------------------------------------------------------

## 🏃 Quick Start (R Interface)

``` r

library(jjstatsplot)

# 1. Distribution with a one-sample t-test against a reference value
#    (without enableOneSampleTest the subtitle tests against 0)
jjstatsplot::jjhistostats(
  data = iris,
  dep = "Sepal.Length",
  xlab = "Sepal Length (cm)",
  enableOneSampleTest = TRUE,
  testValue = 5.8,
  resultssubtitle = TRUE
)

# 2. Between-group box-violin comparison with Kruskal-Wallis test
jjstatsplot::jjbetweenstats(
  data = transform(mtcars, cyl = factor(cyl)),
  dep = "mpg",
  group = "cyl",
  typestatistics = "nonparametric",
  resultssubtitle = TRUE
)

# 3. Correlation matrix with significance markers
jjstatsplot::jjcorrmat(
  data = mtcars,
  dep = c("mpg", "hp", "wt", "qsec")
)

# 4. Raincloud plot combining half-density, boxplot, and raw observations
jjstatsplot::raincloud(
  data = iris,
  dep_var = "Sepal.Width",
  group_var = "Species"
)
```

------------------------------------------------------------------------

## 📚 Documentation & Resources

- **Module Documentation**: <https://www.serdarbalci.com/jjstatsplot/>
- **ClinicoPath Umbrella Ecosystem**:
  <https://www.serdarbalci.com/ClinicoPathJamoviModule/>
- **ggstatsplot Upstream Package**:
  <https://www.indrapatil.com/ggstatsplot/>
- **Issue Tracker & Feature Requests**: [GitHub
  Issues](https://github.com/sbalci/ClinicoPathJamoviModule/issues)

------------------------------------------------------------------------

## 📄 Citation

If you use jjstatsplot in your research, please cite:

``` bibtex
@software{balci2026jjstatsplot,
  title   = {jjstatsplot: Statistical Visualizations for jamovi},
  author  = {Serdar Balci},
  year    = {2026},
  version = {1.2.1},
  url     = {https://www.serdarbalci.com/jjstatsplot/}
}
```

The example citation follows the package metadata. Use the version shown
by jamovi or `packageVersion("jjstatsplot")` for the results you cite.

And the umbrella ClinicoPath project:

``` bibtex
@manual{balci2026clinicopath,
  title  = {ClinicoPath: jamovi Module for Clinicopathological Research},
  author = {Serdar Balci},
  year   = {2026},
  url    = {https://www.serdarbalci.com/ClinicoPathJamoviModule/},
  doi    = {10.5281/zenodo.3997188}
}
```

Please also cite the underlying package: - Patil, I. (2021).
Visualizations with statistical details: The ‘ggstatsplot’ approach.
*Journal of Open Source Software*, 6(61), 3167.

## 📝 License

GPL (\>= 2) — see the
[LICENSE.md](https://www.serdarbalci.com/jjstatsplot/LICENSE.md) file
for details.
