# Using jjstatsplot in R

## Using jjstatsplot Directly in R

Every analysis available in the jamovi **JJStatsPlot** ribbon is also an
exported R function in the `jjstatsplot` package. Calling any function
returns a `jmvcore::ResultsGroup` object containing the results exposed
by that analysis, such as plots, summary tables, and notices.

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`

### Complete Function Reference (19 Shipped Analyses)

| Function | jamovi Menu Path | Primary Use |
|:---|:---|:---|
| [`jjhistostats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md) | Distribution -\> Histogram | Univariate distribution & one-sample test |
| [`jjridges()`](https://www.serdarbalci.com/jjstatsplot/reference/jjridges.md) | Distribution -\> Advanced Ridge Plot | Multi-group ridgeline densities |
| [`jwaffle()`](https://www.serdarbalci.com/jjstatsplot/reference/jwaffle.md) | Distribution -\> Waffle Charts | Unit-square categorical proportions |
| [`jjbetweenstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md) | Categorical vs Continuous -\> Box-Violin Plots to Compare Between Groups | Independent-group comparisons |
| [`jjwithinstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md) | Categorical vs Continuous -\> Box-Violin Plots to Compare Within Groups | Paired / repeated-measures comparisons (wide format) |
| [`jjdotplotstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md) | Categorical vs Continuous -\> Horizontal Box-Violin Comparison | Horizontal independent-group comparisons |
| [`jjdotchart()`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotchart.md) | Categorical vs Continuous -\> Dot Chart (Summary vs Reference Value) | Group summaries vs clinical reference value |
| [`raincloud()`](https://www.serdarbalci.com/jjstatsplot/reference/raincloud.md) | Categorical vs Continuous -\> Raincloud Plot | Half-density + boxplot + raw points |
| [`advancedraincloud()`](https://www.serdarbalci.com/jjstatsplot/reference/advancedraincloud.md) | Categorical vs Continuous -\> Advanced Raincloud Plot | Longitudinal & clinical raincloud plots |
| [`lollipop()`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md) | Categorical vs Continuous -\> Lollipop Chart | Ranked categorical comparisons |
| [`jjscatterstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md) | Continuous vs Continuous -\> Scatter Plot | Bivariate correlation & marginal distributions |
| [`jjcorrmat()`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md) | Continuous vs Continuous -\> Correlation Matrix | Multi-variable zero-order / partial correlation matrix |
| [`hullplot()`](https://www.serdarbalci.com/jjstatsplot/reference/hullplot.md) | Continuous vs Continuous -\> Hull Plot | Bivariate clusters with concave/convex hulls |
| [`jjbarstats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md) | Categorical vs Categorical -\> Bar Charts | Contingency bar charts with statistical tests |
| [`jjpiestats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md) | Categorical vs Categorical -\> Pie Charts | Pie/donut charts with goodness-of-fit or association tests |
| [`jjsegmentedtotalbar()`](https://www.serdarbalci.com/jjstatsplot/reference/jjsegmentedtotalbar.md) | Categorical vs Categorical -\> Segmented Total Bar Charts | 100% stacked composition charts & count tests |
| [`linechart()`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md) | Lines -\> Line Chart | Time-series and trend plots (numeric, factor, R `Date`/`POSIXct`; slope per day/second) |
| [`jjarcdiagram()`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md) | Network -\> Arc Diagram | Weighted/unweighted network arc diagrams |
| [`statsplot2()`](https://www.serdarbalci.com/jjstatsplot/reference/statsplot2.md) | All-In-One -\> Automatic Plot Selection | Automatic chart selection by variable type |

### Bundled Datasets

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"hullplot_clinical_data"``, package ``=`` ``"jjstatsplot"``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"categorical_quality_data"``, package ``=`` ``"jjstatsplot"``)`

### Supplying column names programmatically

The generated wrappers accept literal strings or unquoted column names.
When a name is stored in an R variable,
[`do.call()`](https://rdrr.io/r/base/do.call.html) supplies the string
value to the wrapper:

\
[`data`](https://rdrr.io/r/utils/data.html)`(``"histopathology"``, package ``=`` ``"jjstatsplot"``)`\
`outcome`` ``<-`` ``"Age"`\
[`do.call`](https://rdrr.io/r/base/do.call.html)`(``jjstatsplot``::`[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`, `[`list`](https://rdrr.io/r/base/list.html)`(`\
`  data ``=`` ``histopathology``, dep ``=`` ``outcome``, group ``=`` ``"Grade_Level"`\
`)``)`

### Accessing Result Elements in R

\
`res`` ``<-`` ``jjstatsplot``::`[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"Age"``,`\
`  group ``=`` ``"Group"``,`\
`  typestatistics ``=`` ``"parametric"``,`\
`  resultssubtitle ``=`` ``TRUE`\
`)`\
\
`# Inspect the main plot (prints in interactive R sessions)`\
`res``$``plot`\
\
`# When grvar (Split By) is supplied, grouped plots live in res$plot2`\
`res_grouped`` ``<-`` ``jjstatsplot``::`[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``histopathology``,`\
`  dep ``=`` ``"Age"``,`\
`  group ``=`` ``"Grade_Level"``,`\
`  grvar ``=`` ``"Sex"``,`\
`  typestatistics ``=`` ``"nonparametric"`\
`)`\
`res_grouped``$``plot2`
