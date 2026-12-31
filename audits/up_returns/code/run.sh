set -e
cd "$D/$1/$2"
export TMPDIR=$D
shift 2
for s in "$@"; do
 echo "$s"
 Rscript --vanilla "$s" >"$(basename "$s").log" 2>&1 || { tail -12 "$(basename "$s").log"; exit 1; }
done
