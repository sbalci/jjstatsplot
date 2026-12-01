# Network Visualization with jjarcdiagram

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
- **Dynamic Sizing**: Nodes sized by degree centrality or fixed values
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
teaching datasets from the separate ClinicoPath R package.

## Loading Required Libraries and Data

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`jjstatsplot`](https://www.serdarbalci.com/jjstatsplot/)`)`\
\
`arcDiagram`` ``<-`` `[`data.frame`](https://rdrr.io/r/base/data.frame.html)`(`\
`  source ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"A"``, ``"A"``, ``"B"``, ``"C"``, ``"D"``, ``"E"``)``,`\
`  target ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"B"``, ``"C"``, ``"D"``, ``"D"``, ``"E"``, ``"F"``)``,`\
`  weight ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``4``, ``2``, ``3``, ``5``, ``1``, ``2``)``,`\
`  group ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"Blue"``, ``"Blue"``, ``"Blue"``, ``"Orange"``, ``"Orange"``, ``"Orange"``)`\
`)`\
\
`# Preview the data structure`\
[`str`](https://rdrr.io/r/utils/str.html)`(``arcDiagram``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``arcDiagram``)`

## Data Requirements

The jjarcdiagram function works with edge list data representing network
connections:

### Required Variables:

- **Source Node**: Starting point of connections (factor or character)
- **Target Node**: Endpoint of connections (factor or character)

### Optional Variables:

- **Edge Weight**: Numeric values representing connection strength
- **Node Groups**: Categorical variable for color coding nodes

### Data Format:

- Each row represents one edge/connection
- Source and target can be any identifiers (names, IDs, etc.)
- Weights should be non-negative numeric values; zero-weight edges are
  drawn but excluded from shortest-path betweenness
- Self-loops (source = target) are removed before plotting and
  statistics
- Groups can be any categorical variable

## Basic Arc Diagram

### Simple Network Visualization

\
`# Basic arc diagram without weights or groups`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``arcDiagram``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  showNodes ``=`` ``TRUE``,`\
`  horizontal ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Basic Network Structure"``,`\
`  group ``=`` ``NULL``,`\
`  weight ``=`` ``NULL`\
`)`

### Network with Edge Weights

\
`# Arc diagram with edge weights`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``arcDiagram``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  weight ``=`` ``"weight"``,`\
`  arcWidth ``=`` ``"weight"``,`\
`  showNodes ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Weighted Network Connections"``,`\
`  group ``=`` ``NULL`\
`)`

### Network with Group Colors

\
`# Arc diagram with group-based coloring`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``arcDiagram``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"group"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Network with Group-Based Coloring"`\
`)`

## Advanced Network Datasets

These examples require the ClinicoPath R package. Install it with
`remotes::install_github("sbalci/ClinicoPathJamoviModule")` to load the
examples with [`data()`](https://rdrr.io/r/utils/data.html).

### Social Network Analysis

\
`# Load social network test data`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjarcdiagram_social_network"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Preview the social network data`\
[`str`](https://rdrr.io/r/utils/str.html)`(``social_network_data``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``social_network_data``)`\
\
`# Create social network visualization`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``social_network_data``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``, `\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"group"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  sortNodes ``=`` ``"degree"``,`\
`  sortDecreasing ``=`` ``TRUE``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Social Network Analysis - Relationship Strength"`\
`)`

### Academic Collaboration Network

\
`# Load academic collaboration data`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjarcdiagram_academic_network"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Preview the academic network data`\
[`str`](https://rdrr.io/r/utils/str.html)`(``academic_network_data``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``academic_network_data``)`\
\
`# Create academic collaboration visualization`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``academic_network_data``,`\
`  source ``=`` ``"author1"``,`\
`  target ``=`` ``"author2"``,`\
`  weight ``=`` ``"publications"``,`\
`  group ``=`` ``"department"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  arcWidth ``=`` ``"weight"``,`\
`  sortNodes ``=`` ``"group"``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Academic Collaboration Network by Department"`\
`)`

### Organizational Hierarchy

\
`# Load organizational hierarchy data`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjarcdiagram_org_hierarchy"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Preview the organizational data`\
[`str`](https://rdrr.io/r/utils/str.html)`(``org_hierarchy_data``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``org_hierarchy_data``)`\
\
`# Create organizational hierarchy visualization`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``org_hierarchy_data``,`\
`  source ``=`` ``"employee"``,`\
`  target ``=`` ``"reports_to"``,`\
`  weight ``=`` ``"relationship_strength"``,`\
`  group ``=`` ``"department"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  directed ``=`` ``TRUE``,`\
`  sortNodes ``=`` ``"group"``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  horizontal ``=`` ``FALSE``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Organizational Reporting Structure"`\
`)`

### Gene Regulatory Network

\
`# Load gene regulatory network data`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjarcdiagram_gene_network"``, package ``=`` ``"ClinicoPath"``)`\
`# The object is named jjarcdiagram_gene_network; keep a short alias`\
`gene_network_data`` ``<-`` ``jjarcdiagram_gene_network`\
\
`# Preview the gene network data`\
[`str`](https://rdrr.io/r/utils/str.html)`(``gene_network_data``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``gene_network_data``)`\
\
`# Create gene regulatory network visualization`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``gene_network_data``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"pathway"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  arcWidth ``=`` ``"weight"``,`\
`  sortNodes ``=`` ``"degree"``,`\
`  sortDecreasing ``=`` ``TRUE``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Gene Regulatory Network by Pathway"`\
`)`

### Supply Chain Network

\
`# Load supply chain data`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjarcdiagram_supply_chain"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Preview the supply chain data`\
[`str`](https://rdrr.io/r/utils/str.html)`(``supply_chain_data``)`\
[`head`](https://rdrr.io/r/utils/head.html)`(``supply_chain_data``)`\
\
`# Create supply chain visualization`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``supply_chain_data``,`\
`  source ``=`` ``"supplier"``,`\
`  target ``=`` ``"customer"``,`\
`  weight ``=`` ``"volume"``,`\
`  group ``=`` ``"industry"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  arcWidth ``=`` ``"weight"``,`\
`  sortNodes ``=`` ``"group"``,`\
`  horizontal ``=`` ``TRUE``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Supply Chain Network by Industry"`\
`)`

## Layout and Styling Options

### Horizontal vs Vertical Layouts

\
`# Load the simple weighted network (object: simple_weighted_network)`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjarcdiagram_simple_weighted"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Horizontal layout`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``simple_weighted_network``,`\
`  source ``=`` ``"from_node"``,`\
`  target ``=`` ``"to_node"``,`\
`  weight ``=`` ``"connection_weight"``,`\
`  horizontal ``=`` ``TRUE``,`\
`  showNodes ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Horizontal Arc Diagram"`\
`)`\
\
`# Vertical layout`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``simple_weighted_network``,`\
`  source ``=`` ``"from_node"``,`\
`  target ``=`` ``"to_node"``,`\
`  weight ``=`` ``"connection_weight"``,`\
`  horizontal ``=`` ``FALSE``,`\
`  showNodes ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Vertical Arc Diagram"`\
`)`

### Node Sizing Options

\
`# Fixed node size`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``academic_network_data``,`\
`  source ``=`` ``"author1"``,`\
`  target ``=`` ``"author2"``,`\
`  weight ``=`` ``"publications"``,`\
`  group ``=`` ``"department"``,`\
`  nodeSize ``=`` ``"fixed"``,`\
`  nodeSizeValue ``=`` ``3``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Fixed Node Sizes"`\
`)`\
\
`# Degree-based node sizing`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``academic_network_data``,`\
`  source ``=`` ``"author1"``,`\
`  target ``=`` ``"author2"``,`\
`  weight ``=`` ``"publications"``,`\
`  group ``=`` ``"department"``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Degree-Based Node Sizing"`\
`)`

### Arc Width Customization

\
`# Fixed arc width`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``supply_chain_data``,`\
`  source ``=`` ``"supplier"``,`\
`  target ``=`` ``"customer"``,`\
`  weight ``=`` ``"volume"``,`\
`  arcWidth ``=`` ``"fixed"``,`\
`  arcWidthValue ``=`` ``2``,`\
`  plotTitle ``=`` ``"Fixed Arc Width"`\
`)`\
\
`# Weight-scaled arc width (linearly rescaled, not proportional)`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``supply_chain_data``,`\
`  source ``=`` ``"supplier"``,`\
`  target ``=`` ``"customer"``,`\
`  weight ``=`` ``"volume"``,`\
`  arcWidth ``=`` ``"weight"``,`\
`  arcWidthValue ``=`` ``3``,`\
`  plotTitle ``=`` ``"Weight-Proportional Arc Width"`\
`)`

### Arc Transparency Effects

\
`# Test different transparency levels`\
`transparency_levels`` ``<-`` `[`c`](https://rdrr.io/r/base/c.html)`(``0.2``, ``0.5``, ``0.8``)`\
\
`for``(``alpha`` ``in`` ``transparency_levels``)`` ``{`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"\n=== Arc Transparency:"``, ``alpha``, ``"===\n"``)`\
`  ``result`` ``<-`` `[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`    data ``=`` ``social_network_data``,`\
`    source ``=`` ``"source"``,`\
`    target ``=`` ``"target"``,`\
`    weight ``=`` ``"weight"``,`\
`    group ``=`` ``"group"``,`\
`    arcTransparency ``=`` ``alpha``,`\
`    colorByGroup ``=`` ``TRUE``,`\
`    plotTitle ``=`` `[`paste`](https://rdrr.io/r/base/paste.html)`(``"Arc Transparency ="``, ``alpha``)`\
`  ``)`\
`}`

## Node Sorting and Ordering

### Sorting by Different Criteria

\
`# Sort by node names`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``gene_network_data``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"pathway"``,`\
`  sortNodes ``=`` ``"name"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Sorted by Node Names"`\
`)`\
\
`# Sort by degree centrality`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``gene_network_data``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"pathway"``,`\
`  sortNodes ``=`` ``"degree"``,`\
`  sortDecreasing ``=`` ``TRUE``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Sorted by Degree (Descending)"`\
`)`\
\
`# Sort by groups`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``gene_network_data``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"pathway"``,`\
`  sortNodes ``=`` ``"group"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Sorted by Groups"`\
`)`

## Network Direction Options

### Directed vs Undirected Networks

\
`# Directed network (directed = FALSE is the default; set TRUE for hierarchical data)`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``org_hierarchy_data``,`\
`  source ``=`` ``"employee"``,`\
`  target ``=`` ``"reports_to"``,`\
`  weight ``=`` ``"relationship_strength"``,`\
`  group ``=`` ``"department"``,`\
`  directed ``=`` ``TRUE``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Directed Network (Organizational Hierarchy)"`\
`)`\
\
`# Undirected network (treat connections as bidirectional)`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``org_hierarchy_data``,`\
`  source ``=`` ``"employee"``,`\
`  target ``=`` ``"reports_to"``,`\
`  weight ``=`` ``"relationship_strength"``,`\
`  group ``=`` ``"department"``,`\
`  directed ``=`` ``FALSE``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Undirected Network (Mutual Relationships)"`\
`)`

