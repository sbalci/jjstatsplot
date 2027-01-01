# Linechart Function Documentation

## 1. Overview

- **Function**: `linechart`
- **Files**:
  - `jamovi/linechart.u.yaml` — UI
  - `jamovi/linechart.a.yaml` — Options
  - `R/linechart.b.R` — Backend
  - `jamovi/linechart.r.yaml` — Results
- **Summary**: Creates line charts for time series analysis and trend visualization in clinical research. Supports multiple groups, confidence intervals, trend lines, and statistical overlays for analyzing longitudinal data, treatment responses, and biomarker trends over time.

## 2. UI Controls → Options Map

| UI Control | Type | Label | Binds to Option | Defaults & Constraints | Visibility/Enable Rules |
|------------|------|-------|-----------------|------------------------|-------------------------|
| xvar | VariablesListBox | X-axis Variable (Time/Sequence) | xvar | maxItemCount: 1, suggested: [continuous, ordinal], permitted: [numeric, factor] (R `Date`/`POSIXct` values supported in the backend when called from R; jamovi text date columns arrive as categories, are spaced equally and get a one-way ANOVA instead of a trend; the slope for a `Date` X is per day, per second for `POSIXct`) | Always visible |
| yvar | VariablesListBox | Y-axis Variable (Outcome) | yvar | maxItemCount: 1, suggested: [continuous] | Always visible |
| groupby | VariablesListBox | Group By (Optional) | groupby | maxItemCount: 1, suggested: [nominal, ordinal] | Always visible |
| points | CheckBox | Individual data points | points | default: true | Always visible |
| smooth | CheckBox | Smooth trend lines | smooth | default: false | Always visible |
| confidence | CheckBox | Confidence intervals | confidence | default: false | Always visible |
| trendline | CheckBox | Linear trend analysis | trendline | default: false | Always visible |
| showRefline | CheckBox | Reference line | showRefline | default: false | Always visible |
| refline | TextBox | Reference value | refline | format: number, default: 0, min: -999999, max: 999999 | enable: (showRefline) |
| reflineLabel | TextBox | Reference label | reflineLabel | format: string, default: "Reference" | enable: (showRefline) |
| theme | ComboBox | Plot theme | theme | options: [jamovi, minimal, classic, publication], default: jamovi | Always visible |
| colorPalette | ComboBox | Color scheme | colorPalette | options: [default, colorblind, viridis, clinical], default: default | Always visible |
| title | TextBox | Plot title | title | format: string | Always visible |
| xlabel | TextBox | X-axis Label | xlabel | format: string | Always visible |
| ylabel | TextBox | Y-axis Label | ylabel | format: string | Always visible |
| width | TextBox | Plot width (pixels) | width | format: number, default: 800, min: 300, max: 1200 | Always visible |
| height | TextBox | Plot height (pixels) | height | format: number, default: 600, min: 300, max: 1000 | Always visible |

## 3. Options Reference (.a.yaml)

| Name | Type | Default | Description | Downstream Effects |
|------|------|---------|-------------|-------------------|
| **xvar** | Variable | None | X-axis variable (time/sequence) | Used for x-axis plotting, correlation calculations, data validation |
| **yvar** | Variable | None | Y-axis variable (continuous) | Used for y-axis plotting, statistical analysis, data validation |
| **groupby** | Variable | None | Grouping variable for multiple lines | Creates separate lines per group, affects colors, legend generation |
| **confidence** | Bool | false | Display confidence intervals | Adds confidence bands around lines |
| **trendline** | Bool | false | Add trend line analysis | Triggers correlation analysis, linear regression, adds trend lines |
| **points** | Bool | true | Show individual data points | Adds/removes point markers on lines |
| **smooth** | Bool | false | Apply smoothing to lines | Uses loess smoothing for curved lines |
| **showRefline** | Bool | false | Show the reference line | Gates `refline` / `reflineLabel` |
| **refline** | Number | 0 | Reference line value | Adds horizontal reference line at specified value when `showRefline` is true |
| **reflineLabel** | String | "Reference" | Label for reference line | Text annotation for reference line |
| **colorPalette** | List | "default" | Color scheme (`default`, `colorblind` Okabe-Ito, `viridis`, `clinical` Tableau 10) | Determines plot color palette |
| **theme** | List | "jamovi" | Overall visual theme (`jamovi`, `minimal`, `classic`, `publication`) | Controls plot appearance (grid, background, fonts) |
| **xlabel** | String | '' | Custom X-axis label | Overrides default variable name |
| **ylabel** | String | '' | Custom Y-axis label | Overrides default variable name |
| **title** | String | '' | Custom plot title | Overrides auto-generated title |
| **width** | Integer | 800 | Plot width in pixels | Controls image dimensions |
| **height** | Integer | 600 | Plot height in pixels | Controls image dimensions |

