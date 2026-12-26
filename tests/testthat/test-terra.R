skip_if_not_installed("terra")

## not square, with a missing value, so that orientation mistakes show
m <- matrix(c(1:5, NA), 2)
r <- terra::rast(m, extent = terra::ext(100, 103, -40, -38), crs = "EPSG:4326")
cols <- c("#FF0000", "#00FF00", "#0000FF")

test_that("image_pal works with SpatRaster", {
  ## cell order is by row
  expect_identical(image_pal(r, cols), image_pal(as.vector(t(m)), cols))
  expect_identical(image_pal(r, cols, zlim = c(1, 3)), image_pal(as.vector(t(m)), cols, zlim = c(1, 3)))
  expect_identical(image_pal(r, native = TRUE), image_pal(m, native = TRUE))
  ## first layer is used
  expect_identical(image_pal(c(r, r * 2), cols), image_pal(r, cols))
})

test_that("image_raster returns SpatRaster for SpatRaster", {
  x <- image_raster(r, col = cols)
  expect_s4_class(x, "SpatRaster")
  expect_true(terra::compareGeom(x, r, lyrs = FALSE))
  expect_identical(names(x), c("red", "green", "blue"))
  expect_true(terra::has.RGB(x))
  expect_equal(unname(terra::values(x)), unname(t(col2rgb(image_pal(r, cols)))))

  ## transparency gives 4 layers, and missing is transparent
  x <- image_raster(r, col = paste0(cols, "80"), breaks = c(0, 2, 4, 6))
  expect_identical(names(x), c("red", "green", "blue", "alpha"))
  expect_equal(terra::values(x[[4]], mat = FALSE), c(128, 128, 128, 128, 128, 0))
  expect_equal(terra::nlyr(image_raster(c(r, r))), 3)
})

test_that("image_raster values are the same for raster and terra", {
  skip_if_not_installed("raster")
  a <- image_raster(raster::raster(m), col = cols)
  expect_s4_class(a, "BasicRaster")
  expect_equal(unname(raster::values(a)), unname(terra::values(image_raster(r, col = cols))))
})

test_that("image_hex works with SpatRaster", {
  expect_identical(image_hex(r), image_hex(m))
  a <- array(c(1:23, NA), c(2, 3, 4))
  for (n in 2:4) {
    expect_identical(image_hex(terra::rast(a[, , 1:n])), image_hex(a[, , 1:n]))
  }
  expect_error(image_hex(terra::rast(array(1, c(2, 2, 5)))), "cannot interpret 5 bands")
})
