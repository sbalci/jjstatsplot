# Complete Analysis Gallery - All jjstatsplot Functions

## Complete jjstatsplot Analysis Gallery

This guide demonstrates nine of the core ggstatsplot-style analyses in
jjstatsplot with practical examples, use cases, and statistical
interpretations. The other analyses of the 19 (raincloud, advanced
raincloud, ridge, hull, arc diagram, line chart, lollipop, dot chart,
segmented total bar, automatic plot selection) have their own vignettes.
Most analyses show the statistical test in the plot subtitle only when
`resultssubtitle = TRUE` (off by default).

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`dplyr`](https://dplyr.tidyverse.org)`)`\
\
`# Load datasets`\
[`data`](https://rdrr.io/r/utils/data.html)`(``mtcars``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``iris``)`\
\
`# Prepare example datasets`\
`mtcars_clean`` ``<-`` ``mtcars`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`mutate`](https://dplyr.tidyverse.org/reference/mutate.html)`(`\
`    cyl ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``cyl``, labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"4-cyl"``, ``"6-cyl"``, ``"8-cyl"``)``)``,`\
`    am ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``am``, labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Automatic"``, ``"Manual"``)``)``,`\
`    vs ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``vs``, labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"V-shaped"``, ``"Straight"``)``)`\
`  ``)`\
\
`iris_clean`` ``<-`` ``iris`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`mutate`](https://dplyr.tidyverse.org/reference/mutate.html)`(``Species ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``Species``)``)`

### 1. Histogram Analysis - `jjhistostats()`

#### Purpose

Explore the distribution of continuous variables, optionally with a
one-sample test of location against a reference value.

#### When to Use

- Examine variable distributions before analysis
- Check normality assumptions
- Identify outliers and skewness
- Compare distributions across groups

#### Basic Usage

\
`# Single variable distribution`\
`hist_basic`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``mtcars_clean``,`\
`  dep ``=`` ``"mpg"``,`\
`  grvar ``=`` ``NULL``  ``# No grouping variable`\
`)`\
\
`hist_basic``$``plot`

#### Advanced: Multiple Variables

\
`# Multiple variables`\
`hist_multi`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Sepal.Length"``, ``"Sepal.Width"``, ``"Petal.Length"``)``,`\
`  grvar ``=`` ``NULL``  ``# No grouping variable`\
`)`\
\
`hist_multi``$``plot`

#### Grouped Analysis

\
`# Separate histograms by group`\
`hist_grouped`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``mtcars_clean``,`\
`  dep ``=`` ``"mpg"``,`\
`  grvar ``=`` ``"cyl"`\
`)`\
\
`hist_grouped``$``plot2`

#### Statistical Output

- Optional one-sample location test against `testValue` (Student’s t,
  Wilcoxon signed-rank, trimmed-mean bootstrap, or Bayesian t) in the
  subtitle (`resultssubtitle = TRUE`; set `enableOneSampleTest = TRUE`,
  otherwise the test is against 0)
- Optional centrality line (mean, median, trimmed mean, or MAP estimate)
- Optional distribution diagnostics (density, Q-Q and ECDF plots;
  `addDistributionDiagnostics = TRUE`)
- Sample size information

#### Interpretation Tips

- **Normality**: judge it from the shape and the Q-Q plot; a
  non-significant normality test does not prove normality, and in large
  samples trivial departures become significant
- **Skewness**: Asymmetric distribution patterns
- **Outliers**: Points far from main distribution

------------------------------------------------------------------------

### 2. Scatter Plots - `jjscatterstats()`

#### Purpose

Examine relationships between two continuous variables with correlation
analysis and regression fitting.

#### When to Use

- Explore bivariate relationships
- Test correlation hypotheses
- Visualize regression relationships
- Identify influential points

#### Basic Usage

\
`# Basic scatter plot with correlation`\
`scatter_basic`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``mtcars_clean``,`\
`  dep ``=`` ``"mpg"``,`\
`  group ``=`` ``"hp"``,`\
`  grvar ``=`` ``NULL``  ``# No grouping variable`\
`)`\
\
`scatter_basic``$``plot`

#### Grouped Analysis

\
`# Separate scatter plots by group`\
`scatter_grouped`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``mtcars_clean``,`\
`  dep ``=`` ``"mpg"``,`\
`  group ``=`` ``"hp"``, `\
`  grvar ``=`` ``"cyl"`\
`)`\
\
`scatter_grouped``$``plot2`

#### Statistical Output

- Pearson/Spearman correlation coefficient
- Confidence intervals
- Fitted regression line (linear, loess, or GAM smoother)

#### Interpretation Tips

- **Strength**: rough conventions are \|r\| \< 0.3 weak, 0.3–0.7
  moderate, \> 0.7 strong; these bands are field-dependent rules of
  thumb
- **Linear relationship**: Points follow straight line pattern
- **Causation**: correlation alone does not establish a causal
  relationship

------------------------------------------------------------------------

### 3. Box-Violin Plots (Between Groups) - `jjbetweenstats()`

#### Purpose

Compare continuous variables across independent groups with appropriate
statistical tests.

#### When to Use

- Compare means/medians between groups
- Test group differences
- Visualize data distribution by group
- Assess homogeneity of variance

#### Basic Usage

\
`# Compare groups`\
`between_basic`` ``<-`` `[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``iris_clean``,`\
`  dep ``=`` ``"Sepal.Length"``,`\
`  group ``=`` ``"Species"`\
`)`\
\
`between_basic``$``plot`

#### Multiple Dependent Variables

\
`# Multiple variables comparison`\
`between_multi`` ``<-`` `[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``iris_clean``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Sepal.Length"``, ``"Petal.Length"``)``,`\
`  group ``=`` ``"Species"`\
`)`\
\
`between_multi``$``plot`

#### Statistical Output

- ANOVA or Kruskal-Wallis test
- Post-hoc pairwise comparisons
- Effect size measures (eta-squared, Cohen’s d)
- Notes on the variance assumption (Welch’s test, the default, does not
  assume equal variances)

#### Interpretation Tips

- **Significant difference**: p \< 0.05; a non-significant result is not
  evidence that the groups are equal
- Cohen’s conventional benchmarks (rules of thumb, not clinical
  thresholds):
- **Large effect**: η² ≥ 0.14 or d ≥ 0.8
- **Medium effect**: η² ≥ 0.06 or d ≥ 0.5
- **Small effect**: η² ≥ 0.01 or d ≥ 0.2

------------------------------------------------------------------------

### 4. Correlation Matrix - `jjcorrmat()`

#### Purpose

Visualize correlations among multiple continuous variables
simultaneously.

#### When to Use

- Explore multivariate relationships
- Identify redundant variables
- Screen variables for analysis
- Data reduction decisions

#### Basic Usage

\
`# Correlation matrix`\
`corrmat_basic`` ``<-`` `[`jjcorrmat`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"mpg"``, ``"hp"``, ``"wt"``, ``"qsec"``, ``"disp"``)``,`\
`  grvar ``=`` ``NULL``  ``# No grouping variable`\
`)`\
\
`corrmat_basic``$``plot`

#### Grouped Analysis

\
`# Separate correlation matrices by group`\
`corrmat_grouped`` ``<-`` `[`jjcorrmat`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Sepal.Length"``, ``"Sepal.Width"``, ``"Petal.Length"``, ``"Petal.Width"``)``,`\
`  grvar ``=`` ``"Species"`\
`)`\
\
`corrmat_grouped``$``plot2`

#### Statistical Output

- Correlation coefficients matrix
- Significance testing for each correlation
- Confidence intervals (in the correlation table)

#### Interpretation Tips

- **High correlation**: \|r\| \> 0.8 (consider multicollinearity)
- **Pattern recognition**: Look for clusters of correlated variables
- **Significance**: Cells whose correlation is not significant at
  `siglevel` (after the `padjustmethod` adjustment, Holm by default) are
  crossed out

------------------------------------------------------------------------

### 5. Horizontal Box-Violin Comparison - `jjdotplotstats()`

#### Purpose

Compare a continuous variable across groups with a horizontal box-violin
plot and statistical comparisons. (For Cleveland dot charts of group
summaries against a reference value, use
[`jjdotchart()`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotchart.md).)

#### When to Use

- Compare multiple groups with long group labels
- Show distributions and group centres
- Mark a reference value (`testvalueline`)
- Publication-ready group comparisons

#### Basic Usage

\
`# Dot chart with group means`\
`dot_basic`` ``<-`` `[`jjdotplotstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)`(`\
`  data ``=`` ``mtcars_clean``,`\
`  dep ``=`` ``"mpg"``,`\
`  group ``=`` ``"cyl"``,`\
`  grvar ``=`` ``NULL``  ``# No grouping variable`\
`)`\
\
`dot_basic``$``plot`

#### Multiple Variables

\
`# Multiple dependent variables`\
`dot_multi`` ``<-`` `[`jjdotplotstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)`(`\
`  data ``=`` ``iris_clean``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Sepal.Length"``)``,`\
`  group ``=`` ``"Species"``,`\
`  grvar ``=`` ``NULL``  ``# No grouping variable`\
`)`\
\
`dot_multi``$``plot`

#### Statistical Output

- Group distributions and optional centrality markers
- Omnibus test (Welch ANOVA / t-test, Kruskal-Wallis, trimmed-means, or
  Bayesian)
- Optional pairwise comparisons
- Effect sizes

#### Interpretation Tips

- **Confidence intervals**: non-overlapping 95% CIs imply a significant
  difference, but overlapping CIs do not imply a non-significant one;
  rely on the test
- **Large separation**: judge practical importance with the effect size
  and clinical context
- **Consistent patterns**: Across multiple variables

------------------------------------------------------------------------

### 6. Bar Charts - `jjbarstats()`

#### Purpose

Analyze categorical variables and their associations with frequency
tests.

#### When to Use

- Display frequency distributions
- Test independence between categorical variables
- Visualize contingency tables
- Report categorical data summaries

#### Basic Usage

\
`# Frequency bar chart`\
`bar_basic`` ``<-`` `[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``mtcars_clean``,`\
`  dep ``=`` ``"cyl"``,`\
`  group ``=`` ``"vs"``,  ``# jjbarstats needs a group variable; for one variable use jjpiestats()`\
`  grvar ``=`` ``NULL``  ``# No grouping variable`\
`)`\
\
`bar_basic``$``plot`

#### Two-Way Analysis

\
`# Two categorical variables`\
`bar_twoway`` ``<-`` `[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``mtcars_clean``,`\
`  dep ``=`` ``"cyl"``,`\
`  group ``=`` ``"am"``,`\
`  grvar ``=`` ``NULL``  ``# No additional grouping variable`\
`)`\
\
`bar_twoway``$``plot`

#### Statistical Output

- Chi-square test of independence
- Cramér’s V (effect size)
- Fisher’s exact test for sparse unpaired 2×2 tables; McNemar’s test for
  paired data
- Expected-count check in the assumptions panel

#### Interpretation Tips

- **Significant association**: p \< 0.05; a non-significant test does
  not show independence
- Conventional Cramér’s V benchmarks (rules of thumb that depend on
  table size):
- **Strong association**: Cramér’s V \> 0.5
- **Moderate association**: Cramér’s V \> 0.3
- **Weak association**: Cramér’s V \> 0.1

------------------------------------------------------------------------

### 7. Pie Charts - `jjpiestats()`

#### Purpose

Display proportional data with statistical testing for categorical
variables.

#### When to Use

- Show proportions of categories
- Test goodness-of-fit
- Display survey results
- Present percentage distributions

#### Basic Usage

\
`# Basic pie chart`\
`pie_basic`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``mtcars_clean``,`\
`  dep ``=`` ``"cyl"``,`\
`  group ``=`` ``NULL``,  ``# No grouping variable`\
`  grvar ``=`` ``NULL``  ``# No grouping variable`\
`)`\
\
`pie_basic``$``plot1`

#### Grouped Analysis

\
`# Separate pie charts by group`\
`pie_grouped`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``mtcars_clean``,`\
`  dep ``=`` ``"cyl"``,`\
`  group ``=`` ``NULL``,  ``# No grouping variable`\
`  grvar ``=`` ``"am"`\
`)`\
\
`pie_grouped``$``plot2`

#### Statistical Output

- Goodness-of-fit test (one variable) or test of association (with a
  grouping variable)
- Percentage/count labels on slices
- Chi-square statistics

#### Interpretation Tips

- **Equal proportions**: Uniform distribution
- **Dominant category**: One slice much larger
- **Balanced distribution**: Similar slice sizes

------------------------------------------------------------------------

### 8. Within-Subjects Analysis - `jjwithinstats()`

#### Purpose

Compare repeated measures or matched observations with appropriate
paired tests.

#### When to Use

- Pre-post comparisons
- Repeated measures designs
- Matched pairs analysis
- Longitudinal data

#### Example with Paired Data

\
`# Create example paired data`\
`paired_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  Subject ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(``1``:``20``, ``2``)``,`\
`  Time ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Pre"``, ``"Post"``)``, each ``=`` ``20``)``,`\
`  Score ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(`[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, ``50``, ``10``)``, `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, ``55``, ``10``)``)``,`\
`  Group ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Treatment"``, ``"Control"``)``, ``20``)`\
`)`\
\
`# Reshape for within-subjects analysis`\
`paired_wide`` ``<-`` ``paired_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``tidyr``::`[`pivot_wider`](https://tidyr.tidyverse.org/reference/pivot_wider.html)`(``names_from ``=`` ``Time``, values_from ``=`` ``Score``)`\
\
`within_basic`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``paired_wide``,`\
`  dep1 ``=`` ``"Pre"``,`\
`  dep2 ``=`` ``"Post"``,`\
`  dep3 ``=`` ``NULL``,  ``# No third dependent variable`\
`  dep4 ``=`` ``NULL``,  ``# No fourth dependent variable`\
`  ``)`\
\
`within_basic``$``plot`

#### Statistical Output

- Paired t-test, Wilcoxon signed-rank, Yuen paired trimmed-means, or
  Bayesian paired t-test (repeated-measures ANOVA / Friedman for 3–4
  measurements)
- Effect size (Cohen’s d or Hedges’ g for paired data; rank-biserial
  correlation for Wilcoxon)
- Confidence intervals for differences

#### Interpretation Tips

- **Significant change**: p \< 0.05
- **Practical significance**: Consider effect size magnitude
- **Direction of change**: Positive vs negative differences

------------------------------------------------------------------------

### 9. Waffle Charts - `jwaffle()`

#### Purpose

Display proportional data using a grid of squares for intuitive
visualization.

#### When to Use

- Show parts of a whole
- Display survey results
- Present demographic breakdowns
- Alternative to pie charts

#### Basic Usage

\
`# Waffle chart`\
`waffle_basic`` ``<-`` `[`jwaffle`](https://www.serdarbalci.com/jjstatsplot/reference/jwaffle.md)`(`\
`  data ``=`` ``mtcars_clean``,`\
`  counts ``=`` ``"hp"``,`\
`  groups ``=`` ``"cyl"``,`\
`  facet ``=`` ``"am"`\
`)`\
\
`waffle_basic``$``plot`

#### Interpretation Tips

- **Visual proportion**: Each square represents equal units
- **Easy comparison**: Squares easier to compare than pie slices
- **Pattern recognition**: Spatial arrangement shows patterns

------------------------------------------------------------------------

### Choosing the Right Analysis

#### Decision Tree

\
`# Pseudocode decision tree`\
`if`` ``(``data_type`` ``==`` ``"one_continuous"``)`` ``{`\
`  ``use_jjhistostats``(``)`\
`}`` ``else`` ``if`` ``(``data_type`` ``==`` ``"two_continuous"``)`` ``{`\
`  ``use_jjscatterstats``(``)`` ``# or jjcorrmat() for multiple variables`\
`}`` ``else`` ``if`` ``(``data_type`` ``==`` ``"continuous_by_groups"``)`` ``{`\
`  ``if`` ``(``groups_independent``)`` ``{`\
`    ``use_jjbetweenstats``(``)`\
`  ``}`` ``else`` ``{`\
`    ``use_jjwithinstats``(``)`\
`  ``}`\
`}`` ``else`` ``if`` ``(``data_type`` ``==`` ``"categorical"``)`` ``{`\
`  ``if`` ``(``display_preference`` ``==`` ``"bars"``)`` ``{`\
`    ``use_jjbarstats``(``)`\
`  ``}`` ``else`` ``if`` ``(``display_preference`` ``==`` ``"pie"``)`` ``{`\
`    ``use_jjpiestats``(``)`\
`  ``}`` ``else`` ``if`` ``(``display_preference`` ``==`` ``"waffle"``)`` ``{`\
`    ``use_jwaffle``(``)`\
`  ``}`\
`}`` ``else`` ``if`` ``(``data_type`` ``==`` ``"group_summaries_vs_reference"``)`` ``{`\
`  ``use_jjdotchart``(``)`\
`}`

#### Data Type Requirements

The sample sizes below are practical rules of thumb, not limits enforced
by the functions.

| Analysis | Dependent Variable | Grouping Variable | Sample Size |
|----|----|----|----|
| Histogram | Continuous | Optional categorical | n \>= 10 |
| Scatter | 2 × Continuous | Optional categorical | n \>= 10 |
| Box-Violin | Continuous | Categorical (2+ levels) | n \>= 5 per group |
| Correlation Matrix | 2+ × Continuous | Optional categorical | n \>= 10 |
| Horizontal Box-Violin | Continuous | Categorical (2+ levels) | n \>= 3 per group |
| Bar Chart | Categorical | Categorical (required) | n \>= 5 |
| Pie Chart | Categorical | Optional categorical | n \>= 5 |
| Within-Subjects | 2–4 × Continuous (wide format) | None | n \>= 5 pairs |
| Waffle Chart | Categorical | Optional categorical | n \>= 10 |

### Best Practices Summary

#### Statistical Considerations

1.  **Check assumptions** before interpreting results
2.  **Report effect sizes** alongside p-values
3.  **Consider multiple comparisons** when doing many tests
4.  **Validate findings** with appropriate diagnostics

#### Visualization Guidelines

1.  **Choose appropriate plot** for your data type
2.  **Use consistent color schemes** across related plots
3.  **Include informative titles** and labels
4.  **Consider your audience** when selecting plot complexity

#### Workflow Recommendations

1.  **Start with exploratory** plots (histograms, scatter plots)
2.  **Progress to confirmatory** analyses (between-groups, correlations)
3.  **Use grouped analyses** to explore interactions
4.  **Combine multiple approaches** for comprehensive understanding

This gallery is a quick reference for the core jjstatsplot analyses.
Each function offers extensive customization options - explore the
jamovi interface or function documentation for additional parameters and
settings.
