# Lollipop Charts for Clinical Categorical Data Visualization

## Introduction to Lollipop Charts in Clinical Research

### What are Lollipop Charts?

Lollipop charts are a modern and effective visualization tool that
combines the clarity of bar charts with the elegance of dot plots. They
consist of **dots (circles) connected to a baseline by lines (stems)**,
creating a visual resemblance to lollipops. In clinical and pathological
research, lollipop charts excel at displaying categorical data with
emphasis on individual values, making them ideal for:

- **Patient-level visualizations**: Individual biomarker levels,
  treatment responses, or outcomes
- **Treatment comparisons**: Comparing efficacy across different
  therapeutic interventions
- **Quality metrics**: Displaying performance indicators across
  departments or time periods
- **Survey responses**: Visualizing satisfaction scores or assessment
  results
- **Ranking displays**: Showing ordered outcomes or performance measures

#### Key Advantages Over Traditional Charts

1.  **Reduced Visual Clutter**: Lower ink-to-data ratio compared to bar
    charts
2.  **Enhanced Focus**: Emphasizes individual data points rather than
    areas
3.  **Better for Sparse Data**: Ideal when categories have few
    observations
4.  **Professional Appearance**: Clean, modern aesthetic suitable for
    publications
5.  **Flexible Orientation**: Works well in both vertical and horizontal
    layouts
6.  **Highlighting Capability**: Easy to emphasize specific categories
    or outliers

### When to Use Lollipop Charts

#### Ideal Clinical Scenarios

- **Patient Timeline Analysis**: Days to response, progression-free
  survival, treatment duration
- **Biomarker Profiling**: Individual patient biomarker levels across a
  cohort
- **Treatment Response Visualization**: Response rates or efficacy
  scores by treatment type
- **Quality Improvement Dashboards**: Performance metrics across
  clinical departments
- **Survey and Assessment Results**: Patient satisfaction or clinical
  assessment scores
- **Diagnostic Test Performance**: Sensitivity, specificity, or accuracy
  across different tests

#### Data Requirements

- **Categorical Variable**: Patient IDs, treatment types, departments,
  or other groupings
- **Continuous Outcome**: Numeric values such as biomarker levels,
  scores, or measurements
- **Optional Highlighting**: Ability to emphasize specific categories or
  outliers
- **Minimum Data**: At least 2 categories for meaningful comparison

#### When NOT to Use Lollipop Charts

- **Time Series Data**: Use line charts instead for temporal trends
- **Proportional Data**: Use pie charts or stacked bars for
  part-to-whole relationships
- **Dense Categorical Data**: Consider bar charts for many categories
  with multiple series
- **Continuous vs. Continuous**: Use scatter plots for two continuous
  variables

## Statistical Background

### Descriptive Statistics in Lollipop Charts

#### Central Tendency Measures

[`lollipop()`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)
can draw one reference line, the overall **mean** (`showMean = TRUE`):

- **Mean**: $`\bar{x} = \frac{\sum_{i=1}^{n} x_i}{n}`$

When a category has several rows, `aggregation` decides what each
lollipop shows (`"mean"` by default, or `"median"`, `"sum"`, or `"none"`
for one lollipop per row). Stems start at `baseline` (default 0), and
`conditionalColor = TRUE` colours points above/below `colorThreshold`.

#### Variability Measures

Understanding the spread of data displayed:

- **Standard Deviation**:
  $`s = \sqrt{\frac{\sum_{i=1}^{n} (x_i - \bar{x})^2}{n-1}}`$
- **Interquartile Range (IQR)**: $`Q_3 - Q_1`$
- **Range**: $`\max(x) - \min(x)`$

#### Ranking and Sorting

Lollipop charts are particularly effective for displaying **ranked
data**:

- **Ascending Order**: Lowest to highest values
- **Descending Order**: Highest to lowest values\
- **Alphabetical Order**: Categorical ordering
- **Original Order**: Data order (`sortBy = "original"`); for a
  clinically meaningful custom order, set the factor levels before the
  analysis

### Comparative Analysis

#### Between-Group Comparisons

[`lollipop()`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)
is descriptive and runs no hypothesis tests. When comparing categories,
consider (with a separate analysis):

- **Effect Size**: Clinical significance of differences
- **Confidence Intervals**: Uncertainty around individual estimates
- **Statistical Tests**: ANOVA, Kruskal-Wallis, or appropriate tests
- **Multiple Comparisons**: Adjustments for multiple testing

#### Outlier Detection

Lollipop charts excel at highlighting **outliers**:

- **Statistical Outliers**: Values \> Q3 + 1.5×IQR or \< Q1 - 1.5×IQR
- **Clinical Outliers**: Values outside clinical reference ranges
- **Extreme Values**: Observations requiring clinical attention

## Getting Started with Lollipop Charts

### Basic Functionality

The
[`lollipop()`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)
function creates comprehensive lollipop charts with extensive
customization options:

\
[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``your_data``,`\
`  dep ``=`` ``"continuous_variable"``,      ``# Y-axis values`\
`  group ``=`` ``"categorical_variable"``,   ``# X-axis categories`\
`  highlight ``=`` ``NULL``,                  ``# required argument; NULL = no highlight`\
`  sortBy ``=`` ``"original"``,              ``# Sorting method`\
`  orientation ``=`` ``"vertical"``,         ``# Chart orientation`\
`  colorScheme ``=`` ``"default"``,          ``# Color palette`\
`  theme ``=`` ``"default"``                 ``# Overall appearance`\
`)`

### Essential Parameters

#### Core Variables

- **`dep`**: The continuous dependent variable (biomarker levels,
  scores, measurements)
- **`group`**: The categorical grouping variable (patients, treatments,
  departments)
- **`highlight`**: A level of `group` to emphasise; it is a required
  argument of the R function (pass `NULL` for none) and takes effect
  only with `useHighlight = TRUE`
- **`aggregation`**: How several rows per category are summarised
  (`"mean"` default, `"median"`, `"sum"`, `"none"`)

#### Sorting Options

- **`original`**: Maintains data order
- **`value_asc`**: Sorts by values (low to high)
- **`value_desc`**: Sorts by values (high to low)
- **`group_alpha`**: Alphabetical sorting by category

#### Orientation

- **`vertical`**: Traditional vertical lollipops (default)
- **`horizontal`**: Horizontal layout for long category names

## Loading and Preparing Clinical Data

### Dataset 1: Patient Biomarker Analysis

\
`# Load patient biomarker data`\
`# In practice, load your data using: load("path/to/your/data.RData")`\
\
`# Create sample biomarker data`\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``123``)`\
`biomarker_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  patient_id ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``"P"``, `[`sprintf`](https://rdrr.io/r/base/sprintf.html)`(``"%03d"``, ``1``:``20``)``)``,`\
`  biomarker_level ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(`\
`    `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``12``, mean ``=`` ``35``, sd ``=`` ``8``)``,    ``# Normal range patients`\
`    `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``5``, mean ``=`` ``65``, sd ``=`` ``12``)``,    ``# Elevated patients`\
`    `[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``3``, mean ``=`` ``95``, sd ``=`` ``15``)``     ``# High-risk patients`\
`  ``)``, ``1``)``,`\
`  risk_category ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(`\
`    `[`rep`](https://rdrr.io/r/base/rep.html)`(``"Low"``, ``12``)``,`\
`    `[`rep`](https://rdrr.io/r/base/rep.html)`(``"Medium"``, ``5``)``,`\
`    `[`rep`](https://rdrr.io/r/base/rep.html)`(``"High"``, ``3``)`\
`  ``)``,`\
`  age ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`rnorm`](https://rdrr.io/r/stats/Normal.html)`(``20``, mean ``=`` ``62``, sd ``=`` ``12``)``)``,`\
`  gender ``=`` `[`sample`](https://rdrr.io/r/base/sample.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Male"``, ``"Female"``)``, ``20``, replace ``=`` ``TRUE``)`\
`)`\
\
`# Ensure realistic ranges`\
`biomarker_data``$``biomarker_level`` ``<-`` `[`pmax`](https://rdrr.io/r/base/Extremes.html)`(`[`pmin`](https://rdrr.io/r/base/Extremes.html)`(``biomarker_data``$``biomarker_level``, ``150``)``, ``5``)`\
\
`# Display data summary`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== PATIENT BIOMARKER DATA SUMMARY ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Number of patients:"``, `[`nrow`](https://rdrr.io/r/base/nrow.html)`(``biomarker_data``)``, ``"\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Biomarker range:"``, `[`round`](https://rdrr.io/r/base/Round.html)`(`[`min`](https://rdrr.io/r/base/Extremes.html)`(``biomarker_data``$``biomarker_level``)``, ``1``)``, ``"-"``, `\
`    `[`round`](https://rdrr.io/r/base/Round.html)`(`[`max`](https://rdrr.io/r/base/Extremes.html)`(``biomarker_data``$``biomarker_level``)``, ``1``)``, ``"ng/mL\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Risk categories:\n"``)`\
[`table`](https://rdrr.io/r/base/table.html)`(``biomarker_data``$``risk_category``)`

### Dataset 2: Treatment Response Comparison

\
`# Create treatment response data`\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``456``)`\
`treatment_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  treatment ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Chemotherapy_A"``, ``"Chemotherapy_B"``, ``"Immunotherapy_C"``, `\
`                ``"Targeted_Therapy_D"``, ``"Combination_E"``, ``"Radiation_F"``)``,`\
`  response_score ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``45``, ``52``, ``78``, ``68``, ``82``, ``38``)``, ``1``)``,`\
`  efficacy ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Low"``, ``"Medium"``, ``"High"``, ``"High"``, ``"High"``, ``"Low"``)``,`\
`  cost_thousands ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``25``, ``30``, ``85``, ``120``, ``150``, ``15``)``,`\
`  side_effects ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Moderate"``, ``"Mild"``, ``"Moderate"``, ``"Severe"``, ``"Severe"``, ``"Mild"``)`\
`)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== TREATMENT RESPONSE DATA SUMMARY ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Number of treatments:"``, `[`nrow`](https://rdrr.io/r/base/nrow.html)`(``treatment_data``)``, ``"\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Response range:"``, `[`min`](https://rdrr.io/r/base/Extremes.html)`(``treatment_data``$``response_score``)``, ``"-"``, `\
`    `[`max`](https://rdrr.io/r/base/Extremes.html)`(``treatment_data``$``response_score``)``, ``"\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Efficacy distribution:\n"``)`\
[`table`](https://rdrr.io/r/base/table.html)`(``treatment_data``$``efficacy``)`

### Dataset 3: Patient Timeline Analysis

\
`# Create patient timeline data`\
[`set.seed`](https://rdrr.io/r/base/Random.html)`(``789``)`\
`timeline_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  patient_id ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``"Patient_"``, ``LETTERS``[``1``:``12``]``)``,`\
`  days_to_event ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``45``, ``120``, ``78``, ``200``, ``156``, ``89``, ``67``, ``134``, ``178``, ``92``, ``145``, ``103``)``)``,`\
`  event_type ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Response"``, ``"Progression"``, ``"Response"``, ``"Stable"``, ``"Progression"``, `\
`                 ``"Response"``, ``"Adverse_Event"``, ``"Stable"``, ``"Progression"``, ``"Response"``, `\
`                 ``"Stable"``, ``"Response"``)``,`\
`  treatment_arm ``=`` `[`rep`](https://rdrr.io/r/base/rep.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``"Control"``, ``"Experimental"``)``, ``6``)``,`\
`  disease_stage ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"II"``, ``"III"``, ``"I"``, ``"IV"``, ``"III"``, ``"II"``, ``"I"``, ``"III"``, ``"IV"``, ``"II"``, ``"III"``, ``"I"``)`\
`)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== PATIENT TIMELINE DATA SUMMARY ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Number of patients:"``, `[`nrow`](https://rdrr.io/r/base/nrow.html)`(``timeline_data``)``, ``"\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Days to event range:"``, `[`min`](https://rdrr.io/r/base/Extremes.html)`(``timeline_data``$``days_to_event``)``, ``"-"``, `\
`    `[`max`](https://rdrr.io/r/base/Extremes.html)`(``timeline_data``$``days_to_event``)``, ``"days\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Event types:\n"``)`\
[`table`](https://rdrr.io/r/base/table.html)`(``timeline_data``$``event_type``)`

## Basic Lollipop Chart Examples

### Example 1: Patient Biomarker Levels

\
`# Basic biomarker visualization`\
`biomarker_analysis`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``biomarker_data``,`\
`  dep ``=`` ``"biomarker_level"``,`\
`  group ``=`` ``"patient_id"``,`\
`  highlight ``=`` ``NULL``,`\
`  title ``=`` ``"Patient Biomarker Levels"``,`\
`  ylabel ``=`` ``"Biomarker Level (ng/mL)"``,`\
`  xlabel ``=`` ``"Patient ID"`\
`)`\
\
`# Display the chart`\
[`print`](https://rdrr.io/r/base/print.html)`(``biomarker_analysis``)`

#### Clinical Interpretation

- **Individual Assessment**: Each lollipop represents one patient’s
  biomarker level
- **Quick Identification**: Easily spot patients with elevated levels
  (\>60 ng/mL)
- **Clinical Thresholds**: Use `conditionalColor`/`colorThreshold` to
  colour values above a decision point, or `baseline` to start stems at
  it
- **Patient Communication**: Clear visualization for explaining results
  to patients

### Example 2: Treatment Response Comparison

\
`# Treatment response comparison`\
`treatment_analysis`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``treatment_data``,`\
`  dep ``=`` ``"response_score"``,`\
`  group ``=`` ``"treatment"``,`\
`  highlight ``=`` ``NULL``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  title ``=`` ``"Treatment Response Comparison"``,`\
`  ylabel ``=`` ``"Response Score (%)"``,`\
`  xlabel ``=`` ``"Treatment Type"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``treatment_analysis``)`

#### Clinical Insights

- **Ranking**: Treatments ordered by effectiveness (highest to lowest)
- **Comparative Efficacy**: Clear visual comparison of response rates
- **Treatment Selection**: Supports clinical decision-making
- **Performance Gaps**: Shows the size of differences; whether they are
  statistically significant needs a separate test (the chart runs none)

### Example 3: Patient Timeline Visualization

\
`# Patient timeline analysis`\
`timeline_analysis`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``timeline_data``,`\
`  dep ``=`` ``"days_to_event"``,`\
`  group ``=`` ``"patient_id"``,`\
`  highlight ``=`` ``NULL``,`\
`  showMean ``=`` ``TRUE``,`\
`  title ``=`` ``"Patient Timeline Analysis"``,`\
`  ylabel ``=`` ``"Days to Event"``,`\
`  xlabel ``=`` ``"Patient ID"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``timeline_analysis``)`

#### Clinical Applications

- **Follow-up Planning**: Identify patients with short time to events
- **Treatment Monitoring**: Track intervention effectiveness over time
- **Risk Stratification**: Patients with early events may need intensive
  follow-up
- **Resource Allocation**: Plan clinical resources based on event timing

> Patients without an event (e.g. “Stable”) contribute follow-up time,
> not time to an event (censored observations). A per-patient lollipop
> and its mean ignore censoring; use survival methods (Kaplan-Meier) to
> summarise time to event.

## Advanced Customization Options

### Sorting and Orientation

#### Sorting by Values (Ascending)

\
`# Sort biomarkers from lowest to highest`\
`biomarker_sorted_asc`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``biomarker_data``,`\
`  dep ``=`` ``"biomarker_level"``,`\
`  group ``=`` ``"patient_id"``,`\
`  highlight ``=`` ``NULL``,`\
`  sortBy ``=`` ``"value_asc"``,`\
`  title ``=`` ``"Biomarker Levels - Sorted Ascending"``,`\
`  ylabel ``=`` ``"Biomarker Level (ng/mL)"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``biomarker_sorted_asc``)`

#### Sorting by Values (Descending)

\
`# Sort treatments from highest to lowest response`\
`treatment_sorted_desc`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``treatment_data``,`\
`  dep ``=`` ``"response_score"``,`\
`  group ``=`` ``"treatment"``,`\
`  highlight ``=`` ``NULL``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  title ``=`` ``"Treatment Response - Ranked by Effectiveness"``,`\
`  ylabel ``=`` ``"Response Score (%)"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``treatment_sorted_desc``)`

#### Horizontal Orientation

\
`# Horizontal layout for long treatment names`\
`treatment_horizontal`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``treatment_data``,`\
`  dep ``=`` ``"response_score"``,`\
`  group ``=`` ``"treatment"``,`\
`  highlight ``=`` ``NULL``,`\
`  orientation ``=`` ``"horizontal"``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  title ``=`` ``"Treatment Response - Horizontal Layout"``,`\
`  xlabel ``=`` ``"Response Score (%)"``,`\
`  ylabel ``=`` ``"Treatment Type"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``treatment_horizontal``)`

### Color Schemes and Themes

#### Clinical Color Scheme

\
`# Professional clinical color scheme`\
`biomarker_clinical`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``biomarker_data``,`\
`  dep ``=`` ``"biomarker_level"``,`\
`  group ``=`` ``"patient_id"``,`\
`  highlight ``=`` ``NULL``,`\
`  colorScheme ``=`` ``"clinical"``,`\
`  theme ``=`` ``"publication"``,`\
`  title ``=`` ``"Biomarker Levels - Clinical Theme"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``biomarker_clinical``)`

#### Colorblind-Safe Palette

\
`# Colorblind-safe visualization`\
`treatment_colorblind`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``treatment_data``,`\
`  dep ``=`` ``"response_score"``,`\
`  group ``=`` ``"treatment"``,`\
`  highlight ``=`` ``NULL``,`\
`  colorScheme ``=`` ``"colorblind"``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  title ``=`` ``"Treatment Response - Colorblind Safe"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``treatment_colorblind``)`

#### Viridis Color Scheme

\
`# Viridis color scheme for continuous feel`\
`timeline_viridis`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``timeline_data``,`\
`  dep ``=`` ``"days_to_event"``,`\
`  group ``=`` ``"patient_id"``,`\
`  highlight ``=`` ``NULL``,`\
`  colorScheme ``=`` ``"viridis"``,`\
`  theme ``=`` ``"minimal"``,`\
`  title ``=`` ``"Patient Timeline - Viridis Theme"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``timeline_viridis``)`

## Highlighting and Emphasis

### Highlighting Specific Categories

#### Highlight High-Risk Patient

\
`# Highlight a specific patient`\
`biomarker_highlight`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``biomarker_data``,`\
`  dep ``=`` ``"biomarker_level"``,`\
`  group ``=`` ``"patient_id"``,`\
`  useHighlight ``=`` ``TRUE``,`\
`  highlight ``=`` ``"P003"``,  ``# Highlight patient P003`\
`  title ``=`` ``"Biomarker Levels - Patient P003 Highlighted"``,`\
`  ylabel ``=`` ``"Biomarker Level (ng/mL)"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``biomarker_highlight``)`

