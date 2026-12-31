# Audit the nine-visit exclusion in Bhalotra and Clots-Figueras

This study by Bhalotra and Clots-Figueras studies state legislators, outside the village quota comparison. It uses women's wins in close mixed-gender races to isolate variation in the district share of seats held by women.

**Table 7 drops reports above nine prenatal visits.** For the same 10-point seat increase, dropping them yields +0.277 visits (7,448 observations), capping them at nine yields +0.129 (7,702), and keeping the reported values yields −0.063 (7,702). All three intervals include zero. Both removing observations and changing the counts matter. We cannot establish the validity of every high report.

The archived `table7.do` sets `AntVisits` to missing above nine. Capping at nine keeps the observations while limiting their influence. The final comparison restores the original counts. The intervals are −0.050 to +0.605, −0.194 to +0.452 and −0.376 to +0.249 visits respectively.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R bhalotra` and `make check`.

[bhalotra](../../output/replication/bhalotra.csv)
