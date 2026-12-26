#' Map data values to colours
#'
#' If no `col` is provided, the default image palette is used. The density
#' can be controlled with `n` and the mapping  with the optional
#' `breaks`. If `breaks` is included as well as `n`, `n` is ignored.
#'
#' The function `image_pal()` returns hex character string colours (see below for `native`). The function
#' `image_raster()` will map a raster of numeric values to an RGB 3-layer (channel) raster brick, and
#' `image_stars()` similarly for a 3-dimensional stars object.
#'
#' Please note that the expansion to 3-channels is a fairly wasteful thing to do, the overall data is expanded
#' from a single layer to three but this faciliates a specific task of creating
#' textures for 3D mapping, and this is the only way to do it currently. It's also useful in
#' other situations, for controlling exactly the kind of plots we can achieve and for exporting
#' to image formats such as 'GeoTIFF' or 'PNG'.
#'
#' If any of the colours in the palette are not fully opaque then `image_raster()` and `image_stars()`
#' return 4 channels (RGBA) rather than 3, and missing values (or those outside `breaks` or `zlim`)
#' are fully transparent.
#'
#' A 'SpatRaster' from the 'terra' package works in `image_pal()` and `image_raster()`, using the first
#' layer. `image_pal()` returns colours in cell order (or a 'nativeRaster' if `native = TRUE`), and
#' `image_raster()` returns a 'SpatRaster' with its RGB (or RGBA) layers set, so that `terra::plot()`
#' shows the colours. To write that to a byte GeoTIFF use
#' `terra::writeRaster(x, filename, datatype = "INT1U", NAflag = NA)`, otherwise 255 is treated as missing.
#'
#' With `native = TRUE` `image_pal()` returns a 'nativeRaster', a compact form that is fast to plot with
#' [graphics::rasterImage()] or [grid::grid.raster()] and can be written by 'png'. In this case `x` must be a
#' matrix, and is oriented in the way that `rasterImage()` does it, the first row of the matrix is
#' the top row of the image (not the orientation used by `image()`). Missing values are transparent.
#' @param x numeric values or date-times, raster object (single layer only) or stars object (single variable, 2D array only)
#' @param col function to generate colours, or a vector of hex colours
#' @param ... ignored
#' @param breaks optionally used to specify colour mapping
#' @param n optionally used to specify density of colours from `col` (ignored if `breaks` is set)
#' @param zlim numeric range to clamp values to an absolute scale (ignored if `breaks` is set),
#' in either order, and date-times if `x` is
#' @param native if `TRUE` return a 'nativeRaster' (`x` must be a matrix), default is `FALSE`
#' @return for `image_pal()` a vector of hex colours (or a 'nativeRaster' if `native = TRUE`), for
#' `image_raster` and `image_stars` a raster or stars object with 3 channel RGB, or 4 channel RGBA if the
#' colours include transparency (range 0,255)
#' @export
#' @aliases image_raster image_stars
#' @export
#' @importFrom grDevices hcl.colors
#' @examples
#' vals <- sort(rnorm(100))
#' cols <- image_pal(vals, zlim = c(-2.4, .5))
#' plot(vals, col = cols); abline(h = .5)
#' points(vals, pch  = ".") ## zlim excluded some of the range
#'
#' im <- image_pal(volcano, native = TRUE)
#' plot(NA, xlim = c(0, ncol(volcano)), ylim = c(0, nrow(volcano)), asp = 1)
#' rasterImage(im, 0, 0, ncol(volcano), nrow(volcano))
#'
#' if (requireNamespace("terra", quietly = TRUE)) {
#'   r <- terra::rast(volcano)
#'   terra::plot(image_raster(r, col = hcl.colors(64)))
#' }
image_pal <- function(x, col, ..., breaks = NULL, n = NULL, zlim = NULL, native = FALSE) {
  if (.is_spatraster(x)) x <- if (native) .spatraster_matrix(x) else .spatraster_values(x)
  if (native && !is.matrix(x)) stop("'x' must be a matrix for 'native = TRUE'")
  cols <- .image_cols(col, breaks = breaks, n = n)
  idx <- .image_index(x, length(cols), breaks = breaks, zlim = zlim)
  if (native) return(.native_raster(cols, idx, dim(x)))
  cols[idx]
}

## resolve 'col' (missing, function, or vector) to the actual colours used
.image_cols <- function(col, breaks = NULL, n = NULL) {
  if (missing(col)) {
    ## just not sure how to use hcl.colors to get a function, so ...
    col <- colorRampPalette(grDevices::hcl.colors(12, "YlOrRd", rev = TRUE))
  }

  if (!is.null(breaks)) n <- length(breaks) - 1L
  if (is.function(col)) {
    if (is.null(n)) {
      n <- 12 ## same as image
    }
    col <- col(n)
  }
  if (!is.null(breaks)) {
    ## colorRampPalette() drops alpha unless asked
    col <- colorRampPalette(col, alpha = .has_alpha(col))(length(breaks) - 1)
  }
  col
}

