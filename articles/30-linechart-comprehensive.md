# Line Charts for Clinical Time Series and Trend Analysis (linechart)

> Open **JJStatsPlot → Lines → Line Chart** in jamovi. The examples
> below show how to use the same analysis from R. The example datasets
> `linechart_simple`, `linechart_grouped`, `linechart_clinical` and
> `linechart_long` ship with jjstatsplot.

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
- **Trend and association statistics** (`trendline = TRUE`) include
  Pearson *r* with a Fisher-*z* 95% interval, Spearman rank correlation,
  the OLS regression slope and *R*-squared, and group trends when
  `groupby` is set. Categorical X uses a one-way ANOVA that assumes
  independent groups.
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

### Try the saved trajectories in jamovi

Open **Long-format trajectories and changes** in the Data Library
(`jjstatsplot_longitudinal.omv`). The 252 rows represent three visits
for each of 84 synthetic specimens, with 28 specimens per workflow.

1.  In **Visit means with pointwise intervals**, check the **Score**
    mean and interval for each **Workflow** at each visit. Toggle
    **Confidence intervals** off and back on. The means stay fixed.
2.  In **Weekly means without a fitted trend band**, the numeric
    **Week** axis joins the observed means. Leave **Confidence
    intervals** off. Turning it on here would add uncertainty around a
    fitted line.
3.  Both examples leave **Linear trend analysis** off because the
    specimens recur. For a change from baseline, return to the Advanced
    Raincloud analysis and check how **Specimen** links the three
    visits.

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

For continuous X, `trendline = TRUE` fits a **linear regression** of the
outcome on X.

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

For perfectly aligned or reversed ranks with ties, Line Chart computes
an exact two-sided permutation p-value. For example, let X be 1, 1, 1,
2, 2 and Y be 1, 1, 1, 3, 3. The ranks align perfectly. Under random
pairing only one of the ten distinct arrangements of Y is this extreme,
giving p = 0.10. The same pairs give this result in **Scatter Plot** and
**Correlation Matrix** with Spearman selected. For other tied ranks, the
asymptotic approximation can be unreliable in small samples.

### Confidence Intervals

`linechart` displays **95% confidence bands** (`confidence = TRUE`):

- with a continuous X and `smooth = FALSE`: the 95% CI of a fitted
  linear regression (`lm`) line;
- With `smooth = TRUE`, four distinct X values allow a LOESS curve. A
  band also requires finite prediction limits. A short series can have a
  fitted curve and no usable interval. Check the notice for the affected
  series. With fewer than four X values an ungrouped series uses the
  linear-fit band and a grouped series uses a plain line without a band.
  See [R LOESS
  predictions](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/predict.loess.html).
- with categorical X, a ribbon for the pointwise 95% *t* confidence
  intervals of the mean where each category has at least two
  observations within its group. A category with one observation leaves
  a gap in that group’s ribbon while the line still shows the observed
  value.

Prediction intervals (bounds for future individual observations) are not
drawn.

> **Repeated measures.** Trend tests, fitted bands and categorical ANOVA
> assume independent observations. For repeated observations, display
> the visit means and use a paired analysis or longitudinal model for
> change. A separate interval at each visit can describe that visit’s
> mean when each independent specimen contributes once per visit. It
> gives no interval for a paired change. Serial dependence in time
> series also warrants a suitable model.

### Interpretation Guidelines

Report the slope in outcome units per time unit with its uncertainty. A
clinical interpretation depends on the chosen outcome, time horizon, and
a prespecified change that matters to patients.

| Absolute Pearson correlation | Strength    |
|:-----------------------------|:------------|
| \< 0.30                      | Negligible  |
| 0.30–\<0.50                  | Weak        |
| 0.50–\<0.70                  | Moderate    |
| 0.70–\<0.90                  | Strong      |
| 0.90–1.00                    | Very strong |

Correlation-strength labels used by linechart (Mukaka, 2012); these
bands are descriptive conventions, not clinical thresholds {.table}

For a simple linear fit with an intercept, $`R^2=r^2`$, so linechart
labels $`R^2`$ on the same bands, applied to $`\sqrt{R^2}`$. Neither
label establishes predictive performance on new data.

| R² (Variance Explained) | Label shown by linechart |
|:------------------------|:-------------------------|
| \< 0.09                 | Negligible               |
| 0.09–\<0.25             | Weak                     |
| 0.25–\<0.49             | Moderate                 |
| 0.49–\<0.81             | Strong                   |
| ≥ 0.81                  | Very strong              |

