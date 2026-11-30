# jjwithinstats: Comprehensive Within-Subjects Analysis

## Introduction to jjwithinstats

The `jjwithinstats` function is a powerful wrapper around the
[`ggstatsplot::ggwithinstats`](https://www.indrapatil.com/ggstatsplot/reference/ggwithinstats.html)
function that creates publication-ready violin-box plots for
within-subjects (repeated measures) designs. Within-subjects designs are
fundamental in research where the same participants are measured at
multiple time points or under different conditions, making this tool
essential for longitudinal studies, clinical trials, and experimental
research.

### Key Features

- **Repeated Measures Analysis**: Compare 2-4 measurements from the same
  subjects
- **Statistical Flexibility**: Parametric, nonparametric, robust, and
  Bayesian tests
- **Visual Customization**: Violin plots, box plots, individual data
  points, and connection lines
- **Pairwise Comparisons**: Multiple comparison corrections and effect
  size calculations
- **Performance Optimized**: Enhanced caching and data preparation for
  faster rendering
- **Publication-Ready**: High-quality outputs suitable for manuscripts
  and presentations

### Loading Required Libraries

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`dplyr`](https://dplyr.tidyverse.org)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`tidyr`](https://tidyr.tidyverse.org)`)`\
\
`# For this vignette, we'll create sample data`\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``123``)`

## Basic Within-Subjects Analysis

### Simple Pre-Post Design

The most common within-subjects design compares measurements before and
after an intervention:

\
`# Create pre-post treatment data`\
`prepost_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  subject_id ``=`` ``1``:``20``,`\
`  pre_treatment ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``85``, sd ``=`` ``12``)``,`\
`  post_treatment ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``75``, sd ``=`` ``10``)`\
`)`\
\
`# Add realistic correlation`\
`prepost_data``$``post_treatment`` ``<-`` ``prepost_data``$``pre_treatment`` ``-`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``8``, sd ``=`` ``5``)`\
\
`# Create basic within-subjects plot`\
`result_basic`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``prepost_data``,`\
`  dep1 ``=`` ``"pre_treatment"``,`\
`  dep2 ``=`` ``"post_treatment"``,`\
`  mytitle ``=`` ``"Treatment Effect Analysis"``,`\
`  xtitle ``=`` ``"Time Point"``,`\
`  ytitle ``=`` ``"Outcome Score"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_basic``)`

### Understanding Within-Subjects Design

#### Key Concepts

**Within-Subjects Design Advantages:** - Removes stable between-subject
differences from the comparison - Usually more statistical power for a
given sample size (when the repeated measurements are positively
correlated) - Each participant serves as their own control - Ideal for
studying change over time

**Data Requirements:** - Wide format: Each row represents one subject -
Multiple columns for different time points/conditions - Complete cases:
subjects missing any selected measurement are excluded listwise (at
least 3 complete subjects needed) - Numeric measurements only

## Three Time Points Analysis

### Therapy Effectiveness Study

\
`# Create therapy effectiveness data`\
`therapy_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  patient_id ``=`` ``1``:``25``,`\
`  baseline_anxiety ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, mean ``=`` ``65``, sd ``=`` ``15``)``,`\
`  week_6_anxiety ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, mean ``=`` ``50``, sd ``=`` ``12``)``,`\
`  week_12_anxiety ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, mean ``=`` ``35``, sd ``=`` ``10``)`\
`)`\
\
`# Add realistic decreasing trend`\
`for``(``i`` ``in`` ``1``:``25``)`` ``{`\
`  ``therapy_data``$``week_6_anxiety``[``i``]`` ``<-`` ``therapy_data``$``baseline_anxiety``[``i``]`` ``-`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``8``, ``18``)`\
`  ``therapy_data``$``week_12_anxiety``[``i``]`` ``<-`` ``therapy_data``$``week_6_anxiety``[``i``]`` ``-`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``10``, ``20``)`\
`}`\
\
`# Create three-timepoint analysis`\
`result_therapy`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``therapy_data``,`\
`  dep1 ``=`` ``"baseline_anxiety"``,`\
`  dep2 ``=`` ``"week_6_anxiety"``,`\
`  dep3 ``=`` ``"week_12_anxiety"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Anxiety Reduction Over Therapy"``,`\
`  xtitle ``=`` ``"Assessment Time"``,`\
`  ytitle ``=`` ``"Anxiety Score"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_therapy``)`

## Four Time Points Analysis

### Clinical Trial Longitudinal Study

