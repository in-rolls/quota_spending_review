# Audit Priebe’s Table 5 tests for reported improvements

None of the 11 reported p-values for perceived service improvements fits a two-sided respondent-level t-test at the stated sample sizes. Eight fit the same one-sided alternative.

[Priebe (2017), Table 5, p. 514](https://doi.org/10.1080/13600818.2017.1298740) labels these outcomes 0 or 1 and gives 320 observations per group. For every service, we enumerate all pairs of integer counts that can produce the two displayed means, including rounding ties. We treat omitted trailing zeros as two-decimal precision. We run both pooled and Welch t-tests on each pair without imposing the reported total mean. This gives the published p-values more opportunities to match.

| Improvement | Female leader | Male leader | Printed p | Feasible two-sided p |
|---|---:|---:|---:|---:|
| Women's self-help groups | .51 | .42 | .99 | .014–.039 |
| Ration shop | .67 | .75 | .11 | .015–.045 |
| Welfare programs | .34 | .27 | .37 | .032–.087 |

Eight rows are compatible with testing whether the female-led mean is lower. Sanitation fits the other direction. Ration shops and welfare fit neither direction. A one-sided p near one can occur when the estimated difference goes against the specified alternative.

The note specifies a t-test for equality. Item-specific missingness, weights, a different unit of analysis or a reporting error could change this diagnosis. These ranges reconstruct the stated comparison. They cannot establish significance allowing for respondents sharing a village.

## Reproduce from the published tables

Run `Rscript --vanilla scripts/audits/priebe-tests.R` and `make check`.

[Transcribed inputs](../../data/audits/priebe-tests.csv) · [Calculations](../../output/replication/priebe-tests.csv)
