# Line Charts for Clinical Time Series and Trend Analysis (linechart)

> **Note:**
> [`linechart()`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)
> is designed primarily for use within **jamovi’s GUI** (`JJStatsPlot`
> -\> `Lines` -\> `Line Chart`). The R examples below reproduce every
> option, statistical table, assumption check and jamovi Notice. The
> example datasets `linechart_simple`, `linechart_grouped`,
> `linechart_clinical` and `linechart_long` ship with the ClinicoPath
> umbrella package, not with jjstatsplot
> (`remotes::install_github("sbalci/ClinicoPathJamoviModule")`).

> ### Changed in 1.0.52 - reference lines
>
> The reference line has its own switch, `showRefline`. Previously a
> value of `0` meant “no line”, which made the most common clinical
> reference impossible to draw - zero is where change-from-baseline, a
> difference and a log fold-change all sit. Set `showRefline = TRUE` and
> put any value, including `0`, in `refline`. Scripts that relied on
> `refline = <non-zero>` alone should add `showRefline = TRUE`.

## Overview

Line charts connect data points with line segments, which makes them the
natural display for **trends and changes over time** or over ordered
categories. `linechart` creates time-series and longitudinal line charts
for clinicopathological and clinical research, combining:

- **Observed trajectories** (`points`, `smooth` LOESS curves,
  `confidence` 95% bands, and `showRefline` clinical thresholds -
  including `refline = 0` for change-from-baseline or log fold-change).
- **Trend and association statistics** (`trendline = TRUE`): Pearson *r*
  with Fisher-*z* 95% confidence intervals, Spearman rank correlation
  (disclosing exact vs asymptotic inference for ties and *N* \>= 1,290),
  OLS regression slope and *R*-squared, copy-ready APA/SAMPL reporting
  sentences, per-group stratified trends when `groupby` is set, and
  one-way ANOVA (*F* with degrees of freedom) for categorical X-axis
  visits.
- **Assumption diagnostics and native jamovi Notices**: nested
  polynomial partial *F*-test for linearity, Spearman $`|e|`$
  constant-variance check, Shapiro-Wilk residual normality check (with
  explicit *n* \> 5,000 guidance), and priority-ordered single-line
  [`jmvcore::Notice`](https://rdrr.io/pkg/jmvcore/man/Analysis.html)
  banners for missing/infinite exclusions, small sample sizes,
  repeated-X independence cautions, and confidence-band model-fit
  disclosure.
- **Accessible styling**: jamovi global theme (`theme = "jamovi"`) and
  palette integration, Okabe-Ito 8-colour colourblind-safe palette
  (`colorPalette = "colorblind"`), Viridis, Tableau 10 (`"clinical"`),
  and high-contrast `publication` styling.

### When to Use Line Charts

- **Laboratory values over time**: haemoglobin, tumour markers,
  inflammatory indices
- **Treatment response monitoring**: blood pressure, pain scores,
  functional assessments
- **Disease progression**: tumour size, cognitive decline, symptom
  severity
- **Quality improvement**: infection rates, readmission rates, patient
  satisfaction
- **Dose-response studies**: efficacy or toxicity versus drug
  concentration

### Data Requirements

- **X-axis (`xvar`)**: time points, visit numbers, or ordered
  categories. A numeric variable (or text that holds only numbers) is
  treated as continuous; an R `Date` or date-time column is also
  continuous, and its slope is reported per day (per second for
  date-time). Other text and factors are treated as **categories**;
  factor levels that are all numbers are put in numeric order, and an
  `ordered` factor keeps its order.
- **Dates stored as text are categories.** A jamovi text column holding
  dates is treated as categorical: the visits are drawn equally spaced
  and compared by one-way ANOVA rather than as a trend. For a trend
  analysis convert it to a numeric variable (for example days since
  enrolment) or, in R, to a `Date`.
- **Y-axis (`yvar`)**: a continuous numeric outcome (laboratory values,
  scores, measurements).
- **Optional grouping (`groupby`)**: treatment arms, patient
  populations, hospital units.
- **Minimum data**: `linechart` refuses to run with fewer than 3
  complete observations and needs at least two distinct X values to draw
  a line. At least 3 time points are needed for a meaningful trend; the
  trend analysis warns below 5 data points and the confidence band below
  10.

## Statistical Background

### Linear Trends

With `trendline = TRUE`, `linechart` fits a **linear regression** of the
outcome on X:

``` math
Y = \beta_0 + \beta_1 \times Time + \epsilon
```

- $`\beta_1`$ is the rate of change per unit of X (per day for a `Date`
  X)
- Positive $`\beta_1`$: increasing trend; negative $`\beta_1`$:
  decreasing trend

### Correlation

The relationship between time and outcome is quantified by:

- **Pearson correlation**: for linear relationships
- **Spearman correlation**: for monotonic (rank-based) relationships
- **R-squared**: proportion of variance explained by X

### Confidence Intervals

`linechart` displays **95% confidence bands** (`confidence = TRUE`):

- with a continuous X and `smooth = FALSE`: the 95% CI of a fitted
  linear regression (`lm`) line;
- with `smooth = TRUE`: the 95% CI band of the LOESS smoother;
- with several observations per categorical X value: a pointwise mean ±
  95% *t* CI ribbon.

Prediction intervals (bounds for future individual observations) are not
drawn.

> **Repeated measures caveat.** The correlation, slope and *p*-values in
> the Correlation Analysis table treat every row as an independent
> observation. When the same patients are measured at several visits,
> those calculations ignore within-patient dependence and can give
> misleading uncertainty. Use a longitudinal model for inference.

### Interpretation Guidelines

Report the slope in outcome units per time unit with its uncertainty. A
clinical interpretation depends on the chosen outcome, time horizon, and
a prespecified change that matters to patients.

| Absolute Pearson correlation | Strength    |
|:-----------------------------|:------------|
| \< 0.10                      | Negligible  |
| 0.10–\<0.30                  | Weak        |
| 0.30–\<0.50                  | Moderate    |
| 0.50–\<0.70                  | Strong      |
| 0.70–1.00                    | Very strong |

Conventional (arbitrary) correlation-strength labels used by linechart;
these bands are rules of thumb, not thresholds {.table}

For a simple linear fit with an intercept, $`R^2=r^2`$. The displayed
$`R^2`$ labels have their own cutoffs. Neither label establishes
predictive performance on new data.

| R² (Variance Explained) | Label shown by linechart |
|:------------------------|:-------------------------|
| \< 10%                  | Very small               |
| 10% - 25%               | Small                    |
| 25% - 50%               | Medium                   |
| \>= 50%                 | Large                    |

R-squared labels used by linechart (conventions, not clinical
thresholds) {.table}

## Getting Started with the Example Datasets

### 1. Basic Time-Series Line Chart

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"linechart_simple"``, package ``=`` ``"ClinicoPath"``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``linechart_simple``)`\
`#> ``# A tibble: 6 × 3`\
`#>   time_point value temperature`\
`#>        ``<int>`` ``<dbl>``       ``<dbl>`\
`#> ``1``          1  57.4        21.5`\
`#> ``2``          2  48.2        21.6`\
`#> ``3``          3  53.3        19.9`\
`#> ``4``          4  55.2        23.0`\
`#> ``5``          5  54.5        20.8`\
`#> ``6``          6  52.5        21.8`\
\
`res_basic`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``linechart_simple``,`\
`  xvar ``=`` ``"time_point"``,`\
`  yvar ``=`` ``"value"`\
`)`\
\
`res_basic``$``summary``$``asDF`\
`#>                          statistic      value`\
`#> "n_obs"     Number of Observations        100`\
`#> "n_x"      Number of X-axis Points        100`\
`#> "n_groups"        Number of Groups          1`\
`#> "y_mean"                    Y Mean       75.4`\
`#> "y_median"                Y Median       76.2`\
`#> "y_sd"        Y Standard Deviation       15.3`\
`#> "y_range"                  Y Range 45.7 - 104`

