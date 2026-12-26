# Example sea surface temperature and chlorophyll-a data

Two small matrices of real data, `oisst` is sea surface temperature
(SST) and `chl` is chlorophyll-a.

## Details

`oisst` is daily OISST in degrees Celsius for 2016-06-11, at 0.25 degree
resolution. The region is south-east Australia and New Zealand, and the
ocean south of them, longitude 140 to 180 and latitude -65 to -30. It is
oriented for
[`graphics::image()`](https://rdrr.io/r/graphics/image.html), rows are
longitude (west to east) and columns are latitude (south to north).

`chl` is daily 'VIIRS' chlorophyll-a in mg/m^3 for 2026-06-15, from near
Tasmania. The region is longitude 140 to 160 and latitude -43 to -40. It
is oriented for
[`graphics::rasterImage()`](https://rdrr.io/r/graphics/rasterImage.html),
rows are latitude (north to south) and columns are longitude (west to
east). Missing values are `NaN`.

Created using scripts in data-raw/ using the `raadtools` package.

## References

Reynolds, et al. (2007) Daily High-resolution Blended Analyses.
Available from 'NOAA' search for 'OISST'.

Climatology is based on 1971-2000 OI.v2 SST, Satellite data: Navy NOAA19
METOP AVHRR, Ice data: NCEP ice. Source: NOAA/National Climatic Data
Center.

## Examples

``` r
dim(oisst)
#> [1] 160 140
sst <- sst_pal(palette = TRUE)
image(seq(140, 180, length.out = nrow(oisst) + 1), seq(-65, -30, length.out = ncol(oisst) + 1),
      oisst, col = sst$cols, breaks = c(sst$breaks, 45), useRaster = TRUE,
      xlab = "", ylab = "")


dim(chl)
#> [1]  72 480
pal <- chl_pal(palette = TRUE)
image(t(chl[nrow(chl):1, ]), col = pal$cols, breaks = c(pal$breaks, 1000))
```
