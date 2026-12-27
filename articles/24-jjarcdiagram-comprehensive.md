# Network Visualization with jjarcdiagram

## Reading the result

**Check the weight interpretation.** Shortest paths use lengths within
each connected component. An isolated transfer network cannot create a
new path through the original network. A change in network size can
still affect a normalized score.

## Introduction

The
[`jjarcdiagram()`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)
function in jjstatsplot provides elegant network visualization using arc
diagrams. Arc diagrams are particularly effective for displaying
hierarchical relationships, sequential connections, and network
structures with minimal visual clutter.

### Key Features

- **Multiple Network Types**: Social networks, organizational
  hierarchies, gene regulation, supply chains
- **Flexible Layouts**: Horizontal and vertical arrangements
- **Dynamic Sizing**: Nodes sized on a log scale by weighted strength
  (Strength mode with a weight variable) or by unweighted connection
  count (no weights, or Distance mode), or at a fixed size
- **Group Coloring**: Automatic color assignment based on categorical
  variables
- **Weight Visualization**: With `arcWidth = "weight"`, arc widths are
  linearly rescaled from the edge weights into a fixed width range (not
  strictly proportional); in distance mode the rescaling uses 1/weight,
  so shorter distances draw thicker arcs
- **Network Analytics**: Optional network statistics (density,
  connectivity, degree/strength and betweenness centrality)
- **Customization**: Styling and layout options

The first examples use a synthetic edge list. Later examples load
teaching datasets that ship with jjstatsplot.

## Loading Required Libraries and Data

``` r

library(jjstatsplot)

arcDiagram <- data.frame(
  source = c("A", "A", "B", "C", "D", "E"),
  target = c("B", "C", "D", "D", "E", "F"),
  weight = c(4, 2, 3, 5, 1, 2),
  group = c("Blue", "Blue", "Blue", "Orange", "Orange", "Orange")
)

# Preview the data structure
str(arcDiagram)
head(arcDiagram)
```

## Data Requirements

The jjarcdiagram function works with edge list data representing network
connections:

### Required Variables:

- **Source Node**: Starting point of connections (factor or character)
- **Target Node**: Endpoint of connections (factor or character)

### Optional Variables:

- **Edge Weight**: Numeric values representing strength or distance
- **Node Groups**: Categorical variable for color coding nodes

### Data Format:

- Each row represents one edge/connection
- Source and target can be any identifiers (names, IDs, etc.)
- Weights should be non-negative numeric values; zero-weight edges are
  drawn but excluded from shortest-path betweenness
- Self-loops (source = target) are removed before plotting and
  statistics
- Groups can be any categorical variable

## Follow a transfer through the workflow

Open **Workflow transfer network** in the jamovi Data Library. The two
diagrams use *Source*, *Target* and *Transfers* as directed links
weighted by strength. There are 12 links among seven stations and 134
moves. A specimen can move several times. The 24 transfers from Intake
to Grossing give that link a path cost of 1/24. Review has seven
incident directed links (degree). Their weights add to 61 transfers
(strength). A workflow can rank first in strength with just two busy
links while a different workflow leads in degree. Opposite directions
between the same stations count as distinct directed links.

Compare the first diagram with the second, which uses fixed node sizes
and alphabetical order. Density stays at 12/42, about 0.286. A shortest
path under reciprocal transfer counts describes network structure. It
cannot establish which station delays a specimen.

## Basic Arc Diagram

### Simple Network Visualization

``` r

# Basic arc diagram without weights or groups
jjarcdiagram(
  data = arcDiagram,
  source = "source",
  target = "target",
  showNodes = TRUE,
  horizontal = TRUE,
  plotTitle = "Basic Network Structure",
  group = NULL,
  weight = NULL
)
```

### Network with Edge Weights

``` r

# Arc diagram with edge weights
jjarcdiagram(
  data = arcDiagram,
  source = "source",
  target = "target",
  weight = "weight",
  arcWidth = "weight",
  showNodes = TRUE,
  plotTitle = "Weighted Network Connections",
  group = NULL
)
```

### Network with Group Colors

``` r

# Arc diagram with group-based coloring
jjarcdiagram(
  data = arcDiagram,
  source = "source",
  target = "target",
  weight = "weight",
  group = "group",
  colorByGroup = TRUE,
  showLegend = TRUE,
  showStats = TRUE,
  plotTitle = "Network with Group-Based Coloring"
)
```