## 4. Backend Usage (.b.R)

### Key Option Usage Patterns:

**self$options$xvar & self$options$yvar**
- **Code Locations**: `.init()`, `.run()`, `.cleanData()`, `.calculateSummary()`, `.calculateCorrelation()`, `.plot()`
- **Logic Summary**: Core variables for plotting; validated for existence, type compatibility, and completeness
- **Result Population**: Affects all outputs - todo, summary, correlation, assumptions, plot

**self$options$groupby**
- **Code Locations**: `.cleanData()`, `.calculateSummary()`, `.addGroupingAndLines()`, `.plot()`
- **Logic Summary**: When present, creates grouped analysis with separate lines and colors per group
- **Result Population**: Updates summary table with group information, affects plot aesthetics

**self$options$trendline**
- **Code Locations**: `.run()`, `.calculateCorrelation()`, `.addTrendlines()`, `.populateAssumptions()`
- **Logic Summary**: Triggers trend statistics (Pearson r with Fisher-z CI, R², regression slope, copy-ready summary, Spearman rho; per-group trends when `groupby` is set; one-way ANOVA for a categorical X), adds regression lines to plot
- **Result Population**: Populates correlation table, assumptions HTML, adds trend overlays to plot

**self$options$confidence**
- **Code Locations**: `.addGroupingAndLines()`, `.plot()`
- **Logic Summary**: Numeric/date X: 95% CI band of the LOESS (`smooth`, series with ≥ 4 distinct X values) or linear fit via `geom_smooth(se = TRUE)`. Categorical X with repeated observations (and `smooth = FALSE`): pointwise mean ± 95% t-CI ribbon. Otherwise no band is drawn and an INFO notice explains why
- **Result Population**: Visual effect on plot only

**self$options$refline & self$options$reflineLabel**
- **Code Locations**: `.cleanData()`, `.addReferenceLines()`
- **Logic Summary**: Validates numeric value, adds horizontal reference line with label
- **Result Population**: Visual annotation on plot

**self$options$theme & self$options$colorPalette**
- **Code Locations**: `.plot()`, `.addLabelsAndTheme()`
- **Logic Summary**: Controls visual appearance through ggplot2 themes and color scales
- **Result Population**: Affects plot styling only

## 5. Results Definition (.r.yaml)

| Output ID | Type | Title | Visibility | Schema/Details |
|-----------|------|-------|------------|----------------|
| **todo** | Html | Instructions | `visible: false` in schema; shown by the backend for welcome/warnings | Welcome message, warnings, guidance |
| **naturalSummary** | Html | Summary | When `xvar` and `yvar` are set | Plain-language summary |
| **summary** | Table | Data Summary | When `xvar` and `yvar` are set | Columns: statistic (text), value (text) |
| **correlation** | Table | Correlation Analysis | When `xvar`, `yvar` set and `trendline=true` | Columns: measure (text), value, ci_lower, ci_upper, pvalue (number), interpretation (text) |
| **assumptions** | Html | Statistical Assumptions & Guidelines | When `xvar`, `yvar` set and `trendline=true` | HTML content with statistical test results |
| **plot** | Image | Line Chart: {yvar} by {xvar} | When `xvar` and `yvar` are set | 800x600 default, renderFun=".plot", `requiresData: true` |

