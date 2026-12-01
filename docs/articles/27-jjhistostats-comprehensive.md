# jjhistostats: Histograms with One-Sample Tests, Clinical Presets and Distribution Diagnostics

> **Note:** The
> [`jjhistostats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)
> function is designed primarily for use within **jamovi’s GUI**
> (`JJStatsPlot` → `Distribution` → `Histogram`). The R calls below
> demonstrate every option and feature reproducibly.

## Overview

`jjhistostats` creates single-variable, multi-variable, and grouped
histograms that visualize the distribution of continuous variables. It
wraps
[`ggstatsplot::gghistostats`](https://rdrr.io/pkg/ggstatsplot/man/gghistostats.html)
and
[`ggstatsplot::grouped_gghistostats`](https://rdrr.io/pkg/ggstatsplot/man/grouped_gghistostats.html),
and adds optional one-sample location inference, publication-ready
density/mean overlays (`ggpubr`), distribution diagnostics (density,
Q-Q, and ECDF plots), severity-ranked clinical/statistical warnings, and
plain-language clinical interpretation.

Four one-sample statistical families are supported when **Statistical
results** (`resultssubtitle = TRUE`) is enabled. The `typestatistics`
option selects which one is reported in the subtitle:

- **Parametric (`"parametric"`, default)**: One-sample Student *t*-test
  with exact Hedges’ *g* and noncentral-*t* confidence intervals.
- **Nonparametric (`"nonparametric"`)**: One-sample Wilcoxon signed-rank
  test with rank-biserial correlation *r* (disclosing
  continuity-corrected normal approximation at small *n*, pseudomedian
  symmetry assumptions, and exact zero-tie exclusions).
- **Robust (`"robust"`)**: Bootstrap-*t* test on a symmetric trimmed
  mean (20% by default, `trimlevel`; `WRS2` two-sided; Phipson–Smyth
  one-sided with `B = 2000`, zero-exceedance floor patching, and
  zero-Winsorized-variance guards).
- **Bayesian (`"bayes"`)**: Bayesian one-sample *t*-test (`BayesFactor`)
  with user-configurable Cauchy prior scale `bfprior` (default 0.707),
  overflow-safe log-scale directional Bayes factors, and unconstrained
  posterior credible intervals.

The variable is compared with `testValue` only when
`enableOneSampleTest = TRUE`; otherwise ggstatsplot’s default null of 0
is used, which is rarely meaningful for clinical data. **None of these
is a normality test.** A non-significant result does not show that the
mean/median equals `testValue`. When a parametric test is shown, a
Shapiro-Wilk normality check is reported separately as a clinical
warning (it is not the subtitle test).

## Installation and Datasets

\
`# install.packages("remotes"); remotes::install_github("sbalci/jjstatsplot")`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`

These example datasets ship with the ClinicoPath umbrella package
(`remotes::install_github("sbalci/ClinicoPathJamoviModule")`), not with
jjstatsplot, so they are loaded with
`data(..., package = "ClinicoPath")`.

| Dataset | N | Key Features | Primary Use |
|----|---:|----|----|
| `jjhistostats_test` | 150 | `age_years`, `tumor_size_mm`, `bmi`, `psa_level`, `hemoglobin`, `treatment`, `disease_stage` | Basic, multi-variable, styling, binning, and grouped examples |
| `jjhistostats_labvalues` | 120 | `glucose`, `cholesterol`, `triglycerides`, `creatinine`, `patient_group` | `lab_values` preset, parametric & Bayesian tests |
| `jjhistostats_pathology` | 130 | `ki67_index`, `mitotic_count`, `tumor_cellularity`, `tumor_grade`, `organ` | `pathology_scores` preset with unit bin width |
| `jjhistostats_skewed` | 100 | `cea`, `ca199`, `afp`, `crp`, `cancer_type` | `biomarkers` preset, nonparametric & robust tests |
| `jjhistostats_grouped` | 180 | `age_years`, `biomarker_level`, `response_value`, `treatment`, `disease_stage` | Grouped histograms and faceted `ggpubr` plots |
| `jjhistostats_bimodal` | 140 | `age_bimodal`, `tumor_burden`, `population` | Distribution diagnostics (density, Q-Q, ECDF) & Shapiro–Wilk |
| `jjhistostats_small` | 25 | `age`, `measurement`, `score`, `group` | Small-sample and small-group edge cases |

## Data Requirements

The input data should be a data frame with:

- **Continuous variables** (`dep`): one or more numeric columns for
  histogram analysis
- **Grouping variable** (`grvar`, optional): a factor or character
  column for stratified analysis
- **Missing values**: excluded per variable
- **Reasonable sample size**: at least 10-15 observations per group for
  meaningful analysis

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjhistostats_test"``, package ``=`` ``"ClinicoPath"``)`\
[`str`](https://rdrr.io/r/utils/str.html)`(``jjhistostats_test``)`\
`#> tibble [150 × 9] (S3: tbl_df/tbl/data.frame)`\
`#>  $ patient_id   : int [1:150] 1 2 3 4 5 6 7 8 9 10 ...`\
`#>  $ age_years    : num [1:150] 78.5 55.2 66.4 69.6 66.9 ...`\
`#>  $ tumor_size_mm: num [1:150] 41.12 8.49 67.21 36.09 31.89 ...`\
`#>  $ bmi          : num [1:150] 26.5 29.9 26.7 29.8 25.8 ...`\
`#>  $ psa_level    : num [1:150] 2.82 6.55 9.17 5.79 8.7 ...`\
`#>  $ hemoglobin   : num [1:150] 13.1 14.3 15.3 15 12.3 ...`\
`#>  $ treatment    : Factor w/ 3 levels "Control","Treatment A",..: 2 2 2 2 2 2 1 2 3 2 ...`\
`#>  $ disease_stage: Factor w/ 3 levels "Early","Intermediate",..: 2 3 3 2 1 2 2 2 1 2 ...`\
`#>  $ hospital     : Factor w/ 3 levels "Site A","Site B",..: 1 2 2 2 1 1 3 3 2 3 ...`

### Key options at a glance

- **`typestatistics`**: which one-sample location test is shown in the
  subtitle (see Overview); `testValue`, `alternative`, `confLevel`,
  `trimlevel`, `bfprior`, `bfMessage`, `digits` and `seed` refine it.
- **`centralityline`**: vertical line for central tendency. With
  `centralitytype = "default"` it follows `typestatistics`: mean
  (parametric), median (nonparametric), trimmed mean (robust), MAP
  estimate (Bayesian).
- **`changebinwidth`** + **`binwidth`**: manual bin width (see
  [Binning](#binning)).
- **`addGGPubrPlot`** + **`ggpubrAddDensity`** / **`ggpubrAddMean`**: an
  additional ggpubr histogram with a density curve / mean line
  (`ggpubrAddDensity` has no effect unless `addGGPubrPlot = TRUE`).
- **`addDistributionDiagnostics`**: density, Q-Q (`ggpubrShowQQ`) and
  ECDF (`ggpubrShowECDF`) plots for judging normality visually.
- **`clinicalPreset`**, **`showInterpretation`**: clinical defaults and
  plain-language interpretation.

------------------------------------------------------------------------

## 1. Basic & Multi-Variable Histograms

By default, all 13 boolean display/testing checkboxes are `FALSE`,
producing a fast, purely descriptive histogram with automatic bin width
$`(\max(x) - \min(x)) / \sqrt{N_{\text{finite}}}`$.

\
`res_basic`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_test``,`\
`  dep ``=`` ``"age_years"`\
`)`\
`res_basic``$``plot`

![](27-jjhistostats-comprehensive_files/figure-html/basic-descriptive-1.png)

Selecting multiple continuous variables stacks them vertically with
automatically scaled height (`1.15 * length(dep) * plotheight`).

\
`res_multi`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_test``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"age_years"``, ``"tumor_size_mm"``, ``"bmi"``)``,`\
`  centralityline ``=`` ``TRUE``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  showInterpretation ``=`` ``TRUE`\
`)`\
`res_multi``$``plot`

![](27-jjhistostats-comprehensive_files/figure-html/multi-variable-1.png)

------------------------------------------------------------------------

## 2. Clinical Presets

Four presets configure statistical defaults for common pathology and
laboratory workflows while preserving any explicit non-default option
you pass:

- `"lab_values"`: parametric, mean centrality line, Bayes factor
  caption, clinical interpretation.
- `"biomarkers"`: nonparametric (Wilcoxon), median centrality line,
  clinical interpretation.
- `"patient_chars"`: parametric, mean centrality line, interpretation
  off.
- `"pathology_scores"`: nonparametric, unit manual bin width
  (`binwidth = 1.0`), median centrality line, clinical interpretation.

No preset switches on **Statistical results** (`resultssubtitle`): the
one-sample test compares against `testValue` (0 unless you set one), so
turn it on yourself together with a clinically meaningful test value.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjhistostats_labvalues"``, package ``=`` ``"ClinicoPath"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjhistostats_pathology"``, package ``=`` ``"ClinicoPath"``)`\
\
`res_lab`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_labvalues``,`\
`  dep ``=`` ``"glucose"``,`\
`  clinicalPreset ``=`` ``"lab_values"`\
`)`\
\
`res_path`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_pathology``,`\
`  dep ``=`` ``"mitotic_count"``,`\
`  clinicalPreset ``=`` ``"pathology_scores"`\
`)`\
`res_path``$``plot`

![](27-jjhistostats-comprehensive_files/figure-html/clinical-presets-1.png)

------------------------------------------------------------------------

## 3. One-Sample Statistical Tests & Directionality

Enable `resultssubtitle = TRUE` and `enableOneSampleTest = TRUE` to test
against a clinically meaningful reference threshold (`testValue`) rather
than `0`.

### Parametric one-sided test

\
`res_param`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_labvalues``,`\
`  dep ``=`` ``"glucose"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  enableOneSampleTest ``=`` ``TRUE``,`\
`  testValue ``=`` ``100``,`\
`  alternative ``=`` ``"greater"``,`\
`  confLevel ``=`` ``0.90``,`\
`  bfMessage ``=`` ``FALSE``,`\
`  digits ``=`` ``3``,`\
`  seed ``=`` ``20250101`\
`)`\
`res_param``$``plot`

