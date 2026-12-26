# palr dev

* `image_hex()` now maps values to colours in the same way as `image_pal()` and
 graphics::image(). Values outside `breaks` are `na.col` (they were given the end
 colours), and a value equal to a break is in the interval below it, not above.
 To keep colours for all values use lower and higher end breaks, or limit the
 values first.

* `sst_pal()` and `chl_pal()` now match colours to data in the same way as NASA did
 for their 8-bit images (the 'smigen' program), 251 colours from -2 to 45 for
 SST, and in log10 from 0.01 to 20 for chlorophyll-a. The colours themselves are
 unchanged, but:
    - the colour of a data value might change slightly, usually by one or two
      steps of the palette.
    - `sst_pal(n)` and `chl_pal(n)` no longer end in black, which is NASA's
      colour for missing data.
    - with `palette = TRUE` there are 251 breaks and colours, there were 256.
    - the example for `chl_pal()` with `image()` used the wrong colour for each
      interval. Use `image(x, col = pal$cols, breaks = c(pal$breaks, 1000))`.

* The absolute palettes `sst_pal()`, `chl_pal()`, `ice_pal()`, `bathy_deep_pal()`,
 and `dirty_pal()` can now give the colour of a single data value, with the new
 argument `values` or with `I()`. For example `sst_pal(values = 15)` or
 `sst_pal(I(15))`, while `sst_pal(15)` is still 15 colours.

* `stretch_log()` and `stretch_sqrt()` with `lim` now give the same result for the
 same value whatever the rest of the data is. The automatic offset was taken from
 the data, it is now from `lim`. A negative lower `lim` no longer fails.

* `image_hex()` keeps transparency in `col` when colours are interpolated to fit
 `breaks`, and no longer fails for 1-band arrays with a single row or column.

* `d_pal()` and `image_pal()` now work with dates, date-times, and time differences,
 `image_pal()` also with date-time `zlim` and time difference `breaks`.

* `image_pal()` now accepts `zlim` in either order, as `image_hex()` does. Reversed
 limits gave wrong colours.

* `image_pal()`, `image_raster()`, `image_stars()`, `mesh_pal()` and `d_pal()`
 now take the data range from the finite values. `Inf` and `-Inf` are `NA` in
 the result and no longer change the colours of the other values.

* `d_pal()` no longer gives some values the previous colour because of floating
 point error. For example, a factor with 24 levels now gets 24 different colours
 from a palette of 24.

* `mk_timePal()` no longer fails when `x` contains missing date-times.

* `image_pal()` now includes the lowest value in breaks, matching
    graphics::image() (#14, thanks @M-Colley). 

* `image_raster()` and `image_stars()` now return 4 channels (RGBA) when the
 colours include transparency, and `image_pal()` keeps transparency in `col`
 when `breaks` is used (#10).

* `image_pal()` gains argument `native` to return a 'nativeRaster' from matrix
 input (#15).

* New function `mesh_pal()` to colour the vertices, faces, or edges of a mesh3d
 object, using the same colour mapping as `image_pal()` (#8).

* Fixed `mk_timePal()`, the last date-time now gets the last colour (it was `NA`),
 and date-times before the start are `NA` (they were dropped, which shortened the
 result and misaligned colours).

* Help pages are now rendered from markdown, so links, lists and code are
 formatted properly. Improved the documentation of the example data and the
 absolute palettes, and added new functions to the README and vignette.

* `image_raster()`, `image_pal()` and `image_hex()` now work with a 'SpatRaster'
 from the terra package. `image_raster()` returns a 'SpatRaster' with its RGB layers
 set. Raster objects from the raster package work as before.

# palr 0.5.0

* Fixed a long-standing bug in `sst_pal()`, `chl_pal()`, `ice_pal()`, and
 `bathy_deep_pal()`: data values below the first palette break were silently
 dropped from the output (a zero index from `findInterval()`), shortening the
 result and misaligning colours. Out of range values now clamp to the end
 colours and output length always matches input length.

* The absolute palettes now share one internal worker `abs_pal()`, unifying
 alpha handling and the n-colours/data/palette/function modes. The function
 mode (`pal()`) now respects `alpha`.

* New function `image_hex()` converts matrices and arrays (1-band palette,
 grey+alpha, RGB, RGBA, raw, logical, character) to a matrix of hex colours.
 This is the colour engine shared with the {ximage} package, with robust
 handling of missing, non-finite, and constant data.

* New stretch functions `stretch_linear()`, `stretch_log()`, `stretch_sqrt()`,
 and `stretch_histeq()` rescale data to [0, 1] ahead of colour mapping, based
 on experience with Sentinel-2. They preserve matrix/array dimensions, map
 constant input to 0.5, return NA for non-finite input, and accept absolute
 bounds via `lim` for scene-independent stretches.

* New function `dirty_pal()` for global bathymetry/topography (AAD underway,
 DiRT). Follows the standard palr palette modes.

* `d_pal()` and `image_pal()` now map constant data to a mid-palette colour
 instead of returning NA.

* Tests moved to testthat edition 3, fixed a test that used the magrittr pipe
 without it being available.

* Removed unused Suggests of viridis, removed large blocks of commented-out
 legacy code.

* Fixed deprecated usage of `structure()` thanks to CRAN. 

# palr 0.4.0

* `ice_pal()` now defaults to the more pleasing NSIDC blue palette (use `amsre = TRUE` to get the old behavour).

* Fixed a problem with missing values in `d_pal()`. 
# palr  0.3.0

* New function `d_pal()` and alias `data_pal()` to colour data values (like {colourvalues} but
 simpler). 
 
* Removed ftp links thanks to CRAN. 

# palr  0.2.0

* Remove need for sp package by converting example data to a matrix. 

# palr  0.1.0
    
* Behaviour of `image_pal()` tweaked to match that of `graphics::image.default()` more
 closely.
 
* New alias functions `bathy_deep_pal()` (bathyDeepPal), `chl_pal()` (chlPal), 
 `ice_pal()` (icePal), `sst_pal()` (sstPal) to start move to consistent and
 better names. The old function names are soft deprecated. 
 
* New function `image_pal()` to return the colours created by `image()` for numeric
 input. Includes partner functions `image_raster()` and `image_stars()` to create
 objects from raster and stars format. Both packages now included as Suggests. 
 
* Converted NEWS to NEWS.md. 

#   VERSION 0.0.6

* Added examples and tests

* Installed `oisst` as a built-in data set. 

* fixes for 3.3.0

* added bathyDeepPal

#   VERSION 0.0.5
     
* new function mk_timePal

#   VERSION 0.0.4

* renamed functions to camel case

* improved vignette

#   VERSION 0.0.2

* added ice.pal

#   VERSION 0.0.1

* basics working
 

