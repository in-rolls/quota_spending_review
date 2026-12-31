#!/bin/bash
# Run from the directory containing the sibling repositories on macOS.
set -euo pipefail
export ROOT=$PWD
code=$(cd "$(dirname "$0")" && pwd)
export D=$(mktemp -d /private/tmp/up-refresh.XXXXXX)
export TMPDIR="$D"
echo "$D"
cp "$code"/* "$D/"
while read -r repo rev; do
 test "$(git -C "$repo" rev-parse HEAD)" = "$rev" || { echo "Check revision for $repo"; exit 1; }
done < "$D/versions.txt"
# Restore the reader used in this run without editing the study checkout.
mkdir -p "$D/reader/R"
git -C quota_spending show HEAD:R/utils.R > "$D/reader/R/utils.R"
(cd "$D/reader"; git apply --unidiff-zero "$D/spending-local.patch")
py=local_elections_up/.venv/bin/python
test -f local_elections_up/data/extracted/gp_pdf_links/links.parquet
"$py" "$D/restore.py"
master=$D/local_elections/data/master
cp "$master/master_uttar_pradesh.parquet" "$D/master.parquet"
cp "$master/master_extras.parquet" "$D/extras"
cp "$master/candidates_uttar_pradesh.parquet" "$D/"
git -C local_elections show 72c2f527:data/master/supplemental_seat_links.parquet >"$D/seat.parquet"
for y in 2005 2010; do
 git -C local_elections_up show HEAD:data/release/$y/gram_panchayat_head_winner_list.parquet >"$D/$y.parquet"
done
get_linkage() {
 git -C local_elections_up show "HEAD:data/release/linkage/$1.parquet" > "$D/$2.parquet"
}
get_linkage gp_head_election_records head
get_linkage gp_lgd_bridge bridge
for y in 2005_2010 2010_2015 2015_2021 2005_2010_2015_2021; do
 get_linkage "gp_panel_$y" "gp_panel_$y"
done
git -C local_elections_up show HEAD:data/reference/lgd/lgd_up_block_gp.csv > "$D/lgd.csv"
"$py" "$D/inputs.py"
PYTHONPATH=local_elections/src "$py" "$D/adapter.py"
Rscript --vanilla "$D/prep.R"
"$py" "$D/bridge.py"
Rscript --vanilla "$D/coverage.R"
mkdir -p "$D/quality"
cp -R quota_elite_quality/{R,evidence} "$D/quality/"
(cd "$D/quality"; Rscript --vanilla "$D/meta.R")
(cd quota_elite_quality; Rscript --vanilla "$D/elite.R")
bash "$D/setup.sh"
bash "$D/cov.sh"
for c in base five all; do
 (cd quota_assignment; Rscript --vanilla "$D/assignment.R" "$c")
 mkdir -p "$D/$c/spending/output"
 bash "$D/run.sh" "$c" spending scripts/01_data/{06_elex_up,08_join_mnrega_up}.R scripts/03_outcomes/{07_mnrega_up,08_mnrega_up_bose}.R scripts/02_design/04_rotation_up.R
 bash "$D/run.sh" "$c" representation scripts/01_data/{02_up_recode,05_up_shrug_match}.R scripts/02_main/{01_descriptive_tables,02_transition_matrices,03_balance,04_balance_electoral,06_short_term_main,08_short_term_treatment_rotation,09_short_term_placebo,10_short_term_covariates,11_short_term_het_effects,13_long_term_treatment_rotation,15_bootstrap_inference,17_short_term_pooling,16_history_pairs,19_persistence_horizons,20_election_windows}.R
 (
 cd "$D/$c/marriage"
 Rscript --vanilla "$D/marriage.R"
 sed -i '' 's@panel <- arrow::read_parquet(source_path(paste0(state, "_panel_", panel_name)))@panel <- arrow::read_parquet(file.path(dirname(getwd()),paste0("marriage_",panel_name,".parquet")))@' scripts/00_sources.R
 sed -i '' 's/^bootstrap_index <- 0L/bootstrap_index <- 4L/' scripts/06a_couples_design.R
 sed -i '' '/^        saveRDS(/,/^        )/d;s/^results <- bind_rows(estimates)$/raj <- readr::read_csv(file.path(Sys.getenv("ROOT"),"quota_marriage","data","audit","receiving_estimates.csv"),show_col_types=FALSE) |> filter(state=="raj")\
results <- bind_rows(raj,bind_rows(estimates))/' scripts/06a_couples_design.R
 for f in scripts/03d*R "$D/cells.R" scripts/05a*R scripts/06a*R scripts/06b*R scripts/07a*R; do
  Rscript --vanilla "$f"
 done
 )
done
bash "$D/long.sh"
(cd quota_spending; Rscript --vanilla "$D/precise.R")
"$py" "$D/report.py"
