# Audit Cassan and Vandewalle’s retrospective preference measure

**Preferences were measured after the construction they are supposed to explain.** Section 5.1 of the paper (World Development 143, 105408) relates preferences elicited once in the survey term to projects in the preceding two terms. Residents could favor what their president already built. They could also see less need for it once it exists. Table 7 removes the focal village from district preferences. The paper attributes slightly lower precision to sample loss. For construction coverage, the point estimate itself changes substantially.

For each of six goods, the gender gap is the share of men wanting positive spending minus the share of women wanting it. The table asks how much the women-reserved versus open difference in the share of streets with construction changes as that gap rises by 10 percentage points. A negative result means relatively less construction for goods men favor more. The regressions allow for village, good and term differences, caste preferences and caste reservation. Uncertainty allows observations in the same district to move together.

| Whose responses enter the gaps | Villages | Change in percentage points | 95% interval |
|---|---:|---:|---:|
| Whole district, Table 6 | 168 | −4.81 | −8.56 to −1.07 |
| Whole district, Table 7 sample | 141 | −5.62 | −9.91 to −1.32 |
| Other villages for gender only | 141 | −2.89 | −7.28 to +1.51 |
| Other villages for caste only | 141 | −5.20 | −9.47 to −0.93 |
| Other villages for both, Table 7 | 141 | −2.71 | −7.07 to +1.66 |

On the same 231 village terms, changing the preference measure moves the estimate **+2.91 points** (95% interval +0.51 to +5.32). To estimate uncertainty we refit both models leaving out the same district each time and use the spread of the 67 paired differences (district jackknife). The corresponding changes are +0.19 for maintenance coverage, +1.35 for any construction and +0.37 for any maintenance. Those three intervals include zero. This exploratory comparison cannot distinguish feedback from genuinely local preferences or extra noise when measuring preferences elsewhere. The deposit omits the underlying interviews, so we cannot reconstruct the gaps from respondents.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R cassan_vandewalle` and `make check`.

[cassan_preferences](../../output/replication/cassan_preferences.csv) · [cassan_histories](../../output/replication/cassan_histories.csv) · [cassan_changes](../../output/replication/cassan_changes.csv) · [cassan_vandewalle](../../output/replication/cassan_vandewalle.csv)
