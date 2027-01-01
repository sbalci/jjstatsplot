# Changelog

## jjstatsplot 1.2.4 (2027-01-01)

- The module updater and `scripts/build_jmo.R` now verify that the
  packaged palette data are available for bar, pie, between-group and
  repeated-measures plots.
- Refreshed the Data Library examples and their saved plots.

## jjstatsplot 1.2.3 (2026-12-27)

- No default setting has changed since 1.2.1, and no test, estimate or
  p-value is calculated differently. The changes below affect what is
  shown, where it is shown, and how R scripts read some results.

### Changes that R scripts and saved files will notice

- **Raincloud Plot and Hull Plot:** `outliers` is a table (group, N,
  outliers). Read it with `results$outliers$asDF`;
  `results$outliers$content` no longer exists.
- **Arc Diagram:** `networkStats` is a table (measure, count, value,
  details) with unrounded values. Read it with
  `results$networkStats$asDF`. Its explanatory text moved to
  `networkInterpretation`.
- **Between Groups:** the `diagnostics` and `mecGuidance` panels are
  gone. Their messages are now jamovi notices above the results. The
  step-by-step Bonferroni, Holm and Benjamini-Hochberg instructions are
  in the Interpretation Guide.
- **Advanced Raincloud Plot:** the reason a change score could not be
  calculated is a notice, no longer text in `change_analysis`. The
  remark that a test with three or more groups is an overall test is a
  note under the comparison table.
- **Groups without usable values** keep their row, left blank with a
  footnote, in Raincloud Plot, Hull Plot, Correlation Matrix, Dot Chart,
  Ridge Plot, Advanced Raincloud Plot, Advanced Ridge Plot, Segmented
  Total Bar Charts and Line Chart. A script that counts rows may find
  more of them. In very large tables (more than 200 rows), Raincloud
  Plot and Hull Plot list only the groups that have data.
- **Horizontal Box-Violin:** `centralityparameter` no longer does
  anything and has left the panel. “Central tendency lines” alone
  decides whether the line is drawn. A saved analysis or script that had
  both the checkbox on and the value `'none'` shows the line on its next
  run.
- **Raincloud Plot:** the divider lines “— GraphPad Prism Palettes —”
  and “— GraphPad Prism Themes —” can no longer be selected. Files and
  scripts that contain one still open and draw the same plot as before.

### Results and messages

- **Explanations are optional and off by default.** Raincloud Plot has a
  new checkbox “Interpretation guide”. “About This Analysis” in Bar
  Charts, “Results Summary” in Box-Violin Between Groups and “Clinical
  Interpretation” in Box-Violin Within Groups appear with the
  explanations checkbox each of them already had. What you need to read
  the plot correctly is still always shown: the log scale in Raincloud
  Plot and the limits of “Equal variances” are now notices.
- **Correlation Matrix and Box-Violin Within Groups:** the start-up
  instructions leave once enough variables are chosen. Before, a
  sentence without information took their place.
- **Box-Violin Within Groups:** the plots are no longer hidden by a
  mistake during setup. The previous plot stays, greyed, below the error
  message.
- **Raincloud Plot:** the pairwise table stays in place when it has
  nothing to test, and a note says why. Cautions about small or very
  unequal groups, unsuitable grouping or facet variables, excluded
  values and a skipped log scale are notices instead of red text.
- **Tables keep their shape while the analysis runs** in Raincloud Plot,
  Hull Plot, Correlation Matrix, Dot Chart, Ridge Plot and Box-Violin
  Within Groups, because their rows are laid out first. The same now
  applies to Advanced Raincloud Plot (group summary, effect sizes,
  change scores by arm), Advanced Ridge Plot (pairwise tests), Segmented
  Total Bar Charts (statistical tests) and Line Chart (correlation).
- **Warnings** use jamovi’s own notices throughout. The amber and red
  panels are gone.
- **Ridge Plot:** means, SDs, quartiles, test statistics and effect
  sizes follow the number format chosen in jamovi’s settings.

### Options panel

- **Lists show choices in words** in Box-Violin Within Groups, Between
  Groups, Correlation Matrix and Pie Charts, for example “All
  comparisons” instead of `everything`. The values used in R are
  unchanged.
- **Labels that repeated the name of the control below them** are
  removed in 12 analyses, most of them in Hull Plot. The same checkbox
  now has the same name everywhere: “ggstatsplot theme” and “Statistical
  results”.
- **An option that does the same thing has the same name in every
  analysis**, for example “Type of statistic”, “P-value adjustment
  method”, “Confidence level”, “Plot width (pixels)” and “Summary
  statistics”. Names of arguments in R are unchanged.

### Other changes in 1.2.3

- **Advanced Raincloud Plot:** the Percentage and Missing Percentage
  columns hold proportions (0.667 instead of 66.7) and are no longer
  rounded. jamovi shows them as percentages, with the number format
  chosen in its settings. R scripts that read `responseTable$percent` or
  `missingDataTable$percent` need this change. Re-run saved analyses
  that show these tables.
- **Correlation Matrix:** the plots are titled *Correlation Matrix* and
  *Correlation Matrix by* the grouping variable. Both were called
  *Chart*.
- **Bar Charts, Pie Charts and Automatic Plot Selection** work with
  ggstatsplot 1.1.4, which stores its statistics in a new place. Without
  this change, a p-value of 0.046 could be drawn as 0.05 with that
  version, and some corrected statistics in the subtitle were not
  applied.
- **After an input error** the previous results stay on screen, greyed,
  below the error message. Earlier versions cleared them, which left an
  empty pane. jamovi still removes tables and plots that depend on the
  setting you changed.
- **For developers:** the longest functions of six analyses are split
  into short ones. Their results were compared before and after the
  split and are identical.
- **Segmented Total Bar Charts** no longer stops when a panel name is
  blank. The panel is labelled “blank”.

## jjstatsplot 1.2.2 (2026-12-27)

- Corrected a Turkish translation, and updated the version number and
  release date. No calculation, default or option changed.

## jjstatsplot 1.2.1 (2026-12-24)

### Additional checks for the 1.2.1 candidate

- **Correlation Matrix** uses the zero-order test on the retained
  complete rows if no varying control remains. It separates unavailable
  Bayes factors from those below the evidence threshold. **Automatic
  Plot Selection** suppresses unavailable correlation inference on
  perfectly aligned data and explains omitted odds ratios.
- **Within Groups** checks the variation in matched differences and
  residuals before adding test labels or contrasts to either figure. A
  visit called `x` works in the companion figure. **Between Groups**
  detects zero Winsorized variance and keeps a valid Kruskal–Wallis
  result when its bootstrap interval fails.
- **Bar and Pie Charts** distinguish a within-group composition test
  from an association test. Blank split labels no longer interrupt bar
  rendering. Pie reports identify a skipped paired test when every pair
  agrees. **Segmented Total Bar Charts** qualify sparse approximations
  in the report and preserve nonzero minority shares.
- **Dot Chart** shows the number of nonzero signed differences. **Waffle
  Charts** separate contributing rows from weight totals. **Hull Plot**
  gives the number of groups eligible for its distance calculation.
  **Arc Diagram** calculates weighted shortest paths independently in
  disconnected components.
- **Line Chart** honors category order and identifies unavailable LOESS
  intervals. **Scatter Plot** checks smoothing and robust variation
  within panels. Correlation labels retain precision around .05.
  Lollipop comparisons distinguish consecutive large counts. Small
  values in Advanced Raincloud and Ridge Plot reports retain significant
  digits.
- **Changing a selection** clears previous results before validation in
  Bar Charts, Correlation Matrix, Ridge Plot, Within Groups, Waffle
  Charts, Line Chart and Raincloud Plot.
- **Language** support now includes a module-specific catalog with
  partial Turkish translations. Untranslated entries use English.

### Corrections that can change results or interpretation

- **Automatic Plot Selection.** Perfect Spearman correlations use
  attainable permutations, including tied ranks. No point interval is
  shown at the boundary. Adjusted split results use the same
  probabilities. Robust scatter plots use the same 20% Winsorized
  Pearson test and percentile bootstrap as Scatter Plot. Record the seed
  to reproduce the interval.

- **Raincloud and Between Groups.** With zero residual variation across
  all groups, the parametric comparison and its dependent contrasts are
  unavailable. The distribution remains available. Within Groups now
  handles a measurement named `x` without losing the Friedman subtitle.

- **Advanced Raincloud.** Clearing either axis or failing validation
  clears prior reports and plot state. Percentage bands on a log display
  exclude the offset for zeros before calculating their width.

- **Categorical tests.** Bar and Pie Charts flag sparse expected counts
  for the specified proportions separately from association tests.
  Pooled notices identify the population when Split By is incomplete.
  Pie labels and Holm-adjusted segmented-bar notes retain precision
  around .05.

- **Display precision.** Matrix colors and symbol sizes use unrounded
  coefficients. Incomplete opacity uses a fixed display and a notice.
  Lollipop labels preserve distinctions around thresholds. Waffle
  notices retain small positive shares when no tile is allocated.

- **Reading estimates.** Dot Chart labels its existing approximate
  trimmed-mean intervals as trimse. Arc Diagram distinguishes incident
  link counts from summed transfer weights.

- **Scatter Plot and Hull Plot.** Scatter Plot now keeps all complete X
  and Y pairs when Shape, Size or Alpha (opacity) is incomplete and
  explains which mapping it skipped. Hull Plot distinguishes analyzed
  cases from visible points. A possible curved relationship is described
  as exploratory and identifies the response variable.

- **Pie and Bar Charts.** Split pies retain pooled category colors and
  use the common category set for equal-proportion tests. Association
  tests use observed margins. Check the warning for panels incompatible
  with custom expected proportions. Bar Charts count pooled and split
  goodness-of-fit tests separately.

- **Histogram and Dot Chart.** Bayesian intervals use the difference
  from the reference, including for a nonzero benchmark. Dot Chart
  identifies empirical kernel modes. Separate peaks of equal height
  leave the affected mode and benchmark unavailable. Ambiguous resamples
  no longer yield an interval across a trough.

- **Repeated measurements.** Automatic Plot Selection identifies visits
  lost to missing scores. It handles unused subject levels in split
  analyses while retaining the check for an ID assigned to different
  panels.

- **Line Chart.** Perfect Spearman associations with tied ranks use
  conditional permutation probabilities. A categorical comparison with
  zero within-group variation no longer reports a spurious finite ANOVA
  test.

- **Segmented Total Bar and Waffle Charts.** Category contrasts stay
  within panels. Zero totals have undefined percentages. Panel tests
  remain identifiable if the stratified test cannot run. Small positive
  weights and Fisher limits retain meaningful precision.

- **Other output.** Between-group and horizontal plots preserve
  fractional confidence levels. Unavailable bootstrap limits remain
  blank. Bayesian comparisons no longer claim Holm adjustment.
  Correlation Matrix identifies mixed partial and zero-order results,
  Ridge Plot labels skipped panels, and Arc Diagram distinguishes total
  incident distance from network position.

- **Changing inputs.** Clearing a required variable removes earlier
  summaries in Scatter Plot, Hull Plot and Histogram. Between Groups
  also clears its report before a validation error. The saved random
  seed now controls the jitter of individual points in the main
  between-group plots.

### Guided workbooks and interpretation

- All 12 Data Library workbooks now open with a question or an example
  to check. The 50 saved analyses cover all 19 tools. Each workbook
  keeps its original observations.
- Compare paired McNemar results in Bar and Pie Charts, Pearson and
  Spearman matrices with the same Holm adjustment, density and histogram
  ridges, and two layouts of one directed network.
- The sparse-site lesson identifies Fisher’s test in both charts at
  Satellite. The proportion lesson uses equal weights of `1,1,1` to
  demonstrate rescaling. The repeated-measures lesson separates visit
  medians, paired differences and the companion mean trajectory.
- The numeric Week chart omits the independent-row fitted band. The
  categorical Visit chart retains separate intervals at each visit. The
  longitudinal lesson distinguishes 252 visit rows, 84 paired changes
  and the subset meeting a fictional response rule.
- The workbook guide and vignettes explain how to interpret missing
  plotting variables, absent visits, split categories, tied ranks and
  Bayesian summaries.

### Changes since the 1.2.0 tag

#### Changes in behaviour

