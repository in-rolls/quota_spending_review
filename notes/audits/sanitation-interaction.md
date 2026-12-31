# Audit the 24-point interpretation in Chaturvedi, Das and Mahajan

**The 24-point estimate on page 771 answers a different question from the one in the sentence.** Table 4 asks women who faced a water or sewage problem if they approached the council head. Among Muslim respondents, how much does the reserved versus unreserved comparison differ with the sex of the household head?

| Household head | Unreserved | Reserved | Adjusted difference in percentage points | 95% interval |
|---|---:|---:|---:|---:|
| Male | 63/219 | 41/166 | −8.4 | −14.1 to −2.6 |
| Female | 16/38 | 9/17 | +15.8 | −6.0 to +37.6 |
| Female minus male | | | +24.2 | +0.9 to +47.5 |

The fractions are raw. The estimates compare respondents within districts, adjusting for age, age squared, land, village size and Scheduled Caste share. The 17 women in the smallest cell came from seven villages. The published interaction and standard error reproduce at 0.2419 and 0.1161. The reservation contrast within female-headed households equals −0.0837 + 0.2419. Switching the reference group gives its standard error of 0.1087, also checked by adding the two coefficient variances and twice their covariance. The paper's evidence for a difference between groups holds. The direction within female-headed households remains uncertain. Assignment concerns reservation, and the outcome predates the toilet program.

Including 18-year-olds matches both published samples. Applying “older than 18” literally changes the Muslim sample from 440 to 433 and the interaction from 0.242 to 0.263. The Hindu interaction changes from −0.047 to −0.040. [Counts](../../output/replication/complaints.csv) · [Estimates](../../output/replication/sanitation.csv)

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R sanitation` and `make check`.

[sanitation](../../output/replication/sanitation.csv) · [complaints](../../output/replication/complaints.csv)