### Population Entry Points:

- **todo**: `.showWelcomeMessage()`, `.checkDataQuality()`
- **naturalSummary**: `.generateNaturalSummary()`
- **summary**: rows scaffolded in `.init()`, filled by `.populateSummary()`
- **correlation**: four fixed rows scaffolded in `.init()`, filled by `.populateCorrelation()` when trendline=true
- **assumptions**: `.populateAssumptions()` with linearity and normality checks
- **plot**: `.plot()` re-reads `self$data` (`requiresData: true`) and builds the ggplot2 object; no data rows are stored in the image state

## 6. Data Flow Diagram (UI → Options → Backend → Results)

```mermaid
flowchart TD
  subgraph UI[.u.yaml]
    U1[xvar: X-axis Variable]
    U2[yvar: Y-axis Variable]
    U3[groupby: Group By]
    U4[trendline: Trend Analysis]
    U5[confidence: Confidence Intervals]
    U6[refline: Reference Line]
    U7[theme: Visual Theme]
  end

  subgraph A[.a.yaml Options]
    A1[xvar: Variable]
    A2[yvar: Variable]
    A3[groupby: Variable/NULL]
    A4[trendline: Bool=false]
    A5[confidence: Bool=false]
    A6[refline: Number/NULL]
    A7[theme: List=jamovi]
  end

  subgraph B[R/linechart.b.R]
    B1{{.checkDataQuality}}
    B2{{.cleanData}}
    B3{{.calculateSummary}}
    B4{{.calculateCorrelation}}
    B5{{.plot}}
    B6{{.populateAssumptions}}
  end

  subgraph RY[.r.yaml Outputs]
    R1[[todo: Instructions]]
    R2[[summary: Data Summary]]
    R3[[correlation: Correlation Analysis]]
    R4[[assumptions: Statistical Assumptions]]
    R5[[plot: Line Chart]]
  end

  U1 --> A1
  U2 --> A2
  U3 --> A3
  U4 --> A4
  U5 --> A5
  U6 --> A6
  U7 --> A7

  A1 --> B1
  A2 --> B1
  A3 --> B2
  A4 --> B4
  A5 --> B5
  A6 --> B5
  A7 --> B5

  B1 --> B2
  B2 --> B3
  B3 --> R2
  B4 --> R3
  B4 --> B6
  B5 --> R5
  B6 --> R4
  B1 --> R1
```

## 7. Execution Sequence (User Action → Results)

### User Input Flow
```mermaid
flowchart LR
  A[Select Variables] --> B[Set Analysis Options] --> C[Backend Processing] --> D[Display Results]
```

### Decision Logic
```mermaid
flowchart TD
  A[Check Prerequisites] -->|Valid Data| B[Clean & Validate]
  A -->|No Variables| C[Show Instructions]
  B -->|Numeric X| D[Enable Trend Analysis]
  B -->|Factor X| E[Disable Trend Analysis]
  D --> F[Calculate Correlations]
  E --> G[Generate Basic Plot]
  F --> G
  G --> H[Display Results]
```

### Result Processing
```mermaid
flowchart TD
  A[Data Validation] --> B[Summary Statistics]
  B --> C{Trendline Option?}
  C -->|Yes| D[Correlation Analysis]
  C -->|No| E[Skip Analysis]
  D --> F[Assumptions Check]
  F --> G[Generate Plot]
  E --> G
  G --> H[Apply Theme & Colors]
  H --> I[Add Reference Lines]
  I --> J[Display to User]
```

**Step-by-step execution flow:**

1. **User selects variables** → UI updates xvar, yvar, and optional groupby
2. **Backend validation** → Check for missing data, variable types, compatibility
3. **Data cleaning** → Remove NAs, convert types, validate ranges
4. **Summary calculation** → Compute n, mean, SD, range for selected variables
5. **Conditional analysis** → If trendline=true, calculate correlations and test assumptions
6. **Plot generation** → Build ggplot2 object with layers based on options
7. **Results population** → Update all result objects with computed values
8. **Display application** → Show visible results based on option states

