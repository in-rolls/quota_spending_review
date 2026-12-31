# Audit the Birbhum survey year in Beaman et al.

The paper describes a survey of 495 Birbhum villages in 2005. The [review entry](../../lit/studies/beamanEtAl2011.yaml) follows that description. In the participatory resource appraisal, the field labeled “Year of visit” (`AA0_8year`) is 2006 for every record across 165 councils. The month field gives 132 visits in March, 288 in April, 73 in May and two in June.

For the review I would report “2005 in the paper, visits dated March–June 2006 in the archive.” This matters for aligning retrospective questions and time since the election. The dates alone cannot establish the reason for the discrepancy or justify moving any record to another election term. The baseline analysis keeps the supplied reservation assignments.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/audits/beaman-year.R` and `make check`.

[beaman_year](../../output/replication/beaman_year.csv)