\
`# Create clinical trial data`\
`clinical_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  participant_id ``=`` ``1``:``30``,`\
`  baseline_score ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``30``, mean ``=`` ``100``, sd ``=`` ``20``)``,`\
`  month_3_score ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``30``, mean ``=`` ``85``, sd ``=`` ``18``)``,`\
`  month_6_score ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``30``, mean ``=`` ``70``, sd ``=`` ``16``)``,`\
`  month_12_score ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``30``, mean ``=`` ``55``, sd ``=`` ``15``)`\
`)`\
\
`# Add realistic progressive improvement`\
`for``(``i`` ``in`` ``1``:``30``)`` ``{`\
`  ``decline_factor`` ``<-`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``0.8``, ``0.95``)`\
`  ``clinical_data``$``month_3_score``[``i``]`` ``<-`` ``clinical_data``$``baseline_score``[``i``]`` ``*`` ``decline_factor`\
`  ``clinical_data``$``month_6_score``[``i``]`` ``<-`` ``clinical_data``$``month_3_score``[``i``]`` ``*`` ``decline_factor`\
`  ``clinical_data``$``month_12_score``[``i``]`` ``<-`` ``clinical_data``$``month_6_score``[``i``]`` ``*`` ``decline_factor`\
`}`\
\
`# Create four-timepoint analysis`\
`result_clinical`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``clinical_data``,`\
`  dep1 ``=`` ``"baseline_score"``,`\
`  dep2 ``=`` ``"month_3_score"``,`\
`  dep3 ``=`` ``"month_6_score"``,`\
`  dep4 ``=`` ``"month_12_score"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Clinical Trial Longitudinal Results"``,`\
`  xtitle ``=`` ``"Study Month"``,`\
`  ytitle ``=`` ``"Clinical Score"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_clinical``)`

## Statistical Test Types

### Parametric vs Nonparametric Analysis

\
`# Create example data for statistical comparisons`\
`stat_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  measurement_1 ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``80``, ``85``, ``78``, ``82``, ``88``, ``75``, ``83``, ``79``, ``86``, ``81``)``,`\
`  measurement_2 ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``70``, ``75``, ``68``, ``72``, ``78``, ``65``, ``73``, ``69``, ``76``, ``71``)``,`\
`  measurement_3 ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``60``, ``65``, ``58``, ``62``, ``68``, ``55``, ``63``, ``59``, ``66``, ``61``)`\
`)`\
\
`# Parametric analysis (assumes normality)`\
`result_parametric`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``stat_data``,`\
`  dep1 ``=`` ``"measurement_1"``,`\
`  dep2 ``=`` ``"measurement_2"``,`\
`  dep3 ``=`` ``"measurement_3"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Parametric Analysis (ANOVA)"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_parametric``)`\
\
`# Nonparametric analysis (distribution-free)`\
`result_nonparam`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``stat_data``,`\
`  dep1 ``=`` ``"measurement_1"``,`\
`  dep2 ``=`` ``"measurement_2"``,`\
`  dep3 ``=`` ``"measurement_3"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Nonparametric Analysis (Friedman Test)"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_nonparam``)`

### Robust and Bayesian Analysis

\
`# Robust analysis (trimmed means, resistant to outliers)`\
`result_robust`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``stat_data``,`\
`  dep1 ``=`` ``"measurement_1"``,`\
`  dep2 ``=`` ``"measurement_2"``,`\
`  dep3 ``=`` ``"measurement_3"``,`\
`  typestatistics ``=`` ``"robust"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Robust Analysis (Trimmed Means)"``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  centralitytype ``=`` ``"robust"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_robust``)`\
\
`# Bayesian analysis`\
`result_bayes`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``stat_data``,`\
`  dep1 ``=`` ``"measurement_1"``,`\
`  dep2 ``=`` ``"measurement_2"``,`\
`  dep3 ``=`` ``"measurement_3"``,`\
`  typestatistics ``=`` ``"bayes"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Bayesian Analysis"``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  centralitytype ``=`` ``"bayes"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_bayes``)`

## Pairwise Comparisons and Corrections

### Multiple Comparison Adjustments

\
`# Create data for pairwise comparison demonstration`\
`pairwise_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  time_1 ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``100``, sd ``=`` ``15``)``,`\
`  time_2 ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``90``, sd ``=`` ``12``)``,`\
`  time_3 ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``80``, sd ``=`` ``10``)``,`\
`  time_4 ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``70``, sd ``=`` ``8``)`\
`)`\
\
`# Bonferroni correction (conservative)`\
`result_bonferroni`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``pairwise_data``,`\
`  dep1 ``=`` ``"time_1"``,`\
`  dep2 ``=`` ``"time_2"``,`\
`  dep3 ``=`` ``"time_3"``,`\
`  dep4 ``=`` ``"time_4"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  padjustmethod ``=`` ``"bonferroni"``,`\
`  pairwisedisplay ``=`` ``"everything"``,`\
`  mytitle ``=`` ``"Bonferroni Correction"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_bonferroni``)`\
\
`# Holm correction (step-down method)`\
`result_holm`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``pairwise_data``,`\
`  dep1 ``=`` ``"time_1"``,`\
`  dep2 ``=`` ``"time_2"``,`\
`  dep3 ``=`` ``"time_3"``,`\
`  dep4 ``=`` ``"time_4"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  padjustmethod ``=`` ``"holm"``,`\
`  pairwisedisplay ``=`` ``"significant"``,`\
`  mytitle ``=`` ``"Holm Correction"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_holm``)`

### Effect Size Calculations

\
`# Unbiased effect sizes: Hedges' g for two measurements; with 3+ measurements`\
`# the omnibus repeated-measures ANOVA reports partial omega-squared instead`\
`result_unbiased`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``pairwise_data``,`\
`  dep1 ``=`` ``"time_1"``,`\
`  dep2 ``=`` ``"time_2"``,`\
`  dep3 ``=`` ``"time_3"``,`\
`  dep4 ``=`` ``"time_4"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  effsizetype ``=`` ``"unbiased"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Unbiased Effect Sizes (partial omega-squared for 4 time points)"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_unbiased``)`\
\
`# Partial omega-squared for ANOVA`\
`result_omega`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``pairwise_data``,`\
`  dep1 ``=`` ``"time_1"``,`\
`  dep2 ``=`` ``"time_2"``,`\
`  dep3 ``=`` ``"time_3"``,`\
`  dep4 ``=`` ``"time_4"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  effsizetype ``=`` ``"omega"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Partial Omega-Squared Effect Size"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_omega``)`

## Plot Customization

### Visual Components Control

\
`# Create sample data for customization`\
`custom_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  pre_score ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``85``, ``88``, ``82``, ``90``, ``87``, ``84``, ``91``, ``86``, ``89``, ``83``)``,`\
`  post_score ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``75``, ``78``, ``72``, ``80``, ``77``, ``74``, ``81``, ``76``, ``79``, ``73``)`\
`)`\
\
`# Violin plots only`\
`result_violin`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``custom_data``,`\
`  dep1 ``=`` ``"pre_score"``,`\
`  dep2 ``=`` ``"post_score"``,`\
`  violin ``=`` ``TRUE``,`\
`  boxplot ``=`` ``FALSE``,`\
`  point ``=`` ``FALSE``,`\
`  mytitle ``=`` ``"Violin Plots Only"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_violin``)`\
\
`# Box plots with individual points`\
`result_box_points`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``custom_data``,`\
`  dep1 ``=`` ``"pre_score"``,`\
`  dep2 ``=`` ``"post_score"``,`\
`  violin ``=`` ``FALSE``,`\
`  boxplot ``=`` ``TRUE``,`\
`  point ``=`` ``TRUE``,`\
`  pointpath ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Box Plots with Connected Points"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_box_points``)`

