mesh <- list(vb = rbind(c(0, 1, 1, 0, 2), c(0, 0, 1, 1, 0), c(1, 2, 3, 4, 5), 1),
             it = cbind(c(2, 5, 3)), ib = cbind(c(1, 2, 3, 4)))
cc <- hcl.colors(24)

test_that("mesh_pal maps mean of vertices", {
  expect_identical(mesh_pal(mesh, cc), image_pal(1:5, cc))
  expect_identical(mesh_pal(mesh, cc, meshColor = "faces"),
                   image_pal(c(10 / 3, 2.5), cc))
  expect_identical(mesh_pal(mesh, cc, meshColor = "edges"),
                   image_pal(c(3.5, 4, 2.5, 1.5, 2.5, 3.5, 2.5), cc))
  expect_false(anyNA(mesh_pal(mesh, meshColor = "edges")))
})

test_that("mesh_pal arguments", {
  m <- mesh
  m$meshColor <- "faces"
  expect_length(mesh_pal(m), 2)
  expect_length(mesh_pal(m, meshColor = "vertices"), 5)
  expect_identical(mesh_pal(mesh, cc, pal_dim = 1), image_pal(mesh$vb[1, ], cc))
  expect_identical(mesh_pal(mesh, cc, breaks = c(1, 3, 5)), image_pal(1:5, cc, breaks = c(1, 3, 5)))
  expect_identical(mesh_pal(mesh, cc, zlim = c(2, 4)), image_pal(1:5, cc, zlim = c(2, 4)))
  expect_error(mesh_pal(mesh, pal_dim = 4), "pal_dim")
  expect_error(mesh_pal(mesh["vb"], meshColor = "faces"), "no faces")

  ## homogeneous coordinates
  h <- mesh
  h$vb <- h$vb * 2
  expect_identical(mesh_pal(h), mesh_pal(mesh))

  ## points and segments come first
  m <- mesh
  m$ip <- 5L
  m$is <- cbind(c(1, 2))
  expect_identical(mesh_pal(m, cc, meshColor = "faces"),
                   image_pal(c(5, 1.5, 10 / 3, 2.5), cc))
})