## Advanced Network Datasets

These examples load teaching datasets that ship with jjstatsplot.

### Social Network Analysis

``` r

# Load social network test data
data("jjarcdiagram_social_network", package = "jjstatsplot")

# Preview the social network data
str(social_network_data)
head(social_network_data)

# Create social network visualization
jjarcdiagram(
  data = social_network_data,
  source = "source",
  target = "target", 
  weight = "weight",
  group = "group",
  colorByGroup = TRUE,
  showLegend = TRUE,
  nodeSize = "degree",
  sortNodes = "degree",
  sortDecreasing = TRUE,
  showStats = TRUE,
  plotTitle = "Social Network Analysis - Relationship Strength"
)
```

### Academic Collaboration Network

``` r

# Load academic collaboration data
data("jjarcdiagram_academic_network", package = "jjstatsplot")

# Preview the academic network data
str(academic_network_data)
head(academic_network_data)

# Create academic collaboration visualization
jjarcdiagram(
  data = academic_network_data,
  source = "author1",
  target = "author2",
  weight = "publications",
  group = "department",
  colorByGroup = TRUE,
  showLegend = TRUE,
  nodeSize = "degree",
  arcWidth = "weight",
  sortNodes = "group",
  showStats = TRUE,
  plotTitle = "Academic Collaboration Network by Department"
)
```

### Organizational Hierarchy

``` r

# Load organizational hierarchy data
data("jjarcdiagram_org_hierarchy", package = "jjstatsplot")

# Preview the organizational data
str(org_hierarchy_data)
head(org_hierarchy_data)

# Create organizational hierarchy visualization
jjarcdiagram(
  data = org_hierarchy_data,
  source = "employee",
  target = "reports_to",
  weight = "relationship_strength",
  group = "department",
  colorByGroup = TRUE,
  showLegend = TRUE,
  directed = TRUE,
  sortNodes = "group",
  nodeSize = "degree",
  horizontal = FALSE,
  showStats = TRUE,
  plotTitle = "Organizational Reporting Structure"
)
```

### Gene Regulatory Network

``` r

# Load gene regulatory network data
data("jjarcdiagram_gene_network", package = "jjstatsplot")
# The object is named jjarcdiagram_gene_network; keep a short alias
gene_network_data <- jjarcdiagram_gene_network

# Preview the gene network data
str(gene_network_data)
head(gene_network_data)

# Create gene regulatory network visualization
jjarcdiagram(
  data = gene_network_data,
  source = "source",
  target = "target",
  weight = "weight",
  group = "pathway",
  colorByGroup = TRUE,
  showLegend = TRUE,
  nodeSize = "degree",
  arcWidth = "weight",
  sortNodes = "degree",
  sortDecreasing = TRUE,
  showStats = TRUE,
  plotTitle = "Gene Regulatory Network by Pathway"
)
```

### Supply Chain Network

``` r

# Load supply chain data
data("jjarcdiagram_supply_chain", package = "jjstatsplot")

# Preview the supply chain data
str(supply_chain_data)
head(supply_chain_data)

# Create supply chain visualization
jjarcdiagram(
  data = supply_chain_data,
  source = "supplier",
  target = "customer",
  weight = "volume",
  group = "industry",
  colorByGroup = TRUE,
  showLegend = TRUE,
  nodeSize = "degree",
  arcWidth = "weight",
  sortNodes = "group",
  horizontal = TRUE,
  showStats = TRUE,
  plotTitle = "Supply Chain Network by Industry"
)
```

## Layout and Styling Options

### Horizontal vs Vertical Layouts

``` r

# Load the simple weighted network (object: simple_weighted_network)
data("jjarcdiagram_simple_weighted", package = "jjstatsplot")

# Horizontal layout
jjarcdiagram(
  data = simple_weighted_network,
  source = "from_node",
  target = "to_node",
  weight = "connection_weight",
  horizontal = TRUE,
  showNodes = TRUE,
  plotTitle = "Horizontal Arc Diagram"
)

# Vertical layout
jjarcdiagram(
  data = simple_weighted_network,
  source = "from_node",
  target = "to_node",
  weight = "connection_weight",
  horizontal = FALSE,
  showNodes = TRUE,
  plotTitle = "Vertical Arc Diagram"
)
```

### Node Sizing Options

