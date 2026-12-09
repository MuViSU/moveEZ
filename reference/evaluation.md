# Evaluation measures

For `movefixed`, the function evaluates whether the fixed frame of
[`movefixed()`](https://muvisu.github.io/moveEZ/reference/movefixed.md),
where the variable vectors are computed once on all the data, is
adequate, or whether a biplot should be constructed for each time slice
with
[`movedynamic()`](https://muvisu.github.io/moveEZ/reference/movedynamic.md)
or [`movegpa()`](https://muvisu.github.io/moveEZ/reference/movegpa.md).
A PCA (or CVA) biplot is fitted to each level of the time variable and
compared with the biplot of all the data, see Details.

## Usage

``` r
evaluation(bp)
```

## Arguments

- bp:

  biplot object from `moveEZ`

## Value

- structure:

  For `movefixed`, five tables (quality, principal angle, loadings on
  the first dimension, axis predictivity and adequacy) for each level of
  the time variable. All five are shown when it is printed.

- var.plot:

  For `movefixed`, a line plot of the quality of the two dimensional
  biplot of each time slice (the proportion of variance explained by its
  first two dimensions) over time.

- angle.plot:

  For `movefixed`, a line plot of the principal angle with the biplot of
  all the data over time.

- loadings.plot:

  For `movefixed`, a line plot of the loadings of the variables on the
  first dimension over time.

- eval.tab:

  Returns a `knitr_kable` table of the measures of comparison for each
  level of the time variable compared to the target.

- eval.mat:

  Returns a tibble of the measures of comparison for each level of the
  time variable compared to the target.

- fit.plot:

  Returns a line plot with the fit measures that are bounded between
  zero and one: PS and CC. A small PS value and large CC value indicate
  good fit.

- bias.plot:

  Returns a line plot with bias measures that are unbounded: AMB, MB and
  RMSB, computed after each configuration is aligned to the target.
  Small values indicate low bias.

## Details

This function calculates measures of comparison after generalised
orthogonal Procrustes Analysis is performed in `movegpa`. Orthogonal
Procrustes Analysis is used to compare a target to a testee
configuration. The following measures are calculate: Procrustes
Statistic (PS), Congruence Coefficient (CC), Absolute Mean Bias (AMB),
Mean Bias (MB) and Root Mean Squared Bias (RMSB). The bias measures are
computed after each configuration is aligned to the target (rotation,
reflection and scaling), so that they do not depend on the orientation
of the configuration.

For `movefixed`, the following are computed for each level of the time
variable, in the order of its levels:

- the quality of the biplot of that time slice: the proportion of
  variance explained by its first two dimensions,

- the largest principal angle (in degrees) between the two dimensional
  subspace of the biplot of that time slice and that of the biplot of
  all the data. Zero means that the time slice spans the same plane,

- the loadings of the variables on the first dimension. The sign of each
  eigenvector is arbitrary, so the dimensions of each time slice are
  reflected to point in the same direction as those of the biplot of all
  the data (as `auto.align` in
  [`movedynamic()`](https://muvisu.github.io/moveEZ/reference/movedynamic.md))
  before the loadings are compared.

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
#> |Target vs. 1950 | 0.909 | 0.979 | 0.290 | -0.003 | 0.405 |
#> |Target vs. 1960 | 0.939 | 0.985 | 0.264 | -0.007 | 0.332 |
#> |Target vs. 1970 | 0.946 | 0.987 | 0.229 | -0.007 | 0.311 |
#> |Target vs. 1980 | 0.954 | 0.987 | 0.218 | -0.007 | 0.288 |
#> |Target vs. 1990 | 0.955 | 0.989 | 0.218 | -0.005 | 0.285 |
#> |Target vs. 2000 | 0.877 | 0.973 | 0.360 | -0.006 | 0.471 |
#> |Target vs. 2010 | 0.947 | 0.989 | 0.241 | -0.007 | 0.310 |
#> |Target vs. 2020 | 0.956 | 0.988 | 0.218 | -0.005 | 0.282 |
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
#> |Target vs. 1950 | 0.789 | 0.956 | 0.484 | 0.004  | 0.629 |
#> |Target vs. 1960 | 0.826 | 0.956 | 0.447 | 0.002  | 0.570 |
#> |Target vs. 1970 | 0.795 | 0.952 | 0.482 | 0.002  | 0.619 |
#> |Target vs. 1980 | 0.843 | 0.960 | 0.410 | 0.002  | 0.542 |
#> |Target vs. 1990 | 0.830 | 0.960 | 0.438 | 0.003  | 0.564 |
#> |Target vs. 2000 | 0.753 | 0.945 | 0.514 | 0.001  | 0.680 |
#> |Target vs. 2010 | 0.838 | 0.964 | 0.412 | -0.001 | 0.550 |
#> |Target vs. 2020 | 0.872 | 0.971 | 0.385 | 0.002  | 0.489 |
results$fit.plot

results$bias.plot


# Should a biplot be constructed for each time slice?
bp <- biplotEZ::biplot(Africa_climate, scaled = TRUE) |> biplotEZ::PCA()
results <- bp |> movefixed(time.var = "Year", group.var = "Region", hulls = TRUE,
move = FALSE) |> evaluation()

results$var.plot

results$angle.plot

results$loadings.plot

```