\
[`print`](https://rdrr.io/r/base/print.html)`(``res_basic``$``plot``)`

![Basic longitudinal line chart with default data
points.](30-linechart-comprehensive_files/figure-html/basic-plot-1.png)

Basic longitudinal line chart with default data points.

### 2. Grouped Cohort with Trend Analysis and Stratified Per-Group Trends

When `groupby` and `trendline = TRUE` are both specified, `linechart`
plots per-group lines and dashed OLS overlays, reports the overall
pooled correlation (explicitly flagged for Simpson’s-paradox risk and
for treating repeated measurements as independent), and adds **per-group
stratified trend rows** (`Group Trend: <group> (Pearson r)`) so
clinicians can compare within-arm trajectories directly.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"linechart_grouped"``, package ``=`` ``"ClinicoPath"``)`\
\
`res_grouped`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``linechart_grouped``,`\
`  xvar ``=`` ``"time_point"``,`\
`  yvar ``=`` ``"lab_value"``,`\
`  groupby ``=`` ``"treatment"``,`\
`  confidence ``=`` ``TRUE``,`\
`  trendline ``=`` ``TRUE``,`\
`  colorPalette ``=`` ``"colorblind"``,`\
`  theme ``=`` ``"publication"`\
`)`\
\
`res_grouped``$``summary``$``asDF`\
`#>                             statistic                             value`\
`#> "n_obs"        Number of Observations                               146`\
`#> "n_x"         Number of X-axis Points                                50`\
`#> "n_groups"           Number of Groups                                 3`\
`#> "group_names"             Group Names Control, Treatment A, Treatment B`\
`#> "y_mean"                       Y Mean                              82.6`\
`#> "y_median"                   Y Median                              87.2`\
`#> "y_sd"           Y Standard Deviation                              25.3`\
`#> "y_range"                     Y Range                        14.5 - 130`\
`res_grouped``$``correlation``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"measure"``, ``"value"``, ``"ci_lower"``, ``"ci_upper"``, ``"pvalue"``)``]`\
`#>                                         measure      value   ci_lower`\
`#> "pearson"                   Pearson Correlation -0.3725785 -0.5044926`\
`#> "r2"                    R-squared (Effect Size)  0.1388148         NA`\
`#> "slope"                        Regression Slope -0.6521088         NA`\
`#> "copy"                       Copy-Ready Summary         NA         NA`\
`#> "spearman"    Spearman Correlation (Rank-based) -0.3071427         NA`\
`#> "group_1"      Group Trend: Control (Pearson r)  0.5790054  0.3557261`\
`#> "group_2"  Group Trend: Treatment A (Pearson r) -0.7870088 -0.8761608`\
`#> "group_3"  Group Trend: Treatment B (Pearson r) -0.9611032 -0.9778544`\
`#> "validity"                 Statistical Validity         NA         NA`\
`#>              ci_upper       pvalue`\
`#> "pearson"  -0.2236676 3.638374e-06`\
`#> "r2"               NA           NA`\
`#> "slope"            NA 3.638374e-06`\
`#> "copy"             NA           NA`\
`#> "spearman"         NA 1.626700e-04`\
`#> "group_1"   0.7397586 1.310036e-05`\
`#> "group_2"  -0.6457930 5.400312e-11`\
`#> "group_3"  -0.9321159 1.792788e-28`\
`#> "validity"         NA           NA`

\
[`print`](https://rdrr.io/r/base/print.html)`(``res_grouped``$``plot``)`

![Grouped line chart with Okabe-Ito colourblind-safe palette, 95%
confidence ribbons, and per-group linear trend
overlays.](30-linechart-comprehensive_files/figure-html/grouped-plot-1.png)

Grouped line chart with Okabe-Ito colourblind-safe palette, 95%
confidence ribbons, and per-group linear trend overlays.

### 3. Clinical Reference Thresholds (Including Zero)

`showRefline` decouples enabling the reference line from its numeric
value, allowing clinical thresholds at `0` (such as zero change from
baseline) as well as upper/lower limits of normal:

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"linechart_clinical"``, package ``=`` ``"ClinicoPath"``)`\
\
`res_ref`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``linechart_clinical``,`\
`  xvar ``=`` ``"week"``,`\
`  yvar ``=`` ``"tumor_marker"``,`\
`  groupby ``=`` ``"disease_stage"``,`\
`  showRefline ``=`` ``TRUE``,`\
`  refline ``=`` ``100``,`\
`  reflineLabel ``=`` ``"Illustrative marker reference"``,`\
`  xlabel ``=`` ``"Follow-up Week"``,`\
`  ylabel ``=`` ``"Serum Tumor Marker (U/mL)"``,`\
`  title ``=`` ``"Tumor Marker Trajectory by Disease Stage"``,`\
`  theme ``=`` ``"minimal"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``res_ref``$``plot``)`

![](30-linechart-comprehensive_files/figure-html/clinical-refline-1.png)

Common clinical references:

- **Laboratory normal ranges**: haemoglobin, liver enzymes, kidney
  function
- **Blood pressure**: a prespecified value appropriate for the setting
  and measurement protocol
- **Pain score thresholds**: \<=3/10 for adequate pain control
- **Quality metrics**: infection rates, readmission benchmarks

### 4. Categorical Visits (One-Way ANOVA) and LOESS Smoothing

When `xvar` is a factor (for example ordered clinic visits), `linechart`
preserves factor ordering (reordering numeric-label factors numerically
while keeping `ordered` class), connects single-group levels cleanly,
and reports a one-way ANOVA *F*-statistic with degrees of freedom when
`trendline = TRUE`.

