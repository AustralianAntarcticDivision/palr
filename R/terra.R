## terra is only suggested, so SpatRaster is supported without S4 methods here
.is_spatraster <- function(x) {
  if (!inherits(x, "SpatRaster")) return(FALSE)
  if (!requireNamespace("terra", quietly = TRUE)) stop("terra package is required for a 'SpatRaster'")
  TRUE
}

## first layer, as a vector in cell order (by row from the top left)
.spatraster_values <- function(x) {
  terra::values(x[[1L]], mat = FALSE)
}

## first layer, as a matrix with the first row at the top
.spatraster_matrix <- function(x) {
  matrix(.spatraster_values(x), nrow(x), ncol(x), byrow = TRUE)
}

## 'channels' is a matrix of 3 or 4 columns, a row for each cell
.spatraster_rgb <- function(x, channels) {
  out <- terra::rast(x[[1L]], nlyrs = ncol(channels))
  terra::values(out) <- channels
  names(out) <- c("red", "green", "blue", "alpha")[seq_len(ncol(channels))]
  terra::RGB(out) <- seq_len(ncol(channels))
  out
}
