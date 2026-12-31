# Audit which villages identify changes in reservation

Cassan and Vandewalle’s Table 6 asks how a ten percentage point increase in men’s relative preference for a good changes the women-reserved versus open difference in construction coverage. The full estimate is −4.81 percentage points. All differences below use those units.

**How much evidence comes from the same village changing reservation status?** The 1,620 rows are six goods in 270 terms after excluding 19 jointly reserved terms. Of 168 villages, 66 appear only once. In the remaining 102 the estimate is −4.27 points. Comparing the same good in the same village over time gives −2.93. Only 28 villages switch directly between open and women-reserved terms. In those 28 the same comparison gives −2.25 (−9.80 to +5.29). That narrower sample has little precision. Conversely, allowing reservation to shift each good differently across all districts leaves −5.43, and excluding the six winner conflicts acknowledged in footnote 14 leaves −4.72. Neither check explains away the association.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R cassan_vandewalle` and `make check`.

[cassan_preferences](../../output/replication/cassan_preferences.csv) · [cassan_histories](../../output/replication/cassan_histories.csv) · [cassan_changes](../../output/replication/cassan_changes.csv) · [cassan_vandewalle](../../output/replication/cassan_vandewalle.csv)