\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``2026``)`\
`visit_df`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  visit ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`\
`    `[`rep`](https://rdrr.io/r/base/rep.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Baseline"``, ``"Month 3"``, ``"Month 6"``, ``"Month 12"``)``, each ``=`` ``12``)``,`\
`    levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Baseline"``, ``"Month 3"``, ``"Month 6"``, ``"Month 12"``)``,`\
`    ordered ``=`` ``TRUE`\
`  ``)``,`\
`  score ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`    `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``12``, ``42``, ``6``)``,`\
`    `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``12``, ``50``, ``6``)``,`\
`    `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``12``, ``58``, ``6``)``,`\
`    `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``12``, ``64``, ``6``)`\
`  ``)`\
`)`\
\
`res_cat`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``visit_df``,`\
`  xvar ``=`` ``"visit"``,`\
`  yvar ``=`` ``"score"``,`\
`  trendline ``=`` ``TRUE`\
`)`\
\
`res_cat``$``correlation``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"measure"``, ``"value"``, ``"pvalue"``, ``"interpretation"``)``]`\
`#>                                 measure    value       pvalue`\
`#> "anova"    ANOVA F-statistic (df 3, 44) 53.35758 1.050721e-14`\
`#> "validity"         Statistical Validity       NA           NA`\
`#>                                                                                                                                                                                                                                                                                                                                                             interpretation`\
`#> "anova"                                                                                                                                                                                                                           Significant differences between groups were detected (p < 0.05). Post-hoc testing is recommended to identify specific group differences.`\
`#> "validity" IMPORTANT LIMITATION: these statistics assume independent observations and pool across any groups. For longitudinal data with repeated measures or grouped cohorts they may overstate significance or mask within-group patterns (Simpson's paradox). Consider patient-level summaries, group-specific models, or mixed-effects models in specialised software.`

For nonlinear continuous trajectories, enable `smooth = TRUE` (with
optional `confidence = TRUE` so the shaded ribbon matches the LOESS
curve):

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"linechart_long"``, package ``=`` ``"ClinicoPath"``)`\
\
`res_smooth`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``linechart_long``,`\
`  xvar ``=`` ``"day"``,`\
`  yvar ``=`` ``"seasonal_value"``,`\
`  points ``=`` ``FALSE``,`\
`  smooth ``=`` ``TRUE``,`\
`  confidence ``=`` ``TRUE``,`\
`  colorPalette ``=`` ``"viridis"``,`\
`  theme ``=`` ``"classic"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``res_smooth``$``plot``)`

![](30-linechart-comprehensive_files/figure-html/smooth-loess-1.png)

**Linear trend or smoothed line?**

- **Linear trend (`trendline = TRUE`)**: constant rate of change,
  dose-response relationships
- **Smoothed line (`smooth = TRUE`)**: complex patterns, seasonal
  effects, non-linear responses

**Reading the confidence band:**

- It shows the precision of the fitted line or group means; it is wider
  with smaller groups.
- Overlap of two 95% CIs is *not* a test - CIs can overlap while the
  difference is significant, so do not read overlap as “no difference”.

### 5. Data Quality Notices and Assumption Diagnostics

