x <- read.csv("data/audits/gajwani-roads.csv")
gap <- function(y) 1000 * (y[x$status == "Reserved"] - y[x$status == "Unreserved"])
result <- data.frame(
  baseline_m = gap(x$km1991), endline_m = gap(x$km2005),
  difference_in_changes_m = gap(x$km2005) - gap(x$km1991),
  published_difference_m = gap(x$reported_change_km)
)
write.csv(result, "output/replication/gajwani-roads.csv", row.names = FALSE)
