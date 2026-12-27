# jjstatsplot Quick Reference & Plot Gallery

This gallery provides concise, copy-ready examples for the core plots in
**jjstatsplot** using datasets bundled with the package
(`histopathology`, `hullplot_clinical_data`) or base R datasets (`iris`,
`mtcars`).

------------------------------------------------------------------------

## Histogram (`jjhistostats`)

**When to use it:** Explore the distribution of one or more continuous
variables and run a one-sample location test against a reference value.

``` r

data("histopathology", package = "jjstatsplot")
jjhistostats(
  data = histopathology,
  dep = "Age",
  enableOneSampleTest = TRUE,  # required for testValue to be used
  testValue = 50,
  resultssubtitle = TRUE,
  title = "Distribution of Patient Age",
  xlab = "Age (years)"
)
```

**jamovi Location:** `JJStatsPlot` -\> `Distribution` -\> `Histogram`

------------------------------------------------------------------------

## Box-Violin Plot — Between Groups (`jjbetweenstats`)

**When to use it:** Compare a continuous variable across two or more
independent groups.

``` r

data("histopathology", package = "jjstatsplot")
jjbetweenstats(
  data = histopathology,
  dep = "Age",
  group = "Grade_Level",
  typestatistics = "nonparametric",
  pairwisecomparisons = TRUE,
  mytitle = "Patient Age by Tumor Grade",
  xtitle = "Tumor Grade",
  ytitle = "Age (years)"
)
```

**jamovi Location:** `JJStatsPlot` -\> `Categorical vs Continuous` -\>
`Box-Violin Plots to Compare Between Groups`

------------------------------------------------------------------------

## Box-Violin Plot — Within Groups (`jjwithinstats`)

**When to use it:** Compare repeated continuous measurements on the same
subjects (wide format: one column per timepoint/condition).

``` r

data("histopathology", package = "jjstatsplot")
jjwithinstats(
  data = histopathology,
  dep1 = "Measurement1",
  dep2 = "Measurement2",
  typestatistics = "parametric",
  mytitle = "Paired Biomarker Measurements",
  ytitle = "Measurement Value"
)
```

**jamovi Location:** `JJStatsPlot` -\> `Categorical vs Continuous` -\>
`Box-Violin Plots to Compare Within Groups`

------------------------------------------------------------------------

## Bar Chart (`jjbarstats`)

**When to use it:** Visualize and test the association between two
categorical variables.

``` r

data("histopathology", package = "jjstatsplot")
jjbarstats(
  data = histopathology,
  dep = "LVI",
  group = "Group",
  resultssubtitle = TRUE
)
```

**jamovi Location:** `JJStatsPlot` -\> `Categorical vs Categorical` -\>
`Bar Charts`

------------------------------------------------------------------------

## Scatter Plot (`jjscatterstats`)

**When to use it:** Explore the correlation and regression relationship
between two continuous variables.

``` r

data("histopathology", package = "jjstatsplot")
jjscatterstats(
  data = histopathology,
  dep = "MeasurementA",
  group = "MeasurementB",
  typestatistics = "parametric",
  mytitle = "Measurement A vs Measurement B",
  xtitle = "Measurement A",
  ytitle = "Measurement B"
)
```

**jamovi Location:** `JJStatsPlot` -\> `Continuous vs Continuous` -\>
`Scatter Plot`

------------------------------------------------------------------------

## Correlation Matrix (`jjcorrmat`)

**When to use it:** Visualize zero-order or partial correlations across
three or more continuous variables simultaneously.

``` r

jjcorrmat(
  data = mtcars,
  dep = c("mpg", "hp", "wt", "qsec"),
  title = "Correlation Matrix of Motor Trend Variables"
)
```

**jamovi Location:** `JJStatsPlot` -\> `Continuous vs Continuous` -\>
`Correlation Matrix`

------------------------------------------------------------------------

## Raincloud Plot (`raincloud`)

**When to use it:** Display the full distribution (half-density cloud),
boxplot summary, and raw individual observations together.

``` r

raincloud(
  data = iris,
  dep_var = "Sepal.Width",
  group_var = "Species",
  plot_title = "Sepal Width by Iris Species"
)
```

**jamovi Location:** `JJStatsPlot` -\> `Categorical vs Continuous` -\>
`Raincloud Plot`

------------------------------------------------------------------------

## Hull Plot (`hullplot`)

**When to use it:** Highlight bivariate clusters with concave or convex
polygonal hulls.

``` r

data("hullplot_clinical_data", package = "jjstatsplot")
hullplot(
  data = hullplot_clinical_data,
  x_var = "biomarker_x",
  y_var = "biomarker_y",
  group_var = "disease_subtype",
  show_statistics = TRUE
)
```

**jamovi Location:** `JJStatsPlot` -\> `Continuous vs Continuous` -\>
`Hull Plot`

------------------------------------------------------------------------

## Lollipop Chart (`lollipop`) & Arc Diagram (`jjarcdiagram`)

``` r

data("histopathology", package = "jjstatsplot")
lollipop(
  data = histopathology,
  dep = "Age",
  group = "Grade_Level",
  highlight = NULL,
  sortBy = "value_desc",
  orientation = "horizontal"
)

edges <- data.frame(
  source = c("EGFR", "EGFR", "KRAS", "PIK3CA", "AKT1"),
  target = c("KRAS", "PIK3CA", "BRAF", "AKT1", "MTOR"),
  weight = c(0.85, 0.72, 0.90, 0.80, 0.76),
  pathway = c("MAPK", "PI3K", "MAPK", "PI3K", "PI3K")
)
jjarcdiagram(
  data = edges,
  source = "source",
  target = "target",
  weight = "weight",
  group = "pathway",
  showStats = TRUE
)
```

**jamovi Locations:** `JJStatsPlot` -\> `Categorical vs Continuous` -\>
`Lollipop Chart`; `JJStatsPlot` -\> `Network` -\> `Arc Diagram`

------------------------------------------------------------------------

## Distribution & Composition Plots (`jjridges`, `jwaffle`, `jjsegmentedtotalbar`)

``` r

jjridges(data = iris, x_var = "Sepal.Length", y_var = "Species", theme_style = "jamovi")
jwaffle(data = transform(mtcars, cyl = factor(cyl)), groups = "cyl")
jjsegmentedtotalbar(
  data = data.frame(
    cohort = factor(rep(c("A", "B"), each = 2)),
    status = factor(rep(c("Pos", "Neg"), 2)),
    n = c(12, 8, 5, 15)
  ),
  x_var = "cohort", y_var = "n", fill_var = "status", y_is_count = TRUE
)
```

------------------------------------------------------------------------

## Benchmarking, Horizontal Comparison, Longitudinal & Lines (`jjdotplotstats`, `jjdotchart`, `advancedraincloud`, `linechart`, `statsplot2`)

``` r

jjdotplotstats(data = iris, dep = "Sepal.Length", group = "Species")
jjdotchart(data = iris, dep = "Sepal.Length", group = "Species", testvalue = 5.8)
advancedraincloud(data = iris, y_var = "Sepal.Length", x_var = "Species")
linechart(data = data.frame(t = 1:6, y = c(2, 3, 5, 4, 7, 8)), xvar = "t", yvar = "y")
statsplot2(data = iris, dep = "Sepal.Length", group = "Species", direction = "independent")
```

## Pie Chart (`jjpiestats`)

``` r

jjpiestats(data = transform(mtcars, cyl = factor(cyl)), dep = "cyl")
```