``` r

# Fixed node size
jjarcdiagram(
  data = academic_network_data,
  source = "author1",
  target = "author2",
  weight = "publications",
  group = "department",
  nodeSize = "fixed",
  nodeSizeValue = 3,
  colorByGroup = TRUE,
  plotTitle = "Fixed Node Sizes"
)

# Degree-based node sizing
jjarcdiagram(
  data = academic_network_data,
  source = "author1",
  target = "author2",
  weight = "publications",
  group = "department",
  nodeSize = "degree",
  colorByGroup = TRUE,
  plotTitle = "Degree-Based Node Sizing"
)
```

### Arc Width Customization

``` r

# Fixed arc width
jjarcdiagram(
  data = supply_chain_data,
  source = "supplier",
  target = "customer",
  weight = "volume",
  arcWidth = "fixed",
  arcWidthValue = 2,
  plotTitle = "Fixed Arc Width"
)

# Weight-scaled arc width (linearly rescaled, not proportional)
jjarcdiagram(
  data = supply_chain_data,
  source = "supplier",
  target = "customer",
  weight = "volume",
  arcWidth = "weight",
  arcWidthValue = 3,
  plotTitle = "Weight-Proportional Arc Width"
)
```

### Arc Transparency Effects

``` r

# Test different transparency levels
transparency_levels <- c(0.2, 0.5, 0.8)

for(alpha in transparency_levels) {
  cat("\n=== Arc Transparency:", alpha, "===\n")
  result <- jjarcdiagram(
    data = social_network_data,
    source = "source",
    target = "target",
    weight = "weight",
    group = "group",
    arcTransparency = alpha,
    colorByGroup = TRUE,
    plotTitle = paste("Arc Transparency =", alpha)
  )
}
```

## Node Sorting and Ordering

### Sorting by Different Criteria

``` r

# Sort by node names
jjarcdiagram(
  data = gene_network_data,
  source = "source",
  target = "target",
  weight = "weight",
  group = "pathway",
  sortNodes = "name",
  colorByGroup = TRUE,
  plotTitle = "Sorted by Node Names"
)

# Sort by degree centrality
jjarcdiagram(
  data = gene_network_data,
  source = "source",
  target = "target",
  weight = "weight",
  group = "pathway",
  sortNodes = "degree",
  sortDecreasing = TRUE,
  colorByGroup = TRUE,
  plotTitle = "Sorted by Degree (Descending)"
)

# Sort by groups
jjarcdiagram(
  data = gene_network_data,
  source = "source",
  target = "target",
  weight = "weight",
  group = "pathway",
  sortNodes = "group",
  colorByGroup = TRUE,
  showLegend = TRUE,
  plotTitle = "Sorted by Groups"
)
```

## Network Direction Options

### Directed vs Undirected Networks

``` r

# Directed network (directed = FALSE is the default; set TRUE for hierarchical data)
jjarcdiagram(
  data = org_hierarchy_data,
  source = "employee",
  target = "reports_to",
  weight = "relationship_strength",
  group = "department",
  directed = TRUE,
  colorByGroup = TRUE,
  plotTitle = "Directed Network (Organizational Hierarchy)"
)

# Undirected network (treat connections as bidirectional)
jjarcdiagram(
  data = org_hierarchy_data,
  source = "employee",
  target = "reports_to",
  weight = "relationship_strength",
  group = "department",
  directed = FALSE,
  colorByGroup = TRUE,
  plotTitle = "Undirected Network (Mutual Relationships)"
)
```

## Edge Case Scenarios

### Minimal Networks

``` r

# Load minimal test data
data("jjarcdiagram_minimal_network", package = "jjstatsplot")

# Visualize minimal network
jjarcdiagram(
  data = minimal_network_data,
  source = "from",
  target = "to",
  weight = "strength",
  group = "category",
  colorByGroup = TRUE,
  showStats = TRUE,
  plotTitle = "Minimal Network (3 nodes)"
)
```

### Networks with Self-loops

``` r

# Load self-loop test data
data("jjarcdiagram_selfloop_network", package = "jjstatsplot")

# Visualize network with self-loops (self-loops are removed and reported in a notice)
jjarcdiagram(
  data = selfloop_network_data,
  source = "node1",
  target = "node2",
  weight = "weight",
  group = "type",
  colorByGroup = TRUE,
  showNodes = TRUE,
  showStats = TRUE,
  plotTitle = "Network with Self-loops"
)
```

