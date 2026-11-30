# R Programming Guide for jjstatsplot

## Using jjstatsplot Functions in R

This guide demonstrates how to use jjstatsplot functions directly in R
for programmatic statistical visualization. While these functions are
designed for jamovi integration, they can be powerful tools in R
workflows.

### Installation and Setup

\
`# Install from GitHub`\
`if`` ``(``!`[`require`](https://rdrr.io/r/base/library.html)`(`[`devtools`](https://devtools.r-lib.org/)`)``)`` `[`install.packages`](https://rdrr.io/r/utils/install.packages.html)`(``"devtools"``)`\
`devtools``::`[`install_github`](https://devtools.r-lib.org/reference/install-deprecated.html)`(``"sbalci/jjstatsplot"``)`\
\
`# Install dependencies if needed`\
[`install.packages`](https://rdrr.io/r/utils/install.packages.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"ggplot2"``, ``"ggstatsplot"``, ``"dplyr"``, ``"jmvcore"``)``)`

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`ggplot2`](https://ggplot2.tidyverse.org)`)`\
[`library`](https://rdrr.io/r/base/library.html)`(`[`dplyr`](https://dplyr.tidyverse.org)`)`\
\
`# Load example data`\
[`data`](https://rdrr.io/r/utils/data.html)`(``mtcars``)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``iris``)`\
\
`# Grouping variables must be factors (mtcars stores them as numbers)`\
`mtcars``$``cyl`` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``mtcars``$``cyl``)`\
`mtcars``$``am`` ``<-`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``mtcars``$``am``)`

### Understanding jjstatsplot Function Structure

#### Return Objects

All jjstatsplot functions return jamovi results objects (`jmvcore`
results groups) with: - `$plot` - The main plot, a jamovi `Image` result
that renders when printed (it is not a ggplot2 object) - `$plot2` -
Split plots (when `grvar` is used) - Other elements (tables, HTML
summaries, notices) named in each function’s help page;
[`jjpiestats()`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)
names its plots `plot1`, `plot2` and `plot4`

#### Basic Pattern

\
`# General function signature`\
`result`` ``<-`` ``jj``[``function_name``]``(`\
`  data ``=`` ``your_data``,`\
`  dep ``=`` ``dependent_variable``(``s``)``,`\
`  group ``=`` ``grouping_variable``,`\
`  grvar ``=`` ``grouping_for_separate_plots``,`\
`  ``# Additional options...`\
`)`\
\
`# Extract the plot`\
`plot`` ``<-`` ``result``$``plot`\
[`print`](https://rdrr.io/r/base/print.html)`(``plot``)`

### Function-by-Function Guide

#### 1. Histogram Analysis - `jjhistostats()`

\
`# Basic histogram`\
`hist_result`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` ``"mpg"``,`\
`  grvar ``=`` ``NULL`\
`)`\
\
`# Extract and display plot`\
`hist_result``$``plot`

\
`# Histogram with grouping`\
`hist_grouped`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` ``"mpg"``,`\
`  grvar ``=`` ``"cyl"`\
`)`\
\
`# Multiple plots created`\
`hist_grouped``$``plot2`

#### 2. Scatter Plots - `jjscatterstats()`

\
`# Basic scatter plot`\
`scatter_result`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` ``"mpg"``,`\
`  group ``=`` ``"hp"``,`\
`  grvar ``=`` ``NULL`\
`)`\
\
`scatter_result``$``plot`

\
`# Scatter plot with grouping variable`\
`scatter_grouped`` ``<-`` `[`jjscatterstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjscatterstats.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` ``"mpg"``, `\
`  group ``=`` ``"hp"``,`\
`  grvar ``=`` ``"cyl"`\
`)`\
\
`scatter_grouped``$``plot2`

#### 3. Box-Violin Plots - `jjbetweenstats()`

\
`# Between-groups comparison`\
`between_result`` ``<-`` `[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` ``"Sepal.Length"``,`\
`  group ``=`` ``"Species"`\
`)`\
\
`between_result``$``plot`

\
`# Multiple dependent variables`\
`between_multi`` ``<-`` `[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Sepal.Length"``, ``"Petal.Length"``)``,`\
`  group ``=`` ``"Species"`\
`)`\
\
`between_multi``$``plot`

#### 4. Correlation Matrix - `jjcorrmat()`

\
`# Correlation matrix`\
`corr_result`` ``<-`` `[`jjcorrmat`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"mpg"``, ``"hp"``, ``"wt"``, ``"qsec"``)``,`\
`  grvar ``=`` ``NULL`\
`)`\
\
`corr_result``$``plot`

#### 5. Dot Plots - `jjdotplotstats()`

\
`# Dot plot for group comparisons`\
`dot_result`` ``<-`` `[`jjdotplotstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotplotstats.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` ``"mpg"``,`\
`  group ``=`` ``"cyl"``,`\
`  grvar ``=`` ``NULL`\
`)`\
\
`dot_result``$``plot`

#### 6. Bar Charts - `jjbarstats()`

\
`# Bar chart for categorical data`\
`bar_result`` ``<-`` `[`jjbarstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbarstats.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` ``"cyl"``,`\
`  group ``=`` ``"am"``,`\
`  grvar ``=`` ``NULL`\
`)`\
\
`bar_result``$``plot`

#### 7. Pie Charts - `jjpiestats()`

\
`# Pie chart`\
`pie_result`` ``<-`` `[`jjpiestats`](https://www.serdarbalci.com/jjstatsplot/reference/jjpiestats.md)`(`\
`  data ``=`` ``mtcars``,`\
`  dep ``=`` ``"cyl"``,`\
`  group ``=`` ``NULL``,`\
`  grvar ``=`` ``NULL`\
`)`\
\
`pie_result``$``plot1`

#### 8. Within-Subjects Analysis - `jjwithinstats()`

\
`# For repeated measures data`\
`# Note: This requires appropriate data structure`\
`# Creating example with iris data (not true repeated measures)`\
`within_result`` ``<-`` `[`jjwithinstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjwithinstats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep1 ``=`` ``"Sepal.Length"``,`\
`  dep2 ``=`` ``"Sepal.Width"``,`\
`  dep3 ``=`` ``NULL``,`\
`  dep4 ``=`` ``NULL`\
`)`\
\
`within_result``$``plot`

### Advanced Usage Patterns

#### Working with Multiple Variables

\
`# Analyze multiple dependent variables simultaneously`\
`multi_hist`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`  data ``=`` ``iris``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Sepal.Length"``, ``"Sepal.Width"``, ``"Petal.Length"``)``,`\
`  grvar ``=`` ``NULL`\
`)`\
\
`# This creates a combined plot`\
`multi_hist``$``plot`

#### Combining with dplyr Workflows

\
`# Preprocessing with dplyr, then plotting`\
`mtcars_processed`` ``<-`` ``mtcars`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`mutate`](https://dplyr.tidyverse.org/reference/mutate.html)`(`\
`    cyl_factor ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``cyl``, labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"4-cyl"``, ``"6-cyl"``, ``"8-cyl"``)``)``,`\
`    am_factor ``=`` `[`factor`](https://rdrr.io/r/base/factor.html)`(``am``, labels ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Automatic"``, ``"Manual"``)``)`\
`  ``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`filter`](https://dplyr.tidyverse.org/reference/filter.html)`(``hp`` ``>`` ``100``)`\
\
`# Use processed data`\
`result`` ``<-`` `[`jjbetweenstats`](https://www.serdarbalci.com/jjstatsplot/reference/jjbetweenstats.md)`(`\
`  data ``=`` ``mtcars_processed``,`\
`  dep ``=`` ``"mpg"``,`\
`  group ``=`` ``"cyl_factor"`\
`)`\
\
`result``$``plot`

#### Extracting Statistical Information

\
`# jjstatsplot functions return rich statistical information`\
`corr_analysis`` ``<-`` `[`jjcorrmat`](https://www.serdarbalci.com/jjstatsplot/reference/jjcorrmat.md)`(`\
`  data ``=`` ``mtcars``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"mpg"``, ``"hp"``, ``"wt"``)``]``,`\
`  dep ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"mpg"``, ``"hp"``, ``"wt"``)``,`\
`  grvar ``=`` ``NULL`\
`)`\
\
`# The plot contains statistical annotations`\
[`print`](https://rdrr.io/r/base/print.html)`(``corr_analysis``$``plot``)`\
\
`# Access underlying data if needed (structure varies by function)`\
[`str`](https://rdrr.io/r/utils/str.html)`(``corr_analysis``, max.level ``=`` ``2``)`

### Customization and Theming

#### Plot Modifications

The plots returned by jjstatsplot are jamovi `Image` results, not
ggplot2 objects, so ggplot2 layers cannot be added to them with `+`. Use
the function’s own title/label/theme options, or call the underlying
ggstatsplot function directly when you need full ggplot2 control:

\
`custom_plot`` ``<-`` ``ggstatsplot``::`[`ggscatterstats`](https://www.indrapatil.com/ggstatsplot/reference/ggscatterstats.html)`(`\
`  data ``=`` ``mtcars``,`\
`  x ``=`` ``mpg``,`\
`  y ``=`` ``hp`\
`)`` ``+`\
`  `[`labs`](https://ggplot2.tidyverse.org/reference/labs.html)`(`\
`    title ``=`` ``"Fuel Efficiency vs Horsepower"``,`\
`    caption ``=`` ``"Data: mtcars dataset"`\
`  ``)`` ``+`\
`  `[`theme`](https://ggplot2.tidyverse.org/reference/theme.html)`(``plot.title ``=`` `[`element_text`](https://ggplot2.tidyverse.org/reference/element.html)`(``size ``=`` ``16``, face ``=`` ``"bold"``)``)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``custom_plot``)`

### Integration with R Markdown

#### Chunk Options for Optimal Display

\
`# Recommended chunk options for jjstatsplot in R Markdown:`\
\
```` # ```{r plot-name, fig.width=8, fig.height=6, dpi=300} ````\
`# result <- jjhistostats(data = mydata, dep = "variable")`\
`# result$plot`\
```` # ``` ````

#### Creating Function Wrappers

\
`# Create convenience wrappers for common analyses`\
`quick_histogram`` ``<-`` ``function``(``data``, ``variable``, ``group_by`` ``=`` ``NULL``)`` ``{`\
`  ``result`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`    data ``=`` ``data``,`\
`    dep ``=`` ``variable``,`\
`    grvar ``=`` ``group_by`\
`  ``)`\
`  `\
`  ``if`` ``(`[`is.null`](https://rdrr.io/r/base/NULL.html)`(``group_by``)``)`` ``{`\
`    `[`return`](https://rdrr.io/r/base/function.html)`(``result``$``plot``)`\
`  ``}`` ``else`` ``{`\
`    `[`return`](https://rdrr.io/r/base/function.html)`(``result``$``plot2``)`\
`  ``}`\
`}`\
\
`# Usage`\
[`tryCatch`](https://rdrr.io/r/base/conditions.html)`(``{`\
`  ``quick_histogram``(``mtcars``, ``"mpg"``, ``"cyl"``)`\
`}``, error ``=`` ``function``(``e``)`` ``{`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Function wrapper example temporarily unavailable due to data compatibility issues.\n"``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Error:"``, ``e``$``message``, ``"\n"``)`\
`}``)`

#### Batch Analysis Functions

\
`# Function to create multiple plots`\
`analyze_variables`` ``<-`` ``function``(``data``, ``variables``, ``group_var`` ``=`` ``NULL``)`` ``{`\
`  ``plots`` ``<-`` `[`list`](https://rdrr.io/r/base/list.html)`(``)`\
`  `\
`  ``for`` ``(``var`` ``in`` ``variables``)`` ``{`\
`    ``result`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(`\
`      data ``=`` ``data``,`\
`      dep ``=`` ``var``,`\
`      grvar ``=`` ``group_var`\
`    ``)`\
`    `\
`    ``plots``[[``var``]``]`` ``<-`` ``if`` ``(`[`is.null`](https://rdrr.io/r/base/NULL.html)`(``group_var``)``)`` ``result``$``plot`` ``else`` ``result``$``plot2`\
`  ``}`\
`  `\
`  `[`return`](https://rdrr.io/r/base/function.html)`(``plots``)`\
`}`\
\
`# Create multiple histograms`\
`numeric_vars`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``"mpg"``, ``"hp"``, ``"wt"``)`\
[`tryCatch`](https://rdrr.io/r/base/conditions.html)`(``{`\
`  ``plot_list`` ``<-`` ``analyze_variables``(``mtcars``, ``numeric_vars``, ``"cyl"``)`\
`  ``# Display first plot`\
`  `[`print`](https://rdrr.io/r/base/print.html)`(``plot_list``$``mpg``)`\
`}``, error ``=`` ``function``(``e``)`` ``{`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Batch analysis example temporarily unavailable due to data compatibility issues.\n"``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Error:"``, ``e``$``message``, ``"\n"``)`\
`}``)`

### Error Handling and Debugging

#### Common Issues and Solutions

\
`# Safe function wrapper with error handling`\
`safe_jjhistostats`` ``<-`` ``function``(``data``, ``dep``, ``...``)`` ``{`\
`  `[`tryCatch`](https://rdrr.io/r/base/conditions.html)`(``{`\
`    ``result`` ``<-`` `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(``data ``=`` ``data``, dep ``=`` ``dep``, ``...``)`\
`    `[`return`](https://rdrr.io/r/base/function.html)`(``result``$``plot``)`\
`  ``}``, error ``=`` ``function``(``e``)`` ``{`\
`    `[`message`](https://rdrr.io/r/base/message.html)`(``"Error creating histogram: "``, ``e``$``message``)`\
`    `[`return`](https://rdrr.io/r/base/function.html)`(``NULL``)`\
`  ``}``)`\
`}`\
\
`# Usage with potential problematic data`\
`plot_result`` ``<-`` ``safe_jjhistostats``(``mtcars``, ``"nonexistent_variable"``)`

#### Data Validation

\
`# Function to check data before analysis`\
`validate_data`` ``<-`` ``function``(``data``, ``variables``)`` ``{`\
`  ``issues`` ``<-`` `[`list`](https://rdrr.io/r/base/list.html)`(``)`\
`  `\
`  ``# Check if variables exist`\
`  ``missing_vars`` ``<-`` ``variables``[``!``variables`` `[`%in%`](https://rdrr.io/r/base/match.html)` `[`names`](https://rdrr.io/r/base/names.html)`(``data``)``]`\
`  ``if`` ``(`[`length`](https://rdrr.io/r/base/length.html)`(``missing_vars``)`` ``>`` ``0``)`` ``{`\
`    ``issues``$``missing_variables`` ``<-`` ``missing_vars`\
`  ``}`\
`  `\
`  ``# Check for sufficient data`\
`  ``for`` ``(``var`` ``in`` ``variables``)`` ``{`\
`    ``if`` ``(``var`` `[`%in%`](https://rdrr.io/r/base/match.html)` `[`names`](https://rdrr.io/r/base/names.html)`(``data``)``)`` ``{`\
`      ``non_missing`` ``<-`` `[`sum`](https://rdrr.io/r/base/sum.html)`(``!`[`is.na`](https://rdrr.io/r/base/NA.html)`(``data``[[``var``]``]``)``)`\
`      ``if`` ``(``non_missing`` ``<`` ``10``)`` ``{`\
`        ``issues``$``insufficient_data`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``issues``$``insufficient_data``, ``var``)`\
`      ``}`\
`    ``}`\
`  ``}`\
`  `\
`  `[`return`](https://rdrr.io/r/base/function.html)`(``issues``)`\
`}`\
\
`# Example usage`\
`issues`` ``<-`` ``validate_data``(``mtcars``, `[`c`](https://rdrr.io/r/base/c.html)`(``"mpg"``, ``"hp"``, ``"nonexistent"``)``)`\
[`print`](https://rdrr.io/r/base/print.html)`(``issues``)`

### Performance Considerations

#### Large Datasets

\
`# For large datasets, consider sampling`\
`large_data_plot`` ``<-`` ``function``(``data``, ``dep``, ``sample_size`` ``=`` ``1000``)`` ``{`\
`  ``if`` ``(`[`nrow`](https://rdrr.io/r/base/nrow.html)`(``data``)`` ``>`` ``sample_size``)`` ``{`\
`    ``sampled_data`` ``<-`` ``data``[`[`sample`](https://rdrr.io/r/base/sample.html)`(`[`nrow`](https://rdrr.io/r/base/nrow.html)`(``data``)``, ``sample_size``)``, ``]`\
`    `[`message`](https://rdrr.io/r/base/message.html)`(``"Sampling "``, ``sample_size``, ``" rows from "``, `[`nrow`](https://rdrr.io/r/base/nrow.html)`(``data``)``, ``" total rows"``)`\
`    ``data`` ``<-`` ``sampled_data`\
`  ``}`\
`  `\
`  `[`jjhistostats`](https://www.serdarbalci.com/jjstatsplot/reference/jjhistostats.md)`(``data ``=`` ``data``, dep ``=`` ``dep``, grvar ``=`` ``NULL``)``$``plot`\
`}`

### Best Practices Summary

#### 1. Function Usage

- Always check return structure: `$plot` vs `$plot2`
- Handle missing data appropriately
- Validate variable names before analysis

#### 2. Data Preparation

- Use meaningful variable names and factor labels
- Ensure appropriate data types (numeric, factor)
- Consider data transformations when needed

#### 3. Workflow Integration

- Combine with dplyr for data preprocessing
- Create wrapper functions for repeated analyses
- Use error handling for robust scripts

#### 4. Output Management

- Extract plots with `result$plot` (an Image result that prints the
  plot)
- For ggplot2-level modifications, use the underlying ggstatsplot
  functions
- Save plots with appropriate dimensions and resolution

#### 5. Documentation

- Document your analysis choices
- Include variable descriptions
- Report statistical assumptions and violations

This guide provides a foundation for using jjstatsplot functions
programmatically in R. The functions offer a convenient way to create
publication-ready statistical visualizations with minimal code while the
underlying ggstatsplot functions remain available for further ggplot2
customization.
