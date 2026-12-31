# Audit the road comparison in Gajwani and Zhang

Reserved councils began 83 meters closer to a concrete road and ended four meters closer. They lost most of their initial advantage. The outcome records distance to the nearest road, so it cannot count roads built.

[Gajwani and Zhang (2015), Table 7, p. 251 and discussion on p. 252](https://doi.org/10.1093/wber/lhu001) compare the change from 1991 to 2005. Appendix A lists the outcome as distance in kilometers.

| Council | 1991 | 2005 | Change from displayed levels |
|---|---:|---:|---:|
| Reserved | 364 m | 249 m | −115 m |
| Unreserved | 447 m | 253 m | −194 m |
| Reserved minus unreserved | −83 m | −4 m | +79 m |

Table 7 reports +78 m (SE 44 m). One meter of rounding is enough to reconcile the arithmetic. The comparison is consistent with less improvement in reserved councils. Reading it as an endline disadvantage of 78 m reverses the observed ordering. Inferring fewer roads built would also require data on the location and extent of new roads.

## Reproduce from the published tables

Run `Rscript --vanilla scripts/audits/gajwani-roads.R` and `make check`.

[Transcribed inputs](../../data/audits/gajwani-roads.csv) · [Calculations](../../output/replication/gajwani-roads.csv)
