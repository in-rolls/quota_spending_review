# Audit village clustering in Chaturvedi, Das and Mahajan

**Table 2 reports village clustering.** The printed standard errors for columns 1 and 3–5 match the respondent-level heteroskedasticity adjustment (HC1) to published precision. Clustering allows answers from the same village to move together. Holding the observations and coefficients fixed gives the following comparison for the female-by-village-Muslim-share interaction.

| Outcome | Estimate | Printed SE | Village SE | Village p |
|---|---:|---:|---:|---:|
| Toilet use | .125 | .0434 | .0604 | .039 |
| Rank first | .336 | .220 | .223 | .133 |
| Rank in top two | .434 | .200 | .232 | .063 |
| Rank in top three | .378 | .184 | .156 | .016 |

The top-two result crosses the 5% threshold. The top-three estimate becomes more precise. Explicit village indicators and sandwich::vcovCL reproduce the clustered calculation when both estimators count all village indicators in the small-sample correction. That convention gives .257 for the top-two standard error. The default fixest adjustment above excludes indicators nested within clusters. The original code is needed to establish how the authors produced the printed numbers. [Independent check](../../output/replication/sanitation_inference.csv)

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R sanitation` and `make check`.

[sanitation](../../output/replication/sanitation.csv) · [sanitation_inference](../../output/replication/sanitation_inference.csv)
