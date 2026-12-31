# Audit the electoral variation behind Bhalotra and Clots-Figueras’s Table 8

This study by Bhalotra and Clots-Figueras studies state legislators, outside the village quota comparison. It uses women's wins in close mixed-gender races to isolate variation in the district share of seats held by women.

**Table 8 remains unresolved.** With the archived controls, R gives −11.103 for banks and −0.381 for primary health centers versus −2.4616 and +2.2365 in print. Independently removing district, year, population and electoral controls from the close-win measure and taking the ratio of its associations with the outcome and seat share gives the same R estimates. The design has 286 independent columns out of 304. Only 42 of 273 districts appear in both years and just four change their close-win measure. Dropping district 1332 (eight villages) moves the coefficient predicting seat share from +0.578 to −1.118 and the bank estimate to +4.926. Including 95 in the full sample gives −13.027 in R. The coding discrepancy is directly observable. The published regression's corrected value remains unknown.

The source bank definition counts distances of 0–3 km. Code 95 denotes a facility inside the village. The sensitivity to district 1332 appears with either definition. These are independent R calculations of the archived specification. We have not run Stata.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R bhalotra` and `make check`.

[bhalotra](../../output/replication/bhalotra.csv) · [bhalotra_support](../../output/replication/bhalotra_support.csv) · [bhalotra_omissions](../../output/replication/bhalotra_omissions.csv) · [bhalotra_margin_controls](../../output/replication/bhalotra_margin_controls.csv)
