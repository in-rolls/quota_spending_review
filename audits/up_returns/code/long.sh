set -e
export INDIA_DATA_HOME=$PWD/data
for c in base five all; do
 o=$D/$c/spending
 sed -i '' 's/for (state in c("raj", "up"))/for (state in "up")/' "$o"/scripts/01_data/09*R "$o"/scripts/03_outcomes/10*R
 cat >> "$o/R/utils.R" <<'RS'
up_path=function(f) file.path(dirname(getwd()), basename(f))
RS
 bash $D/run.sh "$c" spending scripts/01_data/09_join_shrug_lgd.R scripts/02_design/02_balance_up.R scripts/03_outcomes/10_shrug_long_term.R
done
