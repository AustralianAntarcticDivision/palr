

#' Bathymetry
#'
#' Deep bathymetry colours.
#'
#' Colour ramp suitable for deep waters (-5500) to sea level.
#' The palette functions operate in 3 modes:
#'
#' - n colours, `bathy_deep_pal(6)` returns 6 colours from the palette
#' - data, `bathy_deep_pal(c(-4000, -2000, -100))` returns colours for 3 depths
#' - palette, `bathy_deep_pal(palette = TRUE)` returns the full palette and breaks
#'
#' A single number for `x` is always 'n colours'. For data that might have only one value use
#' `values`, or the shortcut `I()`, so `bathy_deep_pal(values = -3000)` and `bathy_deep_pal(I(-3000))` both return the colour
#' for -3000. With no arguments a function to generate n colours is returned.
#'
#' Derived from maps created in Matlab by Emmanuel Laurenceau.
#' @param x a vector of data values, or a single number (n)
#' @param palette logical, if \code{TRUE} return a list with matching colours and values
#' @param alpha value in 0,1 to specify opacity
#' @param ... currently ignored
#' @param values data values, always matched to colours even if there is only one (use instead of `x`)
#' @export
#' @return colours, palette, or function, see Details
#' @examples
#' plot(1:15, pch = 19, cex = 4, col  = bathy_deep_pal(15))
bathy_deep_pal <- function(x, palette = FALSE, alpha = 1, ..., values) {
  breaks <- seq(-5500, 0, length.out = 256)
  cols <- colorRampPalette(rgb(c(0, 18, 60, 103, 141, 194, 255), c(0, 18, 60, 111, 163, 216, 255), c(0, 26, 85, 135, 173, 216, 255), maxColorValue = 255))(256)

  abs_pal(x, palette = palette, alpha = alpha, breaks = breaks, cols = cols,
          values = values)
}

#' @name bathy_deep_pal
#' @export
bathyDeepPal <- function(x, palette = FALSE, alpha = 1, ...) {
 .Deprecated("bathy_deep_pal")
  bathy_deep_pal(x = x, palette = palette, alpha = alpha)
}