### Large Networks

``` r

# Load large network test data
data("jjarcdiagram_large_network", package = "jjstatsplot")

# Preview large network
cat("Large network size:", nrow(large_network_data), "edges\n")
cat("Unique nodes:", length(unique(c(large_network_data$source, large_network_data$target))), "\n")

# Visualize large network
jjarcdiagram(
  data = large_network_data,
  source = "source",
  target = "target",
  weight = "weight",
  group = "cluster",
  colorByGroup = TRUE,
  nodeSize = "degree",
  sortNodes = "degree",
  sortDecreasing = TRUE,
  arcWidth = "weight",
  showStats = TRUE,
  plotTitle = "Large Network (50+ nodes)"
)
```

## Network Analytics and Statistics

### Network Metrics Interpretation

``` r

# Generate comprehensive network statistics
jjarcdiagram(
  data = academic_network_data,
  source = "author1",
  target = "author2",
  weight = "publications",
  group = "department",
  colorByGroup = TRUE,
  showStats = TRUE,
  nodeSize = "degree",
  sortNodes = "degree",
  plotTitle = "Academic Network with Comprehensive Statistics"
)
```

### Understanding Network Metrics

The network statistics provide valuable insights:

- **Network Density**: Ratio of actual to possible connections (0-1
  scale)
- **Connectivity.** The weak connectivity check ignores edge direction.
  Two nodes in the same component may have no directed path from one to
  the other.
- **Degree and strength.** Degree counts links. Strength sums incident
  weights. In distance mode the reported sum describes lengths of
  adjacent links. Even with equal link counts, the largest sum cannot
  establish which node is farthest from others along shortest paths. An
  indirect route may be shorter than a direct link.
- **Betweenness.** This counts shortest paths through a node, sharing
  credit between equally short paths. Several nodes may tie for the
  highest value.

## Customization and Styling

### Custom Colors and Labels

``` r

# Custom plot with enhanced labeling
jjarcdiagram(
  data = social_network_data,
  source = "source",
  target = "target",
  weight = "weight",
  group = "group",
  colorByGroup = TRUE,
  showLegend = TRUE,
  labelSize = 1.2,
  nodeSize = "degree",
  nodeSizeValue = 2.5,
  arcWidth = "weight",
  arcTransparency = 0.7,
  plotTitle = "Customized Social Network Visualization",
  showStats = TRUE
)
```

### Multiple Group Variables

``` r

# Compare different grouping strategies
# grouping_vars <- c("group", "interaction_type")
 
# for(var in grouping_vars) {
#   cat("\n=== Grouping by", var, "===\n")
#   result <- jjarcdiagram(
#     data = social_network_data,
#     source = "source",
#     target = "target",
#     weight = "weight",
#     group = var,
#     colorByGroup = TRUE,
#     showLegend = TRUE,
#     plotTitle = paste("Grouped by", var)
#   )
# }
```

## Clinical and Research Applications

### Biological Networks

``` r

# Gene regulation network analysis
jjarcdiagram(
  data = gene_network_data,
  source = "source",
  target = "target",
  weight = "weight",
  group = "edge_type",
  colorByGroup = TRUE,
  showLegend = TRUE,
  nodeSize = "degree",
  sortNodes = "degree",
  showStats = TRUE,
  plotTitle = "Gene Regulatory Network by Edge Type"
)
```

### Organizational Analysis

``` r

# Department-level analysis
jjarcdiagram(
  data = org_hierarchy_data,
  source = "employee",
  target = "reports_to",
  weight = "relationship_strength",
  group = "level",
  colorByGroup = TRUE,
  showLegend = TRUE,
  directed = TRUE,
  sortNodes = "group",
  horizontal = FALSE,
  showStats = TRUE,
  plotTitle = "Organizational Structure by Hierarchy Level"
)
```

### Collaboration Networks

``` r

# Research collaboration analysis
jjarcdiagram(
  data = academic_network_data,
  source = "author1",
  target = "author2",
  weight = "collaboration_years",
  group = "department",
  colorByGroup = TRUE,
  showLegend = TRUE,
  nodeSize = "degree",
  arcWidth = "weight",
  sortNodes = "degree",
  sortDecreasing = TRUE,
  showStats = TRUE,
  plotTitle = "Long-term Research Collaborations"
)
```

## Performance and Scalability

### Handling Different Network Sizes

