# Table 5, p. 514. Permit rounding ties on either side and ignore the
# total column when testing the p-values, giving the paper extra latitude.
x <- read.csv("data/audits/priebe-tests.csv")
n <- 320
counts <- function(mean) which(abs((0:n) / n - mean) <= .005 + 1e-12) - 1L
binary <- function(k) rep(c(1, 0), c(k, n - k))
check <- function(female, male, p) {
  candidates <- expand.grid(f = counts(female), m = counts(male), pooled = c(TRUE, FALSE))
  probabilities <- mapply(function(f, m, pooled) {
    t.test(binary(f), binary(m), var.equal = pooled, alternative = "less")$p.value
  }, candidates$f, candidates$m, candidates$pooled)
  two <- 2 * pmin(probabilities, 1 - probabilities)
  feasible <- function(v) any(abs(v - p) <= .005 + 1e-12)
  data.frame(
    pairs = nrow(candidates) / 2, min_two = min(two), max_two = max(two),
    two_sided = feasible(two), female_lower = feasible(probabilities),
    female_higher = feasible(1 - probabilities)
  )
}
result <- cbind(x, do.call(rbind, Map(check, x$female, x$male, x$p)))
write.csv(result, "output/replication/priebe-tests.csv", row.names = FALSE)