## Edge Case Scenarios

### Minimal Networks

\
`# Load minimal test data`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjarcdiagram_minimal_network"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Visualize minimal network`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``minimal_network_data``,`\
`  source ``=`` ``"from"``,`\
`  target ``=`` ``"to"``,`\
`  weight ``=`` ``"strength"``,`\
`  group ``=`` ``"category"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Minimal Network (3 nodes)"`\
`)`

### Networks with Self-loops

\
`# Load self-loop test data`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjarcdiagram_selfloop_network"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Visualize network with self-loops (self-loops are removed and reported in a notice)`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``selfloop_network_data``,`\
`  source ``=`` ``"node1"``,`\
`  target ``=`` ``"node2"``,`\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"type"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showNodes ``=`` ``TRUE``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Network with Self-loops"`\
`)`

### Large Networks

\
`# Load large network test data`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"jjarcdiagram_large_network"``, package ``=`` ``"ClinicoPath"``)`\
\
`# Preview large network`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Large network size:"``, `[`nrow`](https://rdrr.io/r/base/nrow.html)`(``large_network_data``)``, ``"edges\n"``)`\
[`cat`](https://rdrr.io/r/base/cat.html)`(``"Unique nodes:"``, `[`length`](https://rdrr.io/r/base/length.html)`(`[`unique`](https://rdrr.io/r/base/unique.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``large_network_data``$``source``, ``large_network_data``$``target``)``)``)``, ``"\n"``)`\
\
`# Visualize large network`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``large_network_data``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"cluster"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  sortNodes ``=`` ``"degree"``,`\
`  sortDecreasing ``=`` ``TRUE``,`\
`  arcWidth ``=`` ``"weight"``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Large Network (50+ nodes)"`\
`)`

## Network Analytics and Statistics

### Network Metrics Interpretation

\
`# Generate comprehensive network statistics`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``academic_network_data``,`\
`  source ``=`` ``"author1"``,`\
`  target ``=`` ``"author2"``,`\
`  weight ``=`` ``"publications"``,`\
`  group ``=`` ``"department"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showStats ``=`` ``TRUE``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  sortNodes ``=`` ``"degree"``,`\
`  plotTitle ``=`` ``"Academic Network with Comprehensive Statistics"`\
`)`

### Understanding Network Metrics

The network statistics provide valuable insights:

- **Network Density**: Ratio of actual to possible connections (0-1
  scale)
- **Connectivity**: Whether all nodes can reach each other
- **Degree / Strength Centrality**: Number of connections per node; when
  edges are weighted the app reports strength (sum of edge weights;
  summed distances in distance mode)
- **Betweenness Centrality**: Nodes that act as bridges between others

## Customization and Styling

### Custom Colors and Labels

\
`# Custom plot with enhanced labeling`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``social_network_data``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"group"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  labelSize ``=`` ``1.2``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  nodeSizeValue ``=`` ``2.5``,`\
`  arcWidth ``=`` ``"weight"``,`\
`  arcTransparency ``=`` ``0.7``,`\
`  plotTitle ``=`` ``"Customized Social Network Visualization"``,`\
`  showStats ``=`` ``TRUE`\
`)`