``` r

# Compare performance with different network sizes
network_sizes <- list(
  "Small" = minimal_network_data,
  "Medium" = social_network_data,
  "Large" = large_network_data
)

for(size_name in names(network_sizes)) {
  data_set <- network_sizes[[size_name]]
  n_nodes <- length(unique(c(data_set[[1]], data_set[[2]])))
  n_edges <- nrow(data_set)
  
  cat("\n=== Network Size:", size_name, "===\n")
  cat("Nodes:", n_nodes, ", Edges:", n_edges, "\n")
}
```

## Best Practices and Recommendations

### Data Preparation Guidelines

1.  **Data Quality**: Ensure clean source and target identifiers
2.  **Weight meaning.** Select `weightMode = "distance"` when larger
    weights mean longer paths, or `"strength"` for stronger ties. In
    Strength mode, zero-weight edges appear in the layout and edge
    counts but contribute no path to betweenness. Distance mode requires
    positive edge lengths.
3.  **Group Selection**: Choose meaningful categorical variables
4.  **Edge validation.** Decide what repeated rows represent.
    Duplicate-edge aggregation sums strengths and keeps the shortest
    distance in Distance mode. Row orientation matters for directed
    edges.

### Visualization Guidelines

1.  **Layout Choice**: Use horizontal for wide networks, vertical for
    tall ones
2.  **Node sizing.** In Strength mode, degree-based sizing uses summed
    tie strengths. Distance mode uses the number of links for
    degree-based sizing and sorting. Betweenness uses the specified path
    lengths.
3.  **Color Coding**: Limit groups to 8-10 for clarity
4.  **Arc Transparency**: Use 0.5-0.7 for overlapping connections

### Analysis Workflow

1.  **Explore Data Structure**: Check node distribution and edge
    patterns
2.  **Basic Visualization**: Start with simple layout and default
    settings
3.  **Add Grouping**: Include categorical variables for insights
4.  **Customize Appearance**: Adjust sizing, colors, and layout
5.  **Analyze Metrics**: Review network statistics for interpretation

## Advanced Features

### Network Comparison

``` r

# Compare networks with different parameters
comparison_data <- academic_network_data

# Network sorted by names
jjarcdiagram(
  data = comparison_data,
  source = "author1",
  target = "author2",
  weight = "publications",
  group = "department",
  sortNodes = "name",
  colorByGroup = TRUE,
  plotTitle = "Academic Network - Alphabetical Order"
)

# Network sorted by centrality
jjarcdiagram(
  data = comparison_data,
  source = "author1",
  target = "author2",
  weight = "publications", 
  group = "department",
  sortNodes = "degree",
  sortDecreasing = TRUE,
  colorByGroup = TRUE,
  plotTitle = "Academic Network - Centrality Order"
)
```

### Dynamic Network Properties

``` r

# Analyze temporal aspects using collaboration years
jjarcdiagram(
  data = academic_network_data,
  source = "author1",
  target = "author2",
  weight = "collaboration_years",
  group = "department",
  colorByGroup = TRUE,
  showLegend = TRUE,
  arcWidth = "weight",
  nodeSize = "degree",
  showStats = TRUE,
  plotTitle = "Collaboration Duration Network"
)
```

## Conclusion

The
[`jjarcdiagram()`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)
function provides a powerful and flexible approach to network
visualization that is particularly well-suited for:

### Key Advantages:

- **Clarity**: Minimal visual clutter compared to traditional network
  plots
- **Scalability**: Handles networks from 3 to 100+ nodes effectively
- **Flexibility**: Supports various network types and data formats
- **Analytics**: Optional network metrics and centrality measures
  (descriptive; they do not establish causation or biological pathways)
- **Customization**: Extensive styling and layout options

### Ideal Use Cases:

- **Hierarchical Networks**: Organizational charts, taxonomy trees
- **Sequential Processes**: Workflow diagrams, pipeline analysis
- **Collaboration Networks**: Research partnerships, social connections
- **Biological Networks**: Gene regulation, protein interactions
- **Supply Chains**: Manufacturing and distribution networks

### Best Applications:

- Networks with clear directional flow
- Hierarchical or semi-hierarchical structures
- Medium-sized networks (10-100 nodes)
- Networks where edge overlap is problematic in traditional layouts

For additional resources and advanced network analysis techniques, see
<https://www.serdarbalci.com/jjstatsplot/> and the other vignettes in
this package.
