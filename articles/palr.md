# Colour palettes

## palr

Colours can be frustrating to get just right in R. The palr package
provides simple palette functions with standard colour schemes matched
to real data values.

There are three main ways of working with palr palette functions.

- `pal(n)` returns n colours from the palette
- `pal(data)` returns the right colour for values in `data` (use
  `pal(values = data)` or `pal(I(data))` if there might be only one)
- `pal(palette = TRUE)` returns the entire palette, with colours `cols`
  and intervals `breaks`

These are
[`sst_pal()`](https://australianantarcticdivision.github.io/palr/reference/sst_pal.md),
[`chl_pal()`](https://australianantarcticdivision.github.io/palr/reference/chl_pal.md),
[`ice_pal()`](https://australianantarcticdivision.github.io/palr/reference/ice_pal.md),
[`bathy_deep_pal()`](https://australianantarcticdivision.github.io/palr/reference/bathy_deep_pal.md),
and
[`dirty_pal()`](https://australianantarcticdivision.github.io/palr/reference/dirty_pal.md).

### Examples

Here we show examples of the use of palr functions.

The `oisst` data set is a subset of the NOAA 1/4° daily Optimum
Interpolation Sea Surface Temperature (Reynolds, 2007) obtained from the
National Oceanic and Atmospheric Administration (NOAA).

``` r

library(palr)
data(oisst)
image(oisst)
```

![](palr_files/figure-html/unnamed-chunk-2-1.png)

The default plot uses colours provided by the base package, but we have
SST data in degrees Celsius so we can use the `sst_pal` function to give
specific colours for particular temperatures. The colours are matched to
the full range of the palette, even though our data only has values in
the range NA, NA.

``` r

sstcols <- sst_pal(palette = TRUE)
image(oisst, col = sstcols$cols, breaks = c(sstcols$breaks, 45))
```

![](palr_files/figure-html/unnamed-chunk-3-1.png)

Because we have the palette colours and data in an absolute palette we
can also plot other data correctly to scale.

### Bake those colours

The function
[`image_pal()`](https://australianantarcticdivision.github.io/palr/reference/image_pal.md)
can be used to *bake* a particular colour scheme into data. This is a
bit like the colourvalues package function `colour_values()`, which
takes raw values and maps them to a colour scale but is modelled on the
[`image()`](https://rdrr.io/r/graphics/image.html) function. The image
function takes a set of colours and a set of `breaks` to define the
colour scale, and
[`image_pal()`](https://australianantarcticdivision.github.io/palr/reference/image_pal.md)
mirrors its defaults.

``` r

(col <- image_pal(1:10, breaks = c(0, 4, 8, 9, 10), col = c("black", "green", "red", "blue")))
```

    ##  [1] "#000000" "#000000" "#000000" "#000000" "#00FF00" "#00FF00" "#00FF00"
    ##  [8] "#00FF00" "#FF0000" "#0000FF"

``` r

plot(1:10, col = col, pch = 19)
```

![](palr_files/figure-html/image_pal-1.png)

By using breaks we are able to control the actual scale of the colour
mapping, so we can provide different data values but still get the same
colour for the same value input (if we set up the scale based on the
original data we might have the wrong range).

There’s a simpler interface for using absolute colours than specifying
every break, by using `zlim`. This value is ignored if `breaks` is set.

``` r

image(volcano, zlim = c(130, max(volcano)))
```

![](palr_files/figure-html/image-1.png)

``` r

vals <- sort(unique(volcano))
cols <- image_pal(vals, zlim = c(130, max(volcano)))
plot(vals, col = cols); abline(h = 130)
```

![](palr_files/figure-html/image-2.png)

There are analogous worker functions
[`image_raster()`](https://australianantarcticdivision.github.io/palr/reference/image_pal.md)
and
[`image_stars()`](https://australianantarcticdivision.github.io/palr/reference/image_pal.md)
for packages raster and stars
([`image_raster()`](https://australianantarcticdivision.github.io/palr/reference/image_pal.md)
also works with a ‘SpatRaster’ from terra), so we can emulate a given
plot effect and save it as a data object, and this can be easily written
out to image formats such as GeoTIFF or PNG. If the colours include
transparency there will be 4 channels (RGBA) rather than 3.

### Image matrices

A matrix can be drawn directly with
[`rasterImage()`](https://rdrr.io/r/graphics/rasterImage.html) if we
convert it to colours. The function
[`image_hex()`](https://australianantarcticdivision.github.io/palr/reference/image_hex.md)
returns a matrix of colours, and also understands arrays with grey and
alpha, RGB, or RGBA bands. With `native = TRUE`
[`image_pal()`](https://australianantarcticdivision.github.io/palr/reference/image_pal.md)
returns a more compact ‘nativeRaster’.

Note that [`rasterImage()`](https://rdrr.io/r/graphics/rasterImage.html)
puts the first row of the matrix at the top, unlike
[`image()`](https://rdrr.io/r/graphics/image.html).

``` r

im <- image_pal(volcano, col = hcl.colors(64), native = TRUE)
plot(NA, xlim = c(0, ncol(volcano)), ylim = c(0, nrow(volcano)), asp = 1, xlab = "", ylab = "")
rasterImage(im, 0, 0, ncol(volcano), nrow(volcano))
```

![](palr_files/figure-html/native-1.png)

### Stretching

Some data have a few extreme values, that leave most of the colours
unused. The functions
[`stretch_linear()`](https://australianantarcticdivision.github.io/palr/reference/stretch_linear.md),
[`stretch_log()`](https://australianantarcticdivision.github.io/palr/reference/stretch_linear.md),
[`stretch_sqrt()`](https://australianantarcticdivision.github.io/palr/reference/stretch_linear.md),
and
[`stretch_histeq()`](https://australianantarcticdivision.github.io/palr/reference/stretch_linear.md)
rescale values to between 0 and 1 before mapping to colour.

``` r

set.seed(1)
x <- rexp(200)^3
op <- par(mfrow = c(2, 1), mar = c(2, 4, 2, 1))
plot(x, col = d_pal(x), pch = 19, log = "y", main = "no stretch")
plot(x, col = d_pal(stretch_histeq(x)), pch = 19, log = "y", main = "stretch_histeq()")
```

![](palr_files/figure-html/stretch-1.png)

``` r

par(op)
```

### Meshes

The function
[`mesh_pal()`](https://australianantarcticdivision.github.io/palr/reference/mesh_pal.md)
returns colours for the vertices, faces, or edges of a mesh3d object as
used by the rgl package, by the z coordinate unless specified otherwise.

``` r

mesh <- list(vb = rbind(x = c(0, 1, 1, 0, 2), y = c(0, 0, 1, 1, 0), z = c(1, 2, 3, 4, 5), 1),
             it = cbind(c(2, 5, 3)),
             ib = cbind(c(1, 2, 3, 4)))
mesh_pal(mesh, meshColor = "faces")
```

    ## [1] "#7D0025" "#FFFFC8"

### References

Reynolds, R. W., T. M. Smith, C. Liu, D. B. Chelton, K. S. Casey, and M.
G. Schlax, 2007: Daily high-resolution-blended analyses for sea surface
temperature. Journal of Climate, 20, 5473–5496.
