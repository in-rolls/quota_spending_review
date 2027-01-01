set -e
export ROOT=$PWD TMPDIR=$D
for c in base five all;do
 o=$D/$c/representation
 ln -s "$ROOT/quota_representation/data/shrug_gp_xwalk" "$o/data/"
 sed -i '' 's@bridge <- read_up(up_path("linkage/gp_lgd_bridge.parquet"))@bridge <- read_up(file.path(dirname(getwd()),"gp_lgd_bridge.parquet"))@;s@shrug_covars <- load_shrug_gp_covariates("uttar pradesh")@shrug_covars <- readRDS(file.path(Sys.getenv("D"),"covars.rds"))@' "$o"/scripts/01_data/05*R
 sed -i '' 's@up_records <- read_up_election_records()@up_records <- read_parquet(file.path(Sys.getenv("D"),"head.parquet"))\
m <- read_parquet(file.path(dirname(getwd()),"master_uttar_pradesh.parquet"))\
stopifnot(all(up_records$election_year[1:103733]==m$year[1:103733]))\
up_records$reserved_woman[1:103733] <- m$reserved_woman[1:103733]@' "$o"/scripts/02_main/01*R
done
(cd "$D/base/representation"; Rscript --vanilla "$D/census.R" >"$D/census.log" 2>&1)
