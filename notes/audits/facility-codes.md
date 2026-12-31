# Audit Bhalotra and Clots-Figueras’s in-village facility codes

This study by Bhalotra and Clots-Figueras studies state legislators, outside the village quota comparison. It uses women's wins in close mixed-gender races to isolate variation in the district share of seats held by women.

**The bank variable misses every village coded as having a bank.** [NFHS-2 village questionnaire, Q15](https://microdata.worldbank.org/catalog/1405/download/24487#page=3) assigns 95 to a facility inside the village. Table8.do uses `g bankD=(d_bank<=3)`. In the 1,558 observations with population data, the 441 positives comprise 37 zeros and 404 distances of 1–3 km. All 291 code-95 observations and two missing values count as negatives. Table 1's 28.31% rises to 46.98% if 95 counts alongside 0–3. Counting only explicit in-village responses gives 291/1,556 (18.70%). The same threshold misses 653 post offices, 150 telegraph facilities and 197 telephone booths. These are survey responses, independent of GPS.

The published Table 8 coefficient remains unresolved. These counts alone cannot establish the direction of the policy effect.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R bhalotra` and `make check`.

[bhalotra](../../output/replication/bhalotra.csv) · [bhalotra_distances](../../output/replication/bhalotra_distances.csv)
