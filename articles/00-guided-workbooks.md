# Learn jjstatsplot with the Data Library

Open **File → Open → Data Library → jjstatsplot** in jamovi. Choose a
title below, double-click a result and check its assigned variables
before changing an option. Use **Save As** to keep your own copy. The
[workbook
index](https://github.com/sbalci/jjstatsplot/blob/master/GUI_EXAMPLES.md)
maps all 19 tools to 50 saved analyses in 12 workbooks. The data and
thresholds are for teaching. The checks below use the displayed counts
and run in base R.

## How many observations does a row represent?

In **Categorical displays with frequency counts**, open the grouped bar
chart. Each row represents one workflow and outcome. With `Count`
assigned to **Frequency Counts**, the digital workflow has 36 complete
cases among 48. Remove the assignment temporarily. Counting rows gives
equal weight to each outcome and loses the specimen totals. Restore it
before continuing.

In the pooled pie, **Expected proportions** is `1,1,1`. The three
weights are normalized to equal thirds. Each category would have 46
cases under that null.

``` r

observed <- c(Complete = 90, Partial = 30, Unresolved = 18)
weights <- c(1, 1, 1)
fit <- chisq.test(observed, p = weights, rescale.p = TRUE)
fit$expected
```

    ##   Complete    Partial Unresolved 
    ##         46         46         46

``` r

fit
```

    ## 
    ##  Chi-squared test for given probabilities
    ## 
    ## data:  observed
    ## X-squared = 64.696, df = 2, p-value = 8.944e-15

The pooled test asks whether the outcomes occur equally often. To
compare workflows, examine the grouped table and its association test.
Before running within-group pie tests in split panels, verify that all
panels retain the same categories. The equal-proportions test retains
the pooled outcome levels and color mapping. A custom null can be
unavailable in a panel with missing levels. Check the notice before
reporting which panels were tested.

Try **Expected proportions** of `1,1,98` in the same pie. The expected
counts are 1.38, 1.38 and 135.24. Read the warning and restore `1,1,1`.
This warning concerns the assumed composition of one population.
Fisher’s test in the site exercise below addresses association between
two variables.

For a separate two-category example, suppose one positive result occurs
among 100 independent specimens and the prespecified probability is
0.001. The expected positive count is 0.1. Compare the two-sided exact
binomial test with Pearson’s approximation in R.

``` r

exact_p <- binom.test(1, 100, p = 0.001)$p.value
pearson <- (1 - 0.1)^2 / 0.1 + (99 - 99.9)^2 / 99.9
c(exact = exact_p, approximate = pchisq(pearson, df = 1, lower.tail = FALSE))
```

    ##       exact approximate 
    ##  0.09520785  0.00440677

The exact result is about 0.095 and the approximation about 0.0044. The
workbook keeps the chosen test. Any separate exact analysis should be
identified in the report.

## Why do only 18 readings contribute to the test?

In **Paired categorical readings**, keep **Paired/matched data**
selected and use `Specimens` as the frequency. Read rows as the initial
result and columns as the repeat result. The pie shows the distribution
of initial results within each repeat category. Check the counts before
interpreting those percentages.

``` r

labels <- c("Negative", "Positive")
pairs <- matrix(c(24, 14, 4, 38), nrow = 2, byrow = TRUE,
                dimnames = list(Initial = labels, Repeat = labels))
addmargins(pairs)
```

    ##           Repeat
    ## Initial    Negative Positive Sum
    ##   Negative       24       14  38
    ##   Positive        4       38  42
    ##   Sum            28       52  80

``` r

mcnemar.test(pairs, correct = FALSE)
```

    ## 
    ##  McNemar's Chi-squared test
    ## 
    ## data:  pairs
    ## McNemar's chi-squared = 5.5556, df = 1, p-value = 0.01842

Positivity rises from 42/80 to 52/80, or 12.5 percentage points. Among
the 18 discordant pairs, 14 change to positive and four to negative. The
chart uses the uncorrected McNemar statistic, $`(14-4)^2/18`$. The bar
and pie round it to different precisions. This test assesses a change in
marginal proportions. There is no reference diagnosis from which to
infer accuracy.

## Does the comparison hold within a site?

In **Sparse categorical tables by laboratory site**, follow the
Satellite panel across the bar, pie and segmented displays. The repeat
rates are 3/7 for Extra review and 1/22 for Routine. Check the
orientation of the odds ratio.

``` r

satellite <- rbind(Extra = c(No = 4, Yes = 3), Routine = c(No = 21, Yes = 1))
prop.table(satellite, margin = 1)
```

    ##                No        Yes
    ## Extra   0.5714286 0.42857143
    ## Routine 0.9545455 0.04545455

``` r

exact <- fisher.test(satellite)
round(c(odds_ratio = unname(exact$estimate), lower = exact$conf.int[1],
        upper = exact$conf.int[2], p = exact$p.value), 4)
```

    ## odds_ratio      lower      upper          p 
    ##     0.0731     0.0012     1.1543     0.0339

With **No** first, an odds ratio below one is consistent with more
repeats in the Extra row. The lower limit is about 0.0012. The chart and
test table retain extra digits to distinguish that limit from zero. R’s
two-sided Fisher test sums probabilities of tables at least as unlikely
as the observed table. Its central confidence limits use one-sided
tails. The p-value can therefore be below 0.05 while the interval
includes one. See [R’s Fisher test
documentation](https://stat.ethz.ch/R-manual/R-devel/library/stats/html/fisher.test.html).
Compare routes within each site before summarizing a spread across
sites. The data alone cannot separate case selection from a review
effect.

### Why can two small p-values tell us nothing about a group difference?

Imagine two independent laboratories with identical counts, 90 negative
and 10 positive readings each. In each laboratory a 50/50 split is a
poor description. The two laboratories nevertheless have exactly the
same proportion of positive readings.

``` r

lab <- rbind(A = c(negative = 90, positive = 10),
             B = c(negative = 90, positive = 10))
apply(lab, 1, function(counts) chisq.test(counts, p = c(.5, .5))$p.value)
```

    ##            A            B 
    ## 1.244192e-15 1.244192e-15

``` r

chisq.test(lab, correct = FALSE)$p.value
```

    ## [1] 1

Check which question a Bar or Pie Chart answers before reporting its
p-value. In the site workbook the common association test also assumes
that the stratified approximation is adequate. Sparse expected counts
make that approximation less reliable. Compare the site-specific results
and carry the caution into any copied text.

## Which measurements are paired?

- **Paired and repeated measurements** has 120 rows. Subtract Baseline
  from Week 4 within each row and average the changes to recover +3.03
  points. For Week 8 the median paired change is +6.23. Compute
  differences first. Subtracting the two visit medians generally gives a
  different answer.
- **Long-format trajectories and changes** has a different sample. Its
  252 rows are three visits for each of 84 specimens. In Advanced
  Raincloud check `Specimen`, visit order and the Baseline selection.
  Increase **Response threshold (%)** from 10 to 15 and compare the
  counts. The mean change stays at +6.73 points. At 10%, 52 of 84 meet
  the fictional rule, including only specimens already counted among the
  78 increases. The rule has no validated clinical meaning. Remove Score
  or Visit and check that all earlier results disappear. Restore the
  field and check the specimen ID and baseline again.
- In **Automatic Plot Selection by data type and design**, switch the
  alluvial style. Both displays pair the same two ratings on 144 slides.
  For long continuous data, cross-tabulate ID and visit after
  exclusions. A visit with all scores missing stops the comparison.
  Review the named condition and panel. Unused ID levels alone no longer
  prevent a split analysis.

## What changes when the display changes?

| Workbook | Try this | What to look for |
|----|----|----|
| Distributions and independent groups | Compare density and histogram ridges, then set the histogram bin width to 4. | The shape changes. Each workflow still contributes 40 specimens. The saved one-sided histogram compares a mean with a fictional 30 hours. To check a Bayesian result, compare a nonzero reference with the equivalent centered outcome tested against zero. |
| Independent groups with skew and outliers | Compare Welch, Mann–Whitney and Yuen with the two long delays retained. | Arithmetic means, ranks and trimmed means answer different questions. Choose the target before comparing p-values. |
| Scatter plots and correlation matrices | Compare Pearson with Spearman, keeping the three variables and Holm adjustment fixed. | Check the number of points against the analysis sample. Incomplete Shape, Size or Alpha (opacity) mappings use a fixed display to keep all complete pairs visible. Correlation alone cannot establish measurement agreement. |
| Laboratory benchmarks and ranked summaries | Compare one vote per laboratory with caseload weighting. | The pooled specimen mean is 29.25 hours. The eight laboratories contribute unequally to that mean. For the Bayesian option, tied separate peaks leave the group mode and benchmark unavailable. |
| Workflow transfer network | Switch node order and size. | Both diagrams show 134 transfers on 12 directed links. Count the seven links touching Review. Their weights sum to 61. A busy node need not lie on many shortest paths. |
| Histopathology graph examples | Open the age comparison and check the grouping field. | The saved analysis uses `Grade`. The similarly named `Grade_Level` gives different groups. |
