# Bathymetry palette, absolute for global use

From AAD underway facility (DiRT).

## Usage

``` r
dirty_pal(x, palette = FALSE, alpha = 1, values)
```

## Arguments

- x:

  a vector of data values, or a single number (n)

- palette:

  logical, if `TRUE` return a list with matching colours and values

- alpha:

  0 to 1 for transparency

- values:

  data values, always matched to colours even if there is only one (use
  instead of `x`)

## Value

colours, palette, or function, see Details

## Details

The palette functions operate in 3 modes:

- n colours, `dirty_pal(6)` returns 6 colours from the palette

- data, `dirty_pal(c(-4000, -2000, 100))` returns colours for 3
  elevations

- palette, `dirty_pal(palette = TRUE)` returns the full palette and
  breaks

A single number for `x` is always 'n colours'. For data that might have
only one value use `values`, or the shortcut
[`I()`](https://rdrr.io/r/base/AsIs.html), so
`dirty_pal(values = -3000)` and `dirty_pal(I(-3000))` both return the
colour for -3000. With no arguments a function to generate n colours is
returned.

The palette spans -8000 to 1000 metres, values outside that range clamp
to the end colours.

## Examples

``` r
dirty_pal(seq(-8000, 0, length.out = 10))
#>  [1] "#7E0202ff" "#7E0236ff" "#7E0268ff" "#5D027Bff" "#330183ff" "#051490ff"
#>  [7] "#0180A3ff" "#01B565ff" "#28CA00ff" "#FEFEFDff"
```
