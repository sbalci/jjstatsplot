# jjstatsplot 1.1.7 pre-submission review

30 November 2026. Standalone package baseline `80c2d4f`. The review covered all
19 analyses in `jamovi/0000.yaml`. Source repairs were mirrored in the
ClinicoPathJamoviModule checkout so a future module update retains them.

## Findings addressed

| Area | Finding and repair | Verification |
| --- | --- | --- |
| Bar and Pie Charts | Rounded expected proportions could suppress goodness-of-fit output. Bar Charts now normalizes valid finite relative weights. Pie Charts normalizes accepted near-one totals. In split pie charts an unobserved outcome can invalidate the requested custom null. The plot now withholds that test and identifies why, while retaining eligible association output. | Equal-thirds and sparse-stratum regressions. For counts 40, 10 and 50, the independent equal-thirds reference gives chi-squared 26 on 2 df. |
| Bar Charts and Histogram | A diagnostic preset labelled the smallest observed category fraction as disease prevalence. Histogram guidance recommended signed-rank inference for skewed data without checking its symmetry assumption. The revised text describes rare categories and the assumption of symmetric differences about the tested location. | Executed input fixtures inspect the generated wording. One-sided and two-sided t subtitles were compared with direct calculations. |
| Correlation Matrix | The robust partial bootstrap used a variable that the fitted matrix had already excluded during Winsorization. It now resamples the same retained variables. The Bayesian boundary branch no longer presents an infinite Bayes factor and point interval for unsupported near-collinear pairs. | Independent residual-based partial correlations in 599 deterministic bootstrap samples. Ordinary Bayesian results checked against BayesFactor. |
| Scatter Plot | The ggpubr companion could report `p < 0.001` for perfectly tied ranks when the main test gave exact `p = 0.100`. The optional Spearman label now uses the same calculation per panel. The independent Pearson selector is preserved. | Exact arrangement count, one-panel and split renders, and Pearson selector control. |
| Within-Subjects comparisons | Small measurement units could suppress valid paired t intervals and subtitles. The optional companion read an obsolete data shape and could show a blank panel. Both companion types now use the main analysis's complete cases. | Paired t reference, change intervals, and paired trajectories over two to four visits. Native examples cached both optional companion figures. |
| Advanced Raincloud | Some permitted ID column names collided with internal change-score fields. Tiny nonzero baselines were treated as zero, and numeric changes were rounded before entering the result table. Pairing now uses local aliases. Response denominators use the exact zero rule and change summaries retain numeric precision. | Alternate ID names, scaled units, log display, direct paired changes and response fractions. |
| Dot Chart | An absolute tolerance removed legitimate small-unit benchmarking inference and could compute the signed-rank statistic using a different set of differences than its p-value. | Equal-weight p-value checked against a one-sample t-test, three weighting rows checked across units, signed rank checked against R. |
| Arc Diagram | Small nonzero weighted strengths rounded to zero in portions of the report. The summary and copy-ready report now use significant figures consistently. | Tiny weights checked across the output passages. |

Other reviewed areas included between-group and horizontal tests, count denominators
and contingency inference, grouped density plots, line-chart aggregation, hull
groups, plot selection and weighted displays. The module review and independent
checks target normal documented entry points and selected numerical edge cases.
Teaching materials use invented scenarios and values to explain arguments and
interpretation.

## Workbooks and documentation

The Data Library has eight new synthetic workbooks and a refreshed
`histopathologyGraphsPlots.omv`. Each includes a teaching note, configured
analyses and saved figures. The examples cover wide and long repeated data,
independent groups, counts, conditional associations, cluster summaries and a
directed network. Frequency columns were saved with Continuous measure type.
See the [workbook guide](../GUI_EXAMPLES.md).

The README, NEWS, method guides and vignettes describe the supported arguments,
defaults and qualifications. Twenty-five R Markdown articles rendered in the
standalone documentation check. A separate execution sweep ran 404 example
chunks. Explicit pseudocode, installation and export side effects were skipped.
Examples naming ClinicoPath-only teaching datasets used the canonical fixtures.

## Verification and release scope

- Installed standalone package with the module's bundled ggstatsplot 1.0.0
  passed 1,926 expectations. Three existing fixture or scope skips were recorded.
  There were zero failures, errors or warnings. Focused tests also ran against
  ggstatsplot 1.1.1. The standalone package suite checked namespace isolation
  from ClinicoPath.
- `R CMD build --no-build-vignettes --no-manual` and
  `R CMD check --no-manual --ignore-vignettes --no-tests` finished with
  `Status: OK`. This check ran package examples. Vignette and test evidence
  came from the separate runs above.
- The rebuilt backend generated all examples in an isolated jamovi 28.17 engine.
  All nine files opened and saved in the desktop app. The final workbook validator
  passed 554 checks, including 32 completed analyses and 41 cached figures.
  Independent checks covered correlations, paired and longitudinal changes,
  count totals and tests, and laboratory summaries and weighting.
- The repository release gate reported zero blockers and three existing
  advisory classes. They concern HTML statistics tables in Raincloud,
  module-specific plot themes and untranslated user-facing strings.
- The local build targets Apple Silicon macOS with jamovi's R 4.6 runtime.
  Older jamovi versions and other platforms remain unverified. Official
  library review and distribution are separate from these local checks.

The packaged `jjstatsplot_1.1.7.jmo` passed CRC checks. Both bundle catalogs
match the source catalog. All 19 UI assets and all nine byte-identical,
GUI-saved workbooks are present.

SHA-256 `165eb50ad518bd5a3602a29664c115d5e0c602c61abf80be66618f2300a119f0`

## Sideload verification

1 December 2026. After the maintainer sideloaded the candidate, all 3,739
installed files matched the verified bundle by SHA-256. The jjstatsplot
Data Library displayed all nine teaching workbooks in jamovi 28.17.0.0.

In the desktop app, changing the robust partial-correlation example from
90% to 95% widened the displayed interval for marker score and specimen
volume from [0.187, 0.4903] to [0.162, 0.521]. The estimate stayed at 0.3534.
Restoring 90% produced the original bounds. Disabling and re-enabling the
two-visit companion plot removed and restored the figure while the paired
changes table stayed visible.

A separate native jamovi engine process used the installed module to reopen,
recalculate and save copies of all 32 analyses across the nine workbooks.
The 536 checks covered saved options, annotations, data, independent
numerical comparisons and 41 regenerated figures.
