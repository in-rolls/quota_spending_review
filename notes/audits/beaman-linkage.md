# Audit conflicting council identifiers in Beaman et al.

The later appraisal's temp_id matches the reservation file's AA0_2b, with three villages for each of 165 councils. Village records for Gayespur and Madhupur carry conflicting AA0_2b values. Council names favor temp_id. Joining on AA0_2b instead gives +13.83 points.

The comparison concerns the probability of a new tube well in Table 6A. Matching appraisal `temp_id` to the reservation file gives +13.10 points. Both joins use 495 villages. The alternative is a linkage sensitivity check. It leaves the direction unchanged.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R birbhum` and `make check`.

[birbhum](../../output/replication/birbhum.csv)
