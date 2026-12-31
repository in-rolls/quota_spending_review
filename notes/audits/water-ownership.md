# Audit private repairs in Chattopadhyay and Duflo’s water count

**The early water count is driven by private repairs.** Table V prints +9.09 facilities built or repaired per village in West Bengal. Parts A and C give 2,591/108 − 3,154/214 = +9.25. The [QSS teaching extract](https://github.com/kosukeimai/qss/blob/master/PREDICTION/women.csv) agrees on all 322 reservation, water and irrigation observations after renumbering councils and reversing the two village indices. It shares the survey source. The remaining discrepancy with print is unresolved. Our council-clustered SE is 5.04. The paper reports 4.02 using a different clustering calculation.

| Reserved minus unreserved per village | C&D | Beaman, within block |
|---|---:|---:|
| Private wells built or repaired | +2.29 | −1.03 |
| Private tube wells and hand pumps built | +1.07 | +0.51 |
| Private tube wells and hand pumps repaired | +6.25 | +2.26 |
| All private | +9.62 | +1.74 |
| All public | −0.37 | +0.29 |
| Private minus public | +9.99 | +1.45 |

The last row compares the two counts within each village before comparing reservation groups. Its 95% interval is +2.05 to +17.92 in C&D and −2.19 to +5.08 later. The C&D questionnaire explicitly calls C.5's separate project category German. Counting it with public pumps moves −0.37 to −0.21. Ownership says little about who paid. The count cannot establish a change in council expenditure.

**The later survey shows a public construction result.** Beaman Table 6A compares villages within the same block. Reservation predicts a 13.10 percentage point higher probability of any new tube well. The public-only difference is +12.75 points (95% interval +3.60 to +21.90). Public and private indicators can overlap. The two surveys cover different terms and village selections. Comparing the columns does not test a change over time.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R birbhum` and `make check`.

[water](../../output/replication/water.csv) · [birbhum](../../output/replication/birbhum.csv)
