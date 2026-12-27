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

- **Contingency test.** With statistical subtitles enabled, standard
  two-way tables show Pearson’s $`\chi^2`$ without continuity correction
  and bias-corrected Cramér’s $`V`$ with its confidence interval.
- **Sparse counts.** For an unpaired 2 × 2 table with an expected count
  below 5, the overall chart subtitle gives Fisher’s exact $`p`$-value
  and, where estimable, a conditional odds ratio with its confidence
  interval. Split panels test their own table the same way: a sparse
  unpaired 2 × 2 panel shows Fisher’s exact test, and other sparse
  panels keep Pearson’s test and are flagged.
- **Paired data.** Enable **Paired/matched data (McNemar’s test)**
  (`paired = TRUE`) for paired binary classifications with the same
  category labels. A counts column, if used, must tally whole pairs in
  each agreement or disagreement cell. The test uses only discordant
  pairs. It is unavailable with fewer than ten pairs or when no pairs
  are discordant.
- **Split panels.** **Subgroup Analysis (Optional)** (`grvar`) repeats
  the analysis for each subgroup. Any per-panel $`p`$-values are
  unadjusted across panels. Use a formal interaction test to compare
  associations across panels.
- **Interpretation.** Report the effect size and uncertainty produced by
  the displayed method. The association test addresses independence
  under its sampling assumptions. Clinical benefit requires evidence
  from the study design and a clinically meaningful contrast.
