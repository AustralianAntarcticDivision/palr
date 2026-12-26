.datetimeFrom <- function(x) {
  as.POSIXct(x, tz = "UTC")
}

.is_datetime <- function(x) inherits(x, c("Date", "POSIXt"))

## dates and date-times to seconds (so they can be mixed), time differences to
## plain numbers in their own units, anything else unchanged
.datetime_number <- function(x) {
  if (.is_datetime(x)) return(as.numeric(.datetimeFrom(x)))
  if (inherits(x, "difftime")) return(as.numeric(x))
  x
}
