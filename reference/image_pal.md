# Map data values to colours

If no `col` is provided, the default image palette is used. The density
can be controlled with `n` and the mapping with the optional `breaks`.
If `breaks` is included as well as `n`, `n` is ignored.

## Usage

``` r
image_pal(x, col, ..., breaks = NULL, n = NULL, zlim = NULL, native = FALSE)

image_raster(x, col, ..., breaks = NULL, n = NULL, zlim = NULL)

image_stars(x, col, ..., breaks = NULL, n = NULL, zlim = NULL)
```

## Arguments

- x:

  numeric values or date-times, raster object (single layer only) or
  stars object (single variable, 2D array only)

- col:

  function to generate colours, or a vector of hex colours

- ...:

  ignored

- breaks:

  optionally used to specify colour mapping

- n:

  optionally used to specify density of colours from `col` (ignored if
  `breaks` is set)

- zlim:

  numeric range to clamp values to an absolute scale (ignored if
  `breaks` is set), in either order, and date-times if `x` is

- native:

  if `TRUE` return a 'nativeRaster' (`x` must be a matrix), default is
  `FALSE`

## Value

for `image_pal()` a vector of hex colours (or a 'nativeRaster' if
`native = TRUE`), for `image_raster` and `image_stars` a raster or stars
object with 3 channel RGB, or 4 channel RGBA if the colours include
transparency (range 0,255)

## Details

The function `image_pal()` returns hex character string colours (see
below for `native`). The function `image_raster()` will map a raster of
numeric values to an RGB 3-layer (channel) raster brick, and
`image_stars()` similarly for a 3-dimensional stars object.

Please note that the expansion to 3-channels is a fairly wasteful thing
to do, the overall data is expanded from a single layer to three but
this faciliates a specific task of creating textures for 3D mapping, and
this is the only way to do it currently. It's also useful in other
situations, for controlling exactly the kind of plots we can achieve and
for exporting to image formats such as 'GeoTIFF' or 'PNG'.

If any of the colours in the palette are not fully opaque then
`image_raster()` and `image_stars()` return 4 channels (RGBA) rather
than 3, and missing values (or those outside `breaks` or `zlim`) are
fully transparent.

A 'SpatRaster' from the 'terra' package works in `image_pal()` and
`image_raster()`, using the first layer. `image_pal()` returns colours
in cell order (or a 'nativeRaster' if `native = TRUE`), and
`image_raster()` returns a 'SpatRaster' with its RGB (or RGBA) layers
set, so that
[`terra::plot()`](https://rspatial.github.io/terra/reference/plot.html)
shows the colours. To write that to a byte GeoTIFF use
`terra::writeRaster(x, filename, datatype = "INT1U", NAflag = NA)`,
otherwise 255 is treated as missing.

With `native = TRUE` `image_pal()` returns a 'nativeRaster', a compact
form that is fast to plot with
[`graphics::rasterImage()`](https://rdrr.io/r/graphics/rasterImage.html)
or [`grid::grid.raster()`](https://rdrr.io/r/grid/grid.raster.html) and
can be written by 'png'. In this case `x` must be a matrix, and is
oriented in the way that
[`rasterImage()`](https://rdrr.io/r/graphics/rasterImage.html) does it,
the first row of the matrix is the top row of the image (not the
orientation used by [`image()`](https://rdrr.io/r/graphics/image.html)).
Missing values are transparent.

## Examples

``` r
vals <- sort(rnorm(100))
cols <- image_pal(vals, zlim = c(-2.4, .5))
plot(vals, col = cols); abline(h = .5)
points(vals, pch  = ".") ## zlim excluded some of the range


im <- image_pal(volcano, native = TRUE)
plot(NA, xlim = c(0, ncol(volcano)), ylim = c(0, nrow(volcano)), asp = 1)
rasterImage(im, 0, 0, ncol(volcano), nrow(volcano))


if (requireNamespace("terra", quietly = TRUE)) {
  r <- terra::rast(volcano)
  terra::plot(image_raster(r, col = hcl.colors(64)))
}
```
