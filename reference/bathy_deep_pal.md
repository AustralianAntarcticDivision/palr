# Bathymetry

Deep bathymetry colours.

## Usage

``` r
bathy_deep_pal(x, palette = FALSE, alpha = 1, ..., values)

bathyDeepPal(x, palette = FALSE, alpha = 1, ...)
```

## Arguments

- x:

  a vector of data values, or a single number (n)

- palette:

  logical, if `TRUE` return a list with matching colours and values

- alpha:

  value in 0,1 to specify opacity

- ...:

  currently ignored

- values:

  data values, always matched to colours even if there is only one (use
  instead of `x`)

## Value

colours, palette, or function, see Details

## Details

Colour ramp suitable for deep waters (-5500) to sea level. The palette
functions operate in 3 modes:

- n colours, `bathy_deep_pal(6)` returns 6 colours from the palette

- data, `bathy_deep_pal(c(-4000, -2000, -100))` returns colours for 3
  depths

- palette, `bathy_deep_pal(palette = TRUE)` returns the full palette and
  breaks

A single number for `x` is always 'n colours'. For data that might have
only one value use `values`, or the shortcut
[`I()`](https://rdrr.io/r/base/AsIs.html), so
`bathy_deep_pal(values = -3000)` and `bathy_deep_pal(I(-3000))` both
return the colour for -3000. With no arguments a function to generate n
colours is returned.

Derived from maps created in Matlab by Emmanuel Laurenceau.

## Examples

``` r
plot(1:15, pch = 19, cex = 4, col  = bathy_deep_pal(15))
```