`linechart` surfaces actionable single-line
[`jmvcore::Notice`](https://rdrr.io/pkg/jmvcore/man/Analysis.html)
banners in priority order (`STRONG_WARNING` and `WARNING` at the top;
`INFO` at the bottom):

\
`d_warn`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  time ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``1``, ``2``, ``5``, ``10``, ``NA``, ``12``)``,`\
`  biomarker ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``10``, ``14``, ``20``, ``32``, ``18``, ``Inf``)`\
`)`\
\
`res_warn`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``d_warn``,`\
`  xvar ``=`` ``"time"``,`\
`  yvar ``=`` ``"biomarker"``,`\
`  trendline ``=`` ``TRUE``,`\
`  confidence ``=`` ``TRUE`\
`)`\
\
`notices`` ``<-`` `[`Filter`](https://rdrr.io/r/base/funprog.html)`(``function``(``item``)`` `[`inherits`](https://rdrr.io/r/base/class.html)`(``item``, ``"Notice"``)``, ``res_warn``$``items``)`\
[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  name ``=`` `[`names`](https://rdrr.io/r/base/names.html)`(``notices``)``,`\
`  content ``=`` `[`vapply`](https://rdrr.io/r/base/lapply.html)`(``notices``, ``function``(``x``)`` `[`as.character`](https://rdrr.io/r/base/character.html)`(``x``$``content``)``, `[`character`](https://rdrr.io/r/base/character.html)`(``1``)``)``,`\
`  row.names ``=`` ``NULL`\
`)`\
`#>                 name`\
`#> 1   smallSampleTrend`\
`#> 2      smallSampleCI`\
`#> 3    excludedMissing`\
`#> 4  excludedNonFinite`\
`#> 5   unequalIntervals`\
`#> 6 confidenceBandInfo`\
`#>                                                                                                                                                                                                                                                                             content`\
`#> 1                                                                                                                                                                                          Less than 5 data points available for trend analysis (n = 4). Results may be unreliable.`\
`#> 2                                                                                                                                                                                         Small sample size (< 10 observations; n = 4) may produce unreliable confidence intervals.`\
`#> 3                                                                                                                                                                                                           1 row(s) were excluded because of missing values; 4 rows were analyzed.`\
`#> 4                                                                                        1 row(s) held infinite values (Inf or -Inf) and were excluded; 4 rows were analyzed. Infinite values are usually a division by zero or a log of zero upstream - check the source variable.`\
`#> 5                                                                                                                                                                                       Unequal time intervals detected. Trend interpretation should account for irregular spacing.`\
`#> 6 The shaded band is the 95% confidence interval of a straight-line (linear regression) fit, while the plotted line connects the observed values. The band therefore describes a linear trend, not the line you see; enable Smooth line if you want the band and the line to match.`

## Clinical Examples (Simulated Data)

The three cohorts below are simulated, so the numbers you see are
illustrations, not findings. Each patient is measured at several visits,
so the pooled correlation and *p*-values in these examples carry the
repeated-measures caveat above.

### Example 1: Haemoglobin Monitoring During Cancer Treatment

Monitoring anaemia treatment in cancer patients receiving erythropoietin
(EPO) therapy.

\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``123``)`\
`n_patients`` ``<-`` ``90`\
`visit_weeks`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``0``, ``2``, ``4``, ``8``, ``12``, ``16``)`\
\
`hemoglobin_data`` ``<-`` `[`expand.grid`](https://rdrr.io/r/base/expand.grid.html)`(`\
`  patient_id ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``"P"``, `[`sprintf`](https://rdrr.io/r/base/sprintf.html)`(``"%03d"``, ``1``:``n_patients``)``)``,`\
`  visit_week ``=`` ``visit_weeks`\
`)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``left_join``(`\
`    `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`      patient_id ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``"P"``, `[`sprintf`](https://rdrr.io/r/base/sprintf.html)`(``"%03d"``, ``1``:``n_patients``)``)``,`\
`      treatment_group ``=`` `[`sample`](https://rdrr.io/r/base/sample.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Control"``, ``"EPO_Low"``, ``"EPO_High"``)``, ``n_patients``,`\
`        replace ``=`` ``TRUE``, prob ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.3``, ``0.4``, ``0.3``)`\
`      ``)``,`\
`      baseline_hgb ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n_patients``, mean ``=`` ``9.5``, sd ``=`` ``1.2``)`\
`    ``)``,`\
`    by ``=`` ``"patient_id"`\
`  ``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``arrange``(``patient_id``, ``visit_week``)`\
\
`# Treatment-specific trajectories`\
`slope`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``Control ``=`` ``-``0.03``, EPO_Low ``=`` ``0.08``, EPO_High ``=`` ``0.12``)`\
`noise`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``Control ``=`` ``0.3``, EPO_Low ``=`` ``0.25``, EPO_High ``=`` ``0.2``)`\
`hemoglobin_data``$``hemoglobin_g_dl`` ``<-`` `[`with`](https://rdrr.io/r/base/with.html)`(`\
`  ``hemoglobin_data``,`\
`  ``baseline_hgb`` ``+`` ``slope``[``treatment_group``]`` ``*`` ``visit_week`` ``+`\
`    `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(`[`nrow`](https://rdrr.io/r/base/nrow.html)`(``hemoglobin_data``)``, ``0``, ``noise``[``treatment_group``]``)`\
`)`\
\
`# Keep values in a realistic range`\
`hemoglobin_data``$``hemoglobin_g_dl`` ``<-`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`pmax`](https://rdrr.io/r/base/Extremes.html)`(``6``, `[`pmin`](https://rdrr.io/r/base/Extremes.html)`(``16``, ``hemoglobin_data``$``hemoglobin_g_dl``)``)``, ``1``)`\
\
[`head`](https://rdrr.io/r/utils/head.html)`(``hemoglobin_data``, ``12``)`\
`#>    patient_id visit_week treatment_group baseline_hgb hemoglobin_g_dl`\
`#> 1        P001          0         EPO_Low     8.152270             8.4`\
`#> 2        P001          2         EPO_Low     8.152270             7.9`\
`#> 3        P001          4         EPO_Low     8.152270             8.7`\
`#> 4        P001          8         EPO_Low     8.152270             9.3`\
`#> 5        P001         12         EPO_Low     8.152270             8.8`\
`#> 6        P001         16         EPO_Low     8.152270             9.6`\
`#> 7        P002          0         Control     9.016538             8.9`\
`#> 8        P002          2         Control     9.016538             8.5`\
`#> 9        P002          4         Control     9.016538             8.4`\
`#> 10       P002          8         Control     9.016538             8.3`\
`#> 11       P002         12         Control     9.016538             8.5`\
`#> 12       P002         16         Control     9.016538             8.1`

In jamovi: `JJStatsPlot` -\> `Lines` -\> `Line Chart`. In R:

\
`hemoglobin_result`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``hemoglobin_data``,`\
`  xvar ``=`` ``"visit_week"``,`\
`  yvar ``=`` ``"hemoglobin_g_dl"``,`\
`  groupby ``=`` ``"treatment_group"``,`\
`  confidence ``=`` ``TRUE``,`\
`  trendline ``=`` ``TRUE``,`\
`  points ``=`` ``TRUE``,`\
`  showRefline ``=`` ``TRUE``,`\
`  refline ``=`` ``12``,`\
`  reflineLabel ``=`` ``"Illustrative hemoglobin reference"``,`\
`  xlabel ``=`` ``"Weeks Since Treatment Start"``,`\
`  ylabel ``=`` ``"Hemoglobin (g/dL)"``,`\
`  title ``=`` ``"Hemoglobin Response to EPO Treatment"``,`\
`  colorPalette ``=`` ``"clinical"`\
`)`\
\
`hemoglobin_result``$``correlation``$``asDF``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"measure"``, ``"value"``, ``"ci_lower"``, ``"ci_upper"``, ``"pvalue"``)``]`\
`#>                                      measure       value   ci_lower   ci_upper`\
`#> "pearson"                Pearson Correlation  0.28936711  0.2101198 0.36483680`\
`#> "r2"                 R-squared (Effect Size)  0.08373332         NA         NA`\
`#> "slope"                     Regression Slope  0.06247368         NA         NA`\
`#> "copy"                    Copy-Ready Summary          NA         NA         NA`\
`#> "spearman" Spearman Correlation (Rank-based)  0.27527330         NA         NA`\
`#> "group_1"   Group Trend: Control (Pearson r) -0.09352260 -0.2415125 0.05871866`\
`#> "group_2"  Group Trend: EPO_High (Pearson r)  0.48801220  0.3634583 0.59542606`\
`#> "group_3"   Group Trend: EPO_Low (Pearson r)  0.43036611  0.3114052 0.53604629`\
`#> "validity"              Statistical Validity          NA         NA         NA`\
`#>                  pvalue`\
`#> "pearson"  7.085841e-12`\
`#> "r2"                 NA`\
`#> "slope"    7.085841e-12`\
`#> "copy"               NA`\
`#> "spearman" 7.610757e-11`\
`#> "group_1"  2.279001e-01`\
`#> "group_2"  1.948836e-11`\
`#> "group_3"  1.322279e-10`\
`#> "validity"           NA`\
[`print`](https://rdrr.io/r/base/print.html)`(``hemoglobin_result``$``plot``)`

![](30-linechart-comprehensive_files/figure-html/hemoglobin-analysis-1.png)

**Interpretation:**

1.  **Visual patterns**: the control group declines slightly or stays
    low; EPO low dose improves gradually; EPO high dose rises more
    steeply, crossing the illustrative reference line.
2.  **Statistics** (simulated data; your values will differ): positive
    per-group slopes for the EPO groups, a small negative slope for
    control. Pooled correlation and *p*-values assume independent rows.
3.  **Clinical reading**: in this simulated example the EPO groups rise
    faster than control; a real claim that EPO *causes* recovery needs a
    randomised design and a longitudinal model, not a line chart. The
    reference line helps identify where group means cross the specified
    reference.

### Example 2: Blood Pressure Response to Interventions

Hypertension management comparing lifestyle interventions, medication,
and combined therapy.

\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``456``)`\
`n_subjects`` ``<-`` ``75`\
`months`` ``<-`` ``0``:``7`\
\
`bp_data`` ``<-`` `[`expand.grid`](https://rdrr.io/r/base/expand.grid.html)`(`\
`  subject_id ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``"BP"``, `[`sprintf`](https://rdrr.io/r/base/sprintf.html)`(``"%03d"``, ``1``:``n_subjects``)``)``,`\
`  month ``=`` ``months`\
`)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``left_join``(`\
`    `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`      subject_id ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``"BP"``, `[`sprintf`](https://rdrr.io/r/base/sprintf.html)`(``"%03d"``, ``1``:``n_subjects``)``)``,`\
`      intervention ``=`` `[`sample`](https://rdrr.io/r/base/sample.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Lifestyle"``, ``"Medication"``, ``"Combined"``)``, ``n_subjects``,`\
`        replace ``=`` ``TRUE``, prob ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.35``, ``0.35``, ``0.3``)`\
`      ``)``,`\
`      baseline_sbp ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n_subjects``, mean ``=`` ``155``, sd ``=`` ``15``)`\
`    ``)``,`\
`    by ``=`` ``"subject_id"`\
`  ``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``arrange``(``subject_id``, ``month``)`\
\
`# Intervention-specific reductions`\
`bp_data`` ``<-`` ``bp_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``mutate``(`\
`    reduction ``=`` ``case_when``(`\
`      ``intervention`` ``==`` ``"Lifestyle"`` ``~`` ``2`` ``*`` `[`sqrt`](https://rdrr.io/r/base/MathFun.html)`(``month``)`` ``+`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n``(``)``, ``0``, ``2``)``,`\
`      ``intervention`` ``==`` ``"Medication"`` ``~`` `[`ifelse`](https://rdrr.io/r/base/ifelse.html)`(``month`` ``<=`` ``3``, ``8`` ``*`` ``(``month`` ``/`` ``3``)``, ``8`` ``+`` ``2`` ``*`` ``(``(``month`` ``-`` ``3``)`` ``/`` ``5``)``)`` ``+`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n``(``)``, ``0``, ``3``)``,`\
`      ``TRUE`` ``~`` `[`ifelse`](https://rdrr.io/r/base/ifelse.html)`(``month`` ``<=`` ``2``, ``6`` ``*`` ``(``month`` ``/`` ``2``)``, ``6`` ``+`` ``8`` ``*`` ``(``(``month`` ``-`` ``2``)`` ``/`` ``6``)``)`` ``+`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n``(``)``, ``0``, ``2``)`\
`    ``)``,`\
`    systolic_bp ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`pmax`](https://rdrr.io/r/base/Extremes.html)`(``90``, `[`pmin`](https://rdrr.io/r/base/Extremes.html)`(``200``, ``baseline_sbp`` ``-`` ``reduction``)``)``)`\
`  ``)`\
\
`bp_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`filter`](https://rdrr.io/r/stats/filter.html)`(``month`` `[`%in%`](https://rdrr.io/r/base/match.html)` `[`range`](https://rdrr.io/r/base/range.html)`(``month``)``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``group_by``(``intervention``, ``month``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``summarise``(``mean_sbp ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`mean`](https://rdrr.io/r/base/mean.html)`(``systolic_bp``)``, ``1``)``, .groups ``=`` ``"drop"``)`\
`#> ``# A tibble: 6 × 3`\
`#>   intervention month mean_sbp`\
`#>   ``<chr>``        ``<int>``    ``<dbl>`\
`#> ``1`` Combined         0     162.`\
`#> ``2`` Combined         7     149.`\
`#> ``3`` Lifestyle        0     155.`\
`#> ``4`` Lifestyle        7     150.`\
`#> ``5`` Medication       0     156.`\
`#> ``6`` Medication       7     146.`

\
`bp_result`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``bp_data``,`\
`  xvar ``=`` ``"month"``,`\
`  yvar ``=`` ``"systolic_bp"``,`\
`  groupby ``=`` ``"intervention"``,`\
`  confidence ``=`` ``TRUE``,`\
`  trendline ``=`` ``TRUE``,`\
`  showRefline ``=`` ``TRUE``,`\
`  refline ``=`` ``140``,`\
`  reflineLabel ``=`` ``"Illustrative blood pressure reference"``,`\
`  xlabel ``=`` ``"Months Since Intervention Start"``,`\
`  ylabel ``=`` ``"Systolic Blood Pressure (mmHg)"``,`\
`  title ``=`` ``"Blood Pressure Response to Different Interventions"``,`\
`  colorPalette ``=`` ``"colorblind"``,`\
`  theme ``=`` ``"publication"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``bp_result``$``plot``)`

![](30-linechart-comprehensive_files/figure-html/bp-analysis-1.png)

**What to look for:**

1.  **Intervention comparisons**: lifestyle - gradual, sustained
    reduction; medication - rapid initial improvement, then plateau;
    combined - the largest overall reduction in this simulation.
2.  **Clinical milestones**: time to reach target BP (\<140 mmHg),
    magnitude of reduction from baseline, sustainability of
    improvements.

### Example 3: Biomarker Response to Immunotherapy

Tracking an inflammatory biomarker (IL-6) during cancer immunotherapy.

\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``789``)`\
`n_patients`` ``<-`` ``45`\
`visit_days`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``0``, ``21``, ``42``, ``84``, ``126``, ``168``)`\
\
`biomarker_data`` ``<-`` `[`expand.grid`](https://rdrr.io/r/base/expand.grid.html)`(`\
`  patient_id ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``"IMM"``, `[`sprintf`](https://rdrr.io/r/base/sprintf.html)`(``"%03d"``, ``1``:``n_patients``)``)``,`\
`  visit_day ``=`` ``visit_days`\
`)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``left_join``(`\
`    `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`      patient_id ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``"IMM"``, `[`sprintf`](https://rdrr.io/r/base/sprintf.html)`(``"%03d"``, ``1``:``n_patients``)``)``,`\
`      response_type ``=`` `[`sample`](https://rdrr.io/r/base/sample.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Responder"``, ``"Non_Responder"``, ``"Progressive"``)``, ``n_patients``,`\
`        replace ``=`` ``TRUE``, prob ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.4``, ``0.35``, ``0.25``)`\
`      ``)``,`\
`      baseline_il6 ``=`` `[`rlnorm`](https://rdrr.io/r/stats/Lognormal.html)`(``n_patients``, meanlog ``=`` ``2``, sdlog ``=`` ``0.8``)`\
`    ``)``,`\
`    by ``=`` ``"patient_id"`\
`  ``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``arrange``(``patient_id``, ``visit_day``)`\
\
`# Response-specific patterns`\
`biomarker_data`` ``<-`` ``biomarker_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``mutate``(`\
`    factor ``=`` ``case_when``(`\
`      ``response_type`` ``==`` ``"Responder"`` ``~`` `[`exp`](https://rdrr.io/r/base/Log.html)`(``-``0.003`` ``*`` ``visit_day``)`` ``*`` ``(``1`` ``+`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n``(``)``, ``0``, ``0.2``)``)``,`\
`      ``response_type`` ``==`` ``"Non_Responder"`` ``~`` ``1`` ``+`` ``0.1`` ``*`` `[`sin`](https://rdrr.io/r/base/Trig.html)`(``visit_day`` ``/`` ``50``)`` ``*`` ``(``1`` ``+`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n``(``)``, ``0``, ``0.3``)``)``,`\
`      ``TRUE`` ``~`` ``1`` ``+`` ``0.002`` ``*`` ``visit_day`` ``*`` ``(``1`` ``+`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``n``(``)``, ``0``, ``0.4``)``)`\
`    ``)``,`\
`    il6_pg_ml ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`pmax`](https://rdrr.io/r/base/Extremes.html)`(``0.1``, `[`pmin`](https://rdrr.io/r/base/Extremes.html)`(``100``, ``baseline_il6`` ``*`` ``factor``)``)``, ``2``)`\
`  ``)`\
\
`# Mean IL-6 and percent change from day 0 to day 168 by response type`\
`biomarker_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`filter`](https://rdrr.io/r/stats/filter.html)`(``visit_day`` `[`%in%`](https://rdrr.io/r/base/match.html)` `[`c`](https://rdrr.io/r/base/c.html)`(``0``, ``168``)``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``select``(``patient_id``, ``response_type``, ``visit_day``, ``il6_pg_ml``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``tidyr``::``pivot_wider``(``names_from ``=`` ``visit_day``, values_from ``=`` ``il6_pg_ml``, names_prefix ``=`` ``"day_"``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``mutate``(``percent_change ``=`` ``100`` ``*`` ``(``day_168`` ``-`` ``day_0``)`` ``/`` ``day_0``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``group_by``(``response_type``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``summarise``(`\
`    n ``=`` ``n``(``)``,`\
`    mean_baseline ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`mean`](https://rdrr.io/r/base/mean.html)`(``day_0``)``, ``1``)``,`\
`    mean_final ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`mean`](https://rdrr.io/r/base/mean.html)`(``day_168``)``, ``1``)``,`\
`    mean_change ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`mean`](https://rdrr.io/r/base/mean.html)`(``percent_change``)``, ``1``)``,`\
`    .groups ``=`` ``"drop"`\
`  ``)`\
`#> ``# A tibble: 3 × 5`\
`#>   response_type     n mean_baseline mean_final mean_change`\
`#>   ``<chr>``         ``<int>``         ``<dbl>``      ``<dbl>``       ``<dbl>`\
`#> ``1`` Non_Responder    18           9.4        9.2        -``2``  `\
`#> ``2`` Progressive       5           8         10.2        31.7`\
`#> ``3`` Responder        22           9.6        7.4       -``29`

\
`biomarker_result`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``biomarker_data``,`\
`  xvar ``=`` ``"visit_day"``,`\
`  yvar ``=`` ``"il6_pg_ml"``,`\
`  groupby ``=`` ``"response_type"``,`\
`  confidence ``=`` ``TRUE``,`\
`  smooth ``=`` ``TRUE``, ``# smoothed lines for biomarker data`\
`  xlabel ``=`` ``"Days Since Treatment Start"``,`\
`  ylabel ``=`` ``"IL-6 (pg/mL)"``,`\
`  title ``=`` ``"IL-6 Response Patterns During Immunotherapy"``,`\
`  colorPalette ``=`` ``"viridis"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``biomarker_result``$``plot``)`

![](30-linechart-comprehensive_files/figure-html/biomarker-analysis-1.png)

**Response patterns** in this simulation: responders show a progressive
decline in the inflammatory marker, non-responders stable levels with
minimal change, and progressive disease increasing inflammatory
activity. Early biomarker changes may predict long-term response and can
complement imaging and clinical assessments.

## Clinical Applications by Specialty

| Clinical Scenario | X-axis Variable | Y-axis Variable | Grouping Variable |
|:---|:---|:---|:---|
| Tumor marker trends | Months since diagnosis | PSA, CA-125, CEA levels | Tumor stage/grade |
| Chemotherapy response | Treatment cycles | Tumor size (RECIST) | Treatment regimen |
| Quality of life during treatment | Weeks since treatment start | EORTC QLQ scores | Performance status |
| Biomarker-guided therapy | Days since targeted therapy | PD-L1, circulating tumor DNA | Biomarker status |
| Survivorship monitoring | Years post-treatment | Late effects scores | Treatment modality |

Oncology Line Chart Applications {.table}

| Clinical Scenario | Outcome Measures | Clinical Targets | Typical Timeline |
|:---|:---|:---|:---|
| Blood pressure management | SBP/DBP (mmHg) | \<140/90 mmHg | Months to years |
| Lipid control monitoring | LDL cholesterol (mg/dL) | \<70 mg/dL (high risk) | 3-6 month intervals |
| Heart failure progression | EF%, BNP levels | Stable/improved EF | Quarterly assessments |
| Post-MI recovery | Exercise capacity, LVEF | Return to baseline function | 6-12 months post-MI |
| Device monitoring | ICD/pacemaker parameters | Appropriate device function | Continuous monitoring |

Cardiology Monitoring Applications {.table}

| Monitoring Domain | Key Variables | Time Resolution | Clinical Goals |
|:---|:---|:---|:---|
| Hemodynamic stability | MAP, cardiac output | Hours to days | Hemodynamic optimization |
| Respiratory function | P/F ratio, PEEP levels | Hourly to daily | Weaning from ventilator |
| Organ function recovery | Creatinine, liver enzymes | Daily assessments | Organ recovery |
| Sedation management | RASS scores, delirium | Shift-based scoring | Optimal sedation |
| Nutritional status | Albumin, weight changes | Daily to weekly | Adequate nutrition |

Critical Care Line Chart Applications {.table}

## Best Practices

### Missing Data

`linechart` drops rows with a missing or infinite X, Y or group value
and says how many in a Notice (section 5). Before plotting, look at who
is missing - for example by comparing outcomes across dropout patterns:

\
`# Synthetic scheduled visits. NA marks a missing outcome at a scheduled visit.`\
`clinical_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  patient_id ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(``1``:``6``, each ``=`` ``4``)``,`\
`  study_day ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``0``, ``28``, ``84``, ``168``)``, times ``=`` ``6``)``,`\
`  primary_outcome ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``14``, ``13``, ``12``, ``12``, ``10``, ``NA``, ``9``, ``8``, ``17``, ``15``, ``NA``, ``NA``,`\
`                      ``18``, ``16``, ``13``, ``12``, ``11``, ``NA``, ``11``, ``9``, ``15``, ``14``, ``12``, ``NA``)`\
`)`\
\
`missing_analysis`` ``<-`` ``clinical_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``dplyr``::``group_by``(``patient_id``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``dplyr``::``summarise``(`\
`    pattern ``=`` ``dplyr``::``case_when``(`\
`      `[`all`](https://rdrr.io/r/base/all.html)`(`[`is.na`](https://rdrr.io/r/base/NA.html)`(``primary_outcome``)``)`` ``~`` ``"No recorded outcomes"``,`\
`      `[`all`](https://rdrr.io/r/base/all.html)`(``!`[`is.na`](https://rdrr.io/r/base/NA.html)`(``primary_outcome``)``)`` ``~`` ``"Complete"``,`\
`      `[`is.na`](https://rdrr.io/r/base/NA.html)`(``primary_outcome``[`[`which.max`](https://rdrr.io/r/base/which.min.html)`(``study_day``)``]``)`` ``~`` ``"Final visit missing"``,`\
`      ``TRUE`` ``~`` ``"Earlier visit missing"`\
`    ``)``,`\
`    .groups ``=`` ``"drop"`\
`  ``)`\
\
`missing_plot`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``dplyr``::``left_join``(``clinical_data``, ``missing_analysis``, by ``=`` ``"patient_id"``)``,`\
`  xvar ``=`` ``"study_day"``,`\
`  yvar ``=`` ``"primary_outcome"``,`\
`  groupby ``=`` ``"pattern"``,`\
`  title ``=`` ``"Recorded Outcomes by Visit Availability"`\
`)`

### Colour, Theme and Labels

\
`publication_chart`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``hemoglobin_data``,`\
`  xvar ``=`` ``"visit_week"``,`\
`  yvar ``=`` ``"hemoglobin_g_dl"``,`\
`  groupby ``=`` ``"treatment_group"``,`\
`  colorPalette ``=`` ``"colorblind"``, ``# accessible to colourblind readers`\
`  theme ``=`` ``"publication"``,       ``# clean, high-contrast appearance`\
`  xlabel ``=`` ``"Weeks Since Treatment Initiation"``, ``# clear labels with units`\
`  ylabel ``=`` ``"Hemoglobin (g/dL)"``,`\
`  title ``=`` ``"Hemoglobin Response Over Time"``,`\
`  showRefline ``=`` ``TRUE``,          ``# clinical context`\
`  refline ``=`` ``12``,`\
`  reflineLabel ``=`` ``"Illustrative reference"``,`\
`  width ``=`` ``800``,                 ``# 300-1200 px`\
`  height ``=`` ``600``                 ``# 300-1000 px`\
`)`

### Statistical Reporting

With `trendline = TRUE` the correlation table gives Pearson *r* with its
95% CI and *p*-value, *R*-squared, the regression slope with its
*p*-value, and a Copy-Ready Summary sentence. A typical report:

    "Hemoglobin levels showed a significant positive correlation with time
    (r = 0.78, 95% CI: 0.65-0.87, p < 0.001), with an average increase
    of 0.45 g/dL per month."

When the same patients contribute several visits, say that these
statistics treat the observations as independent.

For groups, report the per-group slopes from the `Group Trend` rows:

    "Pain scores decreased in both treatment groups over 12 weeks (experimental
    slope = -0.8 points/week; control slope = -0.3 points/week)."

Two separate significant slopes do **not** show that the slopes differ:
that needs a test of the group x time interaction in a longitudinal
(e.g. mixed-effects) model, which `linechart` does not fit.

## Troubleshooting

### Irregular Time Points

**Problem**: clinical visits don’t occur at regular intervals
(`linechart` flags this with an “Unequal time intervals” Notice).

**Option 1 - use actual visit times** as a numeric X (days since
enrolment), with smoothing over the irregular intervals:

\
`start`` ``<-`` `[`as.Date`](https://rdrr.io/r/base/as.Date.html)`(``"2026-01-01"``)`\
`visit_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  enrollment_date ``=`` ``start``,`\
`  visit_date ``=`` ``start`` ``+`` `[`c`](https://rdrr.io/r/base/c.html)`(``1``, ``4``, ``7``, ``30``, ``32``, ``35``, ``80``, ``88``, ``92``, ``165``, ``170``, ``178``)``,`\
`  lab_result ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``14``, ``12``, ``13``, ``13``, ``12``, ``10``, ``10``, ``11``, ``9``, ``8``, ``9``, ``7``)`\
`)`\
`visit_data`` ``<-`` ``visit_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``mutate``(``actual_visit_day ``=`` `[`as.numeric`](https://rdrr.io/r/base/numeric.html)`(``visit_date`` ``-`` ``enrollment_date``)``)`\
\
`irregular_chart`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``visit_data``,`\
`  xvar ``=`` ``"actual_visit_day"``,`\
`  yvar ``=`` ``"lab_result"``,`\
`  smooth ``=`` ``TRUE`\
`)`

**Option 2 - standardise to visit windows.** Text categories are ordered
alphabetically, so give the windows an explicit level order:

\
`standardized_data`` ``<-`` ``visit_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``mutate``(`\
`    visit_period ``=`` ``case_when``(`\
`      ``actual_visit_day`` ``<=`` ``10`` ``~`` ``"Baseline"``,`\
`      ``actual_visit_day`` ``<=`` ``35`` ``~`` ``"Month 1"``,`\
`      ``actual_visit_day`` ``<=`` ``95`` ``~`` ``"Month 3"``,`\
`      ``TRUE`` ``~`` ``"Month 6"`\
`    ``)``,`\
`    visit_period ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``visit_period``,`\
`      levels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Baseline"``, ``"Month 1"``, ``"Month 3"``, ``"Month 6"``)``, ordered ``=`` ``TRUE``)`\
`  ``)`\
\
`window_chart`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``standardized_data``,`\
`  xvar ``=`` ``"visit_period"``,`\
`  yvar ``=`` ``"lab_result"`\
`)`

### Dates Read as Categories

**Problem**: visits are equally spaced on the plot, and the correlation
table shows an ANOVA row instead of a trend. The X column holds dates as
text, which `linechart` treats as categories. Convert it to a numeric
time (as in Option 1 above) or, in R, to a `Date`; a `Date` X gives a
slope per day.

### Highly Variable Data

**Problem**: large fluctuations obscure underlying trends.

\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``311``)`\
`noisy_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  time ``=`` ``1``:``25``,`\
`  variable_outcome ``=`` ``10`` ``+`` ``0.3`` ``*`` ``(``1``:``25``)`` ``+`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, sd ``=`` ``2``)`\
`)`\
\
`# Smoothed line with its uncertainty, individual points hidden`\
`smooth_chart`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``noisy_data``,`\
`  xvar ``=`` ``"time"``,`\
`  yvar ``=`` ``"variable_outcome"``,`\
`  smooth ``=`` ``TRUE``,`\
`  confidence ``=`` ``TRUE``,`\
`  points ``=`` ``FALSE`\
`)`\
\
`# For repeated visits, per-patient moving averages are descriptive.`\
`smoothed_data`` ``<-`` ``clinical_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``dplyr``::``arrange``(``patient_id``, ``study_day``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``dplyr``::``group_by``(``patient_id``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``dplyr``::``mutate``(`\
`    moving_avg ``=`` ``(``dplyr``::``lag``(``primary_outcome``)`` ``+`` ``primary_outcome`` ``+`\
`                  ``dplyr``::``lead``(``primary_outcome``)``)`` ``/`` ``3`\
`  ``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``dplyr``::``ungroup``(``)`

### Multiple Y Variables

**Problem**: you want to show several related outcomes. `linechart`
takes one `yvar`. If you stack measurements from the same people, use
the combined chart descriptively and account for within-person
dependence in the analysis.

\
`# Option 1: use bp_data from the grouped blood pressure example above.`\
`# Add a synthetic second outcome for this illustration.`\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``312``)`\
`two_outcomes`` ``<-`` ``dplyr``::``mutate``(`\
`  ``bp_data``, diastolic_bp ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(``0.55`` ``*`` ``systolic_bp`` ``+`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``dplyr``::``n``(``)``, sd ``=`` ``3``)``)`\
`)`\
`# Standardize and stack the two outcomes for descriptive comparison.`\
`standardized_data`` ``<-`` ``two_outcomes`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``dplyr``::``mutate``(`\
`    sbp_z ``=`` `[`as.numeric`](https://rdrr.io/r/base/numeric.html)`(`[`scale`](https://rdrr.io/r/base/scale.html)`(``systolic_bp``)``)``,`\
`    dbp_z ``=`` `[`as.numeric`](https://rdrr.io/r/base/numeric.html)`(`[`scale`](https://rdrr.io/r/base/scale.html)`(``diastolic_bp``)``)`\
`  ``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  ``tidyr``::``pivot_longer``(``cols ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``sbp_z``, ``dbp_z``)``, names_to ``=`` ``"bp_type"``, values_to ``=`` ``"z_score"``)`\
\
`multi_outcome_chart`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``standardized_data``,`\
`  xvar ``=`` ``"month"``,`\
`  yvar ``=`` ``"z_score"``,`\
`  groupby ``=`` ``"bp_type"``,`\
`  ylabel ``=`` ``"Standardized Blood Pressure (Z-score)"`\
`)`\
\
`# Option 2: separate charts`\
`sbp_chart`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(``data ``=`` ``two_outcomes``, xvar ``=`` ``"month"``, yvar ``=`` ``"systolic_bp"``)`\
`dbp_chart`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(``data ``=`` ``two_outcomes``, xvar ``=`` ``"month"``, yvar ``=`` ``"diastolic_bp"``)`

### Small Sample Sizes

**Problem**: few patients or time points. `linechart` warns when the
trend analysis has fewer than 5 points, the confidence band fewer than
10, or a group fewer than 3.

\
`pilot_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  patient_id ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"A"``, ``"B"``)``, each ``=`` ``4``)``,`\
`  time ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``0``, ``1``, ``3``, ``6``)``, times ``=`` ``2``)``,`\
`  outcome ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``15``, ``14``, ``13``, ``13``, ``12``, ``11``, ``10``, ``8``)`\
`)`\
\
`# Emphasize the data points without a confidence band.`\
`small_sample_chart`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``pilot_data``,`\
`  xvar ``=`` ``"time"``,`\
`  yvar ``=`` ``"outcome"``,`\
`  points ``=`` ``TRUE``,`\
`  confidence ``=`` ``FALSE``,`\
`  smooth ``=`` ``FALSE``,`\
`  title ``=`` ``"Eight Measurements from Two Patients"`\
`)`\
\
`# Spaghetti plot: each patient as a separate line`\
`individual_chart`` ``<-`` `[`linechart`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)`(`\
`  data ``=`` ``pilot_data``,`\
`  xvar ``=`` ``"time"``,`\
`  yvar ``=`` ``"outcome"``,`\
`  groupby ``=`` ``"patient_id"``,`\
`  theme ``=`` ``"minimal"`\
`)`

### Lines Join Means, Not Patients

When several observations share an X value (and `smooth = FALSE`), the
line joins the mean at each X and the points show the individual values,
so the line is not an individual trajectory. Use
`groupby = "patient_id"` (above) to draw individual trajectories.

## Publication and Presentation

### Essential Figure Elements

1.  **Clear axis labels** with units
2.  **Legible font sizes** (minimum 10pt)
3.  **Colourblind-friendly palettes** (`colorPalette = "colorblind"`)
4.  **Statistical information** (*p*-values, confidence intervals)
5.  **Sample sizes** for each group and time point
6.  **Reference lines** for clinical thresholds

For a journal figure, `theme = "publication"`,
`colorPalette = "colorblind"`, an empty `title` (the caption carries it)
and `confidence = TRUE` are a good start; for projection, increase
`width`/`height` and use a clear reference line.

### Caption Template

    Figure 1. Treatment response over time by intervention group.
    Lines join the mean primary endpoint value at each visit over 24 weeks of
    follow-up; the shaded band is the 95% CI. Control group (n=45, blue),
    Intervention group (n=43, red). Dotted horizontal line indicates clinical
    significance threshold (threshold value). [If slopes are compared,
    name the model used, e.g. a linear mixed-effects model fitted
    outside linechart.]

State which band is shown: with a continuous time axis it is the 95% CI
of the fitted linear (or LOESS) line, with categorical visits the
pointwise 95% CI of the mean.

### Interactive Elements

`linechart` produces static plots; hover information, group toggles,
time-range selection and toggled overlays need a separate interactive
tool (e.g. plotly).

## Options and Results Reference

### Options

| Option | Type | Default | Description |
|:---|:---|:---|:---|
| `data` | `Data` | — | Input data frame |
| `xvar` | `Variable` | `NULL` | X-axis variable (numeric time/sequence, `Date`, or ordered factor) |
| `yvar` | `Variable` | `NULL` | Y-axis continuous numeric outcome |
| `groupby` | `Variable` | `NULL` | Optional grouping factor for multiple series and stratified trends |
| `points` | `Bool` | `TRUE` | Display individual data points |
| `smooth` | `Bool` | `FALSE` | Apply LOESS smoothing to series |
| `confidence` | `Bool` | `FALSE` | Display 95% confidence ribbon (LOESS when `smooth = TRUE`; linear fit for a continuous X; pointwise mean ± *t* CI for repeated categorical X) |
| `trendline` | `Bool` | `FALSE` | Add linear regression trend overlay, correlation/stratified trend table, and assumption checks |
| `showRefline` | `Bool` | `FALSE` | Enable horizontal clinical reference line |
| `refline` | `Number` | `0` | Reference line value (drawn when `showRefline = TRUE`, including `0`) |
| `reflineLabel` | `String` | `"Reference"` | Annotation label for the reference line |
| `colorPalette` | `List` | `"default"` | `"default"` (honors jamovi palette), `"colorblind"` (Okabe-Ito), `"viridis"`, `"clinical"` (Tableau 10) |
| `theme` | `List` | `"jamovi"` | `"jamovi"` (active jamovi theme), `"minimal"`, `"classic"`, `"publication"` |
| `xlabel`, `ylabel`, `title` | `String` | `""` | Custom axis labels and chart title |
| `width`, `height` | `Integer` | `800`, `600` | Plot width (300–1200 px) and height (300–1000 px) |

### Results

| Result ID | Type | Visibility | Description |
|:---|:---|:---|:---|
| `todo` | `Html` | Empty state only | Onboarding Quick Start Guide when `xvar` or `yvar` is unset |
| `naturalSummary` | `Html` | `(xvar && yvar)` | Plain-language summary of dataset, groups, Y range, and trend |
| `summary` | `Table` | `(xvar && yvar)` | Observation count, unique X count, group counts/names, Y mean, median, SD, and range |
| `correlation` | `Table` | `(xvar && yvar && trendline)` | Pearson *r* (95% CI, *p*), *R*-squared, slope, Copy-Ready Summary, Spearman *r*, per-group stratified trends, ANOVA *F* (categorical X), and Statistical Validity caveat |
| `assumptions` | `Html` | `(xvar && yvar && trendline)` | Linearity (polynomial partial *F*-test), residual normality (Shapiro-Wilk with *n* \<= 5,000 guard), homoscedasticity (Spearman $`|e|`$), and clinical interpretation guidelines |
| `plot` | `Image` | `(xvar && yvar)` | Line chart re-rendered from the dataset (`requiresData: true`) |

## Summary

`linechart` supports longitudinal analysis, treatment monitoring,
biomarker evolution, quality improvement and comparative research.
Design for your audience, include clinical context with reference lines,
report how missing data were handled, report correlations with
confidence intervals and *p*-values, and remember that its trend
statistics treat repeated measurements as independent and that a formal
comparison of slopes needs a longitudinal model.
