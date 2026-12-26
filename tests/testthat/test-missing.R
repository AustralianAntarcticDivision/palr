test_that("evenly spaced values map to their own colours", {
  for (n in c(50, 84, 100)) {
    pal <- as.character(seq_len(n))
    expect_identical(d_pal(seq_len(n), pal), pal)
  }
})

test_that("missing values handled", {
  expect_message(expect_true(is.na(d_pal(NA))))
  expect_equal(d_pal(c(NA, 1)), c(NA, "#4B0055"))
  expect_equal(d_pal(c(NA, 1, 10)), c(NA, "#4B0055", "#FDE333"))
})

test_that("constant data maps to a colour, not NA", {
  cc <- d_pal(c(2, 2, 2))
  expect_true(all(!is.na(cc)))
  expect_length(unique(cc), 1L)
  cc <- d_pal(c(2, NA, 2))
  expect_true(is.na(cc[2]))
  expect_false(anyNA(cc[c(1, 3)]))

  ic <- image_pal(rep(3, 5))
  expect_true(all(!is.na(ic)))
})

test_that("infinite values do not change the colours of finite values", {
  x <- c(-Inf, 1, 2, 3, Inf)
  cols <- c("#000000", "#777777", "#FFFFFF")

  expect_identical(image_pal(x, cols), c(NA, cols, NA))
  expect_identical(d_pal(x, cols), c(NA, cols, NA))
  expect_identical(d_pal(Inf, cols), NA_character_)
})

test_that("dates, date-times and time differences map like numbers", {
  cols <- c("#000000", "#777777", "#FFFFFF")
  dates <- as.Date("2020-01-01") + c(0, 1, NA, 2)
  expected <- cols[c(1, 2, NA, 3)]
  for (x in list(dates, as.POSIXct(dates), as.POSIXlt(dates), dates - dates[1])) {
    expect_identical(d_pal(x, cols), expected)
    expect_identical(image_pal(x, cols), expected)
  }
  ## zlim may be either date class
  zlim <- as.Date(c("2020-01-01", "2020-01-02"))
  expect_identical(image_pal(dates, cols, zlim = zlim), cols[c(1, 3, NA, NA)])
  expect_identical(image_pal(dates, cols, zlim = as.POSIXct(zlim)), cols[c(1, 3, NA, NA)])
  expect_error(image_pal(dates, cols, zlim = c(0, 1)), "date-times")
  expect_error(image_pal(1:3, cols, zlim = zlim), "date-times")
  ## time differences with zlim in other units, or as numbers
  hrs <- as.difftime(0:2, units = "hours")
  expect_identical(image_pal(hrs, cols, zlim = as.difftime(c(0, 120), units = "mins")), cols)
  expect_identical(image_pal(hrs, cols, zlim = c(0, 2)), cols)
  ## the same for breaks, a value equal to a break is in the interval below it
  for (breaks in list(hrs, as.difftime(c(0, 60, 120), units = "mins"), 0:2)) {
    expect_identical(image_pal(hrs, cols[1:2], breaks = breaks), cols[c(1, 1, 2)])
  }
})

test_that("zlim may be in either order", {
  cols <- hcl.colors(10)
  expect_identical(image_pal(volcano, cols, zlim = c(170, 100)),
                   image_pal(volcano, cols, zlim = c(100, 170)))
})
