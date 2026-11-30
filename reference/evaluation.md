# Evaluation measures

This function calculates measures of comparison after generalised
orthogonal Procrustes Analysis is performed in `movegpa`. Orthogonal
Procrustes Analysis is used to compare a target to a testee
configuration. The following measures are calculate: Procrustes
Statistic (PS), Congruence Coefficient (CC), Absolute Mean Bias (AMB),
Mean Bias (MB) and Root Mean Squared Bias (RMSB).

## Usage

``` r
evaluation(bp)
```

## Arguments

- bp:

  biplot object from `moveEZ`

## Value

- eval.tab:

  Returns a table of the measures of comparison for each level of the
  time variable compared to the target.

- fit.plot:

  Returns a line plot with the fit measures that are bounded between
  zero and one: PS and CC. A small PS value and large CC value indicate
  good fit.

- bias.plot:

  Returns a line plot with bias measures that are unbounded: AMB, MB and
  RMSB. Small values indicate low bias.

- structure:

  For `movefixed`, a data frame with the proportion of variance of the
  first dimension, the principal angle and the loadings on the first
  dimension for each level of the time variable.

- var.plot:

  For `movefixed`, a line plot of the proportion of variance of the
  first dimension over time.

- angle.plot:

  For `movefixed`, a line plot of the principal angle with the biplot of
  all the data over time.

- loadings.plot:

  For `movefixed`, a line plot of the loadings of the variables on the
  first dimension over time.

- drift.tab:

  For `movefixed`, a table of the Spearman rank correlations (rho) of
  each quantity with time, their p-values and whether they are
  significant at the 5% level (\*).

## Details

For `movefixed`, the function evaluates whether the fixed frame of
[`movefixed()`](https://muvisu.github.io/moveEZ/reference/movefixed.md),
where the variable vectors are computed once on all the data, is
adequate, or whether a biplot should be constructed for each time slice
with
[`movedynamic()`](https://muvisu.github.io/moveEZ/reference/movedynamic.md)
or [`movegpa()`](https://muvisu.github.io/moveEZ/reference/movegpa.md).
A PCA (or CVA) biplot is fitted to each level of the time variable and
compared with the biplot of all the data, see Details.

For `movefixed`, the following are computed for each level of the time
variable, in the order of its levels:

- the proportion of variance explained by the first dimension of the
  biplot of that time slice,

- the largest principal angle (in degrees) between the two dimensional
  subspace of the biplot of that time slice and that of the biplot of
  all the data. Zero means that the time slice spans the same plane,

- the loadings of the variables on the first dimension. The sign of each
  eigenvector is arbitrary, so the dimensions of each time slice are
  reflected to point in the same direction as those of the biplot of all
  the data (as `auto.align` in
  [`movedynamic()`](https://muvisu.github.io/moveEZ/reference/movedynamic.md))
  before the loadings are compared.

A Spearman rank correlation test between the order of the time levels
and each of these quantities tests for a monotone drift over time. A
p-value of 0.05 or more fails to reject zero correlation: there is no
evidence that the structure of the biplot changes over time, the fixed
frame of
[`movefixed()`](https://muvisu.github.io/moveEZ/reference/movefixed.md)
is adequate, and
[`movedynamic()`](https://muvisu.github.io/moveEZ/reference/movedynamic.md)
or [`movegpa()`](https://muvisu.github.io/moveEZ/reference/movegpa.md)
are not needed. A p-value below 0.05 indicates a drift, and a biplot
should be constructed for each time slice. The test only detects
monotone trends; large but non-monotone changes are visible in the
plots.

## Examples

``` r
data(Africa_climate)
data(Africa_climate_target)
bp <- biplotEZ::biplot(Africa_climate, scaled = TRUE) |> biplotEZ::PCA()
results <- bp |> movegpa(time.var = "Year", group.var = "Region", hulls = TRUE,
move = FALSE, target = NULL) |> evaluation()

results$eval.tab
#> 
#> 
#> Table: Measures of comparison
#> 
#> |                | 1-PS  |  CC   |  AMB  |   MB   | RMSB  |
#> |:---------------|:-----:|:-----:|:-----:|:------:|:-----:|
#> |Target vs. 1950 | 0.909 | 0.979 | 1.535 | 0.007  | 2.280 |
#> |Target vs. 1960 | 0.939 | 0.985 | 0.273 | -0.008 | 0.347 |
#> |Target vs. 1970 | 0.946 | 0.987 | 0.245 | -0.007 | 0.326 |
#> |Target vs. 1980 | 0.954 | 0.987 | 0.230 | -0.008 | 0.303 |
#> |Target vs. 1990 | 0.955 | 0.989 | 0.234 | -0.005 | 0.302 |
#> |Target vs. 2000 | 0.877 | 0.973 | 0.377 | -0.007 | 0.510 |
#> |Target vs. 2010 | 0.947 | 0.989 | 0.251 | -0.007 | 0.322 |
#> |Target vs. 2020 | 0.956 | 0.988 | 0.217 | -0.006 | 0.287 |
results$fit.plot

results$bias.plot


data(Africa_climate)
data(Africa_climate_target)
bp <- biplotEZ::biplot(Africa_climate, scaled = TRUE) |> biplotEZ::PCA()
results <- bp |> movegpa(time.var = "Year", group.var = "Region", hulls = TRUE,
move = FALSE, target = Africa_climate_target) |> evaluation()


results$eval.tab
#> 
#> 
#> Table: Measures of comparison
#> 
#> |                | 1-PS  |  CC   |  AMB  |   MB   | RMSB  |
#> |:---------------|:-----:|:-----:|:-----:|:------:|:-----:|
#> |Target vs. 1950 | 0.789 | 0.956 | 0.498 | 0.005  | 0.655 |
#> |Target vs. 1960 | 0.826 | 0.956 | 1.628 | -0.010 | 2.337 |
#> |Target vs. 1970 | 0.795 | 0.952 | 1.647 | -0.009 | 2.345 |
#> |Target vs. 1980 | 0.843 | 0.960 | 1.581 | -0.010 | 2.319 |
#> |Target vs. 1990 | 0.830 | 0.960 | 1.625 | -0.007 | 2.332 |
#> |Target vs. 2000 | 0.753 | 0.945 | 1.697 | -0.009 | 2.349 |
#> |Target vs. 2010 | 0.838 | 0.964 | 1.603 | -0.009 | 2.318 |
#> |Target vs. 2020 | 0.872 | 0.971 | 1.578 | -0.008 | 2.283 |
results$fit.plot

results$bias.plot


# Should a biplot be constructed for each time slice?
bp <- biplotEZ::biplot(Africa_climate, scaled = TRUE) |> biplotEZ::PCA()
results <- bp |> movefixed(time.var = "Year", group.var = "Region", hulls = TRUE,
move = FALSE) |> evaluation()

results$drift.tab
#> NULL
results$var.plot

results$angle.plot

results$loadings.plot

```