![](27-jjhistostats-comprehensive_files/figure-html/parametric-one-sided-1.png)

### Nonparametric (Wilcoxon signed-rank) & Robust (trimmed-mean bootstrap-*t*)

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjhistostats_skewed"``, package ``=`` ``"ClinicoPath"``)`\
\
`res_np`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_skewed``,`\
`  dep ``=`` ``"crp"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  enableOneSampleTest ``=`` ``TRUE``,`\
`  testValue ``=`` ``5.0``,`\
`  alternative ``=`` ``"greater"`\
`)`\
\
`res_rob`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_skewed``,`\
`  dep ``=`` ``"ca199"``,`\
`  typestatistics ``=`` ``"robust"``,`\
`  trimlevel ``=`` ``0.15``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  enableOneSampleTest ``=`` ``TRUE``,`\
`  testValue ``=`` ``37.0``,`\
`  alternative ``=`` ``"two.sided"``,`\
`  confLevel ``=`` ``0.95``,`\
`  seed ``=`` ``42`\
`)`\
`res_rob``$``plot`

![](27-jjhistostats-comprehensive_files/figure-html/nonparametric-and-robust-1.png)

### Bayesian one-sample *t*-test

\
`res_bayes`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_labvalues``,`\
`  dep ``=`` ``"cholesterol"``,`\
`  typestatistics ``=`` ``"bayes"``,`\
`  bfprior ``=`` ``1.0``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  enableOneSampleTest ``=`` ``TRUE``,`\
`  testValue ``=`` ``200``,`\
`  alternative ``=`` ``"less"``,`\
`  confLevel ``=`` ``0.95``,`\
`  seed ``=`` ``42`\
`)`\
`res_bayes``$``plot`

![](27-jjhistostats-comprehensive_files/figure-html/bayesian-test-1.png)

### Choosing a method

- **Use parametric** (one-sample t-test) for roughly symmetric data or
  moderately large samples
- **Use nonparametric** (Wilcoxon signed-rank) for skewed or ordinal
  data; it tests location (pseudo-median), not the mean
- **Use robust** (trimmed mean) when outliers are present
- **Use Bayesian** when you want the relative evidence (Bayes factor)
  for the test value versus an alternative

### Reading the result

- **p \<= alpha**: the location (mean, pseudo-median or trimmed mean)
  differs from `testValue` more than expected by chance
- **p \> alpha**: the data are compatible with `testValue`, but this
  does not prove the location equals it
- **Visual inspection**: Always combine with the histogram; a
  Shapiro-Wilk warning (parametric test) flags marked non-normality

------------------------------------------------------------------------

## 4. Grouped Analysis, Aesthetics, Labels & Theme

Specify `grvar` to create faceted per-group histograms (`plot2`), and
customize bin width, colors, centrality lines, labels, dimensions, and
theme.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjhistostats_grouped"``, package ``=`` ``"ClinicoPath"``)`\
\
`res_grouped`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_grouped``,`\
`  dep ``=`` ``"biomarker_level"``,`\
`  grvar ``=`` ``"treatment"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  centralityline ``=`` ``TRUE``,`\
`  centralitytype ``=`` ``"nonparametric"``,`\
`  centralitylinecolor ``=`` ``"#D55E00"``,`\
`  centralitylinewidth ``=`` ``1.5``,`\
`  centralitylinetype ``=`` ``"dotted"``,`\
`  changebinwidth ``=`` ``TRUE``,`\
`  binwidth ``=`` ``5.0``,`\
`  binfill ``=`` ``"#56B4E9"``,`\
`  bincolor ``=`` ``"#003366"``,`\
`  binalpha ``=`` ``0.65``,`\
`  xlab ``=`` ``"Biomarker concentration (ng/mL)"``,`\
`  title ``=`` ``"Biomarker Distribution by Treatment Arm"``,`\
`  caption ``=`` ``"ClinicoPath grouped histogram example"``,`\
`  plotwidth ``=`` ``650``,`\
`  plotheight ``=`` ``450``,`\
`  originaltheme ``=`` ``TRUE`\
`)`\
`res_grouped``$``plot2`

![](27-jjhistostats-comprehensive_files/figure-html/grouped-and-styled-1.png)

Custom subtitles are displayed when `resultssubtitle = FALSE`:

\
`res_sub`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_test``,`\
`  dep ``=`` ``"hemoglobin"``,`\
`  resultssubtitle ``=`` ``FALSE``,`\
`  title ``=`` ``"Baseline Hemoglobin"``,`\
`  subtitle ``=`` ``"Descriptive cohort distribution (no hypothesis test)"``,`\
`  xlab ``=`` ``"Hemoglobin (g/dL)"`\
`)`\
`res_sub``$``plot`

