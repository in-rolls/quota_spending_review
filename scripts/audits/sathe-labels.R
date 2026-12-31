x <- read.csv("data/audits/sathe-labels.csv")
# Replicate the paper's respondent-level z-test. The tables omit the
# village means needed to estimate sampling variation across villages.
result <- transform(x, difference = mean_a - mean_b, se = sqrt(sd_a^2 / n_a + sd_b^2 / n_b))
result$p <- 2 * pnorm(-abs(result$difference / result$se))
result$agrees <- (result$p < .05) == result$journal_significant
write.csv(result, "output/replication/sathe-labels.csv", row.names = FALSE)
