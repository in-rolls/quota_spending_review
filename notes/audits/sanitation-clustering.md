# Audit village clustering in Chaturvedi, Das and Mahajan

**Table 2 reports village clustering.** All five regressions in the [archived Stata script](https://github.com/in-rolls/quota_sanitation/blob/775d9c6cecbb26850613f8a247acff09ee2e047d/code/table_2.do#L86-L105) specify `vce(robust)`. Four absorb village indicators and one absorbs household indicators. Those indicators adjust the fitted means. They do not allow errors within a village to move together. The [Table 4 script](https://github.com/in-rolls/quota_sanitation/blob/775d9c6cecbb26850613f8a247acff09ee2e047d/code/table_4.do) explicitly clusters by village. This discrepancy concerns Table 2.

The R check covers four columns. The printed standard errors for columns 1 and 3–5 match the respondent-level heteroskedasticity adjustment (HC1) to published precision. Clustering allows answers from the same village to move together. Holding the observations and coefficients fixed gives the following comparison for the female-by-village-Muslim-share interaction.

| Outcome | Estimate | Printed SE | Village SE | Village p |
|---|---:|---:|---:|---:|
| Toilet use | .125 | .0434 | .0604 | .039 |
| Rank first | .336 | .220 | .223 | .133 |
| Rank in top two | .434 | .200 | .232 | .063 |
| Rank in top three | .378 | .184 | .156 | .016 |

The top-two result crosses the 5% threshold. The top-three estimate becomes more precise. Explicit village indicators and sandwich::vcovCL reproduce the clustered calculation when both estimators count all village indicators in the small-sample correction. That convention gives .257 for the top-two standard error. The default fixest adjustment above excludes indicators nested within clusters. We inspected the deposited Stata instructions and reran the models in R. We have not executed Stata or independently reconstructed column 2. [Independent check](../../output/replication/sanitation_inference.csv)

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R sanitation` and `make check`.

[sanitation](../../output/replication/sanitation.csv) · [sanitation_inference](../../output/replication/sanitation_inference.csv)
