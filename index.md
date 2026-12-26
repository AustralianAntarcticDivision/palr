# palr

`palr` provides colour palettes for data, based on some well known
remotely sensed data sets for sea ice concentration, sea surface
temperature, chlorophyll-a, and bathymetry. It also includes functions
to convert data to colours, in the way that
[`image()`](https://rdrr.io/r/graphics/image.html) does it but returning
the colours *as data*.

The absolute palettes
[`sst_pal()`](https://australianantarcticdivision.github.io/palr/reference/sst_pal.md),
[`chl_pal()`](https://australianantarcticdivision.github.io/palr/reference/chl_pal.md),
[`ice_pal()`](https://australianantarcticdivision.github.io/palr/reference/ice_pal.md),
[`bathy_deep_pal()`](https://australianantarcticdivision.github.io/palr/reference/bathy_deep_pal.md),
and
[`dirty_pal()`](https://australianantarcticdivision.github.io/palr/reference/dirty_pal.md)
are matched to real data values, and each works in three ways:

- `ice_pal(n)` returns n colours from the palette
- `ice_pal(data)` returns the right colour for values in `data` (use
  `ice_pal(values = data)` or `ice_pal(I(data))` if there might be only
  one)
- `ice_pal(palette = TRUE)` returns the entire palette, with colours
  `cols` and intervals `breaks`

Other functions map any data to colours:

- `d_pal(data)` returns a colour for each value, by the range of the
  data
- `mk_timePal(datetimes, col)` returns a function to match date-times to
  colours
- `image_pal(data, col = colors, breaks = breaks)` emulates the
  behaviour of [`image()`](https://rdrr.io/r/graphics/image.html) but
  returns colours rather than drawing a plot (or a ‘nativeRaster’ with
  `native = TRUE`), see also
  [`image_raster()`](https://australianantarcticdivision.github.io/palr/reference/image_pal.md)
  and
  [`image_stars()`](https://australianantarcticdivision.github.io/palr/reference/image_pal.md)
- `image_hex(data)` converts a matrix or multi-band array to a matrix of
  colours
- `mesh_pal(mesh)` returns colours for the vertices, faces, or edges of
  a mesh3d object
- [`stretch_linear()`](https://australianantarcticdivision.github.io/palr/reference/stretch_linear.md),
  [`stretch_log()`](https://australianantarcticdivision.github.io/palr/reference/stretch_linear.md),
  [`stretch_sqrt()`](https://australianantarcticdivision.github.io/palr/reference/stretch_linear.md),
  and
  [`stretch_histeq()`](https://australianantarcticdivision.github.io/palr/reference/stretch_linear.md)
  rescale data before mapping to colours

For example, real temperatures with the right colours:

``` r

library(palr)
sst <- sst_pal(palette = TRUE)
image(oisst, col = sst$cols, breaks = c(sst$breaks, 45), axes = FALSE)
```

![Sea surface temperature around south-east Australia and New
Zealand](reference/figures/README-sst-1.png)

See the website for documentation:
<https://australianantarcticdivision.github.io/palr/>

## Installation

Install the current release from CRAN using

``` r

install.packages("palr")
```

To install the development version:

``` r

# install.packages("remotes")
remotes::install_github("AustralianAntarcticDivision/palr")
```

------------------------------------------------------------------------

Please note that the palr project is released with a [Contributor Code
of
Conduct](https://github.com/AustralianAntarcticDivision/palr/blob/main/CODE_OF_CONDUCT.md).
By contributing to this project, you agree to abide by its terms.