#### Highlight Best Treatment

\
`# Highlight the most effective treatment`\
`treatment_highlight`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``treatment_data``,`\
`  dep ``=`` ``"response_score"``,`\
`  group ``=`` ``"treatment"``,`\
`  useHighlight ``=`` ``TRUE``,`\
`  highlight ``=`` ``"Combination_E"``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  title ``=`` ``"Treatment Response - Best Treatment Highlighted"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``treatment_highlight``)`

### Value Labels and Reference Lines

#### Display Value Labels

\
`# Show exact values on lollipops`\
`biomarker_values`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``biomarker_data``,`\
`  dep ``=`` ``"biomarker_level"``,`\
`  group ``=`` ``"patient_id"``,`\
`  highlight ``=`` ``NULL``,`\
`  showValues ``=`` ``TRUE``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  title ``=`` ``"Biomarker Levels with Value Labels"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``biomarker_values``)`

#### Add Mean Reference Line

\
`# Add mean reference line`\
`treatment_mean`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``treatment_data``,`\
`  dep ``=`` ``"response_score"``,`\
`  group ``=`` ``"treatment"``,`\
`  highlight ``=`` ``NULL``,`\
`  showMean ``=`` ``TRUE``,`\
`  showValues ``=`` ``TRUE``,`\
`  title ``=`` ``"Treatment Response with Mean Reference"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``treatment_mean``)`

### Customizing Appearance

#### Point Size and Line Width

\
`# Customize point size and line width`\
`timeline_custom`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``timeline_data``,`\
`  dep ``=`` ``"days_to_event"``,`\
`  group ``=`` ``"patient_id"``,`\
`  highlight ``=`` ``NULL``,`\
`  pointSize ``=`` ``5``,`\
`  lineWidth ``=`` ``2``,`\
`  title ``=`` ``"Patient Timeline - Custom Appearance"``,`\
`  theme ``=`` ``"classic"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``timeline_custom``)`

#### Plot Dimensions

\
`# Custom plot dimensions`\
`biomarker_large`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``biomarker_data``,`\
`  dep ``=`` ``"biomarker_level"``,`\
`  group ``=`` ``"patient_id"``,`\
`  highlight ``=`` ``NULL``,`\
`  width ``=`` ``1000``,`\
`  height ``=`` ``700``,`\
`  title ``=`` ``"Biomarker Levels - Large Format"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``biomarker_large``)`

## Clinical Applications and Use Cases

### Use Case 1: Quality Metrics Dashboard

\
`# Create quality metrics data`\
`quality_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  metric ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Patient_Satisfaction"``, ``"Wait_Time"``, ``"Accuracy"``, ``"Efficiency"``, `\
`             ``"Safety_Score"``, ``"Readmission_Rate"``, ``"Mortality_Rate"``, ``"Infection_Rate"``)``,`\
`  value ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``8.5``, ``6.2``, ``9.1``, ``7.8``, ``8.9``, ``5.2``, ``3.1``, ``4.3``)``,`\
`  target ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``8.0``, ``7.0``, ``9.0``, ``8.0``, ``9.0``, ``5.0``, ``3.0``, ``4.0``)``,`\
`  department ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Nursing"``, ``"Admin"``, ``"Lab"``, ``"Surgery"``, ``"ICU"``, ``"Cardiology"``, ``"Oncology"``, ``"ICU"``)`\
`)`\
\
`# Quality metrics dashboard`\
`quality_dashboard`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``quality_data``,`\
`  dep ``=`` ``"value"``,`\
`  group ``=`` ``"metric"``,`\
`  highlight ``=`` ``NULL``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  showValues ``=`` ``TRUE``,`\
`  title ``=`` ``"Hospital Quality Metrics Dashboard"``,`\
`  ylabel ``=`` ``"Score / Rate"``,`\
`  xlabel ``=`` ``"Quality Metric"``,`\
`  theme ``=`` ``"publication"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``quality_dashboard``)`

#### Clinical Value

- **Performance Monitoring**: Track key hospital performance indicators
- **Benchmark Comparison**: Compare against targets or national averages
- **Priority Setting**: Identify areas needing improvement
- **Stakeholder Communication**: Clear visualization for hospital
  administration

### Use Case 2: Survey Response Analysis

\
`# Create survey data`\
`survey_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  question ``=`` `[`paste0`](https://rdrr.io/r/base/paste.html)`(``"Q"``, ``1``:``10``)``,`\
`  satisfaction_score ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``7.2``, ``8.1``, ``6.9``, ``8.7``, ``7.5``, ``8.3``, ``6.8``, ``7.9``, ``8.2``, ``7.1``)``,`\
`  category ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Service"``, ``"Care"``, ``"Environment"``, ``"Staff"``, ``"Communication"``, `\
`               ``"Wait_Time"``, ``"Comfort"``, ``"Information"``, ``"Respect"``, ``"Overall"``)``,`\
`  response_rate ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``89``, ``92``, ``87``, ``94``, ``91``, ``88``, ``85``, ``90``, ``93``, ``95``)`\
`)`\
\
`# Survey response visualization`\
`survey_analysis`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``survey_data``,`\
`  dep ``=`` ``"satisfaction_score"``,`\
`  group ``=`` ``"category"``,`\
`  highlight ``=`` ``NULL``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  orientation ``=`` ``"horizontal"``,`\
`  showValues ``=`` ``TRUE``,`\
`  showMean ``=`` ``TRUE``,`\
`  title ``=`` ``"Patient Satisfaction Survey Results"``,`\
`  xlabel ``=`` ``"Satisfaction Score (1-10)"``,`\
`  ylabel ``=`` ``"Survey Category"``,`\
`  colorScheme ``=`` ``"clinical"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``survey_analysis``)`

#### Clinical Applications

- **Patient Experience**: Monitor patient satisfaction across different
  aspects
- **Improvement Priorities**: Identify areas with lowest satisfaction
- **Trend Monitoring**: Track changes in satisfaction over time
- **Staff Feedback**: Provide specific feedback to different departments

### Use Case 3: Diagnostic Test Performance

\
`# Create diagnostic test data`\
`diagnostic_data`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  test ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Test_A"``, ``"Test_B"``, ``"Test_C"``, ``"Test_D"``, ``"Test_E"``, ``"Test_F"``)``,`\
`  sensitivity ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.89``, ``0.92``, ``0.78``, ``0.95``, ``0.83``, ``0.87``)``,`\
`  specificity ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.85``, ``0.88``, ``0.92``, ``0.82``, ``0.89``, ``0.84``)``,`\
`  accuracy ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.87``, ``0.90``, ``0.85``, ``0.88``, ``0.86``, ``0.85``)``,`\
`  cost ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``50``, ``120``, ``200``, ``300``, ``80``, ``150``)`\
`)`\
\
`# Diagnostic test sensitivity comparison`\
`diagnostic_sensitivity`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``diagnostic_data``,`\
`  dep ``=`` ``"sensitivity"``,`\
`  group ``=`` ``"test"``,`\
`  useHighlight ``=`` ``TRUE``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  showValues ``=`` ``TRUE``,`\
`  highlight ``=`` ``"Test_D"``,`\
`  title ``=`` ``"Diagnostic Test Sensitivity Comparison"``,`\
`  ylabel ``=`` ``"Sensitivity"``,`\
`  xlabel ``=`` ``"Diagnostic Test"``,`\
`  theme ``=`` ``"publication"`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``diagnostic_sensitivity``)`

