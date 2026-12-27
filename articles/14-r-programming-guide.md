# R Programming Guide for jjstatsplot

## Using jjstatsplot Functions in R

This guide demonstrates how to use jjstatsplot functions directly in R
for programmatic statistical visualization. While these functions are
designed for jamovi integration, they can be powerful tools in R
workflows.

### Installation and Setup

``` r

# Install from GitHub
if (!requireNamespace("remotes", quietly = TRUE)) install.packages("remotes")
remotes::install_github("sbalci/jjstatsplot")

# Install dependencies if needed
install.packages(c("ggplot2", "ggstatsplot", "dplyr", "jmvcore"))
```

``` r

library(jjstatsplot)
library(ggplot2)
library(dplyr)

# Load example data
data(mtcars)
data(iris)

# Grouping variables must be factors (mtcars stores them as numbers)
mtcars$cyl <- factor(mtcars$cyl)
mtcars$am <- factor(mtcars$am)
```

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

``` r

# Inspect a result object after running an analysis.
result <- jjbetweenstats(
  data = iris,
  dep = "Sepal.Length",
  group = "Species",
  resultssubtitle = TRUE
)
result$plot
```

### Function-by-Function Guide

#### 1. Histogram Analysis - `jjhistostats()`

``` r

# Basic histogram
hist_result <- jjhistostats(
  data = mtcars,
  dep = "mpg",
  grvar = NULL
)

# Extract and display plot
hist_result$plot
```

``` r

# Histogram with grouping
hist_grouped <- jjhistostats(
  data = mtcars,
  dep = "mpg",
  grvar = "cyl"
)

# Multiple plots created
hist_grouped$plot2
```

#### 2. Scatter Plots - `jjscatterstats()`

``` r

# Basic scatter plot
scatter_result <- jjscatterstats(
  data = mtcars,
  dep = "mpg",
  group = "hp",
  grvar = NULL
)

scatter_result$plot
```

``` r

# Scatter plot with grouping variable
scatter_grouped <- jjscatterstats(
  data = mtcars,
  dep = "mpg", 
  group = "hp",
  grvar = "cyl"
)

scatter_grouped$plot2
```

#### 3. Box-Violin Plots - `jjbetweenstats()`

``` r

# Between-groups comparison
between_result <- jjbetweenstats(
  data = iris,
  dep = "Sepal.Length",
  group = "Species"
)

between_result$plot
```

``` r

# Multiple dependent variables
between_multi <- jjbetweenstats(
  data = iris,
  dep = c("Sepal.Length", "Petal.Length"),
  group = "Species"
)

between_multi$plot
```

#### 4. Correlation Matrix - `jjcorrmat()`

``` r

# Correlation matrix
corr_result <- jjcorrmat(
  data = mtcars,
  dep = c("mpg", "hp", "wt", "qsec"),
  grvar = NULL
)

corr_result$plot
```

#### 5. Dot Plots - `jjdotplotstats()`

``` r

# Dot plot for group comparisons
dot_result <- jjdotplotstats(
  data = mtcars,
  dep = "mpg",
  group = "cyl",
  grvar = NULL
)

dot_result$plot
```

#### 6. Bar Charts - `jjbarstats()`

``` r

# Bar chart for categorical data
bar_result <- jjbarstats(
  data = mtcars,
  dep = "cyl",
  group = "am",
  grvar = NULL
)

bar_result$plot
```

#### 7. Pie Charts - `jjpiestats()`

``` r

# Pie chart
pie_result <- jjpiestats(
  data = mtcars,
  dep = "cyl",
  group = NULL,
  grvar = NULL
)

pie_result$plot1
```

#### 8. Within-Subjects Analysis - `jjwithinstats()`

``` r

# For repeated measures data
# Note: This requires appropriate data structure
# Creating example with iris data (not true repeated measures)
within_result <- jjwithinstats(
  data = iris,
  dep1 = "Sepal.Length",
  dep2 = "Sepal.Width",
  dep3 = NULL,
  dep4 = NULL
)

within_result$plot
```

#### 9. Additional Visualizations & All-In-One Analyses

The remaining 11 shipped analyses follow the same jamovi R interface
(`<fn>(data = ..., ...)`):

