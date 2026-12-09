# webplot

Static summary of
[`movegpa()`](https://muvisu.github.io/moveEZ/reference/movegpa.md) in
one plot. Each item is drawn at its position in the target
configuration: the centre of its web. An arm joins the centre to the
position of the item at each level of `time.var`, after alignment. Short
arms show an item that is stable. Long arms show an item that changes.

## Usage

``` r
webplot(
  bp,
  item.var = NULL,
  which.group = NULL,
  which.item = NULL,
  hulls = FALSE,
  label.time = TRUE,
  label.item = TRUE
)
```

## Arguments

- bp:

  object returned by
  [`movegpa()`](https://muvisu.github.io/moveEZ/reference/movegpa.md)

- item.var:

  optional name of a column that identifies an item in a time slice
  (e.g. `"Month"`). It gives the centre labels, and `which.item` selects
  by these labels. If `NULL` (default), the label is the level of
  `group.var`.

- which.group:

  levels of `group.var` to display. Default `NULL` (all).

- which.item:

  item labels to display. Default `NULL` (all). Use it together with
  `item.var`.

- hulls:

  whether to draw a convex hull around the arm ends of each item

- label.time:

  whether to label each arm end with its level of `time.var`

- label.item:

  whether to label each centre with its item label

## Value

The object `bp` with these elements added:

- web.plot:

  The ggplot object.

- web.data:

  One row per item per level of `time.var`: aligned coordinates (V1,
  V2), target coordinates (G1, G2) and squared arm length (res2).

- web.ss.time:

  Sum of squared arm lengths per level of `time.var`. A large value
  shows a time level that is far from the target.

- web.ss.item:

  Sum of squared arm lengths per item. A large value shows an item that
  changes much across the levels of `time.var`.

## Details

An item is one row position in a time slice.
[`movegpa()`](https://muvisu.github.io/moveEZ/reference/movegpa.md)
matches rows by position: row j of one time slice is fitted to row j of
every other time slice. The rows must therefore be in the same order in
every time slice. For the `Africa_climate` data an item is one
Region-Month, and each web has one arm per Year.

The three variables have different functions:

- `time.var` gives the arms: one arm per level.

- `group.var` gives the colour only.

- `item.var` gives the centre labels only.

The centre of a web is the target used in
[`movegpa()`](https://muvisu.github.io/moveEZ/reference/movegpa.md).
With `target = NULL`, the target is the centroid: the mean position of
the item across the levels of `time.var`. With a `target` supplied, it
is the position of the item in the biplot of the target data.

An arm is the distance between an item and the target in the aligned
two-dimensional biplots. It is not a distance in the full variable
space.

The display follows Arnold et al. (2007, Fig. 3) and Coetzer et al.
(2014, Fig. 5).

## References

Arnold GM, Gower JC, Gardner-Lubbe S, le Roux NJ (2007). Biplots of
free-choice profile data in generalized orthogonal Procrustes analysis.
Applied Statistics, 56(4), 445-458.

Coetzer RLJ, Rossouw RF, le Roux NJ (2014). Reference set selection with
generalized orthogonal Procrustes analysis for multivariate statistical
process monitoring of multiple production processes. Chemometrics and
Intelligent Laboratory Systems, 132, 52-62.

## See also

[`movegpa`](https://muvisu.github.io/moveEZ/reference/movegpa.md),
[`evaluation`](https://muvisu.github.io/moveEZ/reference/evaluation.md)

## Examples

``` r
data(Africa_climate)
bp <- biplot(Africa_climate, scaled = TRUE) |> PCA()
res <- bp |> movegpa(time.var = "Year", group.var = "Region", move = FALSE)


# One region: 12 webs (months), 8 arms each (years)
res |> webplot(item.var = "Month", which.group = "ARP")

#> Object of class biplot, based on 960 samples and 9 variables.
#> 6 numeric variables.
#> 3 categorical variables.

# Two regions, two months, with hulls
wb <- res |> webplot(item.var = "Month", which.group = c("ARP", "MED"),
                     which.item = c("January", "July"), hulls = TRUE)

wb$web.ss.time
#>   time     res2
#> 1 1950 42.89697
#> 2 1960 29.71570
#> 3 1970 26.31490
#> 4 1980 22.88026
#> 5 1990 22.38779
#> 6 2000 57.34197
#> 7 2010 26.09283
#> 8 2020 21.95091
```
