# Where the 7% water result comes from

[Bose and Das (2018)](https://doi.org/10.1111/rode.12336), pp. 205, 213–14, 216 and 219. The introduction reports a 7% increase in water projects under women leaders and draws an implication for drinking water access. The results section narrows the claim to one subgroup. Table 5 gives the following estimates for the log count of water control and harvesting projects.

| 2005 reservation status | Phase I, coefficient (SE) | Phase II, coefficient (SE) |
|---|---:|---:|
| All | .027 (.028) | .031 (.032) |
| Unreserved | .069* (.039) | .032 (.046) |
| Reserved | −.041 (.042) | .042 (.123) |

Only the Phase I comparison among councils unreserved in 2005 has a star. It corresponds to 7.14% on the multiplicative scale. The paper uses one star for 10%. A normal approximation gives p = .077 and a 95% interval of roughly −0.7% to +15.7%. Both phase-wide estimates are positive and imprecise. The table alone cannot establish a difference between subgroups.

The units also matter. Appendix A, item 10 includes trenches, terracing, small dams and ponds. The regressions count projects. They do not measure whether households obtained drinking water or spent less time fetching it. Ponds could help, as the authors argue on p. 213. The table cannot isolate ponds or their consequences.

[Transcribed Table 5 cells](../../output/replication/bose_water.csv) · [Arithmetic check](../../tests/testthat/test-bose-water.R). Run `make check`. This is a published-table audit. It requires no council linkage.