### Multiple Group Variables

\
`# Compare different grouping strategies`\
`# grouping_vars <- c("group", "interaction_type")`\
` `\
`# for(var in grouping_vars) {`\
`#   cat("\n=== Grouping by", var, "===\n")`\
`#   result <- jjarcdiagram(`\
`#     data = social_network_data,`\
`#     source = "source",`\
`#     target = "target",`\
`#     weight = "weight",`\
`#     group = var,`\
`#     colorByGroup = TRUE,`\
`#     showLegend = TRUE,`\
`#     plotTitle = paste("Grouped by", var)`\
`#   )`\
`# }`

## Clinical and Research Applications

### Biological Networks

\
`# Gene regulation network analysis`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``gene_network_data``,`\
`  source ``=`` ``"source"``,`\
`  target ``=`` ``"target"``,`\
`  weight ``=`` ``"weight"``,`\
`  group ``=`` ``"edge_type"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  sortNodes ``=`` ``"degree"``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Gene Regulatory Network by Edge Type"`\
`)`

### Organizational Analysis

\
`# Department-level analysis`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``org_hierarchy_data``,`\
`  source ``=`` ``"employee"``,`\
`  target ``=`` ``"reports_to"``,`\
`  weight ``=`` ``"relationship_strength"``,`\
`  group ``=`` ``"level"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  directed ``=`` ``TRUE``,`\
`  sortNodes ``=`` ``"group"``,`\
`  horizontal ``=`` ``FALSE``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Organizational Structure by Hierarchy Level"`\
`)`

