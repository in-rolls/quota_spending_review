x <- read.csv("data/audits/priebe-caste.csv")
# Table 4, specification 1. Each printed odds ratio uses the same base
# category. Subtracting the underlying log coefficients cancels that base.
result <- transform(x, sc_st = f1, other = f2 / f3, ratio_of_odds_ratios = f1 * f3 / f2)
write.csv(result, "output/replication/priebe-caste.csv", row.names = FALSE)