### Centrality and Path Options

\
`# Centrality plotting with paths`\
`result_centrality`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``custom_data``,`\
`  dep1 ``=`` ``"pre_score"``,`\
`  dep2 ``=`` ``"post_score"``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  centralitytype ``=`` ``"parametric"``,`\
`  centralitypath ``=`` ``TRUE``,`\
`  pointpath ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Mean Values with Connection Paths"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_centrality``)`

### Theme Customization

\
`# Original ggstatsplot theme`\
`result_original`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``custom_data``,`\
`  dep1 ``=`` ``"pre_score"``,`\
`  dep2 ``=`` ``"post_score"``,`\
`  originaltheme ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Original ggstatsplot Theme"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_original``)`\
\
`# Custom jamovi theme`\
`result_custom`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``custom_data``,`\
`  dep1 ``=`` ``"pre_score"``,`\
`  dep2 ``=`` ``"post_score"``,`\
`  originaltheme ``=`` ``FALSE``,`\
`  mytitle ``=`` ``"Custom Jamovi Theme"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_custom``)`

## Real-World Applications

### Clinical Research: Pain Management

\
`# Pain management study`\
`pain_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  patient_id ``=`` ``1``:``25``,`\
`  pain_baseline ``=`` `[`sample`](https://rdrr.io/r/base/sample.html)`(``6``:``10``, ``25``, replace ``=`` ``TRUE``, prob ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.1``, ``0.2``, ``0.3``, ``0.3``, ``0.1``)``)``,`\
`  pain_week_2 ``=`` `[`sample`](https://rdrr.io/r/base/sample.html)`(``4``:``8``, ``25``, replace ``=`` ``TRUE``, prob ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.15``, ``0.25``, ``0.3``, ``0.25``, ``0.05``)``)``,`\
`  pain_week_4 ``=`` `[`sample`](https://rdrr.io/r/base/sample.html)`(``2``:``6``, ``25``, replace ``=`` ``TRUE``, prob ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.2``, ``0.3``, ``0.3``, ``0.15``, ``0.05``)``)``,`\
`  pain_week_8 ``=`` `[`sample`](https://rdrr.io/r/base/sample.html)`(``1``:``5``, ``25``, replace ``=`` ``TRUE``, prob ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.3``, ``0.3``, ``0.25``, ``0.1``, ``0.05``)``)`\
`)`\
\
`result_pain`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``pain_data``,`\
`  dep1 ``=`` ``"pain_baseline"``,`\
`  dep2 ``=`` ``"pain_week_2"``,`\
`  dep3 ``=`` ``"pain_week_4"``,`\
`  dep4 ``=`` ``"pain_week_8"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Pain Reduction Over Treatment Period"``,`\
`  xtitle ``=`` ``"Assessment Time"``,`\
`  ytitle ``=`` ``"Pain Score (1-10 scale)"``,`\
`  pointpath ``=`` ``TRUE`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_pain``)`

### Educational Research: Learning Assessment

\
`# Educational assessment data`\
`education_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  student_id ``=`` ``1``:``30``,`\
`  pretest_score ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``30``, mean ``=`` ``60``, sd ``=`` ``15``)``,`\
`  midterm_score ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``30``, mean ``=`` ``70``, sd ``=`` ``12``)``,`\
`  final_score ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``30``, mean ``=`` ``80``, sd ``=`` ``10``)`\
`)`\
\
`# Add learning progression`\
`for``(``i`` ``in`` ``1``:``30``)`` ``{`\
`  ``improvement`` ``<-`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``5``, ``15``)`\
`  ``education_data``$``midterm_score``[``i``]`` ``<-`` ``education_data``$``pretest_score``[``i``]`` ``+`` ``improvement`\
`  ``education_data``$``final_score``[``i``]`` ``<-`` ``education_data``$``midterm_score``[``i``]`` ``+`` ``improvement`\
`}`\
`education_data``$``midterm_score`` ``<-`` `[`pmin`](https://rdrr.io/r/base/Extremes.html)`(``education_data``$``midterm_score``, ``100``)`\
`education_data``$``final_score`` ``<-`` `[`pmin`](https://rdrr.io/r/base/Extremes.html)`(``education_data``$``final_score``, ``100``)`\
\
`result_education`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``education_data``,`\
`  dep1 ``=`` ``"pretest_score"``,`\
`  dep2 ``=`` ``"midterm_score"``,`\
`  dep3 ``=`` ``"final_score"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  centralitypath ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Student Learning Progression"``,`\
`  xtitle ``=`` ``"Assessment Period"``,`\
`  ytitle ``=`` ``"Test Score (%)"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_education``)`

### Exercise Science: Performance Training

\
`# Exercise performance data`\
`exercise_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  athlete_id ``=`` ``1``:``20``,`\
`  week_0_performance ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``120``, sd ``=`` ``25``)``,`\
`  week_4_performance ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``135``, sd ``=`` ``22``)``,`\
`  week_8_performance ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``150``, sd ``=`` ``20``)``,`\
`  week_12_performance ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``165``, sd ``=`` ``18``)`\
`)`\
\
`# Add realistic training progression`\
`for``(``i`` ``in`` ``1``:``20``)`` ``{`\
`  ``base_performance`` ``<-`` ``exercise_data``$``week_0_performance``[``i``]`\
`  ``improvement_rate`` ``<-`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``1.08``, ``1.15``)`\
`  ``exercise_data``$``week_4_performance``[``i``]`` ``<-`` ``base_performance`` ``*`` ``improvement_rate`\
`  ``exercise_data``$``week_8_performance``[``i``]`` ``<-`` ``exercise_data``$``week_4_performance``[``i``]`` ``*`` ``improvement_rate`\
`  ``exercise_data``$``week_12_performance``[``i``]`` ``<-`` ``exercise_data``$``week_8_performance``[``i``]`` ``*`` ``improvement_rate`\
`}`\
\
`result_exercise`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``exercise_data``,`\
`  dep1 ``=`` ``"week_0_performance"``,`\
`  dep2 ``=`` ``"week_4_performance"``,`\
`  dep3 ``=`` ``"week_8_performance"``,`\
`  dep4 ``=`` ``"week_12_performance"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  effsizetype ``=`` ``"unbiased"``,`\
`  mytitle ``=`` ``"Athletic Performance Improvement"``,`\
`  xtitle ``=`` ``"Training Week"``,`\
`  ytitle ``=`` ``"Performance Score"``,`\
`  pointpath ``=`` ``TRUE`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_exercise``)`

### Psychology: Cognitive Training

\
`# Cognitive training study`\
`cognitive_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  participant_id ``=`` ``1``:``25``,`\
`  memory_pre ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, mean ``=`` ``75``, sd ``=`` ``18``)``,`\
`  memory_post_1month ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, mean ``=`` ``85``, sd ``=`` ``16``)``,`\
`  memory_post_3month ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, mean ``=`` ``90``, sd ``=`` ``14``)``,`\
`  memory_post_6month ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``25``, mean ``=`` ``88``, sd ``=`` ``15``)``  ``# Some decline over time`\
`)`\
\
`# Add realistic cognitive improvement pattern`\
`for``(``i`` ``in`` ``1``:``25``)`` ``{`\
`  ``initial_improvement`` ``<-`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``8``, ``18``)`\
`  ``continued_improvement`` ``<-`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``3``, ``10``)`\
`  ``maintenance_decline`` ``<-`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``0``, ``5``)`\
`  `\
`  ``cognitive_data``$``memory_post_1month``[``i``]`` ``<-`` ``cognitive_data``$``memory_pre``[``i``]`` ``+`` ``initial_improvement`\
`  ``cognitive_data``$``memory_post_3month``[``i``]`` ``<-`` ``cognitive_data``$``memory_post_1month``[``i``]`` ``+`` ``continued_improvement`\
`  ``cognitive_data``$``memory_post_6month``[``i``]`` ``<-`` ``cognitive_data``$``memory_post_3month``[``i``]`` ``-`` ``maintenance_decline`\
`}`\
\
`result_cognitive`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``cognitive_data``,`\
`  dep1 ``=`` ``"memory_pre"``,`\
`  dep2 ``=`` ``"memory_post_1month"``,`\
`  dep3 ``=`` ``"memory_post_3month"``,`\
`  dep4 ``=`` ``"memory_post_6month"``,`\
`  typestatistics ``=`` ``"robust"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Cognitive Training Effects with Maintenance"``,`\
`  xtitle ``=`` ``"Assessment Time"``,`\
`  ytitle ``=`` ``"Memory Score"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_cognitive``)`