- **Automatic Plot Selection (`statsplot2`) follows the measure type.**
  A numeric (Continuous) variable is analysed as continuous and a
  Nominal/Ordinal variable as categorical. Before, a numeric variable
  with 15 or fewer distinct whole numbers was turned into a category. In
  a small series, integer age by sex then received a 12 × 2 chi-squared
  test instead of Welch’s t-test. The `forceContinuous` option is
  removed. A numeric variable with 5 or fewer distinct values now gets a
  hint to change its measure type if it is a code. R users pass
  [`factor()`](https://rdrr.io/r/base/factor.html).
- **Robust two-group effect size** (`jjbetweenstats`, `jjdotplotstats`,
  `statsplot2`, main plot and Split By panels): the
  Algina–Keselman–Penfield *d* now uses the pooled winsorized SD
  (`WRS2::akp.effect(EQVAR = TRUE)`). Reordering the groups now flips
  only its sign. Before, the magnitude also changed (−1.74 vs 0.84),
  because the first group’s SD was used. Yuen’s *t* is signed like the
  effect (first group minus second). The interval is a 2,000-draw
  percentile bootstrap at the selected confidence level, and a note
  names the estimator.
- **Within-subject robust effect size** (`jjwithinstats`): the AKP
  interval now uses the selected confidence level with 2,000 draws. It
  was always 95% from 100 draws.
- **Ridge plot histogram bins** (`jjridges`): the bin width is chosen
  from the data by default (Freedman–Diaconis; `binwidth = 0`). The
  previous fixed width of 1 unit drew one bar per group for variables on
  a 0–0.05 scale. A value you enter still overrides the automatic width,
  and bin counts are capped at 500 with a warning.
- **Raincloud axis labels follow the drawn axes.** In the default
  horizontal layout, the text typed as “X-Axis Label” appeared on the
  vertical (group) axis and “Y-Axis Label” on the horizontal (value)
  axis. “X-Axis Label” now always titles the horizontal axis. Empty
  labels still show the variable names.
- **Hull Plot statistics no longer depend on the Color and Size
  variables.** A row with no Color or Size value was dropped from the
  Group Statistics table, the outlier analysis and the summary, not only
  from the plot (group n 20 became 10). These now use every row with x,
  y and a group. A separate notice counts the rows that are not drawn.
- **Correlation Matrix Spearman intervals** now use the Bonett–Wright
  standard error, √((1 + ρ²/2)/(n − 3)), as the Scatter Plot already
  did. The same pair of variables now gets the same interval in both
  analyses. Before, the Correlation Matrix used the
  Fieller–Hartley–Pearson standard error.
- **Pie Charts:**
  - Slice labels have their own “Percentage decimal places” option
    (`digitsperc`, default 0), as in Bar Charts. “Decimal places” now
    sets only the statistics. Labels that read “33.33%” now read “33%”,
    including in saved workbooks.
  - Expected proportions that do not sum to 1 (for example “1,1,2”) are
    rescaled with a notice, as in Bar Charts. Before, they were rejected
    and equal proportions were used.
- **Ridge plot “Lab Values by Group” preset** reports Cliff’s delta
  beside Yuen’s trimmed-means test, instead of Hedges’ *g*, which
  measures a different quantity (untrimmed means).
- **Histogram** accepts an Ordinal integer variable (tumor grade,
  severity score), as the Correlation Matrix does. Nominal variables are
  still refused.
- **Box-Violin Within Groups:** the two-measurement ggpubr comparison
  prints the paired-test p-value instead of significance stars.
- **Advanced Raincloud change scores and responders** use the measured
  values of every complete case. Log transformation and outlier handling
  (winsorizing or trimming) now affect only the plot and the descriptive
  tables. In one example the mean change was −7.11 instead of −8.64, and
  2 responders were counted instead of 3.

#### Corrected results and text

- **p-values next to 0.05 keep their side of the threshold.** Bar
  Charts, Pie Charts, Horizontal Box-Violin (pairwise and Kruskal-Wallis
  subtitles), Dot Chart, the Scatter Plot aesthetics subtitle and
  Histogram one-sided robust tests no longer print p = 0.0455 as “p =
  0.05”. With “Decimal places” set to 0, the extra digits are no longer
  added to every p below 0.5 (p = 1 × 10⁻⁵ had been printed “p = 0.00”).
- **Bar Charts with Split By:** a panel whose own 2 × 2 table is sparse
  shows Fisher’s exact test, as Pie Charts and Automatic Plot Selection
  already did. Before, it showed an invalid Pearson χ² (p = 0.01 where
  Fisher gives 0.027).
- **Segmented Total Bar Charts:**
  - The Fisher conditional odds ratio is computed in the original level
    order, so sorting the bars no longer inverts it (1.42 ↔︎ 0.71). The
    text names the comparison.
  - With “Exclude missing values” off, the “(Missing)” category is still
    drawn but never enters a test (before: p = 0.19 became p = 3 ×
    10⁻⁶).
  - The copy-ready summary quotes the test that was run instead of
    “Distribution patterns varied across categories”. When Fisher’s
    exact test is ticked, the summary quotes it, not Pearson’s χ² (p =
    0.077, not 0.021, on a sparse 2 × 2). On a sparse table without it,
    the summary says the χ² p-value is unreliable.
  - The redundant “Mean Percentage” row is removed, and a note gives
    Holm-adjusted p-values across panels.
- **Line Chart:** a text (character) X from R is joined in natural order
  (“Week 2” before “Week 10”) instead of alphabetical order. For every
  categorical X, a notice states the order in which the points are
  joined. Factor level order set in jamovi is unchanged. The band notice
  describes the band that is actually drawn. In the Data Summary table,
  the text “Y Range” row is replaced by numeric “Y Minimum” and “Y
  Maximum” rows (a negative range used to read “-5 - -1”).
- **Ridge plot:**
  - The About panel no longer says “taller = more observations”. Every
    ridge has the same area whatever its sample size.
  - With a Fill variable, the mean and median lines are drawn per fill
    level in that level’s colour, on the matching violin.
  - Effect sizes are labelled “Eta/Omega squared (Welch)” and the
    Bayesian statistic “BF10”.
  - “Hedge’s g” is corrected to “Hedges’ g”.
- **Horizontal Box-Violin Comparison:**
  - A group with one observation no longer stops the robust plot under
    default settings. Pairwise brackets are removed with a notice.
  - Split By panels report the selected effect size (Cohen’s *d* / η²)
    instead of always Hedges’ *g* / ω².
  - Two-group effect sizes state their direction.
- **Box-Violin Between Groups:**
  - A journal palette with fewer colours than groups (JAMA 7; JCO, NPG
    and AAAS 10) no longer hides the extra groups. It falls back to the
    jamovi palette with a note.
  - Split By panels with 3 or more groups show the Bayes factor caption.
  - The variance check is named the Brown–Forsythe test.
  - When one Split By panel cannot support pairwise comparisons (for
    example, a group of one under robust statistics), the brackets are
    removed from every panel, because one setting applies to all of
    them. Data Diagnostics now names that panel. Before, the brackets
    disappeared without explanation.
- **Advanced Raincloud:**
  - The Flanking layouts need two X groups, and ‘Flanking’ and ‘Flanking
    2×2’ also need a two-level Fill. Any other design is drawn with the
    standard layout and a notice, instead of a malformed figure.
  - The p-value caption names its test, and the MCID bands are
    explained.
- **Raincloud:** the Brown–Forsythe note reads “p \< 0.001”, not “p = \<
  0.001”. A blank Cohen’s *d* with 3 or more groups is explained. The
  interpretation no longer says a bell-shaped cloud “indicates”
  normality.
- **Dot Chart:** the subtitle count is labelled k_groups (group
  summaries, not observations). A Split By panel with only two groups
  explains why no test is shown.
- **Histogram:**
  - One-sided tests say so in the subtitle.
  - The missing-data count accounts for the Split By variable.
  - The `lab_values` preset no longer switches on a Bayes factor caption
    that cannot appear.
- **Correlation Matrix:** Bayes factors use the full Jeffreys scale (≥
  30 “very strong”, ≥ 100 “extreme”). A non-significant matrix is no
  longer read as evidence that the variables are unrelated.
- **Scatter Plot:** estimates and intervals are no longer printed in
  scientific notation. A robust bootstrap interval that disagrees with
  its significance test is pointed out.
- **Pie Charts:** with the subtitle off, the summary no longer names a
  chi-squared test that was not run.
- **Bar Charts:**
  - A subtitle that shows Fisher’s test is described with an odds ratio,
    not Cramér’s V.
  - The Bayesian template says “credible interval”.
  - The paired-data reminder is now an INFO notice.
  - “Expected proportions” is used only by the proportion tests. When
    they are off, or the analysis is Bayesian, the box is disabled and a
    notice says the values were ignored. Before, a notice reported them
    as matched to the categories, while the plot was unchanged.
- **Box-Violin Within Groups:** the error bars of the “Line Plot (mean
  trajectory)” ggpubr plot are now 1 within-subject standard error
  (Cousineau–Morey), and a caption says so. They were an unlabeled
  between-subject standard error, which does not describe the
  uncertainty of the change.
- **Lollipop:** with no aggregation, the extreme rows are labelled
  “Group With the Highest/Lowest Single Value”, and the summary no
  longer says the groups were “compared”.
- **Hull Plot and Arc Diagram:** marketing wording and claims of
  clustering, “group cohesion” or a hub’s “central role” are replaced by
  descriptive wording.
- **Automatic Plot Selection:**
  - Subjects without an observation at every condition are reported
    separately from missing values.
  - Two-group effect sizes state their direction.
  - The repeated-measures fallback no longer draws a confidence band
    that assumes independent rows.
- **Split By plots get room for every panel.** Bar Charts, Histogram,
  Box-Violin Between Groups, Correlation Matrix, Horizontal Box-Violin
  Comparison, Dot Chart, Pie Charts, Scatter Plot, Waffle Charts and
  Automatic Plot Selection sized their grouped plot when jamovi had not
  yet sent any rows, so the plot was always one panel wide and the panel
  subtitles overlapped. The size now comes from the Split By variable’s
  levels.

#### Smaller corrections (module audit, 2026-12-22)

- **Silent fallbacks now say so.**
  - When the pooled-SD robust effect size cannot be computed, Box-Violin
    Between Groups and Horizontal Box-Violin Comparison name the
    first-group-SD estimate that is shown. Before, they still said
    “pooled”.
  - When Bar Charts and Pie Charts cannot run the expected-count check,
    they say so instead of reporting “no issue detected”.
  - The Line Chart linearity test is skipped, with a note, when its
    model cannot be fitted. Before, it compared models that are not
    nested.
  - A failed Scatter Plot aesthetics correlation, or a failed Arc
    Diagram, shows its error on the plot.
- **Fewer and better-placed notices:**
  - These are now INFO instead of WARNING:
    - informational Advanced Raincloud notes (population declaration,
      log-scale MCID, zero offset);
    - the Automatic Plot Selection reshape note;
    - the Box-Violin Within Groups preset guidance, now one entry per
      preset.
  - Arc Diagram group conflicts are one notice listing the first 10
    nodes, not one per node.
  - Line Chart no longer warns about unequal follow-up intervals for a
    numeric X, which is plotted to scale.
  - Histogram Bayesian notices appear only when statistics are shown and
    make no timing claims. Its outlier note no longer calls skewed tail
    values errors.
  - Pie Charts and Bar Charts raise the “Expected proportions” notice
    only when the proportions feed a test.
  - The Ridge plot repeated-ID check, which could not run inside jamovi,
    is removed; the assumptions text says each row must be an
    independent subject.
- **Labels that said more than the analysis does:**
  - Advanced Raincloud “CV” bands are relabelled “±15% of mean”: they
    are tolerance limits, not the data’s coefficient of variation.
  - Horizontal Box-Violin “Holm (recommended)” now says Games-Howell is
    used for parametric 3+ groups.
  - Raincloud “Log-transform Y-axis” is now “Log scale for the dependent
    variable”, and “P-value adjustment” is now “Pairwise comparisons
    (p-value adjustment)”.
  - Lollipop “Color scheme” is now “Lollipop color”, because it sets one
    hue.
  - Ridge plot peak labels are marked as the KDE mode and are not drawn
    for groups of 2 or fewer.
  - The Hull Plot no longer implies it discovers groups.
- **p-values:**
  - The Box-Violin Between Groups Welch companion label keeps p = 0.0496
    below 0.05.
  - In the Scatter Plot, an exact p = 0 prints “p \< 0.001” in the
    subtitle, as in the Summary.
- **Pie Charts:**
  - With a grouping variable, the summary and Methods sentence name the
    overall pie’s goodness-of-fit test and its null.
  - The setup panel no longer always says “(cached)”.
- **Segmented Total Bar Charts:**
  - With a single panel, the summary quotes the χ² test shown.
  - The percentage-format and label-threshold controls are enabled
    whenever a preset draws percentage labels.
- **Plots:**
  - Raincloud clouds, boxes and dots line up when the Color variable
    differs from the group.
  - Weighted Waffle counts are rounded to 2 decimals.
  - The default Waffle palette for 4 or more categories is the
    colour-blind-safe Okabe–Ito set.
- **Other fixes:**
  - A Correlation Matrix variable name containing braces is reported
    correctly.
  - Correlation Matrix warns when a Pearson coefficient is driven by one
    point or by curvature.
  - Scatter Plot warns when a Nominal integer variable’s codes are
    correlated.
  - In Horizontal Box-Violin, a group name containing “&” is escaped
    once.
- **Translation readiness:** sentences that were assembled from English
  fragments are now complete translatable sentences. English output is
  unchanged.

#### Documentation

- Vignettes and option descriptions corrected for all 19 analyses.
  Examples include non-existent `notices` outputs, wrong argument names
  (`plot_theme` → `theme_style` in `jjridges`), missing required
  arguments (`lollipop(highlight = NULL)`), waffle squares weighted by
  an unrelated column, and descriptions of the hull plot as clustering.
- Some examples marked `eval = FALSE` are schematic. Use the guided
  workbooks for complete variable assignments.

### Statistical integrity, reload persistence, and theme fixes

- **Dataset weights protection (`weightsSupport: none`):** All 19
  analyses now explicitly declare `weightsSupport: none` so jamovi
  active dataset weights cannot silently duplicate rows, double-weight
  frequency counts (`jjbarstats`, `jjpiestats`, `jwaffle`,
  `jjsegmentedtotalbar`), or break repeated-measures/longitudinal
  uniqueness checks (`jjwithinstats`, `advancedraincloud`, `statsplot2`,
  `jjarcdiagram`).
- **Saved-analysis (`.omv`) table footnote persistence:** Added
  `init = FALSE` to `.run()`-time `Table$setNote()` calls across
  `jjwithinstats`, `jjdotchart`, `lollipop`, `jjcorrmat`, `hullplot`,
  `jjridges`, `raincloud`, and `advancedraincloud` so seed, method,
  heterogeneity, aggregation, and follow-up footnotes survive reopening
  saved `.omv` workbooks. Replaced `htmlEscape()` inside table notes
  with plain-text `.safeNoteText()` so neither literal `&lt;` entities
  nor `[...]` context truncation occur.
- **jamovi theme & color-scale compatibility:** Added shared
  `.extractThemeOnly()` and applied it in `jjscatterstats::plot3`,
  `jjcorrmat`, `jjbarstats`, `jjsegmentedtotalbar`, `linechart`, and
  `statsplot2` so jamovi’s bundled discrete scales no longer crash
  continuous/multi-level aesthetics or overwrite user-selected palettes.
  Added `jamovi` theme support in `jjridges` and `raincloud` (from
  unreleased commits after 1.2.0).
- **Panel toggle invalidation:** Added missing visibility checkboxes to
  `clearWith` in `hullplot`, `jjarcdiagram`, `jjcorrmat`, `jjdotchart`,
  `jjwithinstats`, and `jjhistostats` so toggling tables, notes, or
  companion plots on/off updates immediately.
- **Statistical & edge-case repairs:**
  - `jjbetweenstats`: Bayesian 3+-group copy-ready Methods text now
    matches the actual `conf.method` (HDI vs ETI); near-cutoff p-values
    (`0.0499`) preserve extra digits beside significance verdicts;
    wrapped secondary-axis
    [`bquote()`](https://rdrr.io/r/base/bquote.html) in
    [`as.expression()`](https://rdrr.io/r/base/expression.html).
  - `jjwithinstats`: Sanitized paired-change notes, cleared unused notes
    with `NULL`, and added UI `enable:` guards for `effsizetype`,
    `bfmessage`, `pairedBootstrap`, `ggpubrPalette`, and
    `ggpubrShowLines`.
  - `jjdotplotstats`: Added parametric 3+-group Bayes factor caption
    fallback on Split-By panels.
  - `lollipop`: Escaped `<LOD>` labels in `summary`, preserved
    `haven_labelled` value labels, and applied `colorScheme` to lollipop
    stems.
  - `jjscatterstats`: Adaptive GAM spline basis (`k`) with `lm` fallback
    when `x` has `< 4` unique values; guarded `ggpubrPlot2` when `grvar`
    duplicates an ordinal-numeric axis; gated `marginalType` in UI.
  - `jjcorrmat`: Enabled `bayesseed` (renamed “Random seed”) for both
    Bayesian and robust correlations.
  - `hullplot`: Excluded empty/whitespace group levels before outlier
    detection; fixed missing space in separation note; gated
    `point_size` on `(!size_var)`.
  - `linechart`: Keyed group palettes by factor levels so
    `smooth = TRUE` with `< 4`-point strata keeps consistent colors and
    legend order.
  - `jjarcdiagram`: Enabled `sortDecreasing` under presets that sort by
    degree.
  - `jjhistostats`, `jjridges`, `advancedraincloud`: Bounded random seed
    options to valid 32-bit signed integers (`max: 2147483647`);
    validated `jjridges` gradient colors with fallback warnings;
    deduplicated `fill_var == facet_var` stratum labels; fixed
    `advancedraincloud` `responder_threshold = 0` floating-point
    tolerance on large baselines, unpaired arm-switching check, and
    `<LOD>` escaping in `missingDataTable`.
  - `jwaffle`: Prevented `.plot()` from resetting or re-emitting notices
    during rendering.
  - `raincloud` & `advancedraincloud`: Near-cutoff p-value formatting
    preserves side of `0.05`; gated `raincloud` component sizes on
    parent checkboxes.
  - `jjbarstats`, `jjpiestats`, `statsplot2`: Added
    `.aliasReservedCols()` so user columns named `perc`, `counts`,
    `.label`, `.p.label`, or `n` do not crash `ggbarstats`/`ggpiestats`;
    fixed `jjbarstats` subgroup missing-level chi-square check and
    unused 0-count 3rd category in paired `counts`; rejected
    `counts == dep/group/grvar` and re-validated NA-collapsed levels in
    `jjpiestats`; distinguished auto-swapped 2×2 Fisher panels from
    larger sparse Split-By panels in `jjpiestats` notices; added
    `statsplot2::.init()` plot sizing and 2-axis alluvial legend/y-axis
    titles.
  - `jjsegmentedtotalbar`: Fixed horizontal faceted plots to use
    `scales = "free_x"` (pre-flip category axis) instead of `"free_y"`
    (which freed bar lengths); wrapped failed-test message in `.()`.
- **Shared helpers & references:** Extracted `.noticeText()` and
  `.renderNativeNotices()` to `R/utils-native-notices.R` with `refs`
  support, NA filtering, case-insensitive tag stripping, and
  duplicate-ref merging; guarded `fixRobustPairedAKP()` against
  degenerate zero-variance repeated-measures data; updated
  `easyalluvial`, `ggalluvial`, and `ggplot2` bibliographic references.
- **Packaging & documentation:** Fixed installed-package `R CMD check`
  error in `test-jjstatsplot-low-C-audit.R`; added `^scripts$` to
  `.Rbuildignore`; updated `R/jjstatsplot-package.R` and removed
  duplicate `histopathology` roxygen; restored `date-released` in
  `CITATION.cff`; fixed vignette frontmatter issues (`36-jwaffle`,
  `31-jjscatterstats`, `08-advancedraincloud`, `14-r-programming-guide`,
  `jjhistostats_documentation.md`); added dedicated `.Rmd` vignettes for
  `hullplot`, `jjdotchart`, `jjsegmentedtotalbar`, `raincloud`, and
  `statsplot2`; updated overview vignettes (`09-analysis-gallery`,
  `13-quick-reference`, `14-r-programming-guide`) to cover all 19
  analyses.

## jjstatsplot 1.2.0 (2026-12-09)

### Statistical results and interpretation

- In split one-way Pie Charts, the default equal-proportions test uses
  the same category set in every panel. A category observed elsewhere
  can have a zero count in a panel and still contribute to the test.
- Automatic Plot Selection can draw wide paired categorical transitions
  when either visit has a single observed category and the matched
  readings vary across the two visits. Split notices identify eligible
  rows or subjects and the comparison gives its own sample size.
- Line Chart shows the observed mean at a categorical visit with one
  observation and leaves a gap in its confidence ribbon at that visit.
- Scatter Plot describes a two-sided Bayes factor as evidence about
  whether there is an association. Use the estimate to assess its
  direction. The frequentist interpretation distinguishes the p-value
  decision from the confidence interval.
- Scatter Plot, Correlation Matrix, and Horizontal Box-Violin Comparison
  show extra digits when rounding would obscure which side of the
  significance threshold a p-value falls on. Correlation Matrix
  describes the observed strength and explains that clinical importance
  depends on context and a prespecified criterion.

### Other changes since 1.1.9

- Advanced Raincloud now excludes genuine missing factor values from the
  analysis and counts them as missing. A named level such as `"NA"`
  remains a group.
- Line Chart fits trends and confidence bands with large numeric or
  date-time X values while preserving the original time units.
- Pie Charts preserves categories labeled `<NA>`, rejects a variable
  paired with itself, and checks frequency totals before expanding them
  into rows. The Analysis settings control describes the notice shown in
  the results.
- Hull Plot retains valid data ellipses when users express the same
  values in different units.
- Scatter Plot confirms completion only when a correlation was computed
  and limits p-value adjustment advice to plots that display frequentist
  tests.
- Horizontal Box-Violin Comparison applies the selected palette to
  points and violin fills.
- Histogram rejects unusable manual bin widths with a clear message.
- Arc Diagram explains how betweenness and hub ranking behave in
  disconnected networks.
- Automatic Plot Selection requires matched subjects for long-format
  categorical transitions and keeps the original split groups when
  reshaping repeated observations.
- Scatter Plot and Correlation Matrix exclude genuinely missing split
  values from subgroup results. Scatter Plot displays the number of
  complete pairs in its split notice. Correlation Matrix uses consistent
  strength labels and explains what subgroup p-values can establish.
- Bar Charts checks McNemar eligibility within each split panel and uses
  the observed categories for the subgroup association test. Bar and Pie
  Charts describe the tests actually reported in their results.
- Between-Groups Comparison keeps descriptive plots available when a
  group has zero variance and Welch’s ANOVA is undefined.
- Advanced Raincloud explains when a clinical cutoff cannot be drawn on
  the selected log scale. Ridgeline Plot distinguishes unavailable
  comparisons from completed tests.
- Raincloud Plot uses a factor’s stored numeric values when available.
- Scatter Plot leaves empty plots and summaries when the selected
  variables have no complete pairs. Segmented Total Bar warns when
  stratum odds ratios point in opposite directions, including zero and
  infinite estimates.
- Pie Charts, Between-Groups Comparison, Horizontal Box-Violin
  Comparison, and Within-Subject Comparison explain the statistics
  actually shown. Horizontal Box-Violin Comparison no longer gives an
  independence-based risk percentage for overlapping pairwise
  comparisons.
- Within-Subject Comparison applies the individual-points setting to the
  paired companion figure. Hull Plot’s generated R syntax handles column
  names containing spaces and distinguishes an unavailable ellipse from
  an analysis failure.
- Lollipop Chart uses each value’s own scale for threshold colors and
  lowest-group ties. Lollipop and Waffle Chart give specific feedback
  for entirely missing inputs.
- Line Chart, Arc Diagram, Lollipop Chart, Raincloud Plot, and Ridgeline
  Plot clear obsolete results or notices when inputs change. Correlation
  Matrix, Within-Subject Comparison, and Line Chart preserve labels such
  as `<LOD` in table cells. Histogram explains that a constant sample
  can appear in a single bin with a manual bin width.

## jjstatsplot 1.1.9 (2026-12-06)

- **Hull concavity (`hullplot`):** values from 11 to 20, which the
  option offers, stopped the analysis with an out-of-range error. The
  full range 1–20 is now accepted.
- **Bayesian correlation at r = ±1 (`jjscatterstats`):** when the points
  lie exactly on a line, the Bayes factor cannot be computed. The
  analysis now says so in a notice and leaves the summary empty with a
  reason, instead of showing an incomplete result.
- **Log scale is named (`advancedraincloud`):** with “Log transform
  Y-axis” on, the effect-size columns are labelled “\[log scale\]” with
  a footnote. The change-score and response tables say they use the
  original, untransformed values.
- **Fisher’s exact test is explained (`statsplot2`):** when a sparse 2 ×
  2 table is analysed with Fisher’s exact test, the Explanation panel
  now describes that test and its odds ratio, not the chi-squared test.
- **Accurate notice wording (`jjridges`):** an effect size that was
  computed is no longer called “not computed”; the notice is titled
  “Effect size notes for some comparisons”.
- **No stale text after clearing variables (`jjbetweenstats`,
  `jjdotchart`, `jjdotplotstats`, `jjwithinstats`, `jwaffle`):** the
  welcome and guidance panels now clear properly, where jamovi used to
  keep the previous text on screen.
- **Notices show their full text (all analyses):** a notice that
  contains a value such as `<LOD` no longer loses the rest of its
  sentence.
- **Smaller fixes:** `jjhistostats` checks the ggpubr Fill colour like
  its other colour options, and `linechart` shows an X variable name
  with special characters correctly in the assumptions panel.
- **One scale for correlation strength (`jjcorrmat`, `jjscatterstats`,
  `linechart`):** all three now use the bands of Mukaka (2012), which
  they cite: below 0.30 negligible, 0.30 weak, 0.50 moderate, 0.70
  strong, 0.90 very strong. The same r used to get a different word in
  each analysis.
- **Fisher’s odds ratio is defined (`jjbarstats`, `jjpiestats`,
  `statsplot2`):** the subtitle labels it OR_(CMLE) (the conditional
  maximum-likelihood estimate that Fisher’s test gives), and the text
  names the levels it compares, for example “the odds of ‘Yes’ (rather
  than ‘No’) in ‘Treated’ relative to ‘Control’”. `statsplot2` with
  Split By now decides between Fisher’s exact test and chi-squared for
  each panel.
- **Blank, not “.”, for values that cannot be computed:** Bayesian and
  untestable rows in `jjridges`, the Wilcoxon df and non-estimable
  effect sizes in `advancedraincloud`, the one-observation SD in
  `hullplot`, the weighting table with fewer than 3 groups in
  `jjdotchart`, and error rows in `jjsegmentedtotalbar`. A footnote
  explains a blank SD for a group with one value.
- **Labels such as `<LOD` in tables:** a group or level name that starts
  with `<` is now shown in table cells and column titles, where it used
  to disappear.
- **Notices that matched the output:**
  - `jjridges` no longer says “Analysis Complete” when the tests failed,
    and names the bandwidth rule it actually used.
  - `jjdotchart` no longer warns about an imprecise p-value for 2
    groups, where no p-value is computed, and describes a
    one-observation group correctly.
  - `lollipop` warns that the mean line differs from the group values
    only when it does.
  - `jjarcdiagram` mentions gray nodes only when nodes are coloured by
    group, counts excluded rows after aggregation, and caps the list of
    lost nodes at 10.
  - `jjcorrmat` reports a failed Bayes-factor computation separately
    from a correlation that cannot be estimated.
  - `statsplot2` says a test “could not be computed” rather than “is not
    available” when it failed, and no longer promises pairwise tests for
    bar charts.
  - `jjwithinstats` names the real reason when the robust effect size
    for 3 or more measurements is unavailable, and no longer shows the
    uncorrected value.
- **Human-readable labels instead of option codes:** plot types in
  `statsplot2`, label display in `jjbarstats`, presets in
  `jjarcdiagram`, aggregation in `lollipop`, and the companion-test note
  in `jjbetweenstats`.
- **One-sided intervals described consistently (`jjbetweenstats`,
  `jjdotplotstats`):** the Methods sentences now say “one-sided”
  wherever the Results do. The Bayes-factor message option says it
  applies to parametric plots with any number of groups.
- **Correction to the 1.1.7 note on post-hoc tests:** `jjbetweenstats`
  always uses Games-Howell for 3 or more groups. `jjdotplotstats` uses
  Games-Howell only with Holm adjustment; with Benjamini-Hochberg,
  Bonferroni or none it runs pairwise Welch t-tests with that
  adjustment.
- **Other wording:**
  - `jwaffle` formats large counts with thousands separators and says
    “the largest share” rather than “predominates”.
  - `jjpiestats` no longer mentions sensitivity and specificity in its
    About panel.
  - `jjsegmentedtotalbar` prints a 97.5% interval as “97.5% CI”.
  - `linechart` lists its notices with the most serious first.
- **Robust repeated measures with 3 or more measurements
  (`jjwithinstats`, `statsplot2`):** the plot subtitle showed a wrong
  robust effect size (AKP average), for example -0.10 \[-0.45, 0.23\]
  beside F = 22.3, p \< 0.001, where the correct value is 0.54 \[0.18,
  0.87\]. The upstream `statsExpressions` 2.1.1 passes the data to
  [`WRS2::wmcpAKP()`](https://rdrr.io/pkg/WRS2/man/wmcpAKP.html) in a
  shape it reads as one value per measurement. The effect size and its
  interval are now computed from the full data; the test statistic and
  p-value were correct and are unchanged. In `statsplot2` the result
  sentence uses the corrected value too.
- **Change from baseline by arm (`advancedraincloud`):** with a split
  variable (for example treatment arm), the Change Score Summary and
  Response Categories tables pooled every arm into one row while the
  plot showed each arm separately. They now have an arm column: the
  pooled row is labelled “All” and each arm gets its own rows.
- **Groups with one observation (`jjdotchart`):** the summary table
  showed SD as `NaN` and a zero-width interval (for example 61 to 61).
  Both cells are now blank, with a footnote, for all four statistic
  types.
- **Sparse 2 × 2 tables (`statsplot2`):** two categorical variables with
  an expected count below 5 showed a Pearson chi-squared p-value (for
  example 0.005 where Fisher’s exact test gives 0.013) and a notice
  suggesting Fisher’s test. The plot and the result sentence now report
  Fisher’s exact test with its odds ratio, as `jjbarstats` already did.
- **Mistyped colours (`jjhistostats`):** a colour that R does not
  recognise (for example `skybluu` in Bin fill) stopped the plot with a
  raw error. The default colour is now drawn and a notice names the
  value, as in `jjscatterstats`.
- **Accurate wording and labels (release review, smaller items):**
  - `jjbetweenstats` and `jjdotplotstats` now say “one-sided” for an η²,
    ω² or ε² interval that runs up to 1 (for example “one-sided 95% CI:
    0.40 to 1.00”).
  - `jjscatterstats` uses the cited correlation bands (Mukaka 2012): r =
    0.72 is now “strong”, not “very strong”. `linechart` gives the r row
    and the R² row of one fit the same size word, and says “repeated X
    values”, not “repeated measures”.
  - The diagnostic preset of `jjbarstats` and `jjpiestats` no longer
    describes sensitivity and specificity, which these analyses do not
    compute. Their Bayesian explanation now names the sampling plan the
    Bayes factor assumes (outcome totals fixed).
  - The `jjhistostats` biomarker preset is titled “(nonparametric,
    centrality line)”; “robust” described a setting it never chose.
  - `jjsegmentedtotalbar` titles the Composition column “Summed Value”,
    with a note, when the value variable is a measurement rather than a
    count.
  - The `statsplot2` summary names the human-readable approach and
    design (not option codes), names Fisher’s exact test when the chart
    reports it, no longer shows the group normality reminder on scatter
    plots, and describes long-format repeated factor data correctly
    (incomplete subjects are left out; no “NA” stratum).
  - `advancedraincloud` states which direction counts as a response in
    the response table.
- **Fewer blank or misleading results:**
  - `jjcorrmat` leaves a non-estimable correlation, interval or Bayes
    factor blank with a footnote instead of `NaN`.
  - In `jjsegmentedtotalbar`, a zero cell no longer prints an infinite
    odds ratio in the Fisher row.
  - `jjdotchart` reports bootstrap percentile intervals as computed
    (they were widened to contain the estimate). It shows the random
    seed only when a result depends on it, and no weighting test when
    the main test needs three or more groups.
  - `jjridges` says an SD is not estimable for a one-observation group
    (was “SD=NA”), and reports a skipped effect size separately from a
    failed comparison.
  - `jjarcdiagram` names nodes whose only edge was a removed self-loop.
- **Fewer rejected set-ups:** ticking “reference range” or “MCID” in
  `advancedraincloud` before typing the values now skips only that
  overlay, with a note, instead of stopping the analysis.
- **Consistent options:**
  - `jjbetweenstats` Split By panels now follow “Equal variances” and
    the effect-size choice, like the main figure.
  - `jjdotplotstats` shows a Bayes-factor caption for three or more
    groups, as `jjbetweenstats` does.
  - `jjhistostats` notice severity no longer depends on the display
    language.
- **One Fisher’s exact test implementation:** `jjbarstats`, `jjpiestats`
  and `statsplot2` now draw the sparse 2 × 2 subtitle from one shared
  function, so the three cannot drift apart.
- **Native tables in Raincloud Plot (`raincloud`) & unrounded summary
  precision (`advancedraincloud`):** Summary Statistics, Normality
  Tests, Group Comparison Tests, and Post-hoc Pairwise Comparisons in
  `raincloud` now render as native jamovi tables with unrounded numeric
  columns and native `p`-value formatting, with explanatory prose in a
  dedicated report panel; `advancedraincloud` Summary Statistics now
  also passes unrounded numeric values to jamovi for formatting.
- **Blank cells instead of `NaN` (`raincloud`, `advancedraincloud`,
  `jjsegmentedtotalbar`, `jjridges`):** a statistic that cannot be
  computed (skewness or kurtosis for very small or constant groups,
  Shapiro-Wilk outside 3–5000 observations, a non-estimable pairwise
  comparison, a chi-square test on a panel with fewer than two
  categories, Cramér’s V in the Fisher’s exact row and its statistic on
  tables larger than 2 × 2, a group comparison when every value is
  identical, an effect size for two groups with no variation) is now
  left blank, with the reason in the table note, interpretation column
  or footnote, instead of showing `NaN`.
- **Unified native notices:** All 19 analyses (including `jjhistostats`
  clinical and performance warnings) now report warnings, notes, and
  fallback details exclusively through native jamovi `Notice` banners
  ordered by severity, replacing legacy plain-text and styled HTML
  warning panels.
- **Typed summary columns (`linechart`, `lollipop`,
  `jjsegmentedtotalbar`):** Data Summary and Detailed Statistics tables
  now place integer counts, unrounded numeric and percentage statistics,
  and text details in separate typed columns so jamovi applies your
  global decimal-place and alignment settings.
- **Analyses ribbon icon:** Declared the `JJStatsPlot` ribbon icon under
  `menuIcons` in `jamovi/0000.yaml` and removed the duplicate
  `inst/jamovi/icon.svg` copy.
- **UI labels and typography:** Standardised individual control labels
  across 10 analyses to sentence case (keeping section headings in Title
  Case), removed R package and function names from user-facing control
  and result titles, and spelled `Cramér's V` with its acute accent in
  `jjsegmentedtotalbar` and `statsplot2`.
- **Translation-ready text and input/rendering hardening:** Completed
  translation wrapping across all 19 analyses using whole-sentence
  templates (`0` untranslated backend prose functions), replaced
  `parse(text = ...)` plotmath calls in `jjbarstats` and `jjpiestats`
  with [`bquote()`](https://rdrr.io/r/base/bquote.html), and migrated
  remaining raw numeric coercions and plot-path
  [`stop()`](https://rdrr.io/r/base/stop.html) errors to
  [`jmvcore::toNumeric()`](https://rdrr.io/pkg/jmvcore/man/toNumeric.html)
  and
  [`jmvcore::reject()`](https://rdrr.io/pkg/jmvcore/man/reject.html).
- **Minimum jamovi version:** Raised `minApp` to `28.0.0` (and updated
  installation instructions) to match the `ggforce (>= 0.5.0)`
  dependency required for concave hulls.

## jjstatsplot 1.1.7 (2026-11-30)

Pre-release review of the 19 analyses for the jamovi library. These
notes describe changes that can affect a saved analysis when it is
rerun.

### Results that were wrong and are now corrected

- **`jjbarstats` (paired McNemar):** with differently labelled variables
  (for example `No/Yes` before and `Positive/Negative` after), the two
  variables were paired by level position, and the test could be wrong
  (chi-squared = 2, p = 0.157 where the correct McNemar test gives
  chi-squared = 4, p = 0.046). Paired data now have to carry the same
  categories in both variables. Otherwise the analysis stops with an
  explicit message, as `jjpiestats` already did.

- **`jjbarstats`, `jjpiestats` (expected proportions):** valid
  probabilities are normalized before testing and matched in
  factor-level order. The notice names the probabilities used for each
  category. Pie Charts rescale accepted roundoff and keep prescribed
  categories in one-way split goodness-of-fit tests even when a panel
  has no observations in a category. In two-way split charts, a panel
  that lacks a prescribed outcome category keeps its contingency
  analysis and identifies the omitted within-group custom proportion
  tests. Bar Charts accepts finite, positive relative weights and
  reports when it uses equal probabilities for invalid input.

- **`statsplot2`:** when a Subject ID was supplied and repeated under
  the default Independent design, the ID was ignored and paired data
  were analysed with an independent Welch test, reported as successful.
  This combination now stops and tells you to choose the Repeated
  design.

- **`advancedraincloud` (change from baseline):** each subject
  contributes their last available visit after baseline in factor order.
  The output lists the visits used and their counts. Order the levels
  chronologically before analysis. If all subjects should contribute the
  same planned endpoint, restrict the data to baseline and that visit.

- **`jjbetweenstats` (Bayesian, 3 or more groups):** the plot showed no
  Bayes-factor subtitle at all, in single and split-by plots, while the
  summary pointed to it. The subtitle is now built directly from
  [`BayesFactor::anovaBF`](https://rdrr.io/pkg/BayesFactor/man/anovaBF.html).
  The Methods text now says the reported credible interval is
  equal-tailed (ETI), not HDI.

- **`jjwithinstats` (constant paired differences):** when every subject
  changed by exactly the same amount, the robust test printed t = -Inf,
  and the nonparametric effect size printed r = +1.00 although every
  value increased (an upstream `effectsize` sign error). The main plot
  omits the subtitle for all test types. For two measurements, the
  notice points to the Wilcoxon signed-rank p-value when it is reported
  in Paired Changes.

- **`jjdotchart` (2 groups):** the one-sample test on two group
  summaries printed t(1) with Hedges’ g = 0.00 \[0.00, 0.00\]; the
  small-sample correction is exactly zero at df = 1. It now stands down
  with the reason. When the rank-biserial r is 1.00, its confidence
  interval no longer excludes the estimate.

- **`jjarcdiagram`:** hub ties were detected with an absolute tolerance,
  so with small weights (for example dissociation constants in molar)
  every node was reported as a tied “most connected hub” with
  strength 0. Ties are now relative to the data scale, and the network
  interpretation and copy-ready summary show small strengths with
  significant digits.

- **`jjcorrmat` (robust partial correlations):** the bootstrap interval
  now uses the same variables as the point estimate after Winsorization.
  A selected variable that becomes constant no longer suppresses
  intervals for otherwise estimable correlations. Bayesian results now
  mark perfectly or nearly collinear pairs as unavailable. The guide
  labels selected variables and possible pairs separately from the
  computed correlations.

- **`advancedraincloud` (change analysis):** subject identifiers that
  share names with internal fields no longer alter pair matching.
  Response percentages exclude exact zero baselines and retain small
  nonzero baselines in the denominator. The numeric change summary keeps
  full precision.

- **`jjwithinstats`, `jjdotchart` (small units):** valid numerical
  differences on small measurement scales can produce paired tests or
  benchmark intervals. The zero-variation checks no longer classify such
  data as constant merely because of their units.

- **`jjwithinstats` (companion plots):** the optional ggpubr companion
  uses the main analysis’s complete cases. Paired plots can connect
  individuals across two to four visits, and line plots show the visit
  means for those complete cases.

### Clearer or more accurate reporting

- **`jjbarstats` (diagnostic preset):** the rare-category notice
  identifies the observed level and its count or frequency weight.
  Disease prevalence requires a defined reference standard and an
  appropriate sample.
- **`jjbetweenstats`, `jjdotplotstats`:** verdict sentences print p to 3
  decimals when p \>= 0.01, so p = 0.0548 no longer reads “p = 0.05, not
  significant”. The ggpubr companion panels in `jjbetweenstats` and
  `jjwithinstats` write `p < 0.001`, like the rest of the module. The
  note on the normal-approximation Wilcoxon p-value now says it can
  differ several-fold from the exact test in small or completely
  separated samples.
- **`jjhistostats`:** guidance now explains the symmetry condition for a
  Wilcoxon signed-rank location interpretation and distinguishes
  descriptive medians from the quantities tested or estimated.
- **`jjpiestats`:** choosing “Nonparametric” or “Robust” runs the same
  contingency test as “Parametric” (there is no rank-based or robust
  test for counts). A notice now says which test was run.
- **`jjscatterstats`, `jjcorrmat`:** Spearman p-values for untied data
  are described accurately: R’s AS 89 algorithm is exact for n \< 10 and
  an Edgeworth-series approximation for 10 \<= n \< 1290. The earlier
  text called them exact up to n = 1290. Scatter Plot now identifies
  exact permutation inference for perfectly aligned tied ranks,
  including in the optional ggpubr Spearman annotation, and explains
  when its interval is unavailable.
- **`raincloud`, `advancedraincloud`:** when the outcome takes a single
  value, the statistics say that no test was run, instead of showing p =
  1.000 and a “not significant” sentence.
- **`hullplot`:** the “Key Findings” panel printed blank group names;
  the discrimination-index note now says it uses the pooled within-group
  SD.
- **`linechart`:** with a `Date` x-axis the slope is per day (per second
  for date-time), and the table now says so instead of “per unit”.
- **`jjsegmentedtotalbar`:** the Set1, Dark2 and Paired palettes no
  longer draw every segment beyond the palette size in the same grey;
  extra colours are interpolated.

### Documentation

- The README and user guides now explain variable roles, the unit of
  analysis, and when the selected method applies. The examples cover
  ordered visit factors, matched categorical outcomes, independent group
  comparisons, reference-value settings, and interpretation of intervals
  and effect sizes.

- Eight new synthetic jamovi workbooks cover all 19 analyses, and the
  original histopathology workbook has been refreshed. Open the
  workbooks from the Data Library to inspect saved options and try the
  exercises in the accompanying note.

### Known limitations

- `raincloud` and `jjridges` treat every row as an independent
  observation. Use `jjwithinstats` or `advancedraincloud` for repeated
  measures.
- In `jjbetweenstats` and `jjdotplotstats`, the parametric post-hoc test
  for 3 or more groups is always Games-Howell, whatever adjustment
  method is chosen; the plot labels it.
- `linechart` treats a jamovi text column holding dates as categories
  (equally spaced, compared by ANOVA rather than as a trend). Convert it
  to a date or numeric variable for a trend analysis.
- `jjscatterstats` (Bonett-Wright) and `jjcorrmat` (Fieller) use
  different approximations for the Spearman confidence interval. The
  optional Scatter Plot ggpubr panel has its own Pearson or Spearman
  selector. Choose the same method in both panels when comparing the
  annotations.

## jjstatsplot 1.1.6 (2026-11-29)

Comprehensive pre-release audit and maintenance release addressing
statistical accuracy, numerical stability, clinical reporting, plot
export reliability, saved-file size, table stability, option naming,
translation strings, documentation, and package metadata:

### Critical statistical, mathematical & clinical fixes (19-analysis pre-release audit)

- **`jjhistostats`**: Replaced unstable directional Bayes-factor
  numerical integration with exact closed-form JZS g-mixture log-space
  quadrature (eliminating sign-flip cancellation at large opposite-tail
  $`|t|`$), restricted the two-sided BF caption to two-sided tests,
  patched zero-rounded p-values on one-sided tests, guarded all-missing
  grouping columns in diagnostic plots, fixed multi-variable grouped
  plot height, and ensured non-pathology presets do not retain manual
  bin widths.
- **`jjbetweenstats`**: Fixed the failing Bayes-factor caption for
  one-way ANOVA on `statsExpressions 2.1.1` (the Bayesian-only 3+-group
  subtitle was fixed in 1.1.7) via a direct
  [`BayesFactor::anovaBF`](https://rdrr.io/pkg/BayesFactor/man/anovaBF.html) +
  Gelman Bayesian $`R^2`$ fallback reading log-BFs without overflow;
  enabled 3+-group parametric BF captions; clamped 3+-group robust
  $`\hat{\xi}`$ and its confidence interval to `[0, 1]`; fixed
  Games-Howell secondary axis notation (`p_GH-adj.`) and unadjusted
  (`none`) axis labels; gated 2-group variance-assumption notes and
  mixed 2-/3+-group summaries accurately.
- **`jjwithinstats`**: Hardened paired-effect skewness and
  constant-difference checks with relative floating-point tolerance;
  gated Bayes-factor stand-down and $`\eta^2`$/$`\omega^2`$ notices to
  parametric tests; validated missing variable names before subsetting;
  prevented spurious BF/seed captions on zero-change pairs; fixed ggpubr
  paired line plots, validation, title, and responsive plot sizing.
- **`jjdotplotstats`**: Eliminated
  [`exp()`](https://rdrr.io/r/base/Log.html) overflow to `NA` on large
  Bayesian ANOVA Bayes factors by reading `@bayesFactor$bf[1]` directly
  in log space; fixed Kruskal-Wallis BCa bootstrap to stratify resamples
  by group and guard negative bias-correction bounds; honored the jamovi
  color palette when Original Theme is off; fixed 2D multi-panel canvas
  sizing.
- **`jjdotchart`**: Fixed an erroneous Jacobian factor (`1 / (1 - r^2)`)
  in the nonparametric rank-biserial confidence interval formula (which
  inflated CIs near $`|r| \to 1`$); formatted tiny p-values in
  scientific notation with `<` threshold handling; guarded `h < 2`
  trimmed-mean CIs; added log-scale
  [`BayesFactor::ttestBF`](https://rdrr.io/pkg/BayesFactor/man/ttestBF.html)
  overflow protection; clarified inverse-variance vs equal-weight
  summaries and 2D grouped canvas sizing.
- **`jjscatterstats`**: Synchronized per-stratum random seeds and factor
  ordering between single and grouped robust/Bayesian panels; extended
  exact log-space permutation p-values for tied perfect Spearman
  correlations to any sample size; aligned Bayesian clinical summaries
  with both $`\log_e(\mathrm{BF}_{01})`$ and HDI exclusion of zero;
  guarded zero-variance Winsorized collapse; respected user-chosen
  confidence levels in significance wording and fixed grouped loess
  overlays.
- **`jjcorrmat`**: Added seeded percentile bootstrap confidence
  intervals for robust (20% Winsorized Pearson) correlations in both
  zero-order and partial modes; computed exact permutation Spearman
  p-values for tied perfect correlations and marked boundary $`|r| = 1`$
  intervals as `NA`; fixed false pairwise missing-data warnings and
  minimum pairwise `effective_n` reporting; corrected the Bayesian prior
  description (`shifted Beta(1.414, 1.414), rscale = 0.707`); aligned
  strict `p < siglevel` cross-out boundary; guarded Winsorized collapse
  and per-group partial fallback tracking.
- **`jjbarstats` & `jjpiestats`**: Preserved `theme_pie()` blank
  grids/axes under jamovi themes in `jjpiestats`; aligned test-name
  labels with Fisher exact swaps across all panels; allowed valid 2x2
  paired tables with a zero row or column (union of levels = 2); fixed
  double-operator `p_Fisher = < 0.001` formatting; prioritized Bayesian
  mode over McNemar 2x2 rejection; extended discrete palettes cleanly
  beyond 8–9 categories; expanded clinical interpretation guides to
  branch cleanly across Bayesian, McNemar (Cohen’s $`g`$), 1-way
  (Pearson’s $`C`$), and 2-way (Cramér’s $`V`$) analyses; aligned
  `jjpiestats` `biomarker` preset to parametric.
- **`statsplot2`**: Fixed grouped dispatch so
  `repeated_continuous_continuous` and `repeated_continuous_factor` no
  longer draw invalid violin plots; improved long-format repeated
  categorical reshaping (ignoring `NA` subject IDs, checking variation
  across all timepoints, supporting 2+ timepoints in alluvial plots);
  swapped dependent/group roles cleanly in
  `independent_continuous_factor` summaries; prevented seed captions on
  non-statistical fallback plots; checked contingency expected counts
  across split strata.
- **`raincloud`**: Upgraded variance homogeneity diagnostics from
  normality-sensitive Bartlett’s test to median-centered Brown-Forsythe
  / Levene’s test (routing zero-variance groups safely under `auto`);
  interpolated `ggprism` palettes cleanly when group count exceeds
  palette size; rendered distinct outlined outlier markers aligned to
  dodge positions; disclosed Samuelson’s inequality ($`n \le 10`$) for
  Z-score outlier detection; made report phrasing locale-independent.
- **`advancedraincloud`**: Fixed
  [`dplyr::summarise()`](https://dplyr.tidyverse.org/reference/summarise.html)
  column-name shadowing; fixed 2-level change-score follow-up selection
  regardless of alphabetical factor order; used exact `log(y)` when all
  values are strictly positive (applying a `+0.01` offset only when
  zeros are present, consistently across plot, change scores, cutoffs,
  reference range, and Methods text); fixed MCID bands to
  $`\pm \text{MCID}`$ and log-scale CV lower bounds; aligned `ggrain`
  flanking boxplot positioning, legend labels, and fallback longitudinal
  lines.
- **`jjridges`**: Wired `showAboutPanel` and `showAssumptions`
  visibility properly; bounded per-ridge mean/median indicators to
  individual ridge baselines; interpolated Brewer palettes for many
  groups; wrapped pairwise tests in
  [`tryCatch()`](https://rdrr.io/r/base/conditions.html) and sanitized
  non-finite Hodges-Lehmann confidence bounds; guarded
  [`bw.SJ()`](https://rdrr.io/r/stats/bandwidth.html) fallback
  reporting.
- **`hullplot`**: Fixed
  [`dplyr::summarise()`](https://dplyr.tidyverse.org/reference/summarise.html)
  column-name shadowing; prevented jamovi discrete scales from
  overriding custom `color_palette` in jamovi theme mode; gated
  confidence ellipses on both $`n \ge 4`$ and non-singular 2D
  covariance; fixed `discrim_index` to df-weighted pooled within-group
  SD excluding $`n < 2`$ groups; added backend option-range validation
  and excessive hull-expansion notice.
- **`jjsegmentedtotalbar`**: Fixed horizontal faceted
  `scales = "free_y"` and axis-title restoration under `bbc_style`;
  ranked `Most Variable Segment` by across-category percentage SD
  (preventing CV saturation on rare segments); reported all tied maximal
  Haberman standardized residuals with Bonferroni threshold checks;
  fixed Fisher’s exact cell formatting and added CMH failure /
  opposing-OR heterogeneity warnings.
- **`jwaffle`**: Normalized empty string option values cleanly; required
  at least two positive-count categories; evaluated sample-size and
  rare-category notices per facet panel; preserved factor-level order in
  summaries; wrapped multi-panel facets into balanced 2D grids; bounded
  `rows` to `<= 50` and prevented duplicated legacy warning output.
- **`linechart`**: Added `Date`/`POSIXt` X-axis support (for R date
  columns; a jamovi text column of dates is treated as categorical)
  across cleaning, trendlines, correlations, and reference lines;
  rejected duplicate variable roles; fitted group-interaction models
  when `groupby` is active; rendered pointwise mean ± 95% $`t`$-CI
  ribbons for repeated categorical X values
  (`confidence = TRUE, smooth = FALSE`); guarded sparse/categorical
  smoothers with clean fallbacks and added pooled-slope caveats.
- **`lollipop`**: Added finite validation for `baseline` and
  `colorThreshold`; scaled tie and threshold tolerances to data
  magnitude (preventing false ties on small-scale biomarkers); gated
  log-scale outlier suggestions on strictly positive data; fixed
  `aggregation = "sum"` spread and mean-line disclosures; stabilized
  sorting of duplicate groups when `aggregation = "none"`; honored
  jamovi’s host `ggtheme` under `theme = "default"`.
- **`jjarcdiagram`**: Fixed a predecessor-DAG cycle bug in
  `.exactWeightedBetweenness()` by skipping settled nodes and tightening
  relative tolerance (`1e-14`), aligning the extreme dynamic-range
  warning to `> 1e12`; guarded all-missing `group` columns from crashing
  [`legend()`](https://rdrr.io/r/graphics/legend.html); excluded removed
  self-loops before node-group majority voting; clarified Distance-mode
  summed-distance vs unweighted-connection hub reporting; reversed
  vertical layout ordering to read top-to-bottom and expanded margins
  dynamically for long labels.

### Prior 1.1.6 architecture, stability & metadata updates

- **Statistical corrections**: Use the tied margins for exact
  small-sample perfect Spearman p-values; keep unestimable correlation
  cells missing; make weighted network betweenness independent of
  distance units.

- **Column-name safety and missing data**: Use fixed isolated donut
  aesthetics and collision-free working columns. Exclude genuine missing
  factor codes while preserving literal `NA` labels and factor metadata.

- **Validation and controls**: Reject configured fatal inputs, preserve
  restart conditions, and make manual edits leave clinical presets.
  Methods and log-scale guidance now describe the operations actually
  performed.

- **Results presentation**: Advanced raincloud computed results use six
  native numeric tables. Hull, pie and ridge educational/report panels
  have explicit opt-in controls; targeted help and ridge translation
  strings are corrected.

- **Restart handling**: Preserve jamovi restart signals in ridge
  statistics, arc diagrams, and pie renderers instead of displaying them
  as calculation errors.

- **Bar charts, histograms, pie charts, and correlation matrices**:
  Bound main, split, and optional image dimensions to 4096 pixels per
  side, including large variable selections; missing or unused split
  levels no longer inflate the requested canvas.

- **Raincloud**: Give a clear error when the dependent variable is
  reused for grouping, faceting, or color. Reuse among the categorical
  roles remains supported.

- **Scatter plot**: Use consistent American spelling in the
  invalid-color warning.

- **`jjdotchart`, `jjdotplotstats`**: Plots now export cleanly without
  running the analysis first by reading their validated render inputs
  (including statistical subtitles and Bayes-factor captions) from
  `image$state`.

- **`jjridges`, `linechart`, `advancedraincloud`, `raincloud`,
  `hullplot`**: Switched all five plots to jamovi’s data-driven render
  route (`requiresData: true`), removing the serialised `ggplot` object
  from `jjridges` plot state and raw data rows from `linechart`,
  `advancedraincloud`, `raincloud`, and `hullplot` plot state so saved
  `.omv` files stay compact and remain compatible across `ggplot2`
  upgrades.

- **`jjhistostats` (breaking option rename for saved `.omv` files)**:
  Renamed the three dotted options `test.value`, `conf.level`, and
  `bf.message` to `testValue`, `confLevel`, and `bfMessage`, removing
  the JavaScript bracket-lookup workarounds and enabling UI gating on
  Bayes prior scale (`bfprior`).

- **`linechart`**: Fixed the visibility expression error
  (`xvar && yvar`), and scaffolded the four fixed correlation summary
  rows (Pearson Correlation, R-squared, Regression Slope, Copy-Ready
  Summary) during `.init()` to avoid table reflow on update.

- **`lollipop`**: Marked optional `highlight` with `allowNone: true` so
  the jamovi UI leaves it unselected until highlighting is enabled,
  added explicit `clearWith` dependencies to the Data Summary table so
  visual tweaks no longer blank it, and replaced failure-path output
  hiding and swallowed errors with
  [`jmvcore::reject()`](https://rdrr.io/pkg/jmvcore/man/reject.html).

- **Translations & UI polish**: Replaced spliced translation fragments
  in `jjarcdiagram` and `jjpiestats` with complete sentences; aligned
  `jjscatterstats` variable box labels to Title Case; grouped
  `raincloud` statistical controls inside their section headers; cleaned
  `jjridges` description formatting and bandwidth label.

- **`jjridges`**: An invalid selection (no data, one group, a
  non-numeric X, an out-of-range scale) now puts the analysis in
  jamovi’s error state with its message, instead of completing with an
  error notice and hidden outputs. Notice titles are now translatable.

- **`advancedraincloud`**: When the raincloud layer cannot be drawn, or
  the trial-arm or time-point labels do not match the number of groups,
  the plot now says so in its caption; these fallbacks were previously
  silent.

- **`jwaffle`**: A validation error is shown once, as the analysis
  error, rather than also being repeated in the instructions panel.

- **`jjbarstats`, `jjsegmentedtotalbar`**: Three error messages are now
  translatable.

- **`statsplot2`**: Changing an option while a plot is being built now
  restarts the analysis with the new settings, instead of possibly
  finishing with a simpler fallback plot of the old ones. Two
  unreachable “package not installed” checks were removed; the packages
  are always installed with the module, and a missing one is still
  reported up front.

- **Dependencies & citations**: Require `ggstatsplot (>= 1.0.0)` for its
  explicit subject-ID and palette APIs, with its effective prerequisite
  `R (>= 4.3.0)`. Dropped the redundant `gastonstat/arcdiagram` entry
  from `Remotes:` (arcdiagram helpers are vendored), and added a URL to
  the `jeffreys1961` reference.

- **Citation metadata**: Identify jjstatsplot in the citation title,
  repository, website, and description. The umbrella ClinicoPath project
  and its archive identifiers remain credited as a separate reference.

This release also makes resampled and Bayesian results reproducible and
shows the seed behind them on the plot. Hull Plot no longer depends on
two optional libraries, and several option controls that never switched
on or off now work.

### Changed – results that may differ from an earlier run

- **`jjbarstats`, `jjpiestats`: Bayesian results are now reproducible.**
  These two analyses had no random seed. A Bayesian contingency test, or
  the Bayes-factor caption of a frequentist test, could give slightly
  different numbers each time the same analysis ran. Both now use a
  fixed seed (default 20250101). An earlier run will not be matched
  exactly, but results no longer change between identical runs.

- **`hullplot`: concave hulls no longer depend on V8 and concaveman.**
  On most installations these libraries loaded and concave hulls were
  already drawn, so those plots do not change. Where they failed to
  load, the plot quietly fell back to convex hulls, said so only in an
  INFO notice and the caption, and ignored the Hull Concavity and Hull
  Boundary Expansion settings. Hulls are now computed by ggforce itself
  (version 0.5.0 or later), so that fallback is gone.

### Added – a Random seed option, and the seed on the plot

- **New “Random seed” option** (default 20250101) in `jjbarstats`,
  `jjbetweenstats`, `jjhistostats`, `jjpiestats`, `jjridges`,
  `jjscatterstats` and `jjwithinstats`. `jjbetweenstats`,
  `jjhistostats`, `jjridges`, `jjscatterstats` and `jjwithinstats`
  already used this seed internally, so their default results are
  unchanged. Try a different seed to check that a borderline interval or
  Bayes factor does not depend on one particular resample.

- **The plot caption reads “Random seed: N” whenever the seed affected
  the numbers shown.** That covers robust and Bayesian tests, the
  nonparametric effect-size interval for three or more independent
  groups, and the Bayes-factor caption of a parametric test. When both
  appear, the seed line sits under the Bayes-factor caption. The same
  line now appears in `jjdotplotstats`, `statsplot2`, and in `jjcorrmat`
  with robust or Bayesian correlations (on the plot and under the
  table). In `jjdotchart` it appears on every chart and under the
  summary table for consistency (Parametric uses Student-$`t`$
  intervals, Robust uses Yuen trimmed-mean intervals, and Nonparametric
  / Bayesian use seeded resampling).

### Fixed – option controls that did not respond

- **`jjarcdiagram`:** “Descending order” could not be ticked. It now
  works whenever a node order is chosen.
- **`jjsegmentedtotalbar`:** “Value labels” for the Flerlage chart could
  not be ticked, and the other Flerlage controls (label size, label
  colour, background transparency and colour) never greyed out. They are
  now active only for the Flerlage chart.
- **`jjridges`:** Bandwidth method, Custom bandwidth, Histogram bin
  width, Ridge transparency, Custom colors and the gradient colours were
  always active. Each is now active only when it applies (for example,
  bin width only for Histogram Ridges).
- **`jjhistostats`:** the Confidence level box broke every
  enable/disable rule and automatic adjustment that came after it in the
  panel. It is fixed, so Test direction, Trim proportion, the ggpubr
  sub-options and the bin-width and digits limits behave as intended.
  “Plot subtitle” is greyed out while Statistical results is on.
  Choosing a bin fill colour suggests a matching centrality-line colour
  again.
- **`jjsegmentedtotalbar`:** the detailed statistics table always lists
  its seven rows. If a run stops early, the old values are cleared
  rather than left from the previous run.

### Documentation and packaging

- **`hullplot`:** the Hull Boundary Expansion help now warns that values
  below about 0.01 can trim hulls. ggforce rounds hull corners with a
  fixed 2.5 mm radius, so points on the edge can fall outside the
  outline.
- The citation file now gives the licence as GPL-2.0-or-later. The
  module has a new icon, and V8 and concaveman are no longer installed
  with it. Reference lists and the README were also updated.

### Text and repository

- **American spelling throughout** (analyzed, color, center, behavior,
  labeled, favor).
- **Repository:** a personal settings file is no longer tracked.

## jjstatsplot 1.0.81 (2026-09-09)

This release follows a review of most analyses. Several fixes change
numbers, labels or warnings you may already be quoting, so read
**Changed** before re-running a saved project. Some analyses also have
new defaults (theme, palette, aggregation), so saved charts may look
different.

### Changed – results that may differ in saved analyses

- **`jjridges`: parametric tests no longer switch quietly to Wilcoxon.**
  When a normality or variance check failed, a comparison was silently
  re-run as a Wilcoxon test. Welch’s t is now always reported, and one
  notice lists the comparisons that failed a check. p-values and
  intervals change for those comparisons. Two groups that are each
  constant but differ now get a Wilcoxon result instead of an empty row.
- **`jjpiestats`: paired data with fewer than 25 discordant pairs now
  shows an exact p-value.** McNemar’s chi-square is unreliable with few
  discordant pairs, so the subtitle now shows the exact binomial test on
  those pairs. Example: 206 pairs with 6 discordant gave p = 0.10 before
  and gives exact p = 0.22 now. A strong warning explains the switch.
- **`jjpiestats`: option changes now reach the charts.** An internal
  cache had kept the first run’s decimal places and test type. The pie
  colours really use Dark2 now; before, the setting was ignored and
  charts fell back to the gdoc palette.
- **`jjbarstats`: paired requests no longer fall back silently.** A
  McNemar request on a table that is not 2x2, or with fewer than 10
  pairs, used to run an unpaired chi-squared without saying so. It now
  stops with an error. Zero discordant pairs is also an error (report
  the agreement instead). Fewer than 25 discordant pairs gives a strong
  warning. The test is labelled as McNemar *without* continuity
  correction, which is why it does not match base R’s default (0.26 vs
  0.11 on the example data).
- **`jjbarstats`: Cramér’s V cut-offs are scaled to the table size.**
  For a 3x3 table they are 0.07, 0.21 and 0.35, so V = 0.19 now reads
  close to “medium”, not “small”. New default colour palette Dark2
  (choose gdoc for the old look).
- **`jjsegmentedtotalbar`: the chi-square test no longer applies Yates’
  correction**, so p-values for 2x2 tables change. Empty rows and
  columns are dropped. Standardized residuals are now signed (they were
  shown as absolute values). With a facet variable the counts are
  pooled, and the note says so.
- **`statsplot2`: a robust or nonparametric choice now applies to the
  split-by panels.** They were silently parametric. Split violin panels
  use Holm adjustment instead of Bonferroni, like the unsplit figure. A
  categorical outcome with a continuous “group” now gets a between-group
  comparison, instead of a test of each category’s mean against 0.
  Long-format repeated continuous data now need a Subject ID, so saved
  analyses without one stop with an error.
- **`jjwithinstats`: the publication (ggpubr) plot now shows the same
  paired test as the main plot.** It printed a between-subjects p-value
  that ignored the pairing: “Anova, p = 0.13” under a main panel
  reporting p = 1.6e-05. “Robust” also fell back to a paired t-test
  there (p = 0.35 beside Yuen’s p = 0.025).
- **`jjscatterstats`: the extra panels now run the test you chose.**
  “Robust” used to fall back to Spearman and “Bayesian” to Pearson (for
  example, robust rho 0.627 is now Winsorized r 0.589). A shape variable
  with more than 6 levels used to drop points silently (7 levels drew
  103 of 120 points). The shape mapping is now skipped with a warning.
  New analyses show the statistical results in the subtitle by default.
  Plots follow jamovi’s theme instead of a fixed black-and-white one.
- **`raincloud`: the “Modified Z-Score” outlier method now uses the
  unscaled MAD, as the method requires.** The old formula scaled it
  twice, so a point was flagged only beyond about 7.7 raw MADs from the
  median. The cut-off is now about 5.2, so more outliers are flagged.
  Skewness and kurtosis now use the population SD (about 8% and 11%
  higher at n = 20), and a constant group shows an empty cell instead of
  0 or 3.
- **`advancedraincloud`:** the Hedges’ g interval is slightly narrower
  (its standard error now gets the same small-sample correction as g),
  and Glass’s delta uses a delta-method standard error. Repeated subject
  IDs now block the independent-group tests and point you to
  `jjwithinstats`. Subjects with a zero baseline leave the responder
  denominator (“x / n evaluable”).
- **`lollipop`: new analyses average repeated rows per group** (Data
  aggregation now defaults to Mean). A horizontal “Descending” sort puts
  the largest value at the top (it was upside down). The highest and
  lowest group are read from the plotted values, not always from group
  means. The “consider log transformation” advice now uses Tukey’s
  far-out rule; before, it fired for any large, clean sample (n above
  about 130).
- **`jwaffle`: with a Counts variable, sample size and rare-category
  notices count cases, not rows.** A 1,000-patient study used to read
  “n=3”. Ties for the largest category are named.
- **`jjarcdiagram`:** network density can no longer exceed 1. In
  distance mode, the node with the largest summed distance is called the
  most peripheral, not “the most highly connected hub”.
- **`hullplot`:** the group-separation sentence now judges the closest
  pair of groups, measured on each axis’s own scale. Before, it averaged
  all pairs, so two overlapping groups next to a distant third were
  called “well-separated”.
- **`jjhistostats`:** the histogram follows jamovi’s plot theme by
  default. Tick the new “Original ggstatsplot theme” for the old look.
  Infinite values are treated as missing.

### Added

- **`jjhistostats`:** “Test direction” (two-sided by default), “Trim
  proportion” for the robust test (default 0.2) and “Bayes prior scale”
  (default 0.707). The defaults match the values used before. New
  warnings: a parametric test on a variable that fails Shapiro-Wilk, and
  how many rows were dropped for missing values (for example “n = 83 of
  120”).
- **`jjdotplotstats`:** “Pairwise Comparisons” and “Multiple Comparison
  Adjustment” are now visible options. The defaults, significant pairs
  and Holm, are what was already drawn. New “Random seed” (default 42):
  the robust and nonparametric effect-size intervals used to change
  between runs. New “Assumptions and interpretation” panel.
- **`statsplot2`:** “Subject ID (Repeated Continuous Outcomes)”, “Treat
  all numeric variables as continuous” and an opt-in “Result sentence”.
  The explanation panel is now opt-in (it was always shown). The
  existing “Random seed” now also fixes robust and Bayesian statistics.
- **`jjcorrmat`:** Bayesian correlations show their interval under
  “Credible interval” columns. A “Bayesian seed” option is added, and
  its default matches the seed used before. A strong warning appears
  when no p-value adjustment is chosen (15 variables mean 105 tests).
- **`jjdotchart`:** a “Random seed” option, whose default matches the
  seed used before. Warnings for groups with fewer than 3 observations
  or sizes differing 10-fold, and a warning when the Wilcoxon p-value is
  a normal approximation (at 10 groups: 0.0528 reported, 0.0488 exact).
- **`linechart`:** the correlation table gains 95% confidence intervals
  and p-values. The ANOVA row shows its degrees of freedom. A
  constant-variance check is added to the assumptions.
- **`advancedraincloud`:** “Show Clinical Cutoff” and “Show Reference
  Range” checkboxes. A cutoff at zero can now be drawn.
- **`jjcorrmat`, `statsplot2`:** an “Original ggstatsplot theme”
  checkbox.

### Removed – options that did nothing

- **`jjbarstats`:** the pairwise comparison options never ran a test,
  yet the text claimed “pairwise comparisons with holm correction”. The
  per-bar p-values were never adjusted: Holm, none and Bonferroni all
  printed 0.03, 0.03 and 2.4e-04, where Holm should give 0.052, 0.052
  and 7e-04. The text now says they are unadjusted. “Exclude missing” is
  also gone, because both settings already dropped incomplete rows. Test
  type is now Frequentist or Bayesian; the old Nonparametric and Robust
  choices ran the same chi-squared, so results do not change.
- **`jjdotchart`:** “Bayes factor interpretation” had an effect only
  under the parametric test, where it was greyed out, and there it
  replaced the caption naming the reference line. Saved analyses with it
  ticked now show that caption again. Choose Statistical Test = Bayesian
  for a Bayes factor.
- **`jjridges`:** “Plot DPI” had no effect. Set the resolution when
  saving the image.

### Fixed

- **`jjbarstats`, `jjridges`:** clinical presets now tick the checkboxes
  they change. Before, a preset could change the test behind your
  p-values while the controls stayed unticked.
- **`jjbarstats`, `jjarcdiagram`, `hullplot`:** plots and panels refresh
  when their inputs change. Before, the balloon plot or results from an
  earlier variable choice could stay on screen.
- **`jjridges`:** the summary and test tables no longer gain a full set
  of extra rows on every re-run. “Legend position: none” is respected.
- **`jjarcdiagram`:** a warning for disconnected networks, and for
  undirected data that contain both A-\>B and B-\>A rows.
- **`jjbetweenstats`:** “Bayes factor message” now works for a
  parametric two-group comparison, and says when no Bayes factor exists.
  Editing a cell in the spreadsheet now refreshes the results. New
  notes: the pairwise brackets always use Games-Howell, even with “Equal
  variances” ticked, and the nonparametric p-value is a normal
  approximation (0.0045 vs the exact 0.0040 at n = 25/40).
- **`jjdotplotstats`:** “Bayes factor caption” now draws for a
  parametric two-group comparison instead of nothing. Choosing no
  pairwise adjustment shows a warning (4 groups mean 6 comparisons,
  about a 26% chance of at least one false positive).
- **`jjwithinstats`:** “Explanations” is off by default. The explanation
  text names the test actually run, and a failed data preparation no
  longer reports “Ready for analysis”.
- **`jjscatterstats`, `jjdotplotstats`:** plot titles show variable
  names instead of the literal text “{group}”. The `jjscatterstats`
  ggpubr panels use the Title and axis labels you set.
- **`linechart`:** the “Clinical (Colorblind Safe)” palette was renamed
  “Clinical (tab10)”, because it puts red next to green. Colorblind safe
  (Okabe-Ito) is the colour-blind safe choice.
- **`hullplot`:** the concavity range is now 1-20. It was 0-2, so hulls
  could not approach a convex outline, and values below 1 acted like 1.
  “Add confidence ellipses” is renamed “95% data ellipses”, because they
  show spread, not uncertainty of the means. Errors and warnings appear
  above the plot.
- **`jjpiestats`, `jjbarstats`:** summaries and reports name the test
  actually shown (McNemar, Fisher or Pearson). `jjpiestats` no longer
  says that all assumptions “appear to be met”; it says no issue was
  detected by its limited checks.

### Documentation

- Help pages added for ten datasets that already shipped with the
  module, including the `histopathology` and `hullplot_*` sets. Many
  option labels were reworded to say what they do.
- R console only: the unused exports `bootstrapIDI`,
  `clinicopath_startup_message` and `raw_to_prob` were removed.

## jjstatsplot 1.0.6.03 (2026-08-22)

This release corrects interpretation text that misstated what a
significance test and a normality test can tell you, and stops
third-party package notices appearing in the results pane.

### Fixed – statements that were not true

- **`jjhistostats`: a non-significant normality test no longer
  establishes normality.** The interpretation panel read *“Normal
  distribution allows use of parametric statistics”* whenever the
  Shapiro-Wilk test failed to reject. Failing to reject is absence of
  evidence against normality, not evidence of it – and at small n the
  test has little power to detect a departure. The panel now reports
  that no departure was detected, says parametric methods are reasonable
  on that basis, and states explicitly that this does not establish the
  distribution is normal, particularly at small n or when the test could
  not be run. The symmetry line carries the matching caveat that
  symmetry alone does not rule out bimodality or heavy tails.

- **`jjpiestats`: the description of what a significance test does is
  corrected.** The guidance stated that statistical tests determine
  whether observed differences are “likely due to chance”, which inverts
  what the test computes.

- **`linechart`: statistical significance is no longer presented as
  clinical importance.** A clause asserting clinical relevance was
  appended whenever p \< 0.05, and any R-squared at or above 0.5 was
  labelled “clinically meaningful”. Both now describe the measured
  quantity and leave the judgement of importance, which depends on the
  outcome and not on the statistic, to the reader.

- **`jjbarstats`, `jjbetweenstats`, `jjcorrmat`, `jjsegmentedtotalbar`,
  `statsplot2`:** non-significant results are no longer reported as
  showing no difference or no association, and effect-size adjectives no
  longer carry an implied clinical verdict.

### Changed – results no longer give clinical advice

- Text ruling on clinical relevance or recommending action has been
  replaced by description of what was computed. Guidance about running
  the analysis – sample size, which test applies, assumption checks – is
  unchanged and remains.

### Fixed – output hygiene

- **R package chatter no longer appears in Analysis Notes.** jamovi
  surfaces [`message()`](https://rdrr.io/r/base/message.html) and
  [`warning()`](https://rdrr.io/r/base/warning.html) conditions to the
  user, so notices from plotting and statistics packages leaked into
  results. Third-party calls are now wrapped so package chatter and
  deprecation notices are suppressed, while substantive warnings still
  reach you.

- **A malformed reference no longer prevents results from rendering.** A
  citation with an empty publication year caused a serialization failure
  that produced no output at all, with an error mentioning `serialize`
  rather than anything about the analysis. All references now carry a
  year.

## jjstatsplot 1.0.52 (2026-08-13)

A pre-release. The version carries a two-digit patch, so the release
workflow publishes it as a GitHub **pre-release** rather than a full
release.

Most of this window was a per-analysis review pass, and several of the
fixes change numbers or labels you may already be quoting. Read
**Breaking changes** and **Corrected output** before upgrading a running
project.

### Added

- **New analysis: Dot Chart (`jjdotchart`).** Collapses each group to a
  single summary point and tests those points against a reference value.
  The panel states plainly that *n is the number of groups, not the
  number of patients*, and the summary table reports the per-group n so
  the aggregation stays auditable. Options include `testvalue`,
  `typestatistics`, `grvar`, `centralityplotting`/`centralitytype` (a
  labelled centrality line, distinct from the reference line),
  `conflevel` and `showSummaryTable`.
- **Line Chart: `showRefline`.** The reference line has its own switch
  (see Breaking changes).
- **Automatic Plot Selection: `sampleThreshold` and `sampleSize`.** The
  subsampling threshold and retained row count were hard-coded at 10,000
  and 5,000; both are now configurable, and asking to keep more rows
  than exist is clamped rather than erroring.
- **Segmented Total Bar Charts: `y_is_count`.** Required before a
  chi-square test will run (see Breaking changes), plus a
  `Rows Analysed` column alongside `Summed Value`.

### Breaking changes

- **Line Chart: `refline = 0` no longer draws a line by itself.** Zero
  used to mean “no reference line”, which made the most common clinical
  reference impossible to draw - change-from-baseline, a difference and
  a log fold-change all sit at zero. Set `showRefline = TRUE` and put
  any value, including `0`, in `refline`. Scripts relying on a non-zero
  `refline` alone must add `showRefline = TRUE`.
- **Segmented Total Bar Charts: statistical tests require
  `y_is_count = TRUE`.** The chi-square is computed on the summed Value
  Variable, which is a contingency table only when that variable counts
  cases. Integrality cannot establish this - a whole-number measurement
  passes too, and the statistic then scales with the unit of
  measurement. Existing analyses with tests enabled will show an
  explanation instead of a test until the box is ticked.

### Corrected output

- **Bar Charts and Pie Charts no longer name a Fisher test that was
  never run.** On a sparse 2x2 both analyses used to advise switching
  `typestatistics` to `"nonparametric"` “to obtain Fisher’s exact test”.
  That switch produced the identical uncorrected Pearson chi-square -
  the plotting package offers no exact test - and in Pie Charts the
  copy-ready Methods sentence went as far as printing “using Fisher’s
  exact test”. The chart subtitle now reports **Fisher’s exact test
  itself**, with the odds ratio and its interval, whenever the table is
  2x2 with an expected count below 5; larger sparse tables keep the
  chi-square and the panel supplies the exact p-value to quote instead.
  **If you previously quoted a p-value from a sparse 2x2, re-check
  it** - the exact test can fall on the other side of 0.05.
- **Arc Diagram: weighted centrality used a non-standard transform.**
  Edge strengths were converted to distances by a linear reflection
  rather than the reciprocal, so betweenness and closeness could name a
  different node as the network hub. Now uses `1/w`, the published
  convention. Negative and zero weights previously aborted the analysis
  with a raw C-level igraph error and are now rejected with an
  explanation.
- **Numbers were printed at full precision throughout the
  module.**`@import jmvcore` places jmvcore’s own
  [`format()`](https://rdrr.io/r/base/format.html) - a string-template
  helper that ignores `digits`, `big.mark` and friends - ahead of
  [`base::format()`](https://rdrr.io/r/base/format.html) for the whole
  package. Summary tables read “Y Mean 19.8349757678086” and trend text
  read “0.829075514952931 unit increase”; thousands separators were
  dropped. Corrected at 97 call sites.
- **Line Chart and Automatic Plot Selection over-reported N.** Both
  counted rows rather than usable observations, so 180 rows with 155
  usable outcomes was reported as “180 of 180”. Exclusions are now
  counted correctly and itemised.
- **Automatic Plot Selection: random subsampling is disclosed.** With
  `sampleLarge` enabled, every statistic is computed on a random subset;
  the panel previously showed only a reduced row count, which reads like
  missing-data exclusion, and the explanation went to the R console.
  Discarding rows costs power - measured over 300 replicates at d = 0.05
  with n = 30,000, full-data power 99.7% against 45.3% on the 5,000-row
  draw.

### Fixed

- **Line Chart crashed on infinite
  values.**[`complete.cases()`](https://rdrr.io/r/stats/complete.cases.html)
  keeps `Inf`, which reached `var(y) == 0`, where `NaN == 0` is `NA` and
  `if (NA)` aborted the run with “missing value where TRUE/FALSE
  needed”. Non-finite rows are now excluded and the exclusion disclosed.
- **Segmented Total Bar Charts crashed on any continuous Value
  Variable** - `sprintf("%d")` on a fractional total, outside every
  guard, at default settings.
- Degenerate inputs that used to run silently now explain themselves: a
  single distinct X value (Line Chart), an empty dataset (Line Chart), a
  variable crossed with itself (Pie Charts), a one-group comparison and
  a constant outcome (Automatic Plot Selection, where a constant numeric
  was silently re-read as categorical and changed the analysis type),
  and a counts variable summing to zero (Bar Charts).
- **Malformed “Expected proportions” were applied silently.** In Bar
  Charts and Pie Charts the validation ran during plot rendering, where
  jamovi discards notices, so a wrong length, a non-numeric entry or a
  set that did not sum to 1 fell back to equal proportions with nothing
  on screen.
- **Generated syntax was invalid for awkward column names.** Pie Charts
  emitted `dep = Tumor Grade ("high")` unquoted; variable names are now
  escaped.
- **Two shipped datasets could not be loaded by
  name.**`statsplot2_repeated.rda` held an object called
  `repeated_measures_data` and `statsplot2_clinical.rda` held
  `clinical_trial_data`, so `data(statsplot2_repeated)` succeeded and
  the object still did not exist. Fixed, along with 29 others across the
  umbrella package.

### Documentation

Vignettes are **pkgdown articles only** – `vignettes/` is in
`.Rbuildignore`, so they are not built by `R CMD build`. The
`%\Vignette*` directives and `vignette:` front-matter blocks have been
removed from 17 files accordingly; four of them declared a
`quarto::html` engine whose package was not even in `Suggests`.

- New article **“What’s New in jjstatsplot 1.0.52”**, covering the new
  analysis, the breaking changes, and the analyses that do not yet have
  a walk-through of their own.
- **`jjridges` documentation rewritten from scratch.** It had been
  written against the option names of `jjridgestats` (`dep`, `group`,
  `plotStyle`, `scaling`, `colorscheme`, `mytitle`), none of which exist
  in `jjridges` – every example on the page failed. The replacement
  documents the real API, including the `x_var` (continuous) / `y_var`
  (grouping) split that is the reverse of what a box plot uses.
- **Upstream ggstatsplot argument names removed from 14 articles.**
  Examples used `type`, `title`, `subtitle`, `xlab`, `ylab`,
  `pairwise.comparisons`, `conf.level`, `x`, `y`, `id` and `paired` –
  the names of the *wrapped* functions, not of these wrappers – so
  copying them into R failed. They now use `typestatistics`, `mytitle`,
  `xtitle`, `ytitle`, `pairwisecomparisons`, `conflevel`, `dep`/`group`
  and `dep1`/`dep2`. The mapping was applied per function:
  `jjhistostats` and `jjcorrmat` genuinely have `title`, `subtitle` and
  `xlab`, and were left alone. Arguments with no equivalent at all
  (`jjbarstats` and `jjpiestats` have no title options) were removed
  rather than renamed.
- The Line Chart article uses `showRefline = TRUE` in every
  reference-line example.
- Articles for analyses still in development – `bbcplots`,
  `advancedbarplot`, `economistplots`, `jsjplot`, `jjtreemap`,
  `basegraphics` – each carry a notice saying so.

#### Articles removed or relocated

| Article | Action |
|----|----|
| `jjridgestats` | **Removed** – superseded by [`jjridges()`](https://www.serdarbalci.com/jjstatsplot/reference/jjridges.md). Not drop-in replacements. |
| `jjriverplot` | **Moved to ClinicoPathDescriptives**, where the analysis lives as `riverplot()` (13 of 14 documented arguments match). |
| `advancedtree` | **Moved to meddecide**, where the analysis lives as `treeadvanced()`. The article documents more options than are implemented; the notice lists which. |
| `jjsankeyfier`, `jjstreamgraph` | **Removed** – no analysis of either name exists in any module. |

- `31-jjscatterstats-comprehensive.Rmd` was a single line of escaped
  text (literal `\n` and `\"` throughout) and could not render at all.
  Restored to 407 lines.

### Known issues

- ~~The “Plot with Aesthetics” panel in Scatter Plot is always shown.~~
  **Fixed.** The `visible:` rule began with `!`, which fails jmvcore’s
  expression routing: the expression was handed back as a raw (truthy)
  string, so an empty aesthetics plot sat under every analysis. Now
  `(colorvar || sizevar || shapevar || alphavar || labelvar)`. A sweep
  of all 19 shipped analyses found one more instance –
  `enable: (!resultssubtitle)` in `jjhistostats.u.yaml`, which left that
  box permanently enabled – also fixed.
- Five analyses have no dedicated vignette yet: `hullplot`,
  `jjdotchart`, `jjsegmentedtotalbar`, `raincloud` and `statsplot2`.
  Their option lists are documented in the new What’s New vignette.

## jjstatsplot 1.0.4 (2026-08-07)

### Note

- **No shipped analysis changed in this release.** Between 1.0.2 and
  1.0.4 every file belonging to the eighteen analyses distributed here –
  the ggstatsplot wrappers and the related plotting analyses
  (`advancedraincloud`, `hullplot`, `jjarcdiagram`, `jjbarstats`,
  `jjbetweenstats`, `jjcorrmat`, `jjdotplotstats`, `jjhistostats`,
  `jjpiestats`, `jjridges`, `jjscatterstats`, `jjsegmentedtotalbar`,
  `jjwithinstats`, `jwaffle`, `linechart`, `lollipop`, `raincloud`,
  `statsplot2`) – was touched only by the version string. No backend
  (`.b.R`) file, no option (`.a.yaml`), results (`.r.yaml`) or interface
  (`.u.yaml`) definition was modified. Nothing a user can observe in the
  jamovi GUI or from the R wrappers differs from 1.0.2; no statistical
  method, default, plot or output was altered.
- The pre-release review pass carried out over this window covered the
  diagnostic-decision family (`meddecide`) and the oncology-pathology
  family (`OncoPath`) – comparison of diagnostic tests, interrater
  agreement, swimmer plots, IHC heterogeneity and diagnostic
  meta-analysis. **None of those analyses is shipped by this module**,
  so none of the fixes or the accompanying breaking option changes
  reaches users of `jjstatsplot`. They are described in the NEWS files
  of the modules that own them.

### Known issues

- **The “Plot with Aesthetics” panel in Scatter Plot (`jjscatterstats`)
  is always shown.** Its visibility rule in
  `jamovi/jjscatterstats.r.yaml` begins with `!`
  (`(!is.null(colorvar) || ...)`), and a leading `!` fails jmvcore’s
  expression-routing pattern: instead of being evaluated, the expression
  is handed back as a raw string, which is truthy, so the item is
  permanently visible. An empty aesthetics plot therefore sits under the
  analysis even when no colour, size, shape, alpha or label variable has
  been chosen. This is one instance of a defect confirmed across the
  umbrella package (26 `visible:`/`enable:` expressions in 17 `.r.yaml`
  files); it is tracked and not yet fixed here. Interface (`.u.yaml`)
  conditions are unaffected – those are evaluated by the jamovi
  frontend, which handles `!` correctly.
- **`jamovi/0000.yaml` advertises five analyses this module does not
  contain.** `basegraphics`, `jjcoefstats`, `jjpubr`, `jjsyndromicplot`
  and `pcaloadingheatmap` were added to the module manifest, but none of
  their backend, header or definition files is distributed here, and all
  five still carry the `JJStatsPlotT` development menu group used to
  route a function away from the production menu while it is under
  modification. They cannot be instantiated and should be treated as
  absent.
- `janitor` and `labelled` were added to DESCRIPTION `Imports`. Neither
  is called by any file shipped in this module; they are collateral from
  the umbrella-wide dependency sync and are candidates for removal
  rather than a new capability.

## jjstatsplot 1.0.3 (2026-08-04)

### Note

- Version and release-date bump only, published without its own entry at
  the time. No file of any shipped analysis changed. It is described
  together with 1.0.4 above.

## jjstatsplot 1.0.2 (2026-08-03)

### Fixed

- **Optional variables were required arguments of the R function.** Ten
  analyses declared variables with no default in their jamovi option
  definition, which compiles to a bare parameter in the generated
  wrapper. Calling the analysis from R without one failed with
  `argument "X" is missing, with no default` before the analysis could
  report its own message – including for plainly optional inputs such as
  `jjhistostats(grvar =)`, the “Split By” grouping variable. These now
  default to `NULL`: `advancedraincloud` (`x_var`, `y_var`),
  `jjarcdiagram` (`source`, `target`), `jjbarstats` (`dep`, `group`),
  `jjcorrmat` (`grvar`), `jjdotplotstats` (`grvar`), `jjhistostats`
  (`grvar`), `jjpiestats` (`dep`), `jjsegmentedtotalbar` (`fill_var`,
  `x_var`, `y_var`), `jwaffle` (`groups`) and `statsplot2` (`dep`,
  `group`). Behaviour in the jamovi GUI is unchanged; no statistical
  method was altered.

### Note

- The pre-release review pass carried out this release covered the
  survival-family and diagnostic-decision analyses (`jsurvival`,
  `meddecide`) and a package-wide
  [`format()`](https://rdrr.io/r/base/format.html) namespace fix in the
  umbrella package. **No analysis shipped here was changed** – none of
  the affected files is distributed to this module.

### Added

- **Automated GitHub release (`.github/workflows/release.yaml`).** A
  push to the default branch touching `DESCRIPTION` or
  `jamovi/0000.yaml` cross-checks the two version strings, refuses to
  proceed if they disagree, and – if the tag does not already exist –
  tags `v<version>` and publishes a release whose notes are the matching
  section of this file.

## jjstatsplot 0.0.47 (2026-07-05)

### Bug Fixes

- **Fixed a crash on labelled (SPSS/Stata)
  data.**[`haven::as_factor()`](https://forcats.tidyverse.org/reference/as_factor.html)
  is used by `jjwithinstats` and `jwaffle`, but `haven` was missing from
  the package `Imports`. Because jamovi installs only a package’s
  `Imports`, those analyses crashed on labelled data on a clean install.
  `haven` is now declared.
- Declared additional plotting dependencies used via `::` but previously
  undeclared: `car`, `cowplot`, `e1071`, `ggExtra`, `ggprism`,
  `ggrepel`, `patchwork`, `viridisLite`.

## jjstatsplot 0.0.46 (2026-07-04)

This release consolidates all work from 0.0.32.66 through 0.0.46 into a
single entry. The main themes are: a new **“Important Information”
notices system** surfacing typed diagnostic messages across analyses;
extensive **input-validation and HTML-escaping hardening** of the
backends; **multiple-endpoint-correction guidance** for group
comparisons; and **dependency/infrastructure cleanup** that raises the
minimum jamovi version to 2.7.27.

### New Features

#### “Important Information” Notices

- **NEW**: Added an “Important Information” `Preformatted` output
  (`notices`) that surfaces prioritized, typed messages (ERROR /
  STRONG_WARNING / WARNING / INFO) generated during the analysis to
  seven modules:
  - **Arc Diagram** (`jjarcdiagram`)
  - **Bar Charts** (`jjbarstats`)
  - **Pie Charts** (`jjpiestats`)
  - **Advanced Ridge Plot** (`jjridges`) – replaces the previous
    free-form `Notices` (`Html`, always-visible) output
  - **Waffle Charts** (`jwaffle`)
  - **Lollipop Chart** (`lollipop`)
  - **statsplot2** (`statsplot2`)
- Backends for `jjarcdiagram`, `jjbarstats`, `jjpiestats`, `jwaffle`,
  `lollipop`, and `statsplot2` gained a shared `.addNotice()` /
  `.renderNotices()` helper pair that accumulates notices and renders
  them safely, avoiding the
  [`jmvcore::Notice`](https://rdrr.io/pkg/jmvcore/man/Analysis.html)
  serialization failure.

#### Multiple-Endpoint Correction Guidance (`jjbetweenstats`)

- **NEW** results panels `mecGuidance`, `diagnostics`, and
  `clinicalSummary` (all `Html`):
  - `mecGuidance` renders step-by-step guidance for the
    `multiEndpointCorrection` option (`none` / `bonferroni` / `holm` /
    `fdr`), including the adjusted significance threshold and a
    family-wise error-rate inflation warning when multiple dependent
    variables are tested.
  - `diagnostics` renders data-quality and assumption diagnostics.
  - `clinicalSummary` renders a natural-language clinical
    interpretation.
  - Guidance and diagnostics are now rendered from `.run()` into
    always-visible elements (via `setContent()`), so they reliably
    appear and update when options change – fixing content that
    previously vanished on option-only changes because it was emitted
    only from the memoized `.prepareData()` path.

#### Natural-Language Summary (`linechart`)

- **NEW** `naturalSummary` (`Html`) output providing a plain-language
  summary of the line chart.

### Enhanced Existing Modules

- **Bar Charts** (`jjbarstats`): input validation now rejects continuous
  variables used as categories, non-numeric or negative `counts` values,
  and grouping variables with fewer than 2 categories; auto-selects
  Fisher’s exact test when appropriate; validates paired-data structure;
  validates and normalizes expected-proportion `ratio` values (with
  warnings on parse errors); UI reorganized into `CollapseBox` / `Label`
  groups.
- **Between-Group Comparisons** (`jjbetweenstats`): UI reorganized into
  `CollapseBox` / `Label` groups.
- **Arc Diagram** (`jjarcdiagram`): added network-size notices (trivial
  / very-small / small / large network), density notices (high /
  sparse), self-loop detection and removal, and edge-aggregation
  reporting.
- **Housekeeping across modules**: descriptive text and option titles
  were rewritten to avoid the literal `%` character (e.g. “100%” -\>
  “100 percent”, “Winsorize (5/95%)” -\> “Winsorize (5/95 percent)”,
  “Show CV% Bands” -\> “Show CV percent Bands”) for compatibility with
  the notices/preformatted output.

### Security & Robustness

- **HTML escaping**:
  [`htmltools::htmlEscape()`](https://rstudio.github.io/htmltools/reference/htmlEscape.html)
  is now applied to all user-supplied values interpolated into HTML
  output – variable names, group and factor labels, baseline-group
  names, and network node names – across `hullplot`, `jjarcdiagram`,
  `jjbarstats`, `jjbetweenstats`, `jjpiestats`, and others, preventing
  HTML/script injection via malicious column names or factor levels.
- **Safe formula construction**: `jjbarstats` builds its counts formula
  (`counts ~ var1 + var2`) with
  [`jmvcore::composeTerm()`](https://rdrr.io/pkg/jmvcore/man/decomposeTerm.html)
  instead of raw string pasting.
- **Input validation**:
  [`jmvcore::reject()`](https://rdrr.io/pkg/jmvcore/man/reject.html)
  guards for empty datasets, missing/not-found variables, and
  no-complete-cases conditions across `hullplot`, `jjarcdiagram`,
  `jjbarstats`, and others.
- **Shared helpers** added to `R/utils.R`: `.escapeVariableNames()`,
  `.asSurvivalFormula()` (extends the jmvcore 2.7.27 `asFormula`
  allow-list), `.buildSurvivalFormula()`, and the `%notin%` / `%!in%`
  operators.

### Bug Fixes

- **Line Chart** (`linechart`): added the missing `naturalSummary`
  results element that the backend calls via `setContent()`, which
  previously caused an error (community contribution – PR
  [\#12](https://github.com/sbalci/ClinicoPathJamoviModule/issues/12) by
  G Chia).
- **Between-Group Comparisons** (`jjbetweenstats`): fixed
  multi-dependent-variable plotting by passing the aesthetic symbol
  directly (`y = y`) instead of `y = !!y` inside a plain
  [`list()`](https://rdrr.io/r/base/list.html), which errored with
  “invalid argument type”.
- **Histogram** (`jjhistostats`): fixed the conditional visibility of
  the grouped ggpubr plot (`ggpubrPlot2`) to use `!is.null(grvar)`;
  renamed the ggpubr output titles to remove parentheses (e.g. “Density
  Plot (ggpubr)” -\> “Density Plot ggpubr”).
- **Scatter Plot** (`jjscatterstats`): adjusted the grouped-plot
  (`plot2`) visibility condition.

### Package Infrastructure

- Version bumped to **0.0.46** (Date 2026-07-04); minimum jamovi
  (`minApp`) raised from **1.2.19** to **2.7.27**.
- DESCRIPTION `Imports` reorganized one-per-line; **added** `DT` and
  `extrafont`; **moved** `ggcorrplot`, `ggside`, `performance`, and
  `PMCMRplus` from `Imports` to `Suggests`.
- **Added** `ClinicoPath/waffle` to `Remotes` (alongside
  `gastonstat/arcdiagram`).
- Switched to `Config/roxygen2/version: 8.0.0` (from
  `RoxygenNote: 7.3.3`).

------------------------------------------------------------------------

## jjstatsplot 0.0.32.66 (2026-01-01)

### New Features

#### ggpubr Integration

- **NEW**: Added publication-ready plot variants using `ggpubr` package
  across multiple analyses
  - **jjwithinstats**: Added ggpubr plot option for
    within-subjects/paired data
    - Multiple plot types: boxplot, violin, paired (with connecting
      lines), line (mean trajectory)
    - Journal-specific color palettes: JCO, NPG, AAAS, Lancet, JAMA,
      NEJM
    - Options for statistical comparisons, individual trajectories, and
      overlay points
  - **jjpiestats**: Added modern donut chart variant
    - Publication-ready donut charts with journal color palettes
    - Clean, professional aesthetic for reports and publications

#### Enhanced Clinical Workflow Features

##### Ridge Plots (jjridges)

- **NEW**: Clinical analysis presets with automatic configuration
  - Biomarker Distribution (nonparametric + Cliff’s delta)
  - Treatment Response (violin plots + Bonferroni correction)
  - Age by Disease Stage (parametric + Cohen’s d)
  - Tumor Size Comparison (Hodges-Lehmann shift)
  - Lab Values by Group (robust tests + Hedges’ g)
  - Survival Time Distribution (median + quartiles)
- Added comprehensive help panels:
  - `showAboutPanel`: Interpretation guidance and clinical examples
  - `showAssumptions`: Statistical assumptions and methodological notes
- Enhanced statistical warnings for repeated measures/longitudinal data

##### Pie Charts (jjpiestats)

- **NEW**: Interactive guidance panels
  - `showSummary`: Natural-language summary suitable for copy-paste into
    reports
  - `showAssumptions`: Detected violations and Fisher exact test
    recommendations
  - `showInterpretation`: Effect size interpretation and clinical
    context

##### Segmented Total Bar Charts (jjsegmentedtotalbar)

- **NEW**: Dual plot type support
  - Traditional 100% stacked bars
  - **Flerlage-style segmented total bars** (Kevin Flerlage design)
    - Emphasizes both totals and composition
    - Customizable labels, colors, transparency
    - Background box styling options
- Reorganized options for clearer workflow

##### Lollipop Charts

- **NEW**: Data aggregation options for repeated measures
  - No aggregation (plot all points)
  - Mean, Median, Sum aggregation
  - Guidance for clinical measurements vs. counts
- Default empty strings for labels/titles for cleaner initial plots

#### User Experience Improvements

- Multiple analyses updated with improved default settings for cleaner
  initial plots
  - jjwithinstats: Violin and boxplot defaults changed to `false` for
    simpler initial view
  - jjpiestats: Proportion test and BF message defaults to `false` to
    reduce clutter
  - jjsegmentedtotalbar: Percentages, outlines, export_ready defaults to
    `false`
  - jwaffle: Legend default to `false`
- Enhanced explanatory text across multiple analyses
- Improved statistical assumption warnings (especially for repeated
  measures data)

### Package Dependencies

- **Added** `ggpubr` to Imports for publication-ready plot variants
- **Added** `rstatix` to Imports for enhanced statistical testing
  support

### Documentation

- Updated R documentation for all modified analyses
- Enhanced roxygen2 documentation with version 7.3.3
- Improved parameter descriptions and usage examples

### Bug Fixes

- Fixed documentation formatting issues in several .Rd files

------------------------------------------------------------------------

## jjstatsplot 0.0.31.84 (2025-10-03)

### New Features

#### Hull Plot Analysis

- **NEW**: Added `hullplot` module for cluster and group visualization
  - Creates polygonal boundaries around data points grouped by
    categorical variables
  - Based on
    [`ggforce::geom_mark_hull()`](https://ggforce.data-imaginist.com/reference/geom_mark_hull.html)
    function
  - Perfect for visualizing customer segments, patient subgroups, and
    data clusters
  - Features include:
    - Customizable hull concavity (0-2 range)
    - Optional confidence ellipses
    - Outlier detection
    - Group statistics summary
    - Natural language interpretation
    - Multiple color palettes (default, viridis, Set1, Set2, Dark2,
      clinical)
    - Multiple plot themes (minimal, classic, light, dark, clinical)
    - Support for color and size variables
    - Automatic fallback to convex hulls when V8/concaveman packages
      unavailable

### Improvements

#### Package Dependencies

- Added `ggforce` to Imports for hull plot functionality
- Added `grid` to Imports for unit handling in hull plots

#### Documentation

- Updated DESCRIPTION with new analysis count (18 analyses)
- Updated README to include hull plot in analysis types table
- Enhanced package description to reflect expanded capabilities

### Bug Fixes

- None in this release

------------------------------------------------------------------------

## jjstatsplot 0.0.31.57 (2025-09-03)

### Release Highlights

- Early release for September 2025
- Comprehensive statistical visualization suite with 17+ analysis types
- Publication-ready plots with statistical annotations

### Core Features

#### Distribution Analysis

- `jjhistostats` - Histograms with Shapiro-Wilk test and robust measures
- `jjridges` - Ridge plots for multiple distribution overlay
- `jwaffle` - Waffle charts for part-to-whole visualization

#### Continuous vs Continuous

- `jjscatterstats` - Scatter plots with correlation analysis
- `jjcorrmat` - Correlation matrices with significance testing

#### Categorical vs Continuous

- `jjbetweenstats` - Between-groups comparisons (ANOVA, Kruskal-Wallis)
- `jjwithinstats` - Within-subjects comparisons (repeated measures)
- `jjdotplotstats` - Dot charts with confidence intervals
- `raincloud` - Basic raincloud plots (distribution + individual points)
- `advancedraincloud` - Enhanced raincloud plots with longitudinal
  support
- `lollipop` - Lollipop charts for ranked data

#### Categorical vs Categorical

- `jjbarstats` - Bar charts with chi-square and Fisher’s exact test
- `jjpiestats` - Pie charts with goodness of fit tests
- `jjsegmentedtotalbar` - Segmented bar charts with totals

#### Network and Time Series

- `jjarcdiagram` - Arc diagrams for network visualization
- `linechart` - Line charts for trends over time

#### Advanced Features

- `statsplot2` - Automatic plot selection based on variable types
- Dual-mode operation (single/grouped variables)
- Statistical flexibility (parametric, non-parametric, robust, Bayesian)
- Theme support (jamovi-style and ggstatsplot themes)
- Dynamic plot sizing based on data dimensions

### Dependencies

- R (\>= 4.0.0)
- Core: jmvcore, R6, ggstatsplot
- Plotting: ggplot2, ggalluvial, ggside, ggcorrplot, ggdist, ggridges,
  ggrain
- Statistical: PMCMRplus, WRS2, BayesFactor, effectsize, performance,
  moments

------------------------------------------------------------------------

### Earlier Versions

### jjstatsplot 0.0.3.91

- Enhanced vignettes and reference documentation
- Improved package metadata

### jjstatsplot 0.0.3.90

- Added comprehensive vignette collection (40+ files)
- Improved documentation structure

### jjstatsplot 0.0.3.89

- Release candidate for jamovi 2.7.2
- Removed embedded images from vignettes
- Performance improvements

### jjstatsplot 0.0.3.70

- Initial public release
- Core ggstatsplot wrapper functionality
- Basic jamovi module integration
