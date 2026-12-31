x <- read.csv("data/audits/priebe-vote.csv")
# Illustrate the conditional odds ratio at the descriptive male-led rate.
# Computing the fitted average probability requires the original covariates.
out <- transform(x,
  raw_gap = female_raw - male_raw,
  odds_increase_percent = 100 * (odds_ratio - 1),
  implied_at_reference = plogis(qlogis(male_raw) + log(odds_ratio)),
  literal_claim = male_raw * (1 + claimed_percent / 100)
)
write.csv(out, "output/replication/priebe-vote.csv", row.names = FALSE)
