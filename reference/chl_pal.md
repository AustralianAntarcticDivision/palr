# Ocean colour palette for chlorophyll-a

Ocean colour palette for chlorophyll-a.

## Usage

``` r
chl_pal(x, palette = FALSE, alpha = 1, values)

chlPal(x, palette = FALSE, alpha = 1, ...)
```

## Arguments

- x:

  a vector of data values, or a single number (n)

- palette:

  logical, if `TRUE` return a list with matching colours and values

- alpha:

  value in 0,1 to specify opacity

- values:

  data values, always matched to colours even if there is only one (use
  instead of `x`)

- ...:

  currently unused

## Value

colours, palette, or function, see Details

## Details

Flexible control of the chlorophyll-a palette. If `x` is a single
number, the function returns that many colours evenly spaced from the
palette. If `x` is a vector of multiple values the palette is queried
for colours matching those values, and these are returned. If `x` is
missing and `palette` is `FALSE` then a function is returned that will
generate n evenly spaced colours from the palette, as per
[`colorRampPalette`](https://rdrr.io/r/grDevices/colorRamp.html).

A single number for `x` is always 'n colours'. For data that might have
only one value use `values`, or the shortcut
[`I()`](https://rdrr.io/r/base/AsIs.html), so `chl_pal(values = 0.5)`
and `chl_pal(I(0.5))` both return the colour for 0.5.

Data are chlorophyll-a concentration in mg/m^3, the palette is from 0.01
to 20 and values outside that range get the end colours (0.01 and below
is black).

The colours are from NASA ocean colour, matched to data as in their
'smigen' program for 8-bit images. There are 251 colours evenly spaced
in log10 from 0.01 to 20, and the last 5 of the original 256 are not
included as they are not used for data (the very last is black, for
missing values). The palette `breaks` are the lowest value of each
colour, except the first which is near zero so that it includes all low
values. For the same colours with
[`graphics::image()`](https://rdrr.io/r/graphics/image.html) add an
upper limit, a large one to include all high values,
`breaks = c(pal$breaks, 1000)`.

## References

Derived from a file once found at
'http://oceancolor.gsfc.nasa.gov/DOCS/palette_chl_etc.txt' (a copy is in
the Internet Archive).

## Examples

``` r
## just get a small number of evenly spaced colours
plot(1:10, col = chl_pal(10))

## store the full palette and work with values and colours
pal <- chl_pal(palette = TRUE)
## the standard full palette
image(t(chl[nrow(chl):1, ]), breaks = c(pal$breaks, 1000), col = pal$cols)
```
