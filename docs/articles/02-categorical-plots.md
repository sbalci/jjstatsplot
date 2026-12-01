# Visualizing Categorical Data with Bar Charts

This guide demonstrates how to compare categorical outcomes across
groups with `jjbarstats`.

## Clinical Scenario

Using the bundled teaching dataset `histopathology`, we demonstrate how
to check whether lymphovascular invasion (`LVI`: Present vs Absent) is
associated with study group (`Group`: Control vs Treatment).

## Step 1: Run the Analysis in jamovi

1.  Open the `histopathology` dataset in jamovi.
2.  From the ribbon, select **JJStatsPlot -\> Categorical vs Categorical
    -\> Bar Charts**.
3.  Assign `LVI` to **Outcome Variable** and `Group` to **Group
    Variable**.
4.  Keep **Test type** at **Frequentist (chi-squared)** and enable
    **Statistics in plot subtitle**. Study groups in this example are
    independent.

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
- **Paired 2x2 tables**: Enable **Paired/matched data (McNemar’s test)**
  (`paired = TRUE`) only when each row contains a genuine pair and both
  measurements use the same two category labels. McNemar’s test uses the
  two discordant cell counts. With few discordant pairs, check the
  method named in the output before interpreting the $`p`$-value.
- **Split-by faceting**: Assigning a **Subgroup Analysis (Optional)**
  variable (`grvar`) creates multi-panel bar charts with a multiplicity
  notice reminding readers that per-panel $`p`$-values are unadjusted
  across panels.
- **Interpretation**: Interpret the association in the context of the
  study design, cell counts, and effect size. The test addresses
  independence in the population under its sampling assumptions.
