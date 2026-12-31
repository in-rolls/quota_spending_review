# Audit sensitivity to village clustering in Sathe et al.

[Sathe et al. (2013), pp. 51–54, Tables 4 and 5](https://www.jstor.org/stable/23391421) compare women living under female and male council leaders. Twenty respondents share a village and a leader. We use the 320 per group implied by the cohort counts of 220 and 100. Table 5 row 1 prints 220 in one group despite listing 640 overall.

If each respondent's outcome has correlation ρ with the other 19 in her village, the variance of the mean is multiplied by 1 + 19ρ under equal cluster sizes and equal within-group variances across villages. The audit varies this assumption while holding the printed standard deviations fixed and retaining the paper's two-sided z-test.

| Measure | Female minus male leader | p at ρ = 0 | p at ρ = .05 |
|---|---:|---:|---:|
| Participation overall | +3.03 | .020 | .097 |
| Participation, 2005 | +6.10 | .00010 | .005 |
| Participation, 2007 | −3.73 | .024 | .106 |
| Services, 2005 | +2.73 | .021 | .099 |
| Services, 2007 | −6.25 | <.001 | .003 |

The overall participation result crosses p = .05 at ρ = .0211. The 2005 participation result takes .156. Neither value is measured in the archive. This exercise assumes villages are independent and ignores any correlation across geographically matched villages. With as few as five villages per group the normal approximation is another limitation. The original village summaries would allow a direct check.

## Reproduce from the published tables

Run `Rscript --vanilla scripts/audits/sathe-clustering.R` and `make check`.

[Transcribed inputs](../../data/audits/sathe-clustering.csv) · [Calculations](../../output/replication/sathe-clustering.csv)
