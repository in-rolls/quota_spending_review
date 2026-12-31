# What the quota studies measured

[Source register for all 24 studies](../data/replication_sources.csv) · [Estimates](../output/replication/) · [Code](../scripts/replication/)

Nine entries have results in the deposit. Five compare selected published estimates directly, three use reconstructed samples, and one checks a background association. The denominator includes Dunning and Nilekani from the review tables and the studies excluded from pooling. Several papers use the same surveys. These counts describe coverage, not independent experiments. The review's coded estimates and pooled results remain unchanged.

The baseline includes aggregate estimates and sensitivity checks so each finding can be reviewed against the same inputs. Individual audit notes and their tests come through [separate pull requests](https://github.com/in-rolls/quota_spending_review/pulls?q=is%3Apr+in%3Atitle+Audit). The comparisons below use linked samples that differ from the original studies.

## NFHS geography

[DHS coordinate displacement](https://dhsprogram.com/pubs/pdf/SAR7/SAR7.pdf#page=19) can move rural survey clusters up to 5 km and a random 1% up to 10 km. Assigning the reservation of whichever Gram Panchayat contains a released point can assign the wrong treatment. A credible match needs a verified identifier or evidence that all plausible locations imply the same treatment in the relevant term.

I found no NFHS coordinate-to-council assignment in the papers checked. Chaturvedi et al. use NFHS-4 for household comparisons and district validation (footnote 12). Bhalotra and Clots-Figueras use NFHS-2 and district election shares (Table 1 notes). DB1, DB1r and DB2 supply distcode. The deposited files start after linkage, so this audit cannot verify the underlying district crosswalk.

## Sanitation samples

The SQUAT sample follows the sister repo's ages 5–65 and eligibility filters. Use is g2_1_ equal to 1 among owners. Rankings come from e13_N among selected nonowners. Missing outcomes stay missing. Village Muslim share uses all records with nonmissing h1 before filtering, counting only code 2 as Muslim. The working paper's C1A reconstruction restricts to observed religion and matches sample sizes but differs slightly in coefficients. The C15 spending placebo reproduces all three bandwidths using triangular weights, separate slopes and the panel assignment variable from the sister extract. At bandwidth .10 the estimate is 0.00648 thousand rupees per person (SE .0240). The household toilet receipt regression remains open.

## Reconstructed samples

**Bose and Das.** The Phase I log job-card coefficient is .048 (SE .019) against .039 (.013) in Table 4. Women's log person-days give −.043 (.045) against +.048 (.034). Only 2,821 of 6,976 councils with known 2010 reservation link uniquely by trimmed, uppercased district, block and council names. The published linkage had 5,850. We compare positive outcomes in 2010–12 within blocks and years, adjusting for caste reservation in both elections and female, Scheduled Caste and Scheduled Caste female population shares. We require population above 99 to avoid suspect placeholder records. R3 sums monthly household columns, so a household can count repeatedly. Its demand results are proxies. The sample and outcome differences prevent attributing discrepancies to the authors' calculations. [Link rates](../output/replication/uttar_pradesh_flow.csv) · [Estimates](../output/replication/uttar_pradesh.csv)

**Deininger and coauthors.** The two SEPRI rounds yield 108 linked villages. We keep unique chronological histories with yes/no codes and unique district and village name matches within round, allowing alternative spellings in the village schedule. Household and person keys include the geographic codes and household ID. Duplicate person IDs are excluded. The current reservation contrast in household job-card ownership is +7.45 points (SE 3.78, 50,871 households). The paper reports +1.2 (3.8, 69,206 households). For ages 18–65 in job-card households, previous reservation predicts +2.97 points for any work and +5.31 for NREGS participation, against +2.7 and +6.3. Any work requires one yes across six work categories. A zero requires six no answers. We adjust for both terms and state, adding sex for individuals, and cluster by council. The papers use larger samples and additional controls. These associations depend on linkage and assignment history.

**Brown et al.** In 177 villages each additional kilometer to a secondary school predicts +2.83 percentage points in reservation probability, unadjusted. Their adjusted comparison is +4.0 in 161 villages. This checks balance only. Testing the groundwater mechanism needs their well linkage. [Sample flow](../output/replication/sepri_flow.csv) · [Card shares](../output/replication/sepri_cards.csv) · [Estimates](../output/replication/sepri.csv)

## Acquisition and reruns

The [register](../data/replication_sources.csv) records the best lead and missing input for each paper. A paper link identifies the study when no archive was found. Searches used paper titles, authors and survey names in web and repository searches, local sister repositories and targeted Drive filenames. “Not located” leaves open an unpublished or differently indexed deposit. No author has been contacted.

Two deposits are imported in separate Git-ignored directories. Run these commands once from the review root. Each importer defaults to the original Desktop ZIP or accepts its path as the first argument.

```sh
Rscript --vanilla scripts/import_cassan.R
Rscript --vanilla scripts/import_bhalotra.R
```

[Cassan and Vandewalle](https://doi.org/10.3886/E130324) uses ICPSR_130324-V1.1.zip. [Bhalotra and Clots-Figueras](https://doi.org/10.3886/E114855V1) uses 114855-V1.zip. The [village questionnaire](https://microdata.worldbank.org/catalog/1405/download/24487) is documentation. Its SHA-256 is 17d812831ed1d7618d31f795d1c9d169382e1afd54294fcad292471c68142a42.

The quota_sanitation repository already contains Chaturvedi analyses including spending and pretrends. Its extracts support the checks here. The [original Stata scripts](https://github.com/in-rolls/quota_sanitation/tree/775d9c6cecbb26850613f8a247acff09ee2e047d/code) remain in Git history. The sister repository also preserves household calibration and sensitivity results. Recomputing these from household records requires `SBM beneficiaries with gp details compressed.dta` from the [full archive](https://doi.org/10.7910/DVN/Z6RRUE).

For the rest, the largest shared leads are the Millennial Survey plus reservation matches, the Sangli survey, and the earlier REDS modules. The later SEPRI files cannot substitute for the earlier survey.

Run `make replicate` from the review root, then `make check`. The first command checks the pinned QSS blob or downloads it via gh. It checks the sizes and SHA-256 hashes of [38 local inputs](../data/replication_inputs/) before each module. Set QUOTA_ROOT to the directory containing quota_spending, quota_aspirations, quota_sanitation and reds. For one module use, for example, `Rscript --vanilla scripts/replicate.R sanitation`. Results contain one comparison per row. Published columns are transcription targets, n is the fitted sample, lower and upper are pointwise 95% bounds, and baseline and exposed are raw group means where available. For Bhalotra, baseline is the fitted sample mean of the outcome, and coefficients use a change of one in the seat fraction. No multiplicity adjustment was made. The comparisons are exploratory.

Run environment was R 4.6.0 with fixest 0.14.2, haven 2.5.5, dplyr 1.2.1, tidyr 1.3.2, vctrs 0.7.3, estimatr 1.0.6, arrow 25.0.0, sandwich 3.1.3 and digest 0.6.39.