![](27-jjhistostats-comprehensive_files/figure-html/custom-subtitle-1.png)

------------------------------------------------------------------------

## 5. Publication-Ready `ggpubr` Plots & Distribution Diagnostics

When `ggpubrAddDensity = TRUE`, both `ggpubrPlot` and `ggpubrPlot2`
automatically plot bars on the probability-density scale
(`y = "density"`, `ylab = "Density"`) so bars and density curves share
the exact same axis.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjhistostats_bimodal"``, package ``=`` ``"ClinicoPath"``)`\
\
`res_diag`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_grouped``,`\
`  dep ``=`` ``"response_value"``,`\
`  grvar ``=`` ``"disease_stage"``,`\
`  addGGPubrPlot ``=`` ``TRUE``,`\
`  ggpubrPalette ``=`` ``"#0073C2FF"``,`\
`  ggpubrAddDensity ``=`` ``TRUE``,`\
`  ggpubrAddMean ``=`` ``TRUE``,`\
`  addDistributionDiagnostics ``=`` ``TRUE``,`\
`  ggpubrDensityColor ``=`` ``"#009E73"``,`\
`  ggpubrShowQQ ``=`` ``TRUE``,`\
`  ggpubrShowECDF ``=`` ``TRUE``,`\
`  showInterpretation ``=`` ``TRUE`\
`)`\
`res_diag``$``ggpubrPlot`