R-squared labels used by linechart (conventions, not clinical
thresholds) {.table}

## Getting Started with the Example Datasets

### 1. Basic Time-Series Line Chart

``` r

data("linechart_simple", package = "jjstatsplot")
head(linechart_simple)
#> # A tibble: 6 × 3
#>   time_point value temperature
#>        <int> <dbl>       <dbl>
#> 1          1  57.4        21.5
#> 2          2  48.2        21.6
#> 3          3  53.3        19.9
#> 4          4  55.2        23.0
#> 5          5  54.5        20.8
#> 6          6  52.5        21.8

res_basic <- linechart(
  data = linechart_simple,
  xvar = "time_point",
  yvar = "value"
)

res_basic$summary$asDF
#>                          statistic count     value details
#> "n_obs"     Number of Observations   100        NA      NA
#> "n_x"      Number of X-axis Points   100        NA      NA
#> "n_groups"        Number of Groups     1        NA      NA
#> "y_mean"                    Y Mean    NA  75.41257      NA
#> "y_median"                Y Median    NA  76.20022      NA
#> "y_sd"        Y Standard Deviation    NA  15.31314      NA
#> "y_min"                  Y Minimum    NA  45.71772      NA
#> "y_max"                  Y Maximum    NA 103.95555      NA
```

``` r

print(res_basic$plot)
```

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

``` r

data("linechart_grouped", package = "jjstatsplot")

res_grouped <- linechart(
  data = linechart_grouped,
  xvar = "time_point",
  yvar = "lab_value",
  groupby = "treatment",
  confidence = TRUE,
  trendline = TRUE,
  colorPalette = "colorblind",
  theme = "publication"
)

res_grouped$summary$asDF
#>                             statistic count     value
#> "n_obs"        Number of Observations   146        NA
#> "n_x"         Number of X-axis Points    50        NA
#> "n_groups"           Number of Groups     3        NA
#> "group_names"             Group Names    NA        NA
#> "y_mean"                       Y Mean    NA  82.58692
#> "y_median"                   Y Median    NA  87.24852
#> "y_sd"           Y Standard Deviation    NA  25.25776
#> "y_min"                     Y Minimum    NA  14.54015
#> "y_max"                     Y Maximum    NA 130.19969
#>                                         details
#> "n_obs"                                    <NA>
#> "n_x"                                      <NA>
#> "n_groups"                                 <NA>
#> "group_names" Control, Treatment A, Treatment B
#> "y_mean"                                   <NA>
#> "y_median"                                 <NA>
#> "y_sd"                                     <NA>
#> "y_min"                                    <NA>
#> "y_max"                                    <NA>
res_grouped$correlation$asDF[, c("measure", "value", "ci_lower", "ci_upper", "pvalue")]
#>                                         measure      value   ci_lower
#> "pearson"                   Pearson Correlation -0.3725785 -0.5044926
#> "r2"                    R-squared (Effect Size)  0.1388148         NA
#> "slope"                        Regression Slope -0.6521088         NA
#> "copy"                       Copy-Ready Summary         NA         NA
#> "spearman"    Spearman Correlation (Rank-based) -0.3071427         NA
#> "group_1"      Group Trend: Control (Pearson r)  0.5790054  0.3557261
#> "group_2"  Group Trend: Treatment A (Pearson r) -0.7870088 -0.8761608
#> "group_3"  Group Trend: Treatment B (Pearson r) -0.9611032 -0.9778544
#> "validity"                 Statistical Validity         NA         NA
#>              ci_upper       pvalue
#> "pearson"  -0.2236676 3.638374e-06
#> "r2"               NA           NA
#> "slope"            NA 3.638374e-06
#> "copy"             NA           NA
#> "spearman"         NA 1.626700e-04
#> "group_1"   0.7397586 1.310036e-05
#> "group_2"  -0.6457930 5.400312e-11
#> "group_3"  -0.9321159 1.792788e-28
#> "validity"         NA           NA
```

``` r

print(res_grouped$plot)
```

![Grouped line chart with Okabe-Ito colourblind-safe palette, 95%
confidence ribbons, and per-group linear trend
overlays.](30-linechart-comprehensive_files/figure-html/grouped-plot-1.png)

Grouped line chart with Okabe-Ito colourblind-safe palette, 95%
confidence ribbons, and per-group linear trend overlays.

### 3. Clinical Reference Thresholds (Including Zero)

