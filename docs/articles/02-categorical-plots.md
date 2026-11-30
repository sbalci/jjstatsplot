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
3.  Assign `LVI` to **Outcome Variable** and `Group` to **Group
    Variable**.
4.  Keep **Test type** at **Parametric** for Pearson’s $`\chi^2`$ test
    (or switch to **Bayesian** for a contingency Bayes factor; enable
    **Paired/matched data (McNemar’s test)** for matched outcomes), and
    tick **Statistics in plot subtitle** to show the test on the chart
    (it is off by default).

## Step 2: Equivalent R Code

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"LVI"``,`\
`  group ``=`` ``"Group"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

## Step 3: Interpreting Statistical Details

- **Contingency test**: For standard 2-way tables, `jjbarstats` reports
  Pearson’s $`\chi^2`$ (without continuity correction) and Cramér’s
  $`V`$ (bias-corrected) with confidence intervals.
- **Sparse 2x2 tables**: When any expected cell count in an unpaired 2x2
  table is below 5, the subtitle reports **Fisher’s exact test** instead
  of Pearson’s $`\chi^2`$, and the assumptions panel explains why.
- **Paired 2x2 tables**: Enable `paired = TRUE` for matched-pair
  outcomes (McNemar’s test without continuity correction, with Cohen’s
  $`g`$ effect size; a notice warns when there are too few discordant
  pairs for any result to reach $`p < 0.05`$).
- **Split-by faceting**: Assigning a **Subgroup Analysis** variable
  (`grvar`) creates multi-panel bar charts with a multiplicity notice
  reminding readers that per-panel $`p`$-values are unadjusted across
  panels.
- **Interpretation**: A non-significant test does not show that LVI is
  independent of group, and a significant association in observational
  data does not establish that group membership causes LVI.
