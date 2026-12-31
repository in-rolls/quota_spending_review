# Audit Cassan and Vandewalle’s Table 11 sample count

Table 11 studies attitudes toward women in politics in a separate survey. Both columns report 20,332 observations. The entire deposited `gender_politics.dta` has 20,325 rows. Three lack age and age squared, leaving 20,322 in both fits. The first seven missing records cannot be explained by complete-case filtering within the supplied file. Which version produced the paper remains unresolved. The high-caste estimates still round to .02 and .03. This check does not concern the REDS construction sample.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R cassan_vandewalle` and `make check`.

[cassan_preferences](../../output/replication/cassan_preferences.csv) · [cassan_histories](../../output/replication/cassan_histories.csv) · [cassan_changes](../../output/replication/cassan_changes.csv) · [cassan_vandewalle](../../output/replication/cassan_vandewalle.csv)
