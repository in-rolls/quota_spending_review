# Audit the good-road definition in Chattopadhyay and Duflo

The early survey joins A to B, C and D on council number. Five missing assignments drop out, leaving 54 reserved and 107 unreserved councils with two nonleader villages each. Road condition coded good alone gives +9.62 points. Good or moderate gives +17.38 and comes closer to the printed +18.

Table V prints .41 for reserved villages and .23 for other villages in West Bengal. In Part D, `vroad == 1` yields 22/108 and 23/214, whereas `vroad <= 2` yields 44/108 and 50/214. Only the broader definition reproduces both displayed means to two decimals. The published difference may reflect subtraction of rounded means. The original aggregation code is unavailable.

## Reproduction

Follow the [input instructions](../replication.md#acquisition-and-reruns), then run `Rscript --vanilla scripts/replicate.R birbhum` and `make check`.

[birbhum](../../output/replication/birbhum.csv)