![](27-jjhistostats-comprehensive_files/figure-html/ggpubr-and-diagnostics-1.png)

\
`res_diag``$``densityPlot`

![](27-jjhistostats-comprehensive_files/figure-html/ggpubr-and-diagnostics-2.png)

\
`res_diag``$``qqPlot`

![](27-jjhistostats-comprehensive_files/figure-html/ggpubr-and-diagnostics-3.png)

\
`res_diag``$``ecdfPlot`

![](27-jjhistostats-comprehensive_files/figure-html/ggpubr-and-diagnostics-4.png)

------------------------------------------------------------------------

## 6. Binning

Automatic binning (`changebinwidth = FALSE`) uses bin width
$`(\max(x) - \min(x)) / \sqrt{N_{\text{finite}}}`$; set
`changebinwidth = TRUE` and `binwidth` to override it. The same variable
with different bin widths:

\
`# Automatic binning (recommended starting point)`\
`auto_bins`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_test``,`\
`  dep ``=`` ``"age_years"``,`\
`  changebinwidth ``=`` ``FALSE`\
`)`\
\
`# Fine binning (many narrow bins)`\
`fine_bins`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_test``,`\
`  dep ``=`` ``"age_years"``,`\
`  changebinwidth ``=`` ``TRUE``,`\
`  binwidth ``=`` ``2`\
`)`\
\
`# Coarse binning (few wide bins)`\
`coarse_bins`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_test``,`\
`  dep ``=`` ``"age_years"``,`\
`  changebinwidth ``=`` ``TRUE``,`\
`  binwidth ``=`` ``10`\
`)`\
`coarse_bins``$``plot`

![](27-jjhistostats-comprehensive_files/figure-html/binning-strategies-1.png)

General binning guidelines:

- Automatic binning is good for initial exploration
- Manual binning considerations: small datasets (n \< 50): 5-10 bins;
  medium datasets (n = 50-200): 10-20 bins; large datasets (n \> 200):
  20+ bins
- Rule of thumb for bin width:
  `binwidth ≈ (max - min) / desired_number_of_bins`
- For integer data (counts, scores), consider `binwidth = 1`

------------------------------------------------------------------------

## 7. Interpretation and Clinical Use

### Histogram shape assessment

- **Normal**: Bell-shaped, symmetric around mean
- **Right-skewed**: Long tail extending to the right
- **Left-skewed**: Long tail extending to the left
- **Bimodal**: Two distinct peaks
- **Uniform**: Relatively flat across the range

### Best practices

1.  **Choose appropriate variables**: ensure variables are truly
    continuous; check for reasonable ranges and outliers.
2.  **Sample size considerations**: minimum 10-15 observations for a
    basic histogram. Normality tests have little power in small samples
    and flag trivial departures in large ones; rely mainly on the
    histogram and Q-Q plot.
3.  **Handle missing data**: understand missing data patterns and
    document exclusions due to missing values.
4.  **Outlier assessment**: identify potential outliers before analysis;
    consider robust methods if outliers are present.

### Distribution analysis in research

Histograms are essential for:

- **Data exploration**: Understanding variable distributions before
  analysis
- **Assumption checking**: Visually judging normality before parametric
  tests (see `addDistributionDiagnostics`)
- **Outlier detection**: Identifying unusual values
- **Data quality assessment**: Detecting measurement errors or data
  entry issues

Typical research scenarios:

1.  **Clinical Trials**: Assess baseline characteristics and endpoint
    distributions
2.  **Epidemiology**: Examine exposure and outcome variable
    distributions
3.  **Laboratory Medicine**: Explore distributions for quality control
    and reference-interval studies
4.  **Biomarker Studies**: Understand biomarker distributions across
    populations

### Normality assessment workflow

\
`# Use the bundled teaching data.`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
`clinical_data`` ``<-`` ``histopathology`\
\
`# Step 1: Initial exploration`\
`initial_assessment`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Age"``, ``"MeasurementA"``)``,`\
`  addGGPubrPlot ``=`` ``TRUE``,`\
`  ggpubrAddDensity ``=`` ``TRUE``,`\
`  centralityline ``=`` ``TRUE`\
`)`\
\
`# Step 2: Visual normality diagnostics (density, Q-Q, ECDF)`\
`normality_check`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep ``=`` ``"MeasurementA"``,`\
`  addDistributionDiagnostics ``=`` ``TRUE``,`\
`  ggpubrShowQQ ``=`` ``TRUE``,`\
`  ggpubrShowECDF ``=`` ``TRUE`\
`)`\
\
`# Step 3: Stratified analysis`\
`stratified_analysis`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep ``=`` ``"MeasurementA"``,`\
`  grvar ``=`` ``"Group"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
\
`# Step 4: Decision for downstream analysis`\
`# Consider the distribution alongside the sampling design and estimand.`

