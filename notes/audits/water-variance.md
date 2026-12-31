# Audit equal-variance inference for Chattopadhyay and Duflo’s water count

Table V reports +9.09 (SE 4.02) for West Bengal wells and hand pumps. Section 4.2 describes a Moulton correction for within-council correlation. The [baseline](../../scripts/replication/birbhum.R) checks all 322 village counts and assignments against the QSS extract. Their mean difference is +9.25. The gap with the printed +9.09 remains open.

Each council contributes two villages. Averaging the pair preserves the comparison and yields 54 reserved and 107 other councils. The standard deviations of those averages are 35.48 and 15.83. Pooling the two variances gives more weight to the larger, less variable group. That understates uncertainty if each group has its own variance.

| Council comparison | Difference | SE | 95% interval | Two-sided p |
|---|---:|---:|---:|---:|
| Common variance | 9.25 | 4.04 | 1.27 to 17.24 | .023 |
| Separate variances (Welch) | 9.25 | 5.07 | −0.87 to 19.37 | .072 |

I favor the separate-variance calculation because the smaller group is much more variable. The baseline village regression allowing correlated errors within each council gives a similar SE of 5.04. These are sensitivity checks. The pooled result approximates the published SE without establishing how the authors computed it. Neither calculation addresses the difference between private and public ownership.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `sh scripts/fetch_qss.sh && Rscript --vanilla scripts/audits/water-variance.R` and `make check`.

[water_variance](../../output/replication/water_variance.csv) · [water](../../output/replication/water.csv)
