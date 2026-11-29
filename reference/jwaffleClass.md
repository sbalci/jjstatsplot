# Waffle Charts for Categorical Data Visualization

Creates professional waffle charts (square pie charts) to visualize
categorical distributions using a grid of colored squares. Each square
represents a fixed proportion of the total, making it ideal for showing
parts-of-whole relationships in clinical and pathological data.

## Value

A jamovi analysis object with waffle chart visualization, optional
summary, and optional methodology explanation

## Details

**Data Requirements:**

- Categorical grouping variable (factor, character, or logical)

- Minimum 30 cases is a common rule of thumb for stable proportions

- 2-5 categories optimal for visual clarity (\>10 categories may be
  cluttered)

- In jamovi / `jwaffleClass`, `haven_labelled` vectors are automatically
  converted to factors; R wrapper callers should pre-convert with
  [`haven::as_factor()`](https://forcats.tidyverse.org/reference/as_factor.html)
  so value labels are preserved before `jmvcore` factor coercion

**How Waffle Charts Work:** A waffle chart uses a grid of colored
squares (default 10x10 = 100 squares) where each square represents 1% of
the total sample (apportioned via the Hamilton largest-remainder method
so squares always sum to 100 per panel).

**Clinical Applications:**

- **Disease Classification:** Show distribution of tumor grades, cancer
  stages, or pathological subtypes

- **Treatment Outcomes:** Display response rates (complete/partial/no
  response) across patient cohorts

- **Demographic Analysis:** Present patient characteristics, risk
  factors, or comorbidity patterns

- **Quality Metrics:** Visualize compliance rates, diagnostic accuracy,
  or safety outcomes

**Advantages over Other Charts:**

- More intuitive than pie charts for showing proportions

- Each square = 1% makes percentages immediately clear

- Works best with 2-5 categories; prefer a horizontal bar chart when
  there are many categories or precise comparison is required

- Effective for presentations and publications

- Faceting enables subgroup comparisons

**Statistical Considerations:**

- Rule of thumb: most effective with n\>=30; smaller samples show
  unstable proportions, and at n\<100 each case spans multiple squares

- Works best when no single category overwhelms the display (\>80%)

- Each square represents 1% of the panel total (exact Hamilton
  apportionment)

- Categories with \<5 cases may be statistically unreliable

- Chi-square or Fisher exact tests can evaluate proportion differences
  between groups

## Performance Optimization

The function implements sophisticated caching:

- Data aggregation cached based on variable selection and data content

- Color palettes cached separately to minimize recomputation

- Plot state management prevents unnecessary regeneration

- Automatic width scaling for faceted plots

## Clinical Validation

The function performs comprehensive data quality checks:

- Validates categorical data types (with automatic labelled data
  conversion)

- Detects single-category data (requires multiple categories)

- Warns about many categories (\>10 may need grouping)

- Alerts to small samples (\<30 cases)

- Identifies rare categories (\<5 cases)

- Checks for negative count values (must be non-negative)

## References

Rudis, B., & Gandy, D. (2023). waffle: Create Waffle Chart
Visualizations. R package version 1.0.2.
https://doi.org/10.32614/CRAN.package.waffle

## See also

[`geom_waffle`](https://rdrr.io/pkg/waffle/man/geom_waffle.html) for the
underlying waffle geom

## Super classes

[`jmvcore::Analysis`](https://rdrr.io/pkg/jmvcore/man/Analysis.html) -\>
`jwaffleBase` -\> `jwaffleClass`

## Methods

### Public methods

- [`jwaffleClass$asSource()`](#method-jwaffleClass-asSource)

- [`jwaffleClass$clone()`](#method-jwaffleClass-clone)

Inherited methods

- [`jmvcore::Analysis$.createImage()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.createImage)
- [`jmvcore::Analysis$.createImages()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.createImages)
- [`jmvcore::Analysis$.createPlotObject()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.createPlotObject)
- [`jmvcore::Analysis$.getSessionTemp()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.getSessionTemp)
- [`jmvcore::Analysis$.load()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.load)
- [`jmvcore::Analysis$.render()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.render)
- [`jmvcore::Analysis$.save()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.save)
- [`jmvcore::Analysis$.savePart()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.savePart)
- [`jmvcore::Analysis$.setCheckpoint()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setCheckpoint)
- [`jmvcore::Analysis$.setParent()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setParent)
- [`jmvcore::Analysis$.setReadDatasetHeaderSource()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setReadDatasetHeaderSource)
- [`jmvcore::Analysis$.setReadDatasetSource()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setReadDatasetSource)
- [`jmvcore::Analysis$.setResourcesPathSource()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setResourcesPathSource)
- [`jmvcore::Analysis$.setStatePathSource()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-.setStatePathSource)
- [`jmvcore::Analysis$addAddon()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-addAddon)
- [`jmvcore::Analysis$asProtoBuf()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-asProtoBuf)
- [`jmvcore::Analysis$check()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-check)
- [`jmvcore::Analysis$init()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-init)
- [`jmvcore::Analysis$optionsChangedHandler()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-optionsChangedHandler)
- [`jmvcore::Analysis$postInit()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-postInit)
- [`jmvcore::Analysis$print()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-print)
- [`jmvcore::Analysis$readDataset()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-readDataset)
- [`jmvcore::Analysis$run()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-run)
- [`jmvcore::Analysis$serialize()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-serialize)
- [`jmvcore::Analysis$setError()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-setError)
- [`jmvcore::Analysis$setStatus()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-setStatus)
- [`jmvcore::Analysis$translate()`](https://rdrr.io/pkg/jmvcore/man/Analysis.html#method-translate)
- `jwaffleBase$initialize()`

------------------------------------------------------------------------

### `jwaffleClass$asSource()`

Generate R source code for jwaffle analysis

#### Usage

    jwaffleClass$asSource()

#### Returns

Character string with R syntax for reproducible analysis

------------------------------------------------------------------------

### `jwaffleClass$clone()`

The objects of this class are cloneable with this method.

#### Usage

    jwaffleClass$clone(deep = FALSE)

#### Arguments

- `deep`:

  Whether to make a deep clone.

## Examples

``` r
if (FALSE) { # \dontrun{
# Basic tumor grade distribution
jwaffle(
    data = pathology_data,
    groups = "TumorGrade",
    color_palette = "colorblind",
    show_legend = TRUE,
    showSummaries = TRUE
)

# Treatment response by cohort with faceting
jwaffle(
    data = clinical_data,
    groups = "Response",
    facet = "TreatmentArm",
    color_palette = "professional",
    mytitle = "Treatment Response Rates by Arm",
    showSummaries = TRUE
)

# Weighted risk distribution
jwaffle(
    data = aggregated_data,
    groups = "RiskCategory",
    counts = "PatientCount",
    color_palette = "presentation",
    legendtitle = "Risk Level"
)
} # }
```