- **Distributions:**
  [`jjridges()`](https://www.serdarbalci.com/jjstatsplot/reference/jjridges.md)
  (ridgeline densities & pairwise tests),
  [`jwaffle()`](https://www.serdarbalci.com/jjstatsplot/reference/jwaffle.md)
  (100-square proportional waffle charts)
- **Categorical vs Continuous:**
  [`raincloud()`](https://www.serdarbalci.com/jjstatsplot/reference/raincloud.md)
  (half-violin + box + dots),
  [`advancedraincloud()`](https://www.serdarbalci.com/jjstatsplot/reference/advancedraincloud.md)
  (longitudinal/change-score rainclouds),
  [`jjdotchart()`](https://www.serdarbalci.com/jjstatsplot/reference/jjdotchart.md)
  (summary vs reference benchmarking),
  [`lollipop()`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)
  (ordered categorical lollipops)
- **Continuous vs Continuous & Lines:**
  [`hullplot()`](https://www.serdarbalci.com/jjstatsplot/reference/hullplot.md)
  (concave/convex group hulls),
  [`linechart()`](https://www.serdarbalci.com/jjstatsplot/reference/linechart.md)
  (time-series/trend lines)
- **Categorical vs Categorical:**
  [`jjsegmentedtotalbar()`](https://www.serdarbalci.com/jjstatsplot/reference/jjsegmentedtotalbar.md)
  (100% stacked composition bars)
- **Network:**
  [`jjarcdiagram()`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)
  (weighted/directed arc diagrams)
- **All-In-One:**
  [`statsplot2()`](https://www.serdarbalci.com/jjstatsplot/reference/statsplot2.md)
  (automatic plot selection by variable types and design)

``` r

jjridges(data = iris, x_var = "Sepal.Length", y_var = "Species", theme_style = "jamovi")
jwaffle(data = transform(mtcars, cyl = factor(cyl)), groups = "cyl")
raincloud(data = iris, dep_var = "Sepal.Width", group_var = "Species")
advancedraincloud(data = iris, y_var = "Sepal.Length", x_var = "Species")
jjdotchart(data = iris, dep = "Sepal.Length", group = "Species", testvalue = 5.8)
lollipop(data = iris, dep = "Sepal.Length", group = "Species", highlight = NULL, aggregation = "mean")
hullplot(data = iris, x_var = "Sepal.Length", y_var = "Sepal.Width", group_var = "Species")
linechart(data = data.frame(t = 1:6, y = c(2, 3, 5, 4, 7, 8)), xvar = "t", yvar = "y")
jjsegmentedtotalbar(
  data = data.frame(
    cohort = factor(rep(c("A", "B"), each = 2)),
    status = factor(rep(c("Pos", "Neg"), 2)),
    n = c(12, 8, 5, 15)
  ),
  x_var = "cohort", y_var = "n", fill_var = "status", y_is_count = TRUE
)
jjarcdiagram(
  data = data.frame(source = c("A", "B"), target = c("B", "C"), weight = c(1, 2)),
  source = "source", target = "target", weight = "weight"
)
statsplot2(data = iris, dep = "Sepal.Length", group = "Species", direction = "independent")
```

### Advanced Usage Patterns

#### Working with Multiple Variables

``` r

# Analyze multiple dependent variables simultaneously
multi_hist <- jjhistostats(
  data = iris,
  dep = c("Sepal.Length", "Sepal.Width", "Petal.Length"),
  grvar = NULL
)

# This creates a combined plot
multi_hist$plot
```

#### Combining with dplyr Workflows

``` r

# Preprocessing with dplyr, then plotting
mtcars_processed <- mtcars %>%
  mutate(
    cyl_factor = factor(cyl, labels = c("4-cyl", "6-cyl", "8-cyl")),
    am_factor = factor(am, labels = c("Automatic", "Manual"))
  ) %>%
  filter(hp > 100)

# Use processed data
result <- jjbetweenstats(
  data = mtcars_processed,
  dep = "mpg",
  group = "cyl_factor"
)

result$plot
```

#### Extracting Statistical Information

``` r

# jjstatsplot functions return rich statistical information
corr_analysis <- jjcorrmat(
  data = mtcars[, c("mpg", "hp", "wt")],
  dep = c("mpg", "hp", "wt"),
  grvar = NULL
)

# The plot contains statistical annotations
print(corr_analysis$plot)

# Access underlying data if needed (structure varies by function)
str(corr_analysis, max.level = 2)
```

### Customization and Theming

#### Plot Modifications

The plots returned by jjstatsplot are jamovi `Image` results, not
ggplot2 objects, so ggplot2 layers cannot be added to them with `+`. Use
the function’s own title/label/theme options, or call the underlying
ggstatsplot function directly when you need full ggplot2 control:

``` r

custom_plot <- ggstatsplot::ggscatterstats(
  data = mtcars,
  x = mpg,
  y = hp
) +
  labs(
    title = "Fuel Efficiency vs Horsepower",
    caption = "Data: mtcars dataset"
  ) +
  theme(plot.title = element_text(size = 16, face = "bold"))

print(custom_plot)
```

### Integration with R Markdown

#### Chunk Options for Optimal Display

``` r

# Recommended chunk options for jjstatsplot in R Markdown:

# ```{r plot-name, fig.width=8, fig.height=6, dpi=300}
# result <- jjhistostats(data = mydata, dep = "variable")
# result$plot
# ```
```

#### Creating Function Wrappers

``` r

# Create convenience wrappers for common analyses
quick_histogram <- function(data, variable, group_by = NULL) {
  result <- jjhistostats(
    data = data,
    dep = variable,
    grvar = group_by
  )
  
  if (is.null(group_by)) {
    return(result$plot)
  } else {
    return(result$plot2)
  }
}

# Usage
tryCatch({
  quick_histogram(mtcars, "mpg", "cyl")
}, error = function(e) {
  cat("Function wrapper example temporarily unavailable due to data compatibility issues.\n")
  cat("Error:", e$message, "\n")
})
```

#### Batch Analysis Functions

``` r

# Function to create multiple plots
analyze_variables <- function(data, variables, group_var = NULL) {
  plots <- list()
  
  for (var in variables) {
    result <- jjhistostats(
      data = data,
      dep = var,
      grvar = group_var
    )
    
    plots[[var]] <- if (is.null(group_var)) result$plot else result$plot2
  }
  
  return(plots)
}

# Create multiple histograms
numeric_vars <- c("mpg", "hp", "wt")
tryCatch({
  plot_list <- analyze_variables(mtcars, numeric_vars, "cyl")
  # Display first plot
  print(plot_list$mpg)
}, error = function(e) {
  cat("Batch analysis example temporarily unavailable due to data compatibility issues.\n")
  cat("Error:", e$message, "\n")
})
```

### Error Handling and Debugging

#### Common Issues and Solutions

``` r

# Safe function wrapper with error handling
safe_jjhistostats <- function(data, dep, ...) {
  tryCatch({
    result <- jjhistostats(data = data, dep = dep, ...)
    return(result$plot)
  }, error = function(e) {
    message("Error creating histogram: ", e$message)
    return(NULL)
  })
}

# Usage with potential problematic data
plot_result <- safe_jjhistostats(mtcars, "nonexistent_variable")
```

#### Data Validation

``` r

# Function to check data before analysis
validate_data <- function(data, variables) {
  issues <- list()
  
  # Check if variables exist
  missing_vars <- variables[!variables %in% names(data)]
  if (length(missing_vars) > 0) {
    issues$missing_variables <- missing_vars
  }
  
  # Check for sufficient data
  for (var in variables) {
    if (var %in% names(data)) {
      non_missing <- sum(!is.na(data[[var]]))
      if (non_missing < 10) {
        issues$insufficient_data <- c(issues$insufficient_data, var)
      }
    }
  }
  
  return(issues)
}

# Example usage
issues <- validate_data(mtcars, c("mpg", "hp", "nonexistent"))
print(issues)
```

### Performance Considerations

#### Large Datasets

``` r

# For large datasets, consider sampling
large_data_plot <- function(data, dep, sample_size = 1000) {
  if (nrow(data) > sample_size) {
    sampled_data <- data[sample(nrow(data), sample_size), ]
    message("Sampling ", sample_size, " rows from ", nrow(data), " total rows")
    data <- sampled_data
  }
  
  jjhistostats(data = data, dep = dep, grvar = NULL)$plot
}
```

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
