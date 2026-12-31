# Audit whether Priebe’s participation subgroups recover the totals

Table A2 reports equally sized asset groups. Their means fail to recover 24 of 28 available totals under the displayed sample sizes. One binary mean is 1.47.

[Priebe (2017), pp. 508, 510 and 520](https://doi.org/10.1080/13600818.2017.1298740) splits the same 320 respondents per leader sex three ways. Each total should equal the subgroup means weighted by their counts if the samples and weights are as shown. Allow .005 rounding error for the total and another .005 for the weighted average. This assumes two-decimal reporting with trailing zeros suppressed.

| Split | Totals outside rounding tolerance | Example |
|---|---:|---|
| Table 3A, respondent caste | 4/30 | Female-led attendance .96 exceeds both .94 and .87 |
| Table 3B, caste match with leader | 5/30 | Female-led attendance .71 and .83 imply .760 against .96 in 3A |
| Table A2 upper panel, assets | 24/28 | Issues raised, female-led, 3.80 and 5.09 imply 4.445 against 4.23 |

The A2 attendance cells are blank. For information about meetings, A2 reports .82 versus .92, reversing the direction in 3A (.92 versus .72). A2 column VI shows 1.47 on the 0–1 scale. No reweighting can make that a binary mean.

**Could different weights explain the rest?** Excluding attendance and information, a hypothetical 214/106 split in each leader group recovers 24 of 26 totals within tolerance. The printed 160/160 split recovers four. We searched all positive integer splits, so 214 is a diagnostic example, not an estimate of the true count. Item-specific denominators, weights or transcription errors remain possible. The regression files are unavailable.

## Reproduce from the published tables

Run `Rscript --vanilla scripts/audits/priebe-groups.R` and `make check`.

[Transcribed inputs](../../data/audits/priebe-groups.csv) · [Calculations](../../output/replication/priebe-groups.csv) · [Alternative group sizes](../../output/replication/priebe-weights.csv)
