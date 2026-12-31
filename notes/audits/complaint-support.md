# Audit district overlap in Chaturvedi, Das and Mahajan’s Table 4

Table 4, column 2 and page 771 compare women reporting water or sewage problems. The published model lets complaint rates vary by district but assumes the difference between household types in open villages is common across districts after adjustment. This assumption matters when few districts have all four groups.

Among 440 Muslim respondents across 54 villages and 34 districts, nine districts include male-headed households under both reservation states. Only two include female-headed households under both states. Both of those districts have all four groups. Of the 55 respondents in female-headed households, just seven live in those two districts. One of four approached the council head in open villages and one of three in reserved villages.

| Model | Respondents | Interaction in points | Nominal 95% interval |
|---|---:|---:|---:|
| Published specification | 440 | +24.19 | +0.90 to +47.49 |
| Allow the household-head difference to vary by district | 440 | +3.24 | −4.45 to +10.93 |
| Original specification in the two districts with all four groups | 133 | +12.50 | −62.17 to +87.17 |

The interaction compares the reservation difference in female-headed households with that in male-headed households. In row two the seven women supply the direct within-district variation for the female-headed comparison. Other respondents help estimate controls. The model retains nine one-person district-by-head groups in the count, although they contribute no variation after subtracting their group means. The code also fits explicit district-by-head indicators as an independent check.

With so little direct overlap, village-clustered intervals can be misleadingly narrow. The second estimate illustrates dependence on model assumptions. It would be a poor substitute headline number. Omitting one village at a time from the original fit keeps all 54 estimates positive (+15.92 to +29.87), with 11 intervals covering zero. The concern is wider than a single influential village.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/audits/complaint-support.R` and `make check`.

[complaint_support](../../output/replication/complaint_support.csv) · [complaint_direct](../../output/replication/complaint_direct.csv) · [complaint_models](../../output/replication/complaint_models.csv) · [complaint_omissions](../../output/replication/complaint_omissions.csv) · [complaints](../../output/replication/complaints.csv)
