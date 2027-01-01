# UP reservation sensitivity across five studies

The headline estimates barely change. Data coverage changes more. In the
2005–10 panel the broader reading contains a net 445 more councils. The number of
districts where a test rejects independence of successive reservations
at 5% falls from 12 of 55 to 10. These are unadjusted tests.

[Compare the three runs](results/comparison.csv). The replay writes aggregate tables, model results and sample counts for each scenario. All estimates are fresh
runs of the affected analyses on local snapshots. No official input or
manuscript was replaced.

| Result | Original | Five checked | All linked |
|---|---:|---:|---:|
| Reservation gap across blocks, standard deviation in percentage points | 16.26 | 16.28 | 16.22 |
| Women winning an open 2010 seat after a 2005 quota, percentage points | 2.051 | 2.060 | 2.032 |
| Share of graduate winners in 2010, quota coefficient in percentage points | −13.090 | −13.097 | −13.096 |
| Completed projects per council, 2005 quota coefficient | −0.293 | −0.305 | −0.382 |
| Completed rural roads per council, same specification | 0.410 | 0.405 | 0.369 |
| Share of men linked to a wife, 2005 quota coefficient in percentage points | 0.309 | 0.311 | 0.311 |

## How to read the comparison

* **base** uses the original project inputs. **five** substitutes the five
  visually checked seat categories from [UP PR 19](https://github.com/in-rolls/local_elections_up/pull/19).
  These are 2005 source rows 1539, 1541, 26546 and 33074 and 2010 row 29229.
* **all** is a sensitivity analysis. It uses the printed seat category and
  women's flag for 98,150 linked rows. This flips 119 known flags, fills
  745 missing flags and changes 59 previously coded caste categories.
  Only five flag disagreements have been visually confirmed. Unlinked
  rows retain their baseline values. A missing flag never defaults to zero.
* The national reader checked district, block, GP name, winner, caste and
  women's reservation for each of 103,733 records in each run against the
  study inputs. We retained stable row IDs and historical election pairs.
  We tested printed local numbers through the adapter. The estimates vary
  reservation fields and downstream sample eligibility. They do not test a
  new algorithm for linking elections or rebuild national IDs from numbers.
* The broader scenario changes both exposure and sample composition.
  [Spending](results/all/works.csv) also holds council and outcome IDs fixed.
  On 23,688 common observations the completed-project coefficient changes
  from −0.259 to −0.333. With the expanded sample it is −0.382 (SE 0.641,
  23,917 observations). The rural roads coefficient falls about 10%, with
  p moving from 0.0037 to 0.0087 in the original linear regression.

## Dependency and run record

The search covered local sibling repositories and national and state
source manifests. It cannot identify consumers outside those checkouts.

| Project | Input route and scope |
|---|---|
| [quota_assignment](https://github.com/in-rolls/quota_assignment/pull/2) | National master. Rebuilt UP histories, district and block contrasts, 1,000 simulations per transition and level, and SC/ST geography comparisons using both saved Census crosswalks. The optional Bayesian models have no published fitted baseline in this checkout and were outside the descriptive run. |
| [quota_elite_quality](https://github.com/in-rolls/quota_elite_quality/pull/13) | National master, extras and candidates. Reran UP winner models, education bounds and the cross-setting meta-analysis. Held other settings fixed after fitting them once. Skipped the unrelated Mumbai deposit comparison. |
| [quota_representation](https://github.com/in-rolls/quota_representation/pull/15) | National coverage plus UP linkage panels. Reran all 15 main scripts including 9,999-draw bootstrap inference, pooling, horizons, balance and heterogeneity. Rebuilt geographic links in each scenario. Used saved Census covariates for unchanged places and the SHRUG Stata archive for added places, checking 100 overlapping codes. |
| [quota_spending](https://github.com/in-rolls/quota_spending/pull/14) | UP panels. Adapted the new column names using the representation repo's mapping, then regenerated the district name matches, design checks, main and Bose and Das regressions, and five longer-term tables. The local SHRUG reader patch is recorded. English-label and numeric indicators agreed on all matched observations. |
| [quota_marriage](https://github.com/in-rolls/quota_marriage/pull/5) | Older pinned UP panels. Reran the polling-station treatment join, exposure, primary and secondary models and balance. Kept its own published geographic bridge and roll-derived cohorts. All 20,349 cohort councils matched and 31 changed 2005 status in the broad run. Raw elector files are absent. No newly eligible households were imputed. Kept Rajasthan's original four primary tests for the eight-test adjustment. |

The UP branches of quota_governance, two_child_law and local_elections_entry
use 2021. The UP replication in quota_spending_review uses Dunning and
administrative reports directly. Those inputs did not change.

## Checks and reproducibility

The original assignment transitions and simulations match archived CSVs
byte for byte. All 76 marriage estimate rows and the representation Census
balance table match within numerical tolerance. All 108 representation
estimates and standard errors match. Some baseline bootstrap draws yielded
different results despite matching seed and draw counts. The largest absolute
p-value difference is 0.00410. The replay writes these differences to `results/bootstrap_audit.csv`.
Each bootstrap test appears in two rows because the table reports two
standard errors. Five of 13 UP tests and none of 14 Rajasthan tests differ
from the archive. Across the 27 tests, neither alternative changed which fresh
baseline tests met the 5% threshold. The cause of the archived difference is open.

The scripts ran in stages. For the recorded runs we used the existing
assignment Census builds, archived marriage cohorts, the SHRUG 2.0 cache in the
sibling data directory and the representation Census crosswalk. These
inputs are necessary for a full replay. The comparison can be checked
without downloading them using the aggregate tables in each study PR.
The elite quality snapshot includes the Delhi update in
[PR 12](https://github.com/in-rolls/quota_elite_quality/pull/12).
The scratch copy of the spending reader uses the included archive patch.
[The replay script](code/replay.sh) collects the
commands for the recorded macOS checkouts in [versions.txt](code/versions.txt).
It uses the UP Python environment, Rscript, the existing local Census and
election caches, and the saved PR 19 output. Generate that output with
`make printed-gp`, `make match-printed-gp` and `make check-printed-gp` in
local_elections_up if absent. From the directory containing the sibling
projects, run `bash quota_spending_review/audits/up_returns/code/replay.sh`.
It prints its fresh scratch directory and saves the tables in its results
subdirectory. Use separate checkouts at the listed revisions. The script checks the SHA-256 digest of the printed links before applying changes. Some adapters extract code by line number at the pinned
revision. Recheck them if the sources change. The consolidated wrapper was
syntax checked. Each analysis ran separately before packaging.
