# Sea ice colours

Colours for sea ice.

## Usage

``` r
ice_pal(x, palette = FALSE, alpha = 1, ..., amsre = FALSE)

icePal(x, palette = FALSE, alpha = 1, ...)
```

## Arguments

- x:

  a vector of data values or a single num (n)

- palette:

  logical, if `TRUE` return a list with matching colours and values

- alpha:

  value in 0,1 to specify opacity

- ...:

  currently ignored

- amsre:

  use old AMSRE colours (`FALSE` by default)

## Value

colours, palette, or function, see Details

## Details

The palette functions operate in 3 modes:

- n colours, `ice_pal(6)` returns 6 colours from the palette

- data, `ice_pal(c(10, 50, 100))` returns colours for 3 ice
  concentrations

- palette, `ice_pal(palette = TRUE)` returns the full palette and breaks

A single number is always 'n colours', so to get the colour of one data
value use the palette and breaks. With no arguments a function to
generate n colours is returned.

Data are sea ice concentration in percent, from 0 to 100, values outside
that range get the end colours.

## References

AMSRE colours derived from 'http://www.iup.uni-bremen.de/seaice/amsr/',
NSIDC colours (the default) extracted from the NSIDC GeoTIFF colour
table in data-raw/.

## Examples

``` r
# \donttest{
if (requireNamespace("raster")) {
nsidcfile <- system.file("extdata", "nt_20140320_f17_v01_s.bin", 
    package = "palr", mustWork = TRUE)
r <- raster::raster(nsidcfile) 
icp <- ice_pal(palette = TRUE)
raster::plot(r, col = icp$cols, zlim = range(icp$breaks),
main = sprintf("NSIDC ice %s", format(raster::getZ(r))))
}
#> Loading required namespace: raster

# }
```
