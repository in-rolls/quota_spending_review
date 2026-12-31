# Audit what Cassan and Vandewalle’s 2.4 points compare

On page 7, Cassan and Vandewalle describe a 2.4 percentage point increase for goods women favor. Table 4 compares the share of streets receiving construction. Two comparisons matter here.

**Across goods.** For a ten-point shift in preferences toward women, construction coverage falls by 2.32 points under open seats and rises by 2.44 under women-reserved seats. The change in slope is +4.75 points (95% interval +0.97 to +8.54). The women-reserved slope alone has an interval of −0.33 to +5.20. The reversal is less precisely established than the difference in slopes.

**Across reservation categories at the same preference gap.** The gap is the percentage of men wanting positive spending minus the percentage of women wanting it. Table 4’s main reservation coefficient plus the interaction times the gap gives these contrasts.

| Preferences | Reserved minus open construction coverage, points | 95% interval |
|---|---:|---:|
| Women ahead by 10 points | +5.62 | −0.74 to +11.98 |
| Equal | +0.87 | −2.88 to +4.61 |
| Men ahead by 10 points | −3.89 | −7.93 to +0.15 |
| Sample average, men ahead by 1.76 points | +0.03 | −3.49 to +3.54 |

The fitted relationship shows a shift in relative priorities. It provides little evidence of a general increase in coverage averaged over the observed goods and terms. Coverage does not measure spending. The calculation recenters the gap before each regression so the intervals account for the two coefficients moving together. The ten-point examples are illustrative, close to the observed standard deviation of 10.41 points.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/audits/cassan-direction.R` and `make check`.

[cassan_direction](../../output/replication/cassan_direction.csv) · [cassan_vandewalle](../../output/replication/cassan_vandewalle.csv) · [cassan_descriptives](../../output/replication/cassan_descriptives.csv)
