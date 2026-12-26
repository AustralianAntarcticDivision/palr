pals <- list(sst_pal, chl_pal, ice_pal, bathy_deep_pal, dirty_pal)

test_that("values and I() are always data", {
  for (pal in pals) {
    br <- pal(palette = TRUE)$breaks
    x <- c(br[c(1, 20, 100, 200)], -1e5, 1e5, NA)
    expected <- pal(x)
    expect_length(expected, length(x))
    expect_identical(pal(values = x), expected)
    expect_identical(pal(I(x)), expected)
    ## one at a time
    expect_identical(vapply(x, function(v) pal(values = v), ""), expected)
    expect_identical(vapply(x, function(v) pal(I(v)), ""), expected)
    ## none
    expect_identical(pal(values = numeric()), character())
    expect_identical(pal(I(numeric())), character())
    expect_identical(pal(values = NULL), character())
    ## with other arguments
    expect_identical(pal(values = x[2], alpha = 0.5), pal(x, alpha = 0.5)[2])
  }
})

test_that("a single number is still n colours", {
  for (pal in pals) {
    expect_length(pal(15), 15)
    expect_length(pal(1), 1)
    expect_length(pal(0), 0)
    expect_type(pal(), "closure")
    expect_length(pal()(3), 3)
    expect_error(pal(-1.5), "values = x")
    expect_error(pal(NA), "values = x")
    expect_error(pal(1:3, values = 1:3), "only one of")
  }
})
