#' Map mesh values to colours
#'
#' Colours for the elements of a mesh, using the same colour mapping as
#' [image_pal()]. By default this is by the z coordinate, use `pal_dim` to choose
#' another.
#'
#' The input is a 'mesh3d' object as used by the 'rgl' package, a list with
#' vertices `vb` and any of the indexes `ip` (points), `is` (segments),
#' `it` (triangles), and `ib` (quads). The number and order of colours matches
#' the 'rgl' definition of 'meshColor':
#'
#' - "vertices", one colour for each vertex (column of `vb`)
#' - "faces", one colour for each point, segment, triangle, and quad (in that order)
#' - "edges", one colour for each segment, the 3 edges of each triangle, and
#'  the 4 edges of each quad (in that order)
#'
#' The value of a face or an edge is the mean of its vertices.
#'
#' Note that 'rgl' (at least version 1.3.36) applies "edges" colours to each end of
#' each edge, rather than to each edge as documented. To get one colour per edge
#' with `rgl::wire3d()` use `rep(cols, each = 2)`, this works for a mesh with only
#' one type of primitive (triangles or quads, not both).
#'
#' @inheritParams image_pal
#' @param x mesh3d object
#' @param meshColor one of "vertices", "faces", or "edges", if `NULL` the value
#' stored in the mesh is used, or "vertices" if there isn't one
#' @param pal_dim the coordinate to map to colour, 1, 2, or 3 for x, y, or z
#'
#' @return vector of hex colours
#' @export
#'
#' @examples
#' ## one quad and one triangle
#' mesh <- list(vb = rbind(x = c(0, 1, 1, 0, 2),
#'                         y = c(0, 0, 1, 1, 0),
#'                         z = c(1, 2, 3, 4, 5), 1),
#'              it = cbind(c(2, 5, 3)),
#'              ib = cbind(c(1, 2, 3, 4)))
#' mesh_pal(mesh)
#' mesh_pal(mesh, meshColor = "faces")
#' mesh_pal(mesh, meshColor = "edges", col = hcl.colors(24))
mesh_pal <- function(x, col, ..., breaks = NULL, n = NULL, zlim = NULL,
                     meshColor = NULL, pal_dim = 3L) {
  if (is.null(meshColor)) meshColor <- x$meshColor
  if (is.null(meshColor)) meshColor <- "vertices"
  meshColor <- match.arg(meshColor, c("vertices", "faces", "edges"))
  if (!pal_dim %in% 1:3) stop("'pal_dim' must be 1, 2, or 3")

  vals <- x$vb[pal_dim, ]
  ## vertices are homogeneous coordinates
  if (nrow(x$vb) > 3L) vals <- vals / x$vb[4L, ]

  if (meshColor == "faces") {
    ip <- if (is.null(x$ip)) NULL else matrix(x$ip, nrow = 1L)
    vals <- unlist(lapply(list(ip, x$is, x$it, x$ib), .index_mean, vals = vals))
  }
  if (meshColor == "edges") {
    vals <- unlist(lapply(list(x$is, .tri_to_edge(x$it), .quad_to_edge(x$ib)),
                          .index_mean, vals = vals))
  }
  if (is.null(vals)) stop(sprintf("no %s in mesh", meshColor))
  image_pal(unname(vals), col = col, breaks = breaks, n = n, zlim = zlim)
}

## mean value for each column of a matrix of vertex index
.index_mean <- function(index, vals) {
  if (length(index) < 1L) return(NULL)
  colMeans(matrix(vals[index], nrow(index)))
}

## 2-row index of the edges, all edges of the first primitive then the second ...
.tri_to_edge <- function(x) {
  if (is.null(x)) return(NULL)
  matrix(x[c(1, 2, 2, 3, 3, 1), ], 2L)
}
.quad_to_edge <- function(x) {
  if (is.null(x)) return(NULL)
  matrix(x[c(1, 2, 2, 3, 3, 4, 4, 1), ], 2L)
}
