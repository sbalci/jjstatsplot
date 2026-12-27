# Dot Chart Benchmarking with jjdotchart

## Overview

[`jjdotchart()`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotchart.md)
reduces each group to one point and displays an interval for that
group’s estimate. The main test compares the set of equally weighted
group summaries with a reference value (`testvalue`). It requires at
least three groups. It does not test differences between groups.

#### How many medians contribute a signed rank?

The Wilcoxon statistic uses the nonzero differences between group
medians and the reference. For 51 medians with 46 exactly at the
reference, all 51 points remain on the chart and only five differences
contribute ranks. Check the approximation warning even when there are
many plotted groups. The module uses a continuity-corrected normal
approximation. In this example the five remaining differences all equal
one.

``` r

differences <- c(rep(0, 46), rep(1, 5))
sum(differences != 0)
#> [1] 5
wilcox.test(differences, mu = 0, exact = FALSE, correct = TRUE)
#> 
#>  Wilcoxon signed rank test with continuity correction
#> 
#> data:  differences
#> V = 15, p-value = 0.03689
#> alternative hypothesis: true location is not equal to 0
```

The two-sided normal approximation gives about 0.0369. Among the 32
possible sign assignments under symmetry, two have all signs alike,
giving 0.0625. This illustrates the sensitivity of a near-threshold
decision to the approximation. See [R signed-rank
tests](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/wilcox.test.html).

### Try the saved benchmark in jamovi

Open **Laboratory benchmarks and ranked summaries** in the Data Library
(`jjstatsplot_lab_benchmark.omv`). Select **One mean per laboratory
against 30 hours**. There are 143 synthetic specimens from eight
laboratories. The 30-hour benchmark is illustrative.

1.  In **Weighted sensitivity table**, compare the first two rows.
    Giving each laboratory one vote yields **28.77 hours**. Weighting
    each laboratory by its number of specimens yields **29.25 hours**,
    the overall specimen mean.
2.  Change the reference from 30 to 29 hours. The estimates now fall on
    opposite sides of the reference. Check that the eight laboratory
    means are unchanged.
3.  Restore 30 hours. Decide whether your question concerns the average
    laboratory or the average specimen before choosing an estimate.

### Example

``` r

library(jjstatsplot)

d <- transform(mtcars, cyl_f = factor(paste(cyl, "cylinders")))
res <- jjdotchart(
  data = d,
  dep = "mpg",
  group = "cyl_f",
  testvalue = 20,
  typestatistics = "parametric",
  showSummaryTable = TRUE,
  showWeightedTable = TRUE
)

res$summary$asDF
#>           grp  n    value       sd   ci_low  ci_high      vsref
#> 1 4 cylinders 11 26.66364 4.509828 23.63389 29.69338  6.6636364
#> 2 6 cylinders  7 19.74286 1.453567 18.39853 21.08718 -0.2571429
#> 3 8 cylinders 14 15.10000 2.560048 13.62187 16.57813 -4.9000000
res$weightsensitivity$asDF
#>                                                               scheme
#> "unweighted"                   Unweighted group summaries (1/k each)
#> "obs_weighted"                 Caseload-weighted summaries (n_g / N)
#> "re_meta"      Precision-weighted random-effects (DerSimonian-Laird)
#>                             units estimate       se    ci_low  ci_high
#> "unweighted"             3 groups 20.50216 3.359654  6.046739 34.95759
#> "obs_weighted" 32 obs in 3 groups 20.09063 3.849331  3.528291 36.65296
#> "re_meta"           3 of 3 groups 20.36124 2.572126 15.319966 25.40251
#>                    vsref    pvalue
#> "unweighted"   0.5021645 0.8948948
#> "obs_weighted" 0.0906250 0.9833549
#> "re_meta"      0.3612402 0.8883090
```

### Key Interpretation Notes

- The unweighted sensitivity row always applies a one-sample *t*-test to
  the group summaries. The main test can use a different method. The
  Bayesian subtitle reports a Bayes factor.
- Caseload weighting uses a cluster-robust CR1 standard error. Only for
  group means is the caseload-weighted average guaranteed to equal the
  pooled mean.
- The DerSimonian–Laird random-effects row weights estimates by
  precision allowing for between-group heterogeneity. A group needs at
  least two observations and a finite, positive standard error to enter
  this row. Check how many groups contributed. Estimates of
  between-group heterogeneity can be imprecise with few groups.

#### Why can a robust interval change when the point stays fixed?

For a laboratory with values 1, 2, 3 and 4, trimming either 10% or 20%
removes zero observations from each tail after rounding down. The center
stays at 2.5. The within-laboratory interval uses the [`trimse`
approximation](https://rdrr.io/cran/WRS2/src/R/trimse.R). Its standard
error divides the Winsorized standard deviation by $`(1-2t)\sqrt{n}`$
using the requested trim fraction $`t`$. Changing $`t`$ can change the
limits even with no observations trimmed. The bootstrap test against the
benchmark operates on the laboratory summaries.

### Check the distribution before using Bayesian mode

Each **Kernel mode** is a peak in a smoothed distribution of the group’s
observations. Bootstrap resampling gives the interval. The Bayesian test
then compares the mean of the group modes with the reference. The
plotted points themselves are empirical estimates.

Try a group containing 1 through 10 and 51 through 60. The two density
peaks have equal height. Their midpoint, 30.5, lies in a gap. The table
retains the group size and SD, leaves the mode and limits blank, and
explains the tie. The chart shows the groups with a unique mode. The
affected chart omits its center line and benchmark, and an ambiguous
overall group prevents the weighting comparison. Other split panels can
still show their own results.

When only a bootstrap sample has a tie between separated maxima, the
point remains visible. Its interval and bootstrap standard error are
unavailable. Inspect the group distributions before interpreting a mode
as a typical observation. Select a mean, median or trimmed mean when it
better describes the scientific question.

### Menu Path in jamovi

**JJStatsPlot → Categorical vs Continuous → Dot Chart (Summary vs
Reference Value)**