## Performance Optimization Features

### Large Dataset Handling

\
`# Performance test with larger dataset`\
`large_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  time_1 ``=`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``500``, ``80``, ``120``)``,`\
`  time_2 ``=`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``500``, ``75``, ``115``)``,`\
`  time_3 ``=`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``500``, ``70``, ``110``)`\
`)`\
\
`# This renders efficiently due to optimization`\
`start_time`` ``<-`` `[`Sys.time`](https://rdrr.io/r/base/Sys.time.html)`(``)`\
`performance_result`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``large_data``,`\
`  dep1 ``=`` ``"time_1"``,`\
`  dep2 ``=`` ``"time_2"``,`\
`  dep3 ``=`` ``"time_3"``,`\
`  typestatistics ``=`` ``"parametric"`\
`)`\
`end_time`` ``<-`` `[`Sys.time`](https://rdrr.io/r/base/Sys.time.html)`(``)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Rendering time:"``, `[`difftime`](https://rdrr.io/r/base/difftime.html)`(``end_time``, ``start_time``, units ``=`` ``"secs"``)``, ``"seconds\\n"``)`\
[`print`](https://rdrr.io/r/base/print.html)`(``performance_result``)`

### Optimization Features

The function implements several performance enhancements:

1.  **Data Preparation Caching**: Long data transformation is cached and
    reused
