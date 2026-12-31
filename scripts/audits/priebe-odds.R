x <- read.csv("data/audits/priebe-odds.csv")
cells <- stack(x[c("F1", "F2", "F3")])
result <- data.frame(
  outcome = rep(x$outcome, 3), column = cells$ind, printed = cells$values,
  possible_odds_ratio = is.finite(cells$values) & cells$values > 0
)
write.csv(result, "output/replication/priebe-odds.csv", row.names = FALSE)
