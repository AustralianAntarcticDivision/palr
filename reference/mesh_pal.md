# Map mesh values to colours

Colours for the elements of a mesh, using the same colour mapping as
[`image_pal()`](https://australianantarcticdivision.github.io/palr/reference/image_pal.md).
By default this is by the z coordinate, use `pal_dim` to choose another.

## Usage

``` r
mesh_pal(
  x,
  col,
  ...,
  breaks = NULL,
  n = NULL,
  zlim = NULL,
  meshColor = NULL,
  pal_dim = 3L
)
```

## Arguments

- x:

  mesh3d object

- col:

  function to generate colours, or a vector of hex colours

- ...:

  ignored

- breaks:

  optionally used to specify colour mapping

- n:

  optionally used to specify density of colours from `col` (ignored if
  `breaks` is set)

- zlim:

  numeric range to clamp values to an absolute scale (ignored if
  `breaks` is set), in either order, and date-times if `x` is

- meshColor:

  one of "vertices", "faces", or "edges", if `NULL` the value stored in
  the mesh is used, or "vertices" if there isn't one

- pal_dim:

  the coordinate to map to colour, 1, 2, or 3 for x, y, or z

## Value

vector of hex colours

## Details

The input is a 'mesh3d' object as used by the 'rgl' package, a list with
vertices `vb` and any of the indexes `ip` (points), `is` (segments),
`it` (triangles), and `ib` (quads). The number and order of colours
matches the 'rgl' definition of 'meshColor':

- "vertices", one colour for each vertex (column of `vb`)

- "faces", one colour for each point, segment, triangle, and quad (in
  that order)

- "edges", one colour for each segment, the 3 edges of each triangle,
  and the 4 edges of each quad (in that order)

The value of a face or an edge is the mean of its vertices.

Note that 'rgl' (at least version 1.3.36) applies "edges" colours to
each end of each edge, rather than to each edge as documented. To get
one colour per edge with `rgl::wire3d()` use `rep(cols, each = 2)`, this
works for a mesh with only one type of primitive (triangles or quads,
not both).

## Examples

``` r
## one quad and one triangle
mesh <- list(vb = rbind(x = c(0, 1, 1, 0, 2),
                        y = c(0, 0, 1, 1, 0),
                        z = c(1, 2, 3, 4, 5), 1),
             it = cbind(c(2, 5, 3)),
             ib = cbind(c(1, 2, 3, 4)))
mesh_pal(mesh)
#> [1] "#FFFFC8" "#FBE49A" "#F5A100" "#E13C00" "#7D0025"
mesh_pal(mesh, meshColor = "faces")
#> [1] "#7D0025" "#FFFFC8"
mesh_pal(mesh, meshColor = "edges", col = hcl.colors(24))
#> [1] "#91D74E" "#FDE333" "#008097" "#4B0055" "#008097" "#91D74E" "#008097"
```