2.  **Option Preprocessing**: Statistical options and plot arguments are
    processed once
3.  **Hash-based Change Detection**: Only reprocesses when inputs
    actually change
4.  **Efficient Memory Usage**: Minimizes data copying and
    transformation overhead
5.  **Smart Invalidation**: Cache is cleared only when relevant options
    change

## Data Preparation Best Practices

### Data Format Requirements

\
`# Correct format: Wide data with subjects as rows`\
`correct_format`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  subject_id ``=`` ``1``:``5``,`\
`  time_1 ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``85``, ``90``, ``78``, ``88``, ``92``)``,`\
`  time_2 ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``75``, ``85``, ``68``, ``82``, ``87``)``,`\
`  time_3 ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``65``, ``80``, ``58``, ``76``, ``82``)`\
`)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"✓ Correct Format (Wide):\\n"``)`\
[`print`](https://rdrr.io/r/base/print.html)`(``correct_format``)`\
\
`# Function automatically converts to long format internally`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"\\n→ Internal conversion to long format for analysis\\n"``)`

### Handling Missing Data

\
`# Data with missing values`\
`missing_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  pre_measure ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``80``, ``85``, ``NA``, ``88``, ``92``)``,`\
`  post_measure ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``75``, ``NA``, ``68``, ``82``, ``87``)`\
`)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Data with missing values:\\n"``)`\
[`print`](https://rdrr.io/r/base/print.html)`(``missing_data``)`\
\
`# Function removes incomplete cases`\
`result_missing`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``missing_data``,`\
`  dep1 ``=`` ``"pre_measure"``,`\
`  dep2 ``=`` ``"post_measure"``,`\
`  mytitle ``=`` ``"Handling Missing Data"`\
`)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"\\n→ Analysis proceeds with complete cases only\\n"``)`

## Troubleshooting Common Issues

### Data Validation

\
`# Function to validate within-subjects data`\
`validate_within_subjects_data`` ``<-`` ``function``(``data``, ``variables``)`` ``{`\
`  ``errors`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``)`\
`  `\
`  ``# Check if variables exist`\
`  ``missing_vars`` ``<-`` ``variables``[``!``variables`` `[`%in%`](https://rdrr.io/r/base/match.html)` `[`names`](https://rdrr.io/r/base/names.html)`(``data``)``]`\
`  ``if`` ``(`[`length`](https://rdrr.io/r/base/length.html)`(``missing_vars``)`` ``>`` ``0``)`` ``{`\
`    ``errors`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``errors``, `[`paste`](https://rdrr.io/r/base/paste.html)`(``"Missing variables:"``, `[`paste`](https://rdrr.io/r/base/paste.html)`(``missing_vars``, collapse ``=`` ``", "``)``)``)`\
`  ``}`\
`  `\
`  ``if`` ``(`[`length`](https://rdrr.io/r/base/length.html)`(``errors``)`` ``>`` ``0``)`` `[`return`](https://rdrr.io/r/base/function.html)`(``errors``)`\
`  `\
`  ``# Check data types`\
`  ``non_numeric`` ``<-`` ``variables``[``!`[`sapply`](https://rdrr.io/r/base/lapply.html)`(``variables``, ``function``(``v``)`` `[`is.numeric`](https://rdrr.io/r/base/numeric.html)`(``data``[[``v``]``]``)``)``]`\
`  ``if`` ``(`[`length`](https://rdrr.io/r/base/length.html)`(``non_numeric``)`` ``>`` ``0``)`` ``{`\
`    ``errors`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``errors``, `[`paste`](https://rdrr.io/r/base/paste.html)`(``"Non-numeric variables:"``, `[`paste`](https://rdrr.io/r/base/paste.html)`(``non_numeric``, collapse ``=`` ``", "``)``)``)`\
`  ``}`\
`  `\
`  ``# Check for sufficient data`\
`  ``complete_rows`` ``<-`` `[`sum`](https://rdrr.io/r/base/sum.html)`(`[`complete.cases`](https://rdrr.io/r/stats/complete.cases.html)`(``data``[``variables``]``)``)`\
`  ``if`` ``(``complete_rows`` ``<`` ``3``)`` ``{`\
`    ``errors`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``errors``, ``"Insufficient complete cases (need at least 3)"``)`\
`  ``}`\
`  `\
`  ``# Check for variance`\
`  ``zero_variance`` ``<-`` ``variables``[`[`sapply`](https://rdrr.io/r/base/lapply.html)`(``variables``, ``function``(``v``)`` `[`var`](https://rdrr.io/r/stats/cor.html)`(``data``[[``v``]``]``, na.rm ``=`` ``TRUE``)`` ``==`` ``0``)``]`\
`  ``if`` ``(`[`length`](https://rdrr.io/r/base/length.html)`(``zero_variance``)`` ``>`` ``0``)`` ``{`\
`    ``errors`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``errors``, `[`paste`](https://rdrr.io/r/base/paste.html)`(``"Zero variance variables:"``, `[`paste`](https://rdrr.io/r/base/paste.html)`(``zero_variance``, collapse ``=`` ``", "``)``)``)`\
`  ``}`\
`  `\
`  ``if`` ``(`[`length`](https://rdrr.io/r/base/length.html)`(``errors``)`` ``==`` ``0``)`` ``{`\
`    `[`return`](https://rdrr.io/r/base/function.html)`(``"Data validation passed!"``)`\
`  ``}`` ``else`` ``{`\
`    `[`return`](https://rdrr.io/r/base/function.html)`(``errors``)`\
`  ``}`\
`}`\
\
`# Test validation`\
`test_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  measurement_1 ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``80``, ``85``, ``90``)``,`\
`  measurement_2 ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``75``, ``80``, ``85``)`\
`)`\
\
`validate_within_subjects_data``(``test_data``, `[`c`](https://rdrr.io/r/base/c.html)`(``"measurement_1"``, ``"measurement_2"``)``)`

### Common Error Solutions

\
`# Error prevention examples`\
\
`# 1. Ensure sufficient data points`\
`minimal_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  pre ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``10``, ``15``, ``20``)``,`\
`  post ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``8``, ``12``, ``18``)`\
`)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"✓ Minimal viable dataset (n=3):\\n"``)`\
`result_minimal`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``minimal_data``,`\
`  dep1 ``=`` ``"pre"``,`\
`  dep2 ``=`` ``"post"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  pairwisecomparisons ``=`` ``FALSE``,`\
`  mytitle ``=`` ``"Minimal Dataset Analysis"`\
`)`\
\
`# 2. Handle extreme values`\
`extreme_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  measure_a ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``1``, ``2``, ``3``, ``1000``)``,  ``# Outlier`\
`  measure_b ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.5``, ``1.5``, ``2.5``, ``500``)``  ``# Outlier`\
`)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"\\n✓ Dataset with extreme values:\\n"``)`\
`result_extreme`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``extreme_data``,`\
`  dep1 ``=`` ``"measure_a"``,`\
`  dep2 ``=`` ``"measure_b"``,`\
`  typestatistics ``=`` ``"robust"``,  ``# Robust to outliers`\
`  mytitle ``=`` ``"Robust Analysis for Extreme Values"`\
`)`

