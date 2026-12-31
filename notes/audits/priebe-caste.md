# Audit whether Priebe’s participation gains are confined to SC/ST women

[Priebe (2017), pp. 511–513](https://doi.org/10.1080/13600818.2017.1298740) attributes the participation gains to women from Scheduled Castes or Scheduled Tribes (SC/ST). Table 4, specification 1, compares everyone with SC/ST women under a male leader. To compare female and male leaders among other women, divide F2 by F3. Both share the same reference group, which cancels.

| Outcome | SC/ST women, F1 | Other women, F2 / F3 | Ratio of the two contrasts |
|---|---:|---:|---:|
| Voting | 5.573 | 3.294 | 1.692 |
| Attendance | 1.761 | 1.802 | 0.977 |
| Issues raised | 1.370 | 0.614 | 2.232 |
| Met official | 2.048 | 0.899 | 2.279 |

Eight of the fifteen reconstructed odds ratios among other women exceed one. The pattern varies by outcome. For voting, 7.088 divided by 2.152 gives 3.294. The significance markers on those two cells concern comparisons with the base group. Testing whether the ratio differs from one needs the covariance of the estimates. The table provides neither that nor a direct test for the contrast between groups. These are conditional odds, and group-specific changes in probabilities cannot be recovered from these entries.

## Reproduce from the published tables

Run `Rscript --vanilla scripts/audits/priebe-caste.R` and `make check`.

[Transcribed inputs](../../data/audits/priebe-caste.csv) · [Calculations](../../output/replication/priebe-caste.csv)
