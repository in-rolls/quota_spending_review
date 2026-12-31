# Audit the evidence for schools and roads across ten outcomes

Only the school estimate survives a 5% Holm correction across ten outcomes in either specification. Even before adjustment for multiple tests, the two road intervals include zero.

[Gajwani and Zhang (2015), Tables 7–8, pp. 251–255](https://doi.org/10.1093/wber/lhu001) emphasize schools and roads together. We use two-sided normal approximations from each printed estimate and standard error. Holm’s method orders the ten p-values within each table and compares the smallest with .05/10, the next with .05/9 and so on until the first failure. It allows correlated outcomes.

| Outcome | Basic p | Basic Holm p | With controls p | With controls Holm p |
|---|---:|---:|---:|---:|
| Schools | .00021 | .0021 | .00086 | .0086 |
| Road distance | .076 | .534 | .087 | .786 |

The adjusted school estimate is −0.84 schools (95% interval −1.33 to −0.35). The road estimate is +106 meters (−16 to +228). The paper marks the road estimates at 10%. Those stars agree with the printed numbers. The choice to treat the ten outcomes as one family per table is exploratory. The two tables reuse the same study and provide dependent evidence.

## Reproduce from the published tables

Run `Rscript --vanilla scripts/audits/gajwani-tests.R` and `make check`.

[Transcribed inputs](../../data/audits/gajwani-tests.csv) · [Calculations](../../output/replication/gajwani-tests.csv)
