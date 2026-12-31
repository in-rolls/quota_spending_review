# Audit the identical water estimates in Priebe’s Table 6

[Priebe (2017), Table 6, p. 515](https://doi.org/10.1080/13600818.2017.1298740) uses a binary model for improved water access and an ordered model for satisfaction with the water source. The two rows have different meanings.

| Outcome | Leader | Leader with index 1 | Index 1 | Leader with index 2 | Index 2 |
|---|---:|---:|---:|---:|---:|
| Improved source | .583 | .586 | .792 | .615 | 1.026 |
| Satisfaction | .583* | .586* | .792** | .615* | 1.026 |

The script compares all 66 pairs among the twelve outcomes, column by column. Only this pair matches in any corresponding column, and it matches in all five. Different standard errors can produce different significance markers at the same rounded estimate. The comparison flags a possible reporting error. The printed table cannot determine which row, if either, needs replacing. Keep the access and satisfaction evidence separate pending regression output.

## Reproduce from the published tables

Run `Rscript --vanilla scripts/audits/priebe-water.R` and `make check`.

[Transcribed inputs](../../data/audits/priebe-water.csv) · [Calculations](../../output/replication/priebe-water.csv)
