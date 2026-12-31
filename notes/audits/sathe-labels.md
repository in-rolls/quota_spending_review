# Audit Sathe et al.’s participation comparison across election cohorts

For male-led villages, Table 5 labels an 8.84-point participation difference insignificant. The stated respondent-level z-test gives z = 5.32. The discussion paper marks the same row significant.

[Sathe et al. (2013), p. 54, Table 5 row 5](https://www.jstor.org/stable/23391421) compares 2005 and 2007 election cohorts. The [Göttingen discussion paper, p. 19](https://ideas.repec.org/p/got/gotcrc/138.html) reports the same means, standard deviations and counts with a different significance label.

The standard error from row 5 is sqrt(16.57²/220 + 12.3²/100) = 1.662. Dividing 39.54 − 30.70 by it gives a two-sided p of about 0.00000010. Using row 3’s more precise 30.72 and 12.37 gives the same decision. The other five journal labels agree with the stated test, including row 1 under either the printed 220 or the implied 320 female-group respondents.

This calculation checks the arithmetic of the published test. Respondents share villages. The village-level uncertainty cannot be recovered from these summaries. Different election years compare distinct villages observed in the same survey, so the gap cannot establish learning over time.

## Reproduce from the published tables

Run `Rscript --vanilla scripts/audits/sathe-labels.R` and `make check`.

[Transcribed inputs](../../data/audits/sathe-labels.csv) · [Calculations](../../output/replication/sathe-labels.csv)
