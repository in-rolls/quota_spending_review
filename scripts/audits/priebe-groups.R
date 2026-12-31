x <- read.csv("data/audits/priebe-groups.csv")
# Two rounded subgroup means can move their weighted average by .005;
# the printed overall mean can move by another .005 in the other direction.
compare <- function(panel, leader, total, a, b, n) {
  implied <- (n * a + (320 - n) * b) / 320
  data.frame(
    panel, leader, outcome = x$outcome, total, a, b, n_a = n, n_b = 320 - n, implied,
    inconsistent = abs(total - implied) > .01 + 1e-12
  )
}
results <- with(x, rbind(
  compare("3A", "female", f, f_sc, f_other, 154),
  compare("3A", "male", m, m_sc, m_other, 148),
  compare("3B", "female", f, f_same, f_diff, 186),
  compare("3B", "male", m, m_same, m_diff, 172),
  compare("A2", "female", asset_f, f_low, f_high, 160),
  compare("A2", "male", asset_m, m_low, m_high, 160)
))
write.csv(results, "output/replication/priebe-groups.csv", row.names = FALSE)
print(with(results, table(panel, inconsistent, useNA = "ifany")))
# Check how many discrepancies could be resolved by a different common
# low-asset count. Omit the missing and out-of-range rows from this diagnostic.
fit <- do.call(rbind, lapply(c("female", "male"), function(sex) {
  rows <- subset(results, panel == "A2" & leader == sex & !outcome %in% c("Attendance", "Information"))
  matches <- vapply(1:319, function(k) {
    sum(abs(rows$total - (k * rows$a + (320 - k) * rows$b) / 320) <= .01 + 1e-12)
  }, integer(1))
  data.frame(leader = sex, low_asset_count = 1:319, matches)
}))
write.csv(fit, "output/replication/priebe-weights.csv", row.names = FALSE)
print(subset(fit, low_asset_count %in% c(160, 214)))