## Advanced Applications

### Dose-Response Studies

\
`# Drug dosage optimization`\
`dosage_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  patient_id ``=`` ``1``:``15``,`\
`  efficacy_5mg ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``15``, mean ``=`` ``40``, sd ``=`` ``12``)``,`\
`  efficacy_10mg ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``15``, mean ``=`` ``65``, sd ``=`` ``15``)``,`\
`  efficacy_15mg ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``15``, mean ``=`` ``80``, sd ``=`` ``18``)``,`\
`  efficacy_20mg ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``15``, mean ``=`` ``85``, sd ``=`` ``20``)`\
`)`\
\
`# Add dose-response relationship`\
`for``(``i`` ``in`` ``1``:``15``)`` ``{`\
`  ``base_response`` ``<-`` ``dosage_data``$``efficacy_5mg``[``i``]`\
`  ``dosage_data``$``efficacy_10mg``[``i``]`` ``<-`` ``base_response`` ``+`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``15``, ``30``)`\
`  ``dosage_data``$``efficacy_15mg``[``i``]`` ``<-`` ``dosage_data``$``efficacy_10mg``[``i``]`` ``+`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``10``, ``20``)`\
`  ``dosage_data``$``efficacy_20mg``[``i``]`` ``<-`` ``dosage_data``$``efficacy_15mg``[``i``]`` ``+`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``2``, ``8``)`\
`}`\
\
`result_dosage`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``dosage_data``,`\
`  dep1 ``=`` ``"efficacy_5mg"``,`\
`  dep2 ``=`` ``"efficacy_10mg"``, `\
`  dep3 ``=`` ``"efficacy_15mg"``,`\
`  dep4 ``=`` ``"efficacy_20mg"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Dose-Response Relationship"``,`\
`  xtitle ``=`` ``"Drug Dosage (mg)"``,`\
`  ytitle ``=`` ``"Treatment Efficacy (%)"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_dosage``)`