------------------------------------------------------------------------

## 8. Edge Cases & Built-in Safety Guards

`jjhistostats` includes explicit clinical and numerical guards for small
samples, missing grouping values, `n < 3` subgroups, constant values,
and heavy ties in the trimmed core.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjhistostats_small"``, package ``=`` ``"ClinicoPath"``)`\
\
`` # Small sample (n = 25) and small groups (< 10): surfaces advisory warnings in `todo` ``\
`res_small`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``jjhistostats_small``,`\
`  dep ``=`` ``"score"``,`\
`  grvar ``=`` ``"group"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
`# Subgroup with n = 2 refuses statistical subtitle rather than collapsing Hedges' g to 0`\
`df_tiny`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  v ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``1``:``10``, ``20``, ``25``)``,`\
`  g ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(`[`rep`](https://rdrr.io/r/base/rep.html)`(``"Adequate"``, ``10``)``, ``"Tiny"``, ``"Tiny"``)``)`\
`)`\
`res_tiny`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``df_tiny``,`\
`  dep ``=`` ``"v"``,`\
`  grvar ``=`` ``"g"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
`res_tiny``$``plot2`

![](27-jjhistostats-comprehensive_files/figure-html/edge-cases-1.png)

## 9. Troubleshooting

1.  **“The dataset contains no complete rows.”** or **“No data to plot
    for ‘…’”**
    - Check for missing values in selected variables and any active row
      filters
    - Ensure at least some complete cases exist
2.  **Binning issues**
    - If automatic binning creates too few/many bins, use manual
      `binwidth`
    - For integer data, consider `binwidth = 1`
    - For continuous data, experiment with different bin widths
3.  **Performance issues**
    - Datasets above 5,000 rows trigger a “Large dataset” note; the
      Bayesian method is the slowest
    - Multiple variables create multiple plots - expect longer
      processing

Example error handling when scripting:

\
`# An intentionally invalid dataset for this error-handling example.`\
`my_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(``continuous_var ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(``NA_real_``, ``6``)``)`\
[`tryCatch`](https://rdrr.io/r/base/conditions.html)`(`\
`  ``{`\
`    ``result`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`      data ``=`` ``my_data``,`\
`      dep ``=`` ``"continuous_var"``,`\
`      typestatistics ``=`` ``"parametric"`\
`    ``)`\
`  ``}``,`\
`  error ``=`` ``function``(``e``)`` ``{`\
`    `[`message`](https://rdrr.io/r/base/message.html)`(``"Error in histogram analysis: "``, ``e``$``message``)`\
`    `[`message`](https://rdrr.io/r/base/message.html)`(``"Check your data structure and variable types"``)`\
\
`    ``# Diagnostic information`\
`    `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Data structure:\n"``)`\
`    `[`str`](https://rdrr.io/r/utils/str.html)`(``my_data``)`\
`    `[`cat`](https://rdrr.io/r/base/cat.html)`(``"\nVariable summary:\n"``)`\
`    `[`summary`](https://rdrr.io/r/base/summary.html)`(``my_data``$``continuous_var``)`\
`  ``}`\
`)`

## References

- Patil, I. (2021). Visualizations with statistical details: The
  `ggstatsplot` approach. *Journal of Open Source Software*, 6(61),
  3167.
- Patil, I. (2021). `statsExpressions`: R package for tidy dataframes
  and expressions with statistical details. *Journal of Open Source
  Software*, 6(61), 3236.
- Kassambara, A. (2023). `ggpubr`: `ggplot2` Based Publication Ready
  Plots.
- Mair, P., & Wilcox, R. (2020). Robust statistical methods in R using
  the `WRS2` package. *Behavior Research Methods*, 52, 464–488.
- Morey, R. D., & Rouder, J. N. (2024). `BayesFactor`: Computation of
  Bayes Factors for Common Designs.
- Ben-Shachar, M. S., Lüdecke, D., & Makowski, D. (2020). `effectsize`:
  Estimation of Effect Size Indices and Standardized Parameters.
  *Journal of Open Source Software*, 5(56), 2815.

## Session Information

\
[`sessionInfo`](https://rdrr.io/r/utils/sessionInfo.html)`(``)`\
`#> R version 4.6.0 (2026-04-24)`\
`#> Platform: aarch64-apple-darwin23`\
`#> Running under: macOS 27.2.1`\
`#> `\
`#> Matrix products: default`\
`#> BLAS:   /Library/Frameworks/R.framework/Versions/4.6/Resources/lib/libRblas.0.dylib `\
`#> LAPACK: /Library/Frameworks/R.framework/Versions/4.6/Resources/lib/libRlapack.dylib;  LAPACK version 3.12.1`\
`#> `\
`#> locale:`\
`#> [1] C.UTF-8/C.UTF-8/C.UTF-8/C/C.UTF-8/C.UTF-8`\
`#> `\
`#> time zone: Europe/Istanbul`\
`#> tzcode source: internal`\
`#> `\
`#> attached base packages:`\
`#> [1] stats     graphics  grDevices utils     datasets  methods   base     `\
`#> `\
`#> other attached packages:`\
`#> [1] jjstatsplot_1.1.7`\
`#> `\
`#> loaded via a namespace (and not attached):`\
`#>   [1] RColorBrewer_1.1-3        ggrain_0.1.2             `\
`#>   [3] jsonlite_2.0.0            datawizard_1.4.0         `\
`#>   [5] correlation_0.8.8         magrittr_2.0.5           `\
`#>   [7] TH.data_1.1-5             estimability_2.0.0       `\
`#>   [9] farver_2.1.2              rmarkdown_2.32           `\
`#>  [11] fs_2.1.0                  ragg_1.5.2               `\
`#>  [13] vctrs_0.7.3               paletteer_1.7.0          `\
`#>  [15] effectsize_1.0.3          rstatix_1.1.0            `\
`#>  [17] htmltools_0.5.9           forcats_1.0.1            `\
`#>  [19] polynom_1.4-1             curl_8.0.0               `\
`#>  [21] haven_2.5.5               distributional_0.9.0     `\
`#>  [23] broom_1.0.13              Formula_1.2-6            `\
`#>  [25] sass_0.4.10               parallelly_1.48.0        `\
`#>  [27] bslib_0.12.0              htmlwidgets_1.6.4        `\
`#>  [29] desc_1.4.3                plyr_1.8.9               `\
`#>  [31] sandwich_3.1-3            emmeans_2.0.4            `\
`#>  [33] zoo_1.9-0                 lubridate_1.9.5          `\
`#>  [35] cachem_1.1.0              igraph_2.3.3             `\
`#>  [37] mime_0.13                 lifecycle_1.0.5          `\
`#>  [39] pkgconfig_2.0.3           Matrix_1.7-6             `\
`#>  [41] R6_2.6.1                  fastmap_1.2.0            `\
`#>  [43] future_1.75.0             shiny_1.14.0             `\
`#>  [45] BayesFactor_0.9.12-4.8    digest_0.6.39            `\
`#>  [47] reshape_0.8.10            rematch2_2.1.2           `\
`#>  [49] patchwork_1.3.2           textshaping_1.0.5        `\
`#>  [51] ggpubr_1.0.0              labeling_0.4.3           `\
`#>  [53] progressr_1.0.0           WRS2_1.1-7               `\
`#>  [55] timechange_0.4.0          polyclip_1.10-7          `\
`#>  [57] abind_1.4-8               compiler_4.6.0           `\
`#>  [59] withr_3.0.3               S7_0.2.2                 `\
`#>  [61] backports_1.5.1           ggcorrplot_0.3.0         `\
`#>  [63] viridis_0.6.5             carData_3.0-6            `\
`#>  [65] Rttf2pt1_1.3.14           ggforce_0.5.0            `\
`#>  [67] ggsignif_0.6.4            MASS_7.3-66              `\
`#>  [69] lava_1.9.3                ggpp_0.6.1               `\
`#>  [71] tools_4.6.0               otel_0.2.0               `\
`#>  [73] extrafontdb_1.1           httpuv_1.6.17            `\
`#>  [75] statsExpressions_2.1.1    future.apply_1.20.2      `\
`#>  [77] nnet_7.3-21               glue_1.8.1               `\
`#>  [79] promises_1.5.0            grid_4.6.0               `\
`#>  [81] generics_0.1.4            recipes_1.4.0            `\
`#>  [83] ggsegmentedtotalbar_0.1.0 gtable_0.3.6             `\
`#>  [85] class_7.3-24              tidyr_1.3.2              `\
`#>  [87] hms_1.1.4                 data.table_1.18.6.1      `\
`#>  [89] car_3.1-5                 ggrepel_0.9.8            `\
`#>  [91] pillar_1.11.1             ggdist_3.3.3             `\
`#>  [93] stringr_1.6.0             ggExtra_0.11.0           `\
`#>  [95] ggprism_1.0.7             later_1.4.8              `\
`#>  [97] splines_4.6.0             dplyr_1.2.1              `\
`#>  [99] tweenr_2.0.3              moments_0.14.1           `\
`#> [101] lattice_0.23-1            survival_3.8-12          `\
`#> [103] ggstatsplot_1.1.1         tidyselect_1.2.1         `\
`#> [105] easyalluvial_0.4.1        miniUI_0.1.2             `\
`#> [107] pbapply_1.7-5             knitr_1.52               `\
`#> [109] gridExtra_2.3.1           waffle_1.0.2             `\
`#> [111] xfun_0.61                 hardhat_1.4.3            `\
`#> [113] jmvcore_2.7.38            timeDate_4052.112        `\
`#> [115] DT_0.34.0                 stringi_1.8.9            `\
`#> [117] yaml_2.3.12               boot_1.3-32              `\
`#> [119] evaluate_1.0.5            codetools_0.2-20         `\
`#> [121] extrafont_0.20            tibble_3.3.1             `\
`#> [123] cli_3.6.6                 RcppParallel_6.2.1       `\
`#> [125] rpart_4.1.27              xtable_1.8-8             `\
`#> [127] parameters_0.29.3         systemfonts_1.3.2        `\
`#> [129] jquerylib_0.1.4           Rcpp_1.1.2               `\
`#> [131] globals_0.19.1            coda_0.19-4.1            `\
`#> [133] parallel_4.6.0            rstantools_2.7.1         `\
`#> [135] MatrixModels_0.5-4        pkgdown_2.2.1            `\
`#> [137] gower_1.0.2               ggplot2_4.0.3            `\
`#> [139] bayestestR_0.19.0         ggalluvial_0.12.6        `\
`#> [141] listenv_1.0.0             viridisLite_0.4.3        `\
`#> [143] mvtnorm_1.4-2             ipred_0.9-16             `\
`#> [145] scales_1.4.0              prodlim_2026.03.11       `\
`#> [147] ggridges_0.5.7            insight_1.5.4            `\
`#> [149] purrr_1.2.2               rlang_1.3.0              `\
`#> [151] cowplot_1.2.0             multcomp_1.4-32`
