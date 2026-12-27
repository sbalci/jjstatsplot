# Automatic Plot Selection with statsplot2

## Overview

[`statsplot2()`](https://www.serdarbalci.com/jjstatsplot/reference/statsplot2.md)
automatically selects an appropriate statistical visualization and test
based on the types of `dep`, `group`, optional `grvar`, and `direction`
(`"independent"` vs `"repeated"`). A numeric variable is continuous; a
factor (a Nominal or Ordinal variable in jamovi) is categorical. If
numbers such as 1/2/3 are category codes, set the variable to Nominal or
Ordinal in jamovi, or convert it with
[`factor()`](https://rdrr.io/r/base/factor.html) in R; the analysis only
shows a hint for a numeric variable with five or fewer whole-number
values.

- **Continuous vs continuous (independent)**: Scatter plot with
  correlation statistics (`ggscatterstats`).
- **Continuous outcome by categorical groups**: Between-group box-violin
  comparison (`ggbetweenstats`), or within-subject comparison
  (`ggwithinstats`, paired by `subjectID`) for repeated measures.
- **Categorical outcome by a continuous variable (independent)**:
  Horizontal between-group comparison of the continuous variable across
  the outcome’s categories.
- **Categorical vs categorical (independent)**: Stacked bar chart with
  chi-square or automatic Fisher’s exact test for sparse 2×2 tables
  (`ggbarstats`).
- **Categorical vs categorical (repeated)**: Transition/alluvial diagram
  (`ggalluvial` / `easyalluvial`), descriptive only.
- **Repeated designs with a continuous `group`**: A basic descriptive
  plot with no test.

For two groups or conditions the result sentence names the contrast of
the effect size (first level minus second level).

### Example

``` r

library(jjstatsplot)

res_ind <- statsplot2(
  data = iris,
  dep = "Sepal.Length",
  group = "Species",
  direction = "independent",
  distribution = "p",
  showSummary = TRUE,
  showExplanations = TRUE
)

res_cat <- statsplot2(
  data = transform(mtcars, am = factor(am), vs = factor(vs)),
  dep = "am",
  group = "vs",
  direction = "independent"
)
```

### Check the scatter plot inference

In **Automatic Plot Selection by data type and design**, select the
scatter plot of focus score and scan time. Compare **Nonparametric**
with **Robust** and check the eligible pairs in each site. Restore
**Parametric** afterwards.

For a small rank example, let both variables contain 1, 1, 1, 2, 2. The
Spearman coefficient is 1. There are ten ways to place the two high
values on the second axis. Only one gives an absolute coefficient of 1,
so the conditional permutation p-value is 0.10. A point interval would
suggest unwarranted certainty. With two identical panels, Holm gives
0.20 for each and Benjamini–Hochberg gives 0.10.

The robust test uses 20% Winsorized Pearson correlation. With 40 pairs,
eight observations in each tail are clamped to the nearest retained
value on each axis. The [test](https://rdrr.io/cran/WRS2/src/R/wincor.R)
uses 40 − 16 − 2 = 22 degrees of freedom. A percentile interval comes
from 599 resamples of pairs. Its coverage and the test’s p-value can
differ near a decision boundary. Use the same seed and cases to compare
scatter plots. With very few distinct values or perfect alignment after
Winsorization, the approximate test can give an extreme statistic. Check
the raw pairs and the measurement types before drawing an inferential
conclusion.

#### Read a panel with an unavailable estimate

If one score is exactly twice the other, check whether the columns
encode the same quantity in different units. For a perfectly aligned
Pearson or Bayesian panel, the figure and summary flag the unavailable
inference. Another split panel with variation can still return a result.

In a sparse two-by-two table, a zero cell can put the estimated odds
ratio or its interval on a boundary. Fisher’s exact p-value can remain
available. Report the four counts, the p-value and the reason for the
missing estimate. An omitted estimate does not imply an odds ratio of
one.

### Follow a slide through two ratings

Open **Automatic Plot Selection by data type and design** in the Data
Library. The scatter plot compares Focus score and Scan minutes for 72
slides at each site. Remove Site from **Split By** to see all 144 slides
together, then restore it. The pooled association can include
differences between sites.

For the flow diagrams set **Study design** to repeated measures. Assign
`Initial QC rating` to the grouping field and `Review QC rating` to the
outcome. Each row already pairs the two ratings, so leave Subject ID
empty. Switch **Alluvial plot style** and trace the 14 slides that moved
from Borderline to Acceptable. Both diagrams show 101 unchanged ratings.
These flows describe transitions without testing agreement.

### Check for lost visits before a repeated continuous analysis

In long format, assign **Subject ID** and check that each subject has at
most one row per planned visit. Count usable outcomes by visit before
excluding rows, including within each split. If an entire visit lacks
usable values, stop and investigate. Automatic selection checks the
visits observed before filtering and identifies a visit that loses every
usable row, including in a split panel. Compare the labels with your
study plan as well. A visit entirely absent from the data cannot be
detected from the observed rows.

``` r

planned <- c("Baseline", "Week 4", "Week 8")
visits <- data.frame(
  id = factor(rep(1:4, each = 3)),
  visit = factor(rep(planned, 4), levels = planned),
  score = c(10, 12, 13, 8, 9, 11, 12, 11, 13, 9, NA, 10)
)
stopifnot(!anyNA(visits[c("id", "visit")]),
          !anyDuplicated(visits[c("id", "visit")]))
usable <- visits[is.finite(visits$score), ]
counts <- table(usable$id, usable$visit)
print(counts)
#>    
#>     Baseline Week 4 Week 8
#>   1        1      1      1
#>   2        1      1      1
#>   3        1      1      1
#>   4        1      0      1
stopifnot(all(colSums(counts) > 0))
complete_ids <- rownames(counts)[rowSums(counts == 1) == length(planned)]
paired <- droplevels(usable[usable$id %in% complete_ids, ])
```

The fourth subject lacks a Week 4 score, leaving three complete
histories. In a copy of the example, replace all Week 8 scores with `NA`
before creating `usable`. The check then stops at the empty column.
Record the number and pattern of exclusions because a complete-case
analysis can be biased.

For **Split By**, confirm that each subject belongs to a single panel
and repeat the visit checks for each panel. Unused ID levels contribute
no observations. Document subjects without any usable scores separately
from those who completed only some visits. This analysis does not use
dataset weights.

### Menu Path in jamovi

**JJStatsPlot → All-In-One → Automatic Plot Selection**
