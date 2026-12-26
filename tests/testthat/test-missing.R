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
