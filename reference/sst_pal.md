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

Data are temperature in degrees Celsius, the palette is from -2 to 46
and values outside that range get the end colours.

## References

Derived from a file once found at
'http://oceancolor.gsfc.nasa.gov/DOCS/palette_sst.txt'

## Examples

``` r
data(oisst)
sstcols <- sst_pal(palette = TRUE)
image(oisst, col = sstcols$cols, zlim = range(sstcols$breaks))
```
