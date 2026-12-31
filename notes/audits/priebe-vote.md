# Audit Priebe’s 457 percent voting claim

An odds ratio of 4.570 means 357% higher odds. The descriptive voting rates are 97% and 90%, a seven-point gap.

[Priebe (2017), pp. 508, 511–512](https://doi.org/10.1080/13600818.2017.1298740) interprets the baseline voting result as a 457% increase in likelihood in the next election. Tables 3A and 4 label the outcome voting in the last election. Odds are the probability divided by its complement.

At an illustrative 90% probability the odds are 9. Multiplying those odds by 4.57 gives a probability of 97.63%. Applying a 457% increase directly to 90% would give 501.3%, which is impossible. The 90% reference is an unadjusted group average. Recovering an average adjusted probability difference requires fitted values for the original respondents. The study compares leader sex and cannot by itself establish a causal quota effect.

## Reproduce from the published tables

Run `Rscript --vanilla scripts/audits/priebe-vote.R` and `make check`.

[Transcribed inputs](../../data/audits/priebe-vote.csv) · [Calculations](../../output/replication/priebe-vote.csv)