`showRefline` decouples enabling the reference line from its numeric
value, allowing clinical thresholds at `0` (such as zero change from
baseline) as well as upper/lower limits of normal:

``` r

data("linechart_clinical", package = "jjstatsplot")

res_ref <- linechart(
  data = linechart_clinical,
  xvar = "week",
  yvar = "tumor_marker",
  groupby = "disease_stage",
  showRefline = TRUE,
  refline = 100,
  reflineLabel = "Illustrative marker reference",
  xlabel = "Follow-up Week",
  ylabel = "Serum Tumor Marker (U/mL)",
  title = "Tumor Marker Trajectory by Disease Stage",
  theme = "minimal"
)

print(res_ref$plot)
```

![](30-linechart-comprehensive_files/figure-html/clinical-refline-1.png)

Common clinical references:

- **Laboratory normal ranges**: haemoglobin, liver enzymes, kidney
  function
- **Blood pressure**: a prespecified value appropriate for the setting
  and measurement protocol
- For pain scores, use a prespecified reference appropriate to the scale
  and study.
- **Quality metrics**: infection rates, readmission benchmarks

### 4. Categorical Visits (One-Way ANOVA) and LOESS Smoothing

When `xvar` is a factor (for example ordered clinic visits), `linechart`
preserves factor ordering (reordering numeric-label factors numerically
while keeping `ordered` class), connects single-group levels cleanly,
and reports a one-way ANOVA *F*-statistic with degrees of freedom when
`trendline = TRUE`. A character X from R is put in natural order (“Week
2” before “Week 10”). For any categorical X an information notice states
the order in which the points are joined; if that is not the
chronological order, reorder the factor levels (in jamovi: the data
editor’s level list).

The next example samples **different individuals at each visit**. Each
category contains 12 independent scores. Check for variation within
categories before reading the ANOVA. If every category has zero internal
variation, the residual mean square is zero. The ANOVA row explains why
*F* and its p-value are blank. Inspect the source values, especially if
group means were copied into individual rows.

``` r

set.seed(2026)
visit_df <- data.frame(
  visit = factor(
    rep(c("Baseline", "Month 3", "Month 6", "Month 12"), each = 12),
    levels = c("Baseline", "Month 3", "Month 6", "Month 12"),
    ordered = TRUE
  ),
  score = c(
    rnorm(12, 42, 6),
    rnorm(12, 50, 6),
    rnorm(12, 58, 6),
    rnorm(12, 64, 6)
  )
)

res_cat <- linechart(
  data = visit_df,
  xvar = "visit",
  yvar = "score",
  trendline = TRUE
)

res_cat$correlation$asDF[, c("measure", "value", "pvalue", "interpretation")]
#>                                 measure    value       pvalue
#> "anova"    ANOVA F-statistic (df 3, 44) 53.35758 1.050721e-14
#> "validity"         Statistical Validity       NA           NA
#>                                                                                                                                                                                                                                                                                                                                                             interpretation
#> "anova"                                                                                                                                                                                                                    Significant differences between the X-axis categories were detected (p < 0.05). Post-hoc testing is needed to identify which categories differ.
#> "validity" IMPORTANT LIMITATION: these statistics assume independent observations and pool across any groups. For longitudinal data with repeated measures or grouped cohorts they may overstate significance or mask within-group patterns (Simpson's paradox). Consider patient-level summaries, group-specific models, or mixed-effects models in specialised software.
```

For nonlinear continuous trajectories, enable `smooth = TRUE` (with
optional `confidence = TRUE` so the shaded ribbon matches the LOESS
curve):

``` r

data("linechart_long", package = "jjstatsplot")

res_smooth <- linechart(
  data = linechart_long,
  xvar = "day",
  yvar = "seasonal_value",
  points = FALSE,
  smooth = TRUE,
  confidence = TRUE,
  colorPalette = "viridis",
  theme = "classic"
)

print(res_smooth$plot)
```

![](30-linechart-comprehensive_files/figure-html/smooth-loess-1.png)

**Linear trend or smoothed line?**

- **Linear trend (`trendline = TRUE`)**: constant rate of change,
  dose-response relationships
- **Smoothed line (`smooth = TRUE`)**: complex patterns, seasonal
  effects, non-linear responses

**Reading the confidence band:**

- Width depends on sample size, variability and, for a fitted line, the
  distribution of X.
- Overlap of two 95% CIs is *not* a test - CIs can overlap while the
  difference is significant, so do not read overlap as “no difference”.

