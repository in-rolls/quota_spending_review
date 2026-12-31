# Run sh scripts/fetch_qss.sh from the review root to obtain the pinned extract.
v <- read.csv("data/replication/qss.csv")
stopifnot(nrow(v) == 322, all(table(v$GP) == 2), !anyNA(v[c("water", "reserved", "GP")]))
g <- aggregate(water ~ GP + reserved, v, mean)
stopifnot(nrow(g) == 161, all(g$reserved %in% 0:1), sum(g$reserved) == 54)
# Two villages per council give each council equal weight in the village contrast.
treated <- g$water[g$reserved == 1]
control <- g$water[g$reserved == 0]
estimate <- function(pooled) {
  fit <- t.test(treated, control, var.equal = pooled)
  data.frame(
    model = if (pooled) "Pooled" else "Welch",
    reserved_n = length(treated), open_n = length(control),
    reserved_sd = sd(treated), open_sd = sd(control),
    estimate = mean(treated) - mean(control), se = fit$stderr,
    df = unname(fit$parameter), lower = fit$conf.int[1], upper = fit$conf.int[2],
    p = fit$p.value
  )
}
results <- rbind(estimate(TRUE), estimate(FALSE))
write.csv(results, "output/replication/water_variance.csv", row.names = FALSE)