## index of each value into 'nc' colours, NA if missing or out of range
.image_index <- function(x, nc, breaks = NULL, zlim = NULL) {
  if (!is.null(breaks)) {
    ## cut() fails for time differences, so use numbers in the units of 'x'
    if (inherits(x, "difftime") && !.is_datetime(breaks)) {
      if (inherits(breaks, "difftime")) units(breaks) <- units(x)
      x <- .datetime_number(x)
      breaks <- .datetime_number(breaks)
    }
    return(cut(x, breaks, include.lowest = TRUE, labels = FALSE))
  }
  if (!is.null(zlim)) {
    if (.is_datetime(x) != .is_datetime(zlim)) {
      stop("'zlim' must be date-times if 'x' is, and only then")
    }
    if (inherits(x, "difftime") && inherits(zlim, "difftime")) units(zlim) <- units(x)
    zlim <- range(.datetime_number(zlim))
  }
  x <- .datetime_number(x)
  if (is.null(zlim)) zlim <- range(x, finite = TRUE)
  if (!(diff(zlim) > 0)) zlim <- zlim + c(-0.5, 0.5)  ## constant data
  ## --- logic taken from graphics::image.default 2019-11-07
  z <- (x - zlim[1L])/diff(zlim)
  zi <- floor((nc - 1e-05) * z + 1e-07)
  zi[zi < 0 | zi >= nc] <- NA
  ## ---
  as.vector(zi) + 1
}

## are any colours not fully opaque (missing colours don't count)
.has_alpha <- function(cols) {
  any(col2rgb(cols[!is.na(cols)], alpha = TRUE)[4L, ] < 255)
}

## colours to matrix of channel values 0,255, one row per index value,
## 3 columns or 4 if the palette includes transparency
.image_channels <- function(cols, idx) {
  t(col2rgb(cols[idx], alpha = .has_alpha(cols)))
}

## 'nativeRaster' is integer ABGR (red is the low byte), stored by row
.native_raster <- function(cols, idx, dm) {
  v <- col2rgb(cols, alpha = TRUE)
  int <- v[1L, ] + v[2L, ] * 256 + v[3L, ] * 65536 + v[4L, ] * 16777216
  neg <- int >= 2147483648
  int[neg] <- int[neg] - 4294967296
  ## alpha 128 black is the bit pattern of NA_integer_
  int[int == -2147483648] <- NA
  out <- as.integer(int)[idx]
  out[is.na(idx)] <- 0L
  structure(as.vector(matrix(out, dm[2L], dm[1L], byrow = TRUE)),
            dim = dm, class = "nativeRaster", channels = 4L)
}

#' @name image_pal
#' @export
image_raster <- function(x, col, ..., breaks = NULL, n = NULL, zlim = NULL) {
  if (.is_spatraster(x)) {
    cols <- .image_cols(col, breaks = breaks, n = n)
    idx <- .image_index(.spatraster_values(x), length(cols), breaks = breaks, zlim = zlim)
    return(.spatraster_rgb(x, .image_channels(cols, idx)))
  }
  if (!requireNamespace("raster", quietly = TRUE)) stop("raster package is required for 'image_raster()'")
  ## for matrix input
  if (is.matrix(x)) {
    x <- raster::setExtent(raster::raster(x), raster::extent(0, ncol(x), 0, nrow(x)))
  }
  vv <- raster::values(x[[1L]])
  cols <- .image_cols(col, breaks = breaks, n = n)
  idx <- .image_index(vv, length(cols), breaks = breaks, zlim = zlim)
  ## used to need to give a 3 layer brick to setValues, but one layer is enough it expands by the values given
  raster::setValues(raster::brick(x[[1]]), .image_channels(cols, idx))
}
#' @name image_pal
#' @export
image_stars <- function(x, col, ..., breaks = NULL, n = NULL, zlim = NULL) {
  if (!requireNamespace("stars", quietly = TRUE)) stop("stars package is required for 'image_stars()'")
  cols <- .image_cols(col, breaks = breaks, n = n)
  idx <- .image_index(as.vector(unclass(x[[1L]])), length(cols), breaks = breaks, zlim = zlim)  ## we aint proxy yet
  channels <- .image_channels(cols, idx)
  dm <- dim(x[[1L]])
  ## this is not completely proper stars fix-up yet :)
  out <- do.call(c, c(rep(list(x), ncol(channels)), along = 3))
  out[[1L]] <- array(channels, c(dm, ncol(channels)))
  out
}