### Recovery Time Analysis

\
`# Recovery study with realistic progression`\
`recovery_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  patient_id ``=`` ``1``:``20``,`\
`  recovery_day_1 ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``80``, sd ``=`` ``15``)``,`\
`  recovery_day_7 ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``60``, sd ``=`` ``12``)``,`\
`  recovery_day_14 ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``40``, sd ``=`` ``10``)``,`\
`  recovery_day_21 ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``20``, sd ``=`` ``8``)`\
`)`\
\
`# Add realistic recovery progression`\
`for``(``i`` ``in`` ``1``:``20``)`` ``{`\
`  ``daily_improvement`` ``<-`` `[`runif`](https://rdrr.io/r/stats/Uniform.html)`(``1``, ``2``, ``4``)`\
`  ``recovery_data``$``recovery_day_7``[``i``]`` ``<-`` ``recovery_data``$``recovery_day_1``[``i``]`` ``-`` ``(``daily_improvement`` ``*`` ``6``)`\
`  ``recovery_data``$``recovery_day_14``[``i``]`` ``<-`` ``recovery_data``$``recovery_day_7``[``i``]`` ``-`` ``(``daily_improvement`` ``*`` ``7``)`\
`  ``recovery_data``$``recovery_day_21``[``i``]`` ``<-`` ``recovery_data``$``recovery_day_14``[``i``]`` ``-`` ``(``daily_improvement`` ``*`` ``7``)`\
`}`\
`recovery_data``[``, ``2``:``5``]`` ``<-`` `[`lapply`](https://rdrr.io/r/base/lapply.html)`(``recovery_data``[``, ``2``:``5``]``, ``function``(``x``)`` `[`pmax`](https://rdrr.io/r/base/Extremes.html)`(``x``, ``0``)``)`\
\
`result_recovery`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``recovery_data``,`\
`  dep1 ``=`` ``"recovery_day_1"``,`\
`  dep2 ``=`` ``"recovery_day_7"``,`\
`  dep3 ``=`` ``"recovery_day_14"``,`\
`  dep4 ``=`` ``"recovery_day_21"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  pointpath ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Patient Recovery Trajectory"``,`\
`  xtitle ``=`` ``"Days Post-Treatment"``,`\
`  ytitle ``=`` ``"Recovery Score"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_recovery``)`

## Best Practices and Recommendations

### Design Guidelines

1.  **Sample Size**: The analysis runs with 3 complete subjects, but
    such small samples give very imprecise estimates; plan sample size
    with a power analysis
2.  **Time Points**: 2-4 measurements (the function accepts at most
    four: `dep1`-`dep4`)
3.  **Measurement Spacing**: Ensure sufficient time for meaningful
    change
4.  **Data Quality**: Investigate extreme values (data-entry error vs
    genuine); do not delete them only because they are extreme -
    consider `typestatistics = "robust"` instead
5.  **Statistical Choice**: Use nonparametric tests for ordinal data or
    clearly non-normal paired differences

### Statistical Considerations

1.  **Sphericity**: For parametric tests with \>2 time points, consider
    sphericity assumptions
2.  **Effect Sizes**: Report effect sizes with confidence intervals
    alongside p-values; a non-significant p-value does not show that the
    measurements are equal
3.  **Multiple Comparisons**: Use appropriate corrections for pairwise
    comparisons
4.  **Missing Data**: Understand that complete case analysis is used

### Visualization Best Practices

\
`# Optimal visualization settings`\
`best_practice_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  pre_intervention ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, ``70``, ``15``)``,`\
`  post_intervention ``=`` `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, ``55``, ``12``)`\
`)`\
\
`result_best_practice`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``best_practice_data``,`\
`  dep1 ``=`` ``"pre_intervention"``,`\
`  dep2 ``=`` ``"post_intervention"``,`\
`  ``# Statistical settings`\
`  typestatistics ``=`` ``"parametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  padjustmethod ``=`` ``"holm"``,`\
`  effsizetype ``=`` ``"unbiased"``,`\
`  ``# Visual settings`\
`  violin ``=`` ``TRUE``,`\
`  boxplot ``=`` ``TRUE``,`\
`  point ``=`` ``TRUE``,`\
`  pointpath ``=`` ``TRUE``,`\
`  centralityplotting ``=`` ``TRUE``,`\
`  ``# Labels`\
`  mytitle ``=`` ``"Intervention Effectiveness Study"``,`\
`  xtitle ``=`` ``"Assessment Time"``,`\
`  ytitle ``=`` ``"Outcome Measure"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``result_best_practice``)`