## 8. Change Impact Guide

| Option | Impact When Changed | Common Pitfalls | Recommended Defaults |
|--------|-------------------|-----------------|---------------------|
| **xvar** | Recalculates all statistics, redraws plot | Points are joined in factor-level order (natural order for R character X); an INFO notice states the order | Use time/sequence variables |
| **yvar** | Recalculates all statistics, redraws plot | Must be numeric; factors will cause errors | Use continuous outcomes |
| **groupby** | Creates multiple lines, affects color palette | Too many groups (>8) creates cluttered plot | Limit to 2-4 groups |
| **trendline** | Triggers correlation analysis, adds computational overhead | Correlation/slope need a numeric or date X; a categorical X gets a one-way ANOVA instead | Enable for dose-response or time trends |
| **confidence** | Adds confidence bands, slight performance impact | May obscure data points | Enable for small samples |
| **refline** | Adds reference line (only when `showRefline` is on), no recalculation | Must be within Y-axis range to be visible | Use clinical thresholds |
| **theme** | Visual change only, instant update | Some themes may not print well | Use "jamovi" for screen, "publication" for papers |

## 9. Example Usage

### Example Dataset Requirements:
- **X variable**: Numeric or ordered factor (e.g., time points, visits, doses)
- **Y variable**: Numeric continuous (e.g., lab values, scores, measurements)
- **Group variable** (optional): Factor with 2-8 levels (e.g., treatment arms)

### Example Option Payload:
```yaml
xvar: visit_month
yvar: hemoglobin_level
groupby: treatment_group
confidence: true
trendline: true
showRefline: true
refline: 12.0
reflineLabel: "Normal Range Lower Limit"
theme: publication
colorPalette: clinical
title: "Hemoglobin Levels Over Time by Treatment"
```

### Expected Outputs:
- **Summary Table**: N=120, 6 time points, mean hemoglobin trends
- **Correlation Table**: Pearson r with 95% CI and p-value, R-squared, slope, copy-ready sentence, Spearman rho (illustrative values depend on the data)
- **Assumptions Panel**: Linearity and normality guidance for the trend statistics
- **Plot**: Publication-ready line chart with confidence bands and trend lines

## 10. Appendix (Schemas & Snippets)

### Summary Table Schema:
```yaml
columns:
  - name: statistic
    title: Statistic
    type: text
    values: ["Number of Observations", "Number of X-axis Points", "Number of Groups", "Group Names" (grouped only), "Y Mean", "Y Median", "Y Standard Deviation", "Y Range"]
  - name: value
    title: Value
    type: text
    format: character representation of numeric values
```

### Correlation Table Schema:
```yaml
columns:
  - name: measure
    title: Measure
    type: text
    values: ["Pearson Correlation", "R-squared (Effect Size)", "Regression Slope", "Copy-Ready Summary", "Spearman Correlation (Rank-based)", plus ANOVA / per-group / validity rows when applicable]
  - name: value
    title: Value
    type: number
  - name: ci_lower
    title: Lower
    type: number
  - name: ci_upper
    title: Upper
    type: number
  - name: pvalue
    title: p
    type: number
  - name: interpretation
    title: Interpretation
    type: text
    values: Clinical interpretation strings
```

### Key Code Bindings:

**Option Access Pattern:**
```r
# In .run() method
xvar <- self$options$xvar
yvar <- self$options$yvar
if (!is.null(self$options$groupby)) {
    # Handle grouped analysis
}
```

**Result Population Pattern:**
```r
# Populate summary table
summaryTable$addRow(rowKey = "n_obs", values = list(
    statistic = .("Number of Observations")))   # in .init(); value filled later

# Plot: requiresData: true, so the state is only a readiness flag
self$results$plot$setState(list(ready = TRUE))
```

**Visibility Control:**
```r
# In .r.yaml
visible: (trendline)  # Shows only when trendline option is true
```

---

*Generated documentation for the ClinicoPath jamovi module linechart function.*