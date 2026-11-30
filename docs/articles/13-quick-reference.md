# jjstatsplot Quick Reference & Plot Gallery

This gallery provides concise, copy-ready examples for the core plots in
**jjstatsplot** using datasets bundled with the package
(`histopathology`, `hullplot_clinical_data`) or base R datasets (`iris`,
`mtcars`).

------------------------------------------------------------------------

## Histogram (`jjhistostats`)

**When to use it:** Explore the distribution of one or more continuous
variables and run a one-sample location test against a reference value.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"Age"``,`\
`  enableOneSampleTest ``=`` ``TRUE``,  ``# required for testValue to be used`\
`  testValue ``=`` ``50``,`\
`  resultssubtitle ``=`` ``TRUE``,`\
`  title ``=`` ``"Distribution of Patient Age"``,`\
`  xlab ``=`` ``"Age (years)"`\
`)`

**jamovi Location:** `JJStatsPlot` -\> `Distribution` -\> `Histogram`

------------------------------------------------------------------------

## Box-Violin Plot — Between Groups (`jjbetweenstats`)

**When to use it:** Compare a continuous variable across two or more
independent groups.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"Age"``,`\
`  group ``=`` ``"Grade_Level"``,`\
`  typestatistics ``=`` ``"nonparametric"``,`\
`  pairwisecomparisons ``=`` ``TRUE``,`\
`  mytitle ``=`` ``"Patient Age by Tumor Grade"``,`\
`  xtitle ``=`` ``"Tumor Grade"``,`\
`  ytitle ``=`` ``"Age (years)"`\
`)`

**jamovi Location:** `JJStatsPlot` -\> `Categorical vs Continuous` -\>
`Box-Violin Plots to Compare Between Groups`

------------------------------------------------------------------------

## Box-Violin Plot — Within Groups (`jjwithinstats`)

**When to use it:** Compare repeated continuous measurements on the same
subjects (wide format: one column per timepoint/condition).

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep1 ``=`` ``"Measurement1"``,`\
`  dep2 ``=`` ``"Measurement2"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"Paired Biomarker Measurements"``,`\
`  ytitle ``=`` ``"Measurement Value"`\
`)`

**jamovi Location:** `JJStatsPlot` -\> `Categorical vs Continuous` -\>
`Box-Violin Plots to Compare Within Groups`

------------------------------------------------------------------------

## Bar Chart (`jjbarstats`)

**When to use it:** Visualize and test the association between two
categorical variables.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"LVI"``,`\
`  group ``=`` ``"Group"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`

**jamovi Location:** `JJStatsPlot` -\> `Categorical vs Categorical` -\>
`Bar Charts`

------------------------------------------------------------------------

## Scatter Plot (`jjscatterstats`)

**When to use it:** Explore the correlation and regression relationship
between two continuous variables.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"MeasurementA"``,`\
`  group ``=`` ``"MeasurementB"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  mytitle ``=`` ``"Measurement A vs Measurement B"``,`\
`  xtitle ``=`` ``"Measurement A"``,`\
`  ytitle ``=`` ``"Measurement B"`\
`)`

**jamovi Location:** `JJStatsPlot` -\> `Continuous vs Continuous` -\>
`Scatter Plot`

------------------------------------------------------------------------

## Correlation Matrix (`jjcorrmat`)

**When to use it:** Visualize zero-order or partial correlations across
three or more continuous variables simultaneously.

\
[`jjcorrmat`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"mpg"``, ``"hp"``, ``"wt"``, ``"qsec"``)``,`\
`  title ``=`` ``"Correlation Matrix of Motor Trend Variables"`\
`)`

**jamovi Location:** `JJStatsPlot` -\> `Continuous vs Continuous` -\>
`Correlation Matrix`

------------------------------------------------------------------------

## Raincloud Plot (`raincloud`)

**When to use it:** Display the full distribution (half-density cloud),
boxplot summary, and raw individual observations together.

\
[`raincloud`](https://www.serdarbalci.com/jjstatsplot/reference/raincloud.md)`(`\
`  data ``=`` ``iris``,`\
`  dep_var ``=`` ``"Sepal.Width"``,`\
`  group_var ``=`` ``"Species"``,`\
`  plot_title ``=`` ``"Sepal Width by Iris Species"`\
`)`

**jamovi Location:** `JJStatsPlot` -\> `Categorical vs Continuous` -\>
`Raincloud Plot`

------------------------------------------------------------------------

## Hull Plot (`hullplot`)

**When to use it:** Highlight bivariate clusters with concave or convex
polygonal hulls.

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"hullplot_clinical_data"``, package ``=`` ``"jjstatsplot"``)`\
[`hullplot`](https://www.serdarbalci.com/jjstatsplot/reference/hullplot.md)`(`\
`  data ``=`` ``hullplot_clinical_data``,`\
`  x_var ``=`` ``"biomarker_x"``,`\
`  y_var ``=`` ``"biomarker_y"``,`\
`  group_var ``=`` ``"disease_subtype"``,`\
`  show_statistics ``=`` ``TRUE`\
`)`

**jamovi Location:** `JJStatsPlot` -\> `Continuous vs Continuous` -\>
`Hull Plot`

------------------------------------------------------------------------

## Lollipop Chart (`lollipop`) & Arc Diagram (`jjarcdiagram`)

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"Age"``,`\
`  group ``=`` ``"Grade_Level"``,`\
`  highlight ``=`` ``NULL``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  orientation ``=`` ``"horizontal"`\
`)`\
\
`edges`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  source ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"EGFR"``, ``"EGFR"``, ``"KRAS"``, ``"PIK3CA"``, ``"AKT1"``)``,`\
`  target ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"KRAS"``, ``"PIK3CA"``, ``"BRAF"``, ``"AKT1"``, ``"MTOR"``)``,`\
`  weight ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.85``, ``0.72``, ``0.90``, ``0.80``, ``0.76``)``,`\
`  pathway ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"MAPK"``, ``"PI3K"``, ``"MAPK"``, ``"PI3K"``, ``"PI3K"``)`\
`)`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``edges``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"pathway"``,`\
`  showStats ``=`` ``TRUE`\
`)`

**jamovi Locations:** `JJStatsPlot` -\> `Categorical vs Continuous` -\>
`Lollipop Chart`; `JJStatsPlot` -\> `Network` -\> `Arc Diagram`
