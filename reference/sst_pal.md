# SST colours

Colours for sea surface temperature.

## Usage

``` r
sst_pal(x, palette = FALSE, alpha = 1, ...)

sstPal(x, palette = FALSE, alpha = 1, ...)
```

## Arguments

- x:

  a vector of data values or a single number

- palette:

  logical, if `TRUE` return a list with matching colours and values

- alpha:

  value in 0,1 to specify opacity

- ...:

  currently ignored

## Value

colours, palette, or function, see Details

## Details

The palette functions operate in 3 modes:

- n colours, `sst_pal(6)` returns 6 colours from the palette

- data, `sst_pal(c(0, 10, 20))` returns colours for 3 temperatures

- palette, `sst_pal(palette = TRUE)` returns the full palette and breaks

A single number is always 'n colours', so to get the colour of one data
value use the palette and breaks. With no arguments a function to
generate n colours is returned.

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
```
