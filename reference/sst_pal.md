# SST colours

Colours for sea surface temperature.

## Usage

``` r
sst_pal(x, palette = FALSE, alpha = 1, ..., values)

sstPal(x, palette = FALSE, alpha = 1, ...)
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

The palette functions operate in 3 modes:

- n colours, `sst_pal(6)` returns 6 colours from the palette

- data, `sst_pal(c(0, 10, 20))` returns colours for 3 temperatures

- palette, `sst_pal(palette = TRUE)` returns the full palette and breaks

A single number for `x` is always 'n colours'. For data that might have
only one value use `values`, or the shortcut
[`I()`](https://rdrr.io/r/base/AsIs.html), so `sst_pal(values = 15)` and
`sst_pal(I(15))` both return the colour for 15. With no arguments a
function to generate n colours is returned.

Data are temperature in degrees Celsius, the palette is from -2 to 45
and values outside that range get the end colours.

The colours are from NASA ocean colour, matched to data as in their
'smigen' program for 8-bit images. There are 251 colours evenly spaced
from -2 to 45, and the last 5 of the original 256 are not included as
they are not used for data (the very last is black, for missing values).
The palette `breaks` are the lowest value of each colour, so for the
same colours with
[`graphics::image()`](https://rdrr.io/r/graphics/image.html) add an
upper limit, `breaks = c(pal$breaks, 45)`.

## References

Derived from a file once found at
'http://oceancolor.gsfc.nasa.gov/DOCS/palette_sst.txt' (a copy is in the
Internet Archive).

## Examples

``` r
data(oisst)
sstcols <- sst_pal(palette = TRUE)
image(oisst, col = sstcols$cols, breaks = c(sstcols$breaks, 45))

## 15 colours, and the colour of 15 degrees
sst_pal(15)
#>  [1] "#5B0A76FF" "#0808D9FF" "#08336AFF" "#087D9EFF" "#08D2D2FF" "#08E6ADFF"
#>  [7] "#08AE53FF" "#188D09FF" "#84D508FF" "#E0C108FF" "#DF4208FF" "#8B0808FF"
#> [13] "#823939FF" "#A47B7BFF" "#C5BDBDFF"
sst_pal(values = 15)
#> [1] "#08E6A2ff"
```
