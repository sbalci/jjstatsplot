# Visualizing Categorical Data with Bar Charts

This guide demonstrates how to compare categorical outcomes across
groups with `jjbarstats`.

## Clinical Scenario

Using the bundled `histopathology` dataset, we evaluate whether
lymphovascular invasion (`LVI`: Present vs Absent) is associated with
study group (`Group`: Control vs Treatment).

## Step 1: Run the Analysis in jamovi

1.  Open the `histopathology` dataset in jamovi.
2.  From the ribbon, select **JJStatsPlot -\> Categorical vs Categorical
    -\> Bar Charts**.
3.  Assign `LVI` to **Dependent Variable** and `Group` to **Grouping
    Variable**.
4.  Keep **Statistical Test** at **Parametric** for Pearson’s $`\chi^2`$
    test (or switch to **Bayesian** for a contingency Bayes factor;
    enable **Paired Data** for McNemar’s test on matched 2x2 outcomes).

## Step 2: Equivalent R Code

``` r

data("histopathology", package = "jjstatsplot")

jjbarstats(
  data = histopathology,
  dep = "LVI",
  group = "Group",
  typestatistics = "parametric",
  resultssubtitle = TRUE
)
```

## Step 3: Interpreting Statistical Details

- **Contingency test**: For standard 2-way tables, `jjbarstats` reports
  Pearson’s $`\chi^2`$ (without continuity correction) and Cramér’s
  $`V`$ (bias-corrected) with confidence intervals.
- **Sparse 2x2 tables**: When any expected cell count in a 2x2 table is
  below 5, `jjbarstats` automatically switches to **Fisher’s exact
  test** and discloses the switch in the notices and interpretation
  panels.
- **Paired 2x2 tables**: Enable `paired = TRUE` for matched-pair
  outcomes (McNemar’s test with Cohen’s $`g`$ effect size; exact
  binomial McNemar warning when discordant pairs \< 25).
- **Split-by faceting**: Assigning a **Split By** variable (`grvar`)
  creates multi-panel bar charts with a multiplicity notice reminding
  readers that per-panel $`p`$-values are unadjusted across panels.