### 5. Data Quality Notices and Assumption Diagnostics

`linechart` surfaces actionable single-line
[`jmvcore::Notice`](https://rdrr.io/pkg/jmvcore/man/Analysis.html)
banners in priority order (`STRONG_WARNING` and `WARNING` at the top;
`INFO` at the bottom):

``` r

d_warn <- data.frame(
  time = c(1, 2, 5, 10, NA, 12),
  biomarker = c(10, 14, 20, 32, 18, Inf)
)

res_warn <- linechart(
  data = d_warn,
  xvar = "time",
  yvar = "biomarker",
  trendline = TRUE,
  confidence = TRUE
)

notices <- Filter(function(item) inherits(item, "Notice"), res_warn$items)
data.frame(
  name = names(notices),
  content = vapply(notices, function(x) as.character(x$content), character(1)),
  row.names = NULL
)
#>                 name
#> 1   smallSampleTrend
#> 2      smallSampleCI
#> 3    excludedMissing
#> 4  excludedNonFinite
#> 5 confidenceBandInfo
#>                                                                                                                                                                                                                                                                             content
#> 1                                                                                                                                                                                          Less than 5 data points available for trend analysis (n = 4). Results may be unreliable.
#> 2                                                                                                                                                                                         Small sample size (< 10 observations; n = 4) may produce unreliable confidence intervals.
#> 3                                                                                                                                                                                                           1 row(s) were excluded because of missing values; 4 rows were analyzed.
#> 4                                                                                        1 row(s) held infinite values (Inf or -Inf) and were excluded; 4 rows were analyzed. Infinite values are usually a division by zero or a log of zero upstream - check the source variable.
#> 5 The shaded band is the 95% confidence interval of a straight-line (linear regression) fit, while the plotted line connects the observed values. The band therefore describes a linear trend, not the line you see; enable Smooth line if you want the band and the line to match.
```

## Clinical Examples (Simulated Data)

The following simulations assign the outcome patterns in advance. Each
patient contributes several visits. The examples leave independent-row
trend tests and fitted confidence bands off. All reference lines are
illustrative and provide no treatment guidance.

### Example 1: Haemoglobin Monitoring During Cancer Treatment

Monitoring anaemia treatment in cancer patients receiving erythropoietin
(EPO) therapy.

``` r

set.seed(123)
n_patients <- 90
visit_weeks <- c(0, 2, 4, 8, 12, 16)

hemoglobin_data <- expand.grid(
  patient_id = paste0("P", sprintf("%03d", 1:n_patients)),
  visit_week = visit_weeks
) %>%
  left_join(
    data.frame(
      patient_id = paste0("P", sprintf("%03d", 1:n_patients)),
      treatment_group = sample(c("Control", "EPO_Low", "EPO_High"), n_patients,
        replace = TRUE, prob = c(0.3, 0.4, 0.3)
      ),
      baseline_hgb = rnorm(n_patients, mean = 9.5, sd = 1.2)
    ),
    by = "patient_id"
  ) %>%
  arrange(patient_id, visit_week)

# Treatment-specific trajectories
slope <- c(Control = -0.03, EPO_Low = 0.08, EPO_High = 0.12)
noise <- c(Control = 0.3, EPO_Low = 0.25, EPO_High = 0.2)
hemoglobin_data$hemoglobin_g_dl <- with(
  hemoglobin_data,
  baseline_hgb + slope[treatment_group] * visit_week +
    rnorm(nrow(hemoglobin_data), 0, noise[treatment_group])
)

# Keep values in a realistic range
hemoglobin_data$hemoglobin_g_dl <- round(pmax(6, pmin(16, hemoglobin_data$hemoglobin_g_dl)), 1)

head(hemoglobin_data, 12)
#>    patient_id visit_week treatment_group baseline_hgb hemoglobin_g_dl
#> 1        P001          0         EPO_Low     8.152270             8.4
#> 2        P001          2         EPO_Low     8.152270             7.9
#> 3        P001          4         EPO_Low     8.152270             8.7
#> 4        P001          8         EPO_Low     8.152270             9.3
#> 5        P001         12         EPO_Low     8.152270             8.8
#> 6        P001         16         EPO_Low     8.152270             9.6
#> 7        P002          0         Control     9.016538             8.9
#> 8        P002          2         Control     9.016538             8.5
#> 9        P002          4         Control     9.016538             8.4
#> 10       P002          8         Control     9.016538             8.3
#> 11       P002         12         Control     9.016538             8.5
#> 12       P002         16         Control     9.016538             8.1
```

In jamovi: `JJStatsPlot` -\> `Lines` -\> `Line Chart`. In R:

``` r

hemoglobin_result <- linechart(
  data = hemoglobin_data,
  xvar = "visit_week",
  yvar = "hemoglobin_g_dl",
  groupby = "treatment_group",
  confidence = FALSE,
  trendline = FALSE,
  points = TRUE,
  showRefline = TRUE,
  refline = 12,
  reflineLabel = "Illustrative hemoglobin reference",
  xlabel = "Weeks Since Treatment Start",
  ylabel = "Hemoglobin (g/dL)",
  title = "Hemoglobin Response to EPO Treatment",
  colorPalette = "clinical"
)

hemoglobin_result$summary$asDF
#>                             statistic count     value
#> "n_obs"        Number of Observations   540        NA
#> "n_x"         Number of X-axis Points     6        NA
#> "n_groups"           Number of Groups     3        NA
#> "group_names"             Group Names    NA        NA
#> "y_mean"                       Y Mean    NA  9.873889
#> "y_median"                   Y Median    NA  9.800000
#> "y_sd"           Y Standard Deviation    NA  1.216051
#> "y_min"                     Y Minimum    NA  6.900000
#> "y_max"                     Y Maximum    NA 14.100000
#>                                  details
#> "n_obs"                             <NA>
#> "n_x"                               <NA>
#> "n_groups"                          <NA>
#> "group_names" Control, EPO_High, EPO_Low
#> "y_mean"                            <NA>
#> "y_median"                          <NA>
#> "y_sd"                              <NA>
#> "y_min"                             <NA>
#> "y_max"                             <NA>
print(hemoglobin_result$plot)
```

![](30-linechart-comprehensive_files/figure-html/hemoglobin-analysis-1.png)

Compare the first and last means within each simulated group. The
simulation assigns a small negative slope to control and positive slopes
to the two EPO groups. Check whether any group mean reaches the
illustrative line by week 16. These programmed differences provide no
evidence of treatment efficacy.

### Example 2: Blood Pressure Response to Interventions

Hypertension management comparing lifestyle interventions, medication,
and combined therapy.

``` r

set.seed(456)
n_subjects <- 75
months <- 0:7

bp_data <- expand.grid(
  subject_id = paste0("BP", sprintf("%03d", 1:n_subjects)),
  month = months
) %>%
  left_join(
    data.frame(
      subject_id = paste0("BP", sprintf("%03d", 1:n_subjects)),
      intervention = sample(c("Lifestyle", "Medication", "Combined"), n_subjects,
        replace = TRUE, prob = c(0.35, 0.35, 0.3)
      ),
      baseline_sbp = rnorm(n_subjects, mean = 155, sd = 15)
    ),
    by = "subject_id"
  ) %>%
  arrange(subject_id, month)

# Intervention-specific reductions
bp_data <- bp_data %>%
  mutate(
    reduction = case_when(
      intervention == "Lifestyle" ~ 2 * sqrt(month) + rnorm(n(), 0, 2),
      intervention == "Medication" ~ ifelse(month <= 3, 8 * (month / 3), 8 + 2 * ((month - 3) / 5)) + rnorm(n(), 0, 3),
      TRUE ~ ifelse(month <= 2, 6 * (month / 2), 6 + 8 * ((month - 2) / 6)) + rnorm(n(), 0, 2)
    ),
    systolic_bp = round(pmax(90, pmin(200, baseline_sbp - reduction)))
  )

bp_data %>%
  filter(month %in% range(month)) %>%
  group_by(intervention, month) %>%
  summarise(mean_sbp = round(mean(systolic_bp), 1), .groups = "drop")
#> # A tibble: 6 × 3
#>   intervention month mean_sbp
#>   <chr>        <int>    <dbl>
#> 1 Combined         0     162.
#> 2 Combined         7     149.
#> 3 Lifestyle        0     155.
#> 4 Lifestyle        7     150.
#> 5 Medication       0     156.
#> 6 Medication       7     146.
```

``` r

bp_result <- linechart(
  data = bp_data,
  xvar = "month",
  yvar = "systolic_bp",
  groupby = "intervention",
  confidence = FALSE,
  trendline = FALSE,
  showRefline = TRUE,
  refline = 140,
  reflineLabel = "Illustrative blood pressure reference",
  xlabel = "Months Since Intervention Start",
  ylabel = "Systolic Blood Pressure (mmHg)",
  title = "Blood Pressure Response to Different Interventions",
  colorPalette = "colorblind",
  theme = "publication"
)

print(bp_result$plot)
```

![](30-linechart-comprehensive_files/figure-html/bp-analysis-1.png)

Compare each group’s starting mean and change through month 7. The
programmed reductions differ by group and month. The 140 mmHg line is an
example reference. A group mean cannot tell you how many individuals
crossed it.

### Example 3: Biomarker Response to Immunotherapy

Tracking an inflammatory biomarker (IL-6) during cancer immunotherapy.

``` r

set.seed(789)
n_patients <- 45
visit_days <- c(0, 21, 42, 84, 126, 168)

biomarker_data <- expand.grid(
  patient_id = paste0("IMM", sprintf("%03d", 1:n_patients)),
  visit_day = visit_days
) %>%
  left_join(
    data.frame(
      patient_id = paste0("IMM", sprintf("%03d", 1:n_patients)),
      response_type = sample(c("Responder", "Non_Responder", "Progressive"), n_patients,
        replace = TRUE, prob = c(0.4, 0.35, 0.25)
      ),
      baseline_il6 = rlnorm(n_patients, meanlog = 2, sdlog = 0.8)
    ),
    by = "patient_id"
  ) %>%
  arrange(patient_id, visit_day)

# Response-specific patterns
biomarker_data <- biomarker_data %>%
  mutate(
    factor = case_when(
      response_type == "Responder" ~ exp(-0.003 * visit_day) * (1 + rnorm(n(), 0, 0.2)),
      response_type == "Non_Responder" ~ 1 + 0.1 * sin(visit_day / 50) * (1 + rnorm(n(), 0, 0.3)),
      TRUE ~ 1 + 0.002 * visit_day * (1 + rnorm(n(), 0, 0.4))
    ),
    il6_pg_ml = round(pmax(0.1, pmin(100, baseline_il6 * factor)), 2)
  )

# Mean IL-6 and percent change from day 0 to day 168 by response type
biomarker_data %>%
  filter(visit_day %in% c(0, 168)) %>%
  select(patient_id, response_type, visit_day, il6_pg_ml) %>%
  tidyr::pivot_wider(names_from = visit_day, values_from = il6_pg_ml, names_prefix = "day_") %>%
  mutate(percent_change = 100 * (day_168 - day_0) / day_0) %>%
  group_by(response_type) %>%
  summarise(
    n = n(),
    mean_baseline = round(mean(day_0), 1),
    mean_final = round(mean(day_168), 1),
    mean_change = round(mean(percent_change), 1),
    .groups = "drop"
  )
#> # A tibble: 3 × 5
#>   response_type     n mean_baseline mean_final mean_change
#>   <chr>         <int>         <dbl>      <dbl>       <dbl>
#> 1 Non_Responder    18           9.4        9.2        -2  
#> 2 Progressive       5           8         10.2        31.7
#> 3 Responder        22           9.6        7.4       -29
```

``` r

biomarker_result <- linechart(
  data = biomarker_data,
  xvar = "visit_day",
  yvar = "il6_pg_ml",
  groupby = "response_type",
  confidence = FALSE,
  smooth = TRUE, # smoothed lines for biomarker data
  xlabel = "Days Since Treatment Start",
  ylabel = "IL-6 (pg/mL)",
  title = "IL-6 Response Patterns During Immunotherapy",
  colorPalette = "viridis"
)

print(biomarker_result$plot)
```

![](30-linechart-comprehensive_files/figure-html/biomarker-analysis-1.png)

The simulation uses the response label to generate each trajectory.
Compare the smoothed lines with the observed means at days 0 and 168.
The separation here cannot establish whether an early measurement
predicts later response in new patients.

## Clinical Applications by Specialty

| Clinical Scenario | X-axis Variable | Y-axis Variable | Grouping Variable |
|:---|:---|:---|:---|
| Tumor marker trends | Months since diagnosis | PSA, CA-125, CEA levels | Tumor stage/grade |
| Chemotherapy response | Treatment cycles | Tumor size (RECIST) | Treatment regimen |
| Quality of life during treatment | Weeks since treatment start | EORTC QLQ scores | Performance status |
| Biomarker-guided therapy | Days since targeted therapy | PD-L1, circulating tumor DNA | Biomarker status |
| Survivorship monitoring | Years post-treatment | Late effects scores | Treatment modality |

Oncology Line Chart Applications {.table}

| Clinical Scenario | Outcome Measures | Descriptive comparison | Example timeline |
|:---|:---|:---|:---|
| Blood pressure management | SBP/DBP (mmHg) | Change from baseline | Months to years |
| Lipid control monitoring | LDL cholesterol (mg/dL) | Absolute and relative change | 3-6 month intervals |
| Heart failure progression | EF%, BNP levels | Change in EF | Quarterly assessments |
| Post-MI recovery | Exercise capacity, LVEF | Change in exercise capacity | 6-12 months post-MI |
| Device monitoring | ICD/pacemaker parameters | Within-device variation | Continuous monitoring |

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

``` r

# Synthetic scheduled visits. NA marks a missing outcome at a scheduled visit.
clinical_data <- data.frame(
  patient_id = rep(1:6, each = 4),
  study_day = rep(c(0, 28, 84, 168), times = 6),
  primary_outcome = c(14, 13, 12, 12, 10, NA, 9, 8, 17, 15, NA, NA,
                      18, 16, 13, 12, 11, NA, 11, 9, 15, 14, 12, NA)
)

missing_analysis <- clinical_data %>%
  dplyr::group_by(patient_id) %>%
  dplyr::summarise(
    pattern = dplyr::case_when(
      all(is.na(primary_outcome)) ~ "No recorded outcomes",
      all(!is.na(primary_outcome)) ~ "Complete",
      is.na(primary_outcome[which.max(study_day)]) ~ "Final visit missing",
      TRUE ~ "Earlier visit missing"
    ),
    .groups = "drop"
  )

missing_plot <- linechart(
  data = dplyr::left_join(clinical_data, missing_analysis, by = "patient_id"),
  xvar = "study_day",
  yvar = "primary_outcome",
  groupby = "pattern",
  title = "Recorded Outcomes by Visit Availability"
)
```

### Colour, Theme and Labels

``` r

publication_chart <- linechart(
  data = hemoglobin_data,
  xvar = "visit_week",
  yvar = "hemoglobin_g_dl",
  groupby = "treatment_group",
  colorPalette = "colorblind", # accessible to colourblind readers
  theme = "publication",       # clean, high-contrast appearance
  xlabel = "Weeks Since Treatment Initiation", # clear labels with units
  ylabel = "Hemoglobin (g/dL)",
  title = "Hemoglobin Response Over Time",
  showRefline = TRUE,          # clinical context
  refline = 12,
  reflineLabel = "Illustrative reference",
  width = 800,                 # 300-1200 px
  height = 600                 # 300-1000 px
)
```

### Statistical Reporting

With continuous X and independent observations, `trendline = TRUE`
provides Pearson *r*, its 95% interval and p-value, *R*-squared and the
regression slope with its p-value. Specify the time unit and check the
fitted relationship. In grouped data the `Group Trend` rows display
Pearson *r* as the estimate and give the slope in the interpretation.

For repeated visits, report the number of patients as well as the number
of observations. Describe means at each visit and use a longitudinal
model for inference. To compare rates of change between groups, estimate
a group-by-time interaction and its uncertainty in that model.

## Troubleshooting

### Irregular Time Points

**Problem**: clinical visits don’t occur at regular intervals
(`linechart` flags this with an “Unequal time intervals” Notice).

**Option 1 - use actual visit times** as a numeric X (days since
enrolment), with smoothing over the irregular intervals:

``` r

start <- as.Date("2026-01-01")
visit_data <- data.frame(
  enrollment_date = start,
  visit_date = start + c(1, 4, 7, 30, 32, 35, 80, 88, 92, 165, 170, 178),
  lab_result = c(14, 12, 13, 13, 12, 10, 10, 11, 9, 8, 9, 7)
)
visit_data <- visit_data %>%
  mutate(actual_visit_day = as.numeric(visit_date - enrollment_date))

irregular_chart <- linechart(
  data = visit_data,
  xvar = "actual_visit_day",
  yvar = "lab_result",
  smooth = TRUE
)
```

**Option 2 - standardise to visit windows.** Text categories are ordered
alphabetically, so give the windows an explicit level order:

``` r

standardized_data <- visit_data %>%
  mutate(
    visit_period = case_when(
      actual_visit_day <= 10 ~ "Baseline",
      actual_visit_day <= 35 ~ "Month 1",
      actual_visit_day <= 95 ~ "Month 3",
      TRUE ~ "Month 6"
    ),
    visit_period = factor(visit_period,
      levels = c("Baseline", "Month 1", "Month 3", "Month 6"), ordered = TRUE)
  )

window_chart <- linechart(
  data = standardized_data,
  xvar = "visit_period",
  yvar = "lab_result"
)
```

### Dates Read as Categories

**Problem**: visits are equally spaced on the plot, and the correlation
table shows an ANOVA row instead of a trend. The X column holds dates as
text, which `linechart` treats as categories. Convert it to a numeric
time (as in Option 1 above) or, in R, to a `Date`; a `Date` X gives a
slope per day.

### Highly Variable Data

**Problem**: large fluctuations obscure underlying trends.

``` r

set.seed(311)
noisy_data <- data.frame(
  time = 1:25,
  variable_outcome = 10 + 0.3 * (1:25) + rnorm(25, sd = 2)
)

# Smoothed line with its uncertainty, individual points hidden
smooth_chart <- linechart(
  data = noisy_data,
  xvar = "time",
  yvar = "variable_outcome",
  smooth = TRUE,
  confidence = TRUE,
  points = FALSE
)

# For repeated visits, per-patient moving averages are descriptive.
smoothed_data <- clinical_data %>%
  dplyr::arrange(patient_id, study_day) %>%
  dplyr::group_by(patient_id) %>%
  dplyr::mutate(
    moving_avg = (dplyr::lag(primary_outcome) + primary_outcome +
                  dplyr::lead(primary_outcome)) / 3
  ) %>%
  dplyr::ungroup()
```

### Multiple Y Variables

**Problem**: you want to show several related outcomes. `linechart`
takes one `yvar`. If you stack measurements from the same people, use
the combined chart descriptively and account for within-person
dependence in the analysis.

``` r

# Option 1: use bp_data from the grouped blood pressure example above.
# Add a synthetic second outcome for this illustration.
set.seed(312)
two_outcomes <- dplyr::mutate(
  bp_data, diastolic_bp = round(0.55 * systolic_bp + rnorm(dplyr::n(), sd = 3))
)
# Standardize and stack the two outcomes for descriptive comparison.
standardized_data <- two_outcomes %>%
  dplyr::mutate(
    sbp_z = as.numeric(scale(systolic_bp)),
    dbp_z = as.numeric(scale(diastolic_bp))
  ) %>%
  tidyr::pivot_longer(cols = c(sbp_z, dbp_z), names_to = "bp_type", values_to = "z_score")

multi_outcome_chart <- linechart(
  data = standardized_data,
  xvar = "month",
  yvar = "z_score",
  groupby = "bp_type",
  ylabel = "Standardized Blood Pressure (Z-score)"
)

# Option 2: separate charts
sbp_chart <- linechart(data = two_outcomes, xvar = "month", yvar = "systolic_bp")
dbp_chart <- linechart(data = two_outcomes, xvar = "month", yvar = "diastolic_bp")
```

### Small Sample Sizes

**Problem**: few patients or time points. `linechart` warns when the
trend analysis has fewer than 5 points, the confidence band fewer than
10, or a group fewer than 3.

``` r

pilot_data <- data.frame(
  patient_id = rep(c("A", "B"), each = 4),
  time = rep(c(0, 1, 3, 6), times = 2),
  outcome = c(15, 14, 13, 13, 12, 11, 10, 8)
)

# Emphasize the data points without a confidence band.
small_sample_chart <- linechart(
  data = pilot_data,
  xvar = "time",
  yvar = "outcome",
  points = TRUE,
  confidence = FALSE,
  smooth = FALSE,
  title = "Eight Measurements from Two Patients"
)

# Spaghetti plot: each patient as a separate line
individual_chart <- linechart(
  data = pilot_data,
  xvar = "time",
  yvar = "outcome",
  groupby = "patient_id",
  theme = "minimal"
)
```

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
4.  **Uncertainty estimates** appropriate to the study design
5.  **Sample sizes** for each group and time point
6.  **Reference lines** for clinical thresholds

For a journal figure, try `theme = "publication"`,
`colorPalette = "colorblind"` and an empty `title` when the caption
carries the title. Include an interval only when it answers the question
and its assumptions suit the data.

### Caption Template

    Figure 1. Mean score by workflow at baseline, week 4 and week 8.
    Lines join visit means for 84 synthetic specimens, with 28 per workflow.
    Shaded bands show pointwise 95% intervals for the mean at each visit.
    The same specimens contribute to all three visits.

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
