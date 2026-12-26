## index as calculated by NASA's smigen.cpp, for 8-bit output
smigen_index <- function(x, min, max, log = FALSE) {
  x <- pmin(pmax(x, min), max)
  if (log) {
    slope <- (log10(max) - log10(min)) / 250
    value <- (log10(x) - log10(min)) / slope
  } else {
    slope <- (max - min) / 250
    value <- (x - min) / slope
  }
  as.integer(value + 0.5)
}

test_that("sst_pal matches the NASA scaling", {
  p <- sst_pal(palette = TRUE)
  expect_length(p$cols, 251)
  expect_length(p$breaks, 251)
  x <- c(as.vector(oisst), seq(-5, 50, length.out = 5000))
  x <- x[!is.na(x)]
  expect_identical(sst_pal(x), p$cols[smigen_index(x, -2, 45) + 1L])
})

test_that("chl_pal matches the NASA scaling", {
  p <- chl_pal(palette = TRUE)
  expect_length(p$cols, 251)
  expect_length(p$breaks, 251)
  x <- c(as.vector(chl), 10^seq(-4, 3, length.out = 5000))
  x <- x[!is.na(x)]
  expect_identical(chl_pal(x), p$cols[smigen_index(x, 0.01, 20, log = TRUE) + 1L])
  expect_identical(chl_pal(c(0, 0.01)), p$cols[c(1L, 1L)])
})

test_that("NASA colours are from the original tables, without missing data black", {
  ## indexes 0, 1, 250 of palette_sst.txt and palette_chl_etc.txt
  expect_identical(substr(sst_pal(palette = TRUE)$cols[c(1, 2, 251)], 1, 7),
                   rgb(c(91, 99, 197), c(10, 9, 189), c(118, 139, 189), maxColorValue = 255))
  expect_identical(substr(chl_pal(palette = TRUE)$cols[c(1, 2, 251)], 1, 7),
                   rgb(c(0, 144, 125), c(0, 0, 0), c(0, 111, 0), maxColorValue = 255))
  expect_identical(substr(sst_pal(10)[10], 1, 7), "#C5BDBD")
  expect_identical(substr(chl_pal(10)[10], 1, 7), "#7D0000")
})

test_that("documented use with image() gives the same colours as data", {
  p <- chl_pal(palette = TRUE)
  x <- as.vector(chl)
  expect_identical(image_pal(x, p$cols, breaks = c(p$breaks, 1000)), substr(chl_pal(x), 1, 7))
  p <- sst_pal(palette = TRUE)
  x <- as.vector(oisst)
  expect_identical(image_pal(x, p$cols, breaks = c(p$breaks, 45)), substr(sst_pal(x), 1, 7))
})
