cols2 <- c("#FF000080", "#0000FF80")

test_that("image_pal keeps alpha with breaks", {
  expect_identical(image_pal(1:2, breaks = c(1, 1.5, 2), col = cols2), cols2)
  ## opaque is still without alpha
  expect_identical(image_pal(1:2, breaks = c(1, 1.5, 2), col = c("red", "blue")),
                   c("#FF0000", "#0000FF"))
})

test_that("image_raster has 4 bands only if there is transparency", {
  skip_if_not_installed("raster")
  m <- matrix(c(1, 2, 3, NA), 2)
  r <- image_raster(m, col = cols2)
  expect_equal(raster::nlayers(r), 4)
  ## raster is by row 1, 3, 2, NA (midpoint goes to the lower colour, as image() does)
  expect_equal(unname(raster::values(r)),
               rbind(c(255, 0, 0, 128), c(0, 0, 255, 128), c(255, 0, 0, 128), c(255, 255, 255, 0)))
  r <- image_raster(m, col = cols2, breaks = c(1, 2, 3))
  expect_equal(raster::nlayers(r), 4)
  expect_equal(raster::nlayers(image_raster(m)), 3)
  ## explicitly opaque
  expect_equal(raster::nlayers(image_raster(m, col = sst_pal)), 3)
})

test_that("image_stars has 4 bands only if there is transparency", {
  skip_if_not_installed("stars")
  s <- stars::st_as_stars(volcano)
  a <- image_stars(s, col = cols2)
  expect_equal(unname(dim(a)), c(dim(volcano), 4))
  expect_true(all(a[[1]][, , 4] == 128))
  expect_equal(unname(dim(image_stars(s))), c(dim(volcano), 3))
})

test_that("native raster", {
  m <- matrix(c(1, 2, 3, 4, NA, 6), 2)
  im <- image_pal(m, native = TRUE)
  expect_s3_class(im, "nativeRaster")
  expect_identical(dim(im), dim(m))
  expect_type(unclass(im), "integer")
  expect_error(image_pal(1:10, native = TRUE), "must be a matrix")

  ## red, blue by row (ABGR)
  im <- image_pal(matrix(1:2, 1), col = c("red", "blue"), native = TRUE)
  expect_identical(as.vector(unclass(im)), c(-16776961L, -65536L))
  ## missing is transparent, half-transparent black is the NA bit pattern
  im <- image_pal(matrix(c(1, NA, 2), 1), col = c("#00000080", "white"), native = TRUE)
  expect_identical(as.vector(unclass(im)), c(NA, 0L, -1L))
})

test_that("native raster matches png", {
  skip_if_not_installed("png")
  cols <- hcl.colors(20, alpha = 0.3)
  m <- volcano
  m[3, 5] <- NA
  im <- image_pal(m, col = cols, native = TRUE)
  f <- tempfile(fileext = ".png")
  on.exit(unlink(f))
  png::writePNG(im, f)
  a <- round(png::readPNG(f) * 255)
  expect_identical(dim(a), c(dim(m), 4L))
  hex <- image_pal(m, col = cols)
  ok <- !is.na(hex)
  expect_equal(matrix(a, ncol = 4)[ok, ], unname(t(col2rgb(hex[ok], alpha = TRUE))))
  expect_equal(a[3, 5, 4], 0)
})
