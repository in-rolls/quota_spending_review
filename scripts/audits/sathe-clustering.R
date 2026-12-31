x <- read.csv("data/audits/sathe-clustering.csv")
# For 20 respondents per village, each has 19 correlated peers. The variance
# multiplier assumes a common intravillage correlation and independent villages.
x$gap <- x$female - x$male
x$independent_se <- with(x, sqrt((sd_f^2 + sd_m^2) / (20 * villages_per_group)))
x$rho_threshold <- pmax(0, ((x$gap / (qnorm(.975) * x$independent_se))^2 - 1) / 19)
result <- do.call(rbind, lapply(c(0, .01, .05, .10), function(rho) {
  se <- x$independent_se * sqrt(1 + 19 * rho)
  data.frame(x, rho, se, p = 2 * pnorm(-abs(x$gap / se)))
}))
write.csv(result, "output/replication/sathe-clustering.csv", row.names = FALSE)