#### Clinical Decision Support

- **Test Selection**: Compare diagnostic performance across tests
- **Cost-Effectiveness**: Balance performance with cost considerations
- **Clinical Guidelines**: Support evidence-based test selection
- **Quality Assurance**: Monitor test performance over time

## Statistical Integration and Analysis

### Descriptive Statistics

\
`# Calculate descriptive statistics for biomarker data`\
`biomarker_stats`` ``<-`` ``biomarker_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`summarise`](https://dplyr.tidyverse.org/reference/summarise.html)`(`\
`    n ``=`` `[`n`](https://dplyr.tidyverse.org/reference/context.html)`(``)``,`\
`    mean ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`mean`](https://rdrr.io/r/base/mean.html)`(``biomarker_level``)``, ``2``)``,`\
`    median ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`median`](https://rdrr.io/r/stats/median.html)`(``biomarker_level``)``, ``2``)``,`\
`    sd ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`sd`](https://rdrr.io/r/stats/sd.html)`(``biomarker_level``)``, ``2``)``,`\
`    min ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`min`](https://rdrr.io/r/base/Extremes.html)`(``biomarker_level``)``, ``2``)``,`\
`    max ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`max`](https://rdrr.io/r/base/Extremes.html)`(``biomarker_level``)``, ``2``)``,`\
`    q25 ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`quantile`](https://rdrr.io/r/stats/quantile.html)`(``biomarker_level``, ``0.25``)``, ``2``)``,`\
`    q75 ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`quantile`](https://rdrr.io/r/stats/quantile.html)`(``biomarker_level``, ``0.75``)``, ``2``)`\
`  ``)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== BIOMARKER DESCRIPTIVE STATISTICS ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Sample size:"``, ``biomarker_stats``$``n``, ``"\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Mean:"``, ``biomarker_stats``$``mean``, ``"ng/mL\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Median:"``, ``biomarker_stats``$``median``, ``"ng/mL\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Standard deviation:"``, ``biomarker_stats``$``sd``, ``"ng/mL\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Range:"``, ``biomarker_stats``$``min``, ``"-"``, ``biomarker_stats``$``max``, ``"ng/mL\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Interquartile range:"``, ``biomarker_stats``$``q25``, ``"-"``, ``biomarker_stats``$``q75``, ``"ng/mL\n"``)`

### Outlier Detection

\
`# Identify outliers in biomarker data`\
`Q1`` ``<-`` `[`quantile`](https://rdrr.io/r/stats/quantile.html)`(``biomarker_data``$``biomarker_level``, ``0.25``)`\
`Q3`` ``<-`` `[`quantile`](https://rdrr.io/r/stats/quantile.html)`(``biomarker_data``$``biomarker_level``, ``0.75``)`\
`IQR`` ``<-`` ``Q3`` ``-`` ``Q1`\
\
`lower_bound`` ``<-`` ``Q1`` ``-`` ``1.5`` ``*`` ``IQR`\
`upper_bound`` ``<-`` ``Q3`` ``+`` ``1.5`` ``*`` ``IQR`\
\
`outliers`` ``<-`` ``biomarker_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`filter`](https://dplyr.tidyverse.org/reference/filter.html)`(``biomarker_level`` ``<`` ``lower_bound`` ``|`` ``biomarker_level`` ``>`` ``upper_bound``)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== OUTLIER ANALYSIS ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Lower bound:"``, `[`round`](https://rdrr.io/r/base/Round.html)`(``lower_bound``, ``2``)``, ``"ng/mL\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Upper bound:"``, `[`round`](https://rdrr.io/r/base/Round.html)`(``upper_bound``, ``2``)``, ``"ng/mL\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Number of outliers:"``, `[`nrow`](https://rdrr.io/r/base/nrow.html)`(``outliers``)``, ``"\n"``)`\
\
`if`` ``(`[`nrow`](https://rdrr.io/r/base/nrow.html)`(``outliers``)`` ``>`` ``0``)`` ``{`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Outlier patients:\n"``)`\
`  `[`print`](https://rdrr.io/r/base/print.html)`(``outliers``[``, `[`c`](https://rdrr.io/r/base/c.html)`(``"patient_id"``, ``"biomarker_level"``, ``"risk_category"``)``]``)`\
`}`

### Comparative Analysis

\
`# Compare biomarker levels by risk category`\
`risk_comparison`` ``<-`` ``biomarker_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`group_by`](https://dplyr.tidyverse.org/reference/group_by.html)`(``risk_category``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`summarise`](https://dplyr.tidyverse.org/reference/summarise.html)`(`\
`    n ``=`` `[`n`](https://dplyr.tidyverse.org/reference/context.html)`(``)``,`\
`    mean ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`mean`](https://rdrr.io/r/base/mean.html)`(``biomarker_level``)``, ``2``)``,`\
`    median ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`median`](https://rdrr.io/r/stats/median.html)`(``biomarker_level``)``, ``2``)``,`\
`    sd ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(`[`sd`](https://rdrr.io/r/stats/sd.html)`(``biomarker_level``)``, ``2``)``,`\
`    .groups ``=`` ``'drop'`\
`  ``)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== BIOMARKER LEVELS BY RISK CATEGORY ===\n"``)`\
[`print`](https://rdrr.io/r/base/print.html)`(``risk_comparison``)`\
\
`# Statistical test for differences`\
`if`` ``(`[`requireNamespace`](https://rdrr.io/r/base/ns-load.html)`(``"stats"``, quietly ``=`` ``TRUE``)``)`` ``{`\
`  ``kruskal_test`` ``<-`` `[`kruskal.test`](https://rdrr.io/r/stats/kruskal.test.html)`(``biomarker_level`` ``~`` ``risk_category``, data ``=`` ``biomarker_data``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"\nKruskal-Wallis test for differences between risk categories:\n"``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Chi-square ="``, `[`round`](https://rdrr.io/r/base/Round.html)`(``kruskal_test``$``statistic``, ``3``)``, ``"\n"``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"p-value ="``, `[`round`](https://rdrr.io/r/base/Round.html)`(``kruskal_test``$``p.value``, ``6``)``, ``"\n"``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Interpretation:"``, `[`ifelse`](https://rdrr.io/r/base/ifelse.html)`(``kruskal_test``$``p.value`` ``<`` ``0.05``, `\
`                              ``"Significant differences between groups"``, `\
`                              ``"No statistically significant difference detected (not evidence that the groups are equal)"``)``, ``"\n"``)`\
`}`

## Advanced Features and Customization

### Comprehensive Feature Combination

\
`# Create a comprehensive example with all features`\
`comprehensive_analysis`` ``<-`` `[`lollipop`](https://www.serdarbalci.com/jjstatsplot/reference/lollipop.md)`(`\
`  data ``=`` ``treatment_data``,`\
`  dep ``=`` ``"response_score"``,`\
`  group ``=`` ``"treatment"``,`\
`  useHighlight ``=`` ``TRUE``,`\
`  highlight ``=`` ``"Combination_E"``,`\
`  sortBy ``=`` ``"value_desc"``,`\
`  orientation ``=`` ``"horizontal"``,`\
`  showValues ``=`` ``TRUE``,`\
`  showMean ``=`` ``TRUE``,`\
`  colorScheme ``=`` ``"clinical"``,`\
`  theme ``=`` ``"publication"``,`\
`  pointSize ``=`` ``4``,`\
`  lineWidth ``=`` ``1.5``,`\
`  xlabel ``=`` ``"Response Score (%)"``,`\
`  ylabel ``=`` ``"Treatment Type"``,`\
`  title ``=`` ``"Comprehensive Treatment Response Analysis"``,`\
`  width ``=`` ``1000``,`\
`  height ``=`` ``600`\
`)`\
\
[`print`](https://rdrr.io/r/base/print.html)`(``comprehensive_analysis``)`

### Multiple Dataset Comparison

\
`# Compare different aspects of the same treatments`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== TREATMENT COMPARISON ACROSS MULTIPLE METRICS ===\n"``)`\
\
`# Response score analysis`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"\n1. Response Score Analysis:\n"``)`\
`response_analysis`` ``<-`` ``treatment_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`select`](https://dplyr.tidyverse.org/reference/select.html)`(``treatment``, ``response_score``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`arrange`](https://dplyr.tidyverse.org/reference/arrange.html)`(`[`desc`](https://dplyr.tidyverse.org/reference/desc.html)`(``response_score``)``)`\
[`print`](https://rdrr.io/r/base/print.html)`(``response_analysis``)`\
\
`# Cost analysis`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"\n2. Cost Analysis:\n"``)`\
`cost_analysis`` ``<-`` ``treatment_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`select`](https://dplyr.tidyverse.org/reference/select.html)`(``treatment``, ``cost_thousands``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`arrange`](https://dplyr.tidyverse.org/reference/arrange.html)`(``cost_thousands``)`\
[`print`](https://rdrr.io/r/base/print.html)`(``cost_analysis``)`\
\
`# Cost-effectiveness ratio`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"\n3. Cost-Effectiveness Analysis:\n"``)`\
`cost_effectiveness`` ``<-`` ``treatment_data`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`mutate`](https://dplyr.tidyverse.org/reference/mutate.html)`(``cost_per_response ``=`` `[`round`](https://rdrr.io/r/base/Round.html)`(``cost_thousands`` ``/`` ``response_score`` ``*`` ``100``, ``2``)``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`select`](https://dplyr.tidyverse.org/reference/select.html)`(``treatment``, ``response_score``, ``cost_thousands``, ``cost_per_response``)`` `[`%>%`](https://www.serdarbalci.com/jjstatsplot/reference/pipe.md)\
`  `[`arrange`](https://dplyr.tidyverse.org/reference/arrange.html)`(``cost_per_response``)`\
[`print`](https://rdrr.io/r/base/print.html)`(``cost_effectiveness``)`

## Best Practices and Clinical Guidelines

### Data Preparation Guidelines

#### 1. Data Quality Assessment

\
`# Check data quality before visualization`\
`check_data_quality`` ``<-`` ``function``(``data``, ``dep_var``, ``group_var``)`` ``{`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== DATA QUALITY ASSESSMENT ===\n"``)`\
`  `\
`  ``# Check for missing values`\
`  ``missing_dep`` ``<-`` `[`sum`](https://rdrr.io/r/base/sum.html)`(`[`is.na`](https://rdrr.io/r/base/NA.html)`(``data``[[``dep_var``]``]``)``)`\
`  ``missing_group`` ``<-`` `[`sum`](https://rdrr.io/r/base/sum.html)`(`[`is.na`](https://rdrr.io/r/base/NA.html)`(``data``[[``group_var``]``]``)``)`\
`  `\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Missing values in dependent variable:"``, ``missing_dep``, ``"\n"``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Missing values in grouping variable:"``, ``missing_group``, ``"\n"``)`\
`  `\
`  ``# Check for duplicates`\
`  ``duplicates`` ``<-`` `[`sum`](https://rdrr.io/r/base/sum.html)`(`[`duplicated`](https://rdrr.io/r/base/duplicated.html)`(``data``[[``group_var``]``]``)``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Duplicate categories:"``, ``duplicates``, ``"\n"``)`\
`  `\
`  ``# Check data types`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Dependent variable type:"``, `[`class`](https://rdrr.io/r/base/class.html)`(``data``[[``dep_var``]``]``)``, ``"\n"``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Grouping variable type:"``, `[`class`](https://rdrr.io/r/base/class.html)`(``data``[[``group_var``]``]``)``, ``"\n"``)`\
`  `\
`  ``# Check ranges`\
`  ``if`` ``(`[`is.numeric`](https://rdrr.io/r/base/numeric.html)`(``data``[[``dep_var``]``]``)``)`` ``{`\
`    `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Value range:"``, `[`round`](https://rdrr.io/r/base/Round.html)`(`[`min`](https://rdrr.io/r/base/Extremes.html)`(``data``[[``dep_var``]``]``, na.rm ``=`` ``TRUE``)``, ``2``)``, ``"-"``, `\
`        `[`round`](https://rdrr.io/r/base/Round.html)`(`[`max`](https://rdrr.io/r/base/Extremes.html)`(``data``[[``dep_var``]``]``, na.rm ``=`` ``TRUE``)``, ``2``)``, ``"\n"``)`\
`  ``}`\
`  `\
`  ``# Check number of categories`\
`  ``n_categories`` ``<-`` `[`length`](https://rdrr.io/r/base/length.html)`(`[`unique`](https://rdrr.io/r/base/unique.html)`(``data``[[``group_var``]``]``)``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Number of categories:"``, ``n_categories``, ``"\n"``)`\
`  `\
`  ``if`` ``(``n_categories`` ``>`` ``50``)`` ``{`\
`    `[`cat`](https://rdrr.io/r/base/cat.html)`(``"WARNING: Many categories (>50) may result in cluttered visualization\n"``)`\
`  ``}`\
`}`\
\
`# Check biomarker data quality`\
`check_data_quality``(``biomarker_data``, ``"biomarker_level"``, ``"patient_id"``)`

#### 2. Clinical Reference Ranges

\
`# Define clinical reference ranges`\
`clinical_ranges`` ``<-`` `[`list`](https://rdrr.io/r/base/list.html)`(`\
`  biomarker ``=`` `[`list`](https://rdrr.io/r/base/list.html)`(`\
`    normal ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0``, ``40``)``,`\
`    elevated ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``40``, ``70``)``,`\
`    high ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``70``, ``150``)`\
`  ``)``,`\
`  response ``=`` `[`list`](https://rdrr.io/r/base/list.html)`(`\
`    poor ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``0``, ``30``)``,`\
`    moderate ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``30``, ``60``)``,`\
`    good ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``60``, ``100``)`\
`  ``)`\
`)`\
\
`# Function to categorize values`\
`categorize_biomarker`` ``<-`` ``function``(``value``)`` ``{`\
`  ``if`` ``(``value`` ``<=`` ``40``)`` `[`return`](https://rdrr.io/r/base/function.html)`(``"Normal"``)`\
`  ``if`` ``(``value`` ``<=`` ``70``)`` `[`return`](https://rdrr.io/r/base/function.html)`(``"Elevated"``)`\
`  `[`return`](https://rdrr.io/r/base/function.html)`(``"High"``)`\
`}`\
\
`# Apply clinical categorization`\
`biomarker_data``$``clinical_category`` ``<-`` `[`sapply`](https://rdrr.io/r/base/lapply.html)`(``biomarker_data``$``biomarker_level``, ``categorize_biomarker``)`\
\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== CLINICAL CATEGORIZATION ===\n"``)`\
[`table`](https://rdrr.io/r/base/table.html)`(``biomarker_data``$``clinical_category``)`

### Visualization Best Practices

#### 1. Color Usage Guidelines

\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== COLOR USAGE GUIDELINES ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"1. Use colorblind-safe palettes for publications\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"2. Limit to 6-8 colors maximum for clarity\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"3. Use highlighting sparingly for emphasis\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"4. Consider cultural color associations (red = danger, green = safe)\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"5. Maintain consistency across related charts\n"``)`

#### 2. Chart Layout Recommendations

\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== CHART LAYOUT RECOMMENDATIONS ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"1. Use horizontal orientation for long category names\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"2. Sort by value for ranking displays\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"3. Include value labels for precise communication\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"4. Add reference lines for clinical thresholds\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"5. Use appropriate aspect ratios (width:height)\n"``)`

#### 3. Statistical Annotation

\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== STATISTICAL ANNOTATION GUIDELINES ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"1. Include sample sizes when relevant\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"2. Add confidence intervals for estimates\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"3. Note statistical significance levels\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"4. Provide effect size measures\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"5. Include relevant clinical thresholds\n"``)`

## Clinical Interpretation and Communication

### Interpretation Framework

#### 1. Visual Pattern Recognition

\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== VISUAL PATTERN RECOGNITION ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"1. Outliers: Points far from the group\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"2. Clusters: Groups of similar values\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"3. Trends: Gradual increases or decreases\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"4. Gaps: Missing values or ranges\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"5. Skewness: Asymmetric distributions\n"``)`

#### 2. Clinical Significance Assessment

\
`# Assess clinical significance of biomarker levels`\
`assess_clinical_significance`` ``<-`` ``function``(``data``, ``threshold`` ``=`` ``60``)`` ``{`\
`  ``high_risk`` ``<-`` `[`sum`](https://rdrr.io/r/base/sum.html)`(``data``$``biomarker_level`` ``>`` ``threshold``)`\
`  ``total`` ``<-`` `[`nrow`](https://rdrr.io/r/base/nrow.html)`(``data``)`\
`  ``percentage`` ``<-`` `[`round`](https://rdrr.io/r/base/Round.html)`(``high_risk`` ``/`` ``total`` ``*`` ``100``, ``1``)`\
`  `\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== CLINICAL SIGNIFICANCE ASSESSMENT ===\n"``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Patients above threshold ("``, ``threshold``, ``" ng/mL):"``, ``high_risk``, ``"/"``, ``total``, ``" ("``, ``percentage``, ``"%)\n"``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Clinical interpretation:"``, `\
`      ``if`` ``(``percentage`` ``>`` ``30``)`` ``"High proportion of at-risk patients"`` `\
`      ``else`` ``if`` ``(``percentage`` ``>`` ``10``)`` ``"Moderate proportion of at-risk patients"`\
`      ``else`` ``"Low proportion of at-risk patients"``, ``"\n"``)`\
`}`\
\
`assess_clinical_significance``(``biomarker_data``)`

### Communication Strategies

#### 1. For Clinical Colleagues

\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== COMMUNICATION FOR CLINICAL COLLEAGUES ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"1. Focus on clinical significance over statistical significance\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"2. Use familiar clinical terminology and units\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"3. Highlight actionable findings\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"4. Provide clear recommendations\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"5. Include confidence intervals and limitations\n"``)`

#### 2. For Patients and Families

\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== COMMUNICATION FOR PATIENTS AND FAMILIES ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"1. Use simple, non-technical language\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"2. Focus on individual patient results\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"3. Explain what normal ranges mean\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"4. Provide reassurance and context\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"5. Offer clear next steps\n"``)`

#### 3. For Administrators and Stakeholders

\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== COMMUNICATION FOR ADMINISTRATORS ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"1. Emphasize quality metrics and outcomes\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"2. Include cost-effectiveness considerations\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"3. Provide benchmarking data\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"4. Highlight improvement opportunities\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"5. Quantify potential impacts\n"``)`

## Troubleshooting and Common Issues

### Common Error Messages

#### 1. Data-Related Errors

\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== COMMON DATA-RELATED ERRORS ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"1. 'Variable not found': Check variable names and spelling\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"2. 'Dependent variable must be numeric': Ensure numeric data type\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"3. 'At least 2 observations required': Check for sufficient data\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"4. 'No complete cases found': Address missing values\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"5. 'Grouping variable must have at least 2 categories': Check group variable\n"``)`

#### 2. Visualization Issues

\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== COMMON VISUALIZATION ISSUES ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"1. Overlapping labels: Use horizontal orientation or smaller font\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"2. Too many categories: Consider grouping or filtering\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"3. Unclear patterns: Try different sorting or highlighting\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"4. Poor color contrast: Use colorblind-safe palettes\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"5. Inappropriate scale: Check for outliers or transform data\n"``)`

### Performance Optimization

#### 1. Large Dataset Handling

\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"=== PERFORMANCE OPTIMIZATION TIPS ===\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"1. Filter data before visualization for large datasets\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"2. Use sampling for exploratory analysis\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"3. Consider aggregation for many categories\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"4. Optimize plot dimensions for intended use\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"5. Use appropriate file formats for different purposes\n"``)`

## Summary and Conclusions

### Key Takeaways

#### 1. When to Use Lollipop Charts

- **Individual emphasis**: When highlighting individual data points is
  important
- **Categorical comparisons**: Comparing values across categories or
  groups
- **Sparse data**: When data points are few or widely spaced
- **Professional appearance**: For publications and presentations
- **Ranking displays**: When ordering is important

#### 2. Clinical Applications

- **Patient-level analysis**: Individual biomarker levels, outcomes,
  timelines
- **Treatment comparisons**: Efficacy, safety, cost-effectiveness
- **Quality metrics**: Performance indicators, satisfaction scores
- **Survey results**: Patient feedback, staff assessments
- **Diagnostic performance**: Test characteristics, accuracy measures

#### 3. Best Practices

- **Data quality**: Ensure clean, complete data before visualization
- **Clinical context**: Use appropriate reference ranges and thresholds
- **Clear communication**: Tailor visualizations to your audience
- **Statistical rigor**: Include appropriate statistical measures
- **Accessibility**: Use colorblind-safe palettes and clear labeling

### Future Directions

#### 1. Advanced Features

- **Interactive elements**: Hover information, clickable points
- **Animation**: Showing changes over time
- **Faceting**: Multiple panels for subgroup analysis
- **Statistical overlays**: Confidence intervals, significance tests
- **Export options**: Various formats for different uses

#### 2. Integration Opportunities

- **Electronic health records**: Direct data import and visualization
- **Clinical decision support**: Real-time analysis and alerts
- **Quality improvement**: Continuous monitoring and feedback
- **Research applications**: Publication-ready figures
- **Patient engagement**: Personalized health visualizations

### Resources and References

#### 1. Statistical Methods

- Descriptive statistics and data visualization principles
- Outlier detection and robust statistics
- Comparative analysis methods
- Clinical reference ranges and thresholds

#### 2. Clinical Guidelines

- Quality metric standards
- Patient safety indicators
- Treatment effectiveness measures
- Biomarker interpretation guidelines

#### 3. Technical Documentation

- R documentation and package information
- ggplot2 visualization principles
- Color theory and accessibility
- Statistical computing resources

------------------------------------------------------------------------

*This comprehensive guide provides a thorough introduction to lollipop
charts in clinical research. For additional support, consult the package
documentation or contact the development team.*