## Summary

The `jjwithinstats` function provides a comprehensive solution for
within-subjects analysis with:

- **Flexible Design Support**: 2-4 repeated measurements
- **Statistical Rigor**: Multiple test types and correction methods\
- **Visual Excellence**: Customizable publication-ready plots
- **Performance Optimization**: Efficient rendering for large datasets
- **Clinical Applicability**: Ideal for longitudinal and intervention
  studies

### When to Use jjwithinstats

**Ideal Applications:** - Pre-post intervention studies - Longitudinal
clinical trials - Educational assessment progressions - Therapy
effectiveness research - Dose-response studies - Recovery time analysis

**Key Advantages:** - Removes stable between-subject differences from
the comparison - Usually higher statistical power for a given sample
size - Comprehensive statistical output with effect sizes -
Publication-ready visualizations - Robust error handling and
optimization

### Function Reference

For complete parameter documentation, see the ggstatsplot package
documentation: - [CRAN ggstatsplot
documentation](https://cran.r-project.org/web/packages/ggstatsplot/ggstatsplot.pdf) -
[ggwithinstats
function](https://indrajeetpatil.github.io/ggstatsplot/reference/ggwithinstats.html)

\
`# Session information`\
[`sessionInfo`](https://rdrr.io/r/utils/sessionInfo.html)`(``)`