### Collaboration Networks

\
`# Research collaboration analysis`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``academic_network_data``,`\
`  source ``=`` ``"author1"``,`\
`  target ``=`` ``"author2"``,`\
`  weight ``=`` ``"collaboration_years"``,`\
`  group ``=`` ``"department"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  arcWidth ``=`` ``"weight"``,`\
`  sortNodes ``=`` ``"degree"``,`\
`  sortDecreasing ``=`` ``TRUE``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Long-term Research Collaborations"`\
`)`

## Performance and Scalability

### Handling Different Network Sizes

\
`# Compare performance with different network sizes`\
`network_sizes`` ``<-`` `[`list`](https://rdrr.io/r/base/list.html)`(`\
`  ``"Small"`` ``=`` ``minimal_network_data``,`\
`  ``"Medium"`` ``=`` ``social_network_data``,`\
`  ``"Large"`` ``=`` ``large_network_data`\
`)`\
\
`for``(``size_name`` ``in`` `[`names`](https://rdrr.io/r/base/names.html)`(``network_sizes``)``)`` ``{`\
`  ``data_set`` ``<-`` ``network_sizes``[[``size_name``]``]`\
`  ``n_nodes`` ``<-`` `[`length`](https://rdrr.io/r/base/length.html)`(`[`unique`](https://rdrr.io/r/base/unique.html)`(`[`c`](https://rdrr.io/r/base/c.html)`(``data_set``[[``1``]``]``, ``data_set``[[``2``]``]``)``)``)`\
`  ``n_edges`` ``<-`` `[`nrow`](https://rdrr.io/r/base/nrow.html)`(``data_set``)`\
`  `\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"\n=== Network Size:"``, ``size_name``, ``"===\n"``)`\
`  `[`cat`](https://rdrr.io/r/base/cat.html)`(``"Nodes:"``, ``n_nodes``, ``", Edges:"``, ``n_edges``, ``"\n"``)`\
`}`

## Best Practices and Recommendations

### Data Preparation Guidelines

1.  **Data Quality**: Ensure clean source and target identifiers
2.  **Weight Meaning**: Use `weightMode = "distance"` when larger
    weights mean longer paths (e.g. distances); the default `"strength"`
    treats larger weights as stronger ties
3.  **Group Selection**: Choose meaningful categorical variables
4.  **Edge Validation**: Remove duplicate or invalid connections

### Visualization Guidelines

1.  **Layout Choice**: Use horizontal for wide networks, vertical for
    tall ones
2.  **Node Sizing**: Use degree-based sizing for centrality emphasis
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

\
`# Compare networks with different parameters`\
`comparison_data`` ``<-`` ``academic_network_data`\
\
`# Network sorted by names`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``comparison_data``,`\
`  source ``=`` ``"author1"``,`\
`  target ``=`` ``"author2"``,`\
`  weight ``=`` ``"publications"``,`\
`  group ``=`` ``"department"``,`\
`  sortNodes ``=`` ``"name"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Academic Network - Alphabetical Order"`\
`)`\
\
`# Network sorted by centrality`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``comparison_data``,`\
`  source ``=`` ``"author1"``,`\
`  target ``=`` ``"author2"``,`\
`  weight ``=`` ``"publications"``, `\
`  group ``=`` ``"department"``,`\
`  sortNodes ``=`` ``"degree"``,`\
`  sortDecreasing ``=`` ``TRUE``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Academic Network - Centrality Order"`\
`)`

### Dynamic Network Properties

\
`# Analyze temporal aspects using collaboration years`\
[`jjarcdiagram`](https://www.serdarbalci.com/jjstatsplot/reference/jjarcdiagram.md)`(`\
`  data ``=`` ``academic_network_data``,`\
`  source ``=`` ``"author1"``,`\
`  target ``=`` ``"author2"``,`\
`  weight ``=`` ``"collaboration_years"``,`\
`  group ``=`` ``"department"``,`\
`  colorByGroup ``=`` ``TRUE``,`\
`  showLegend ``=`` ``TRUE``,`\
`  arcWidth ``=`` ``"weight"``,`\
`  nodeSize ``=`` ``"degree"``,`\
`  showStats ``=`` ``TRUE``,`\
`  plotTitle ``=`` ``"Collaboration Duration Network"`\
`)`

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
