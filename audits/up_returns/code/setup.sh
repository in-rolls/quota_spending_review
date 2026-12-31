set -e
for c in base five all; do
 for name in spending representation marriage; do
  o=$D/$c/$name
  mkdir -p "$o"/{data,tabs,figs,logs}
  touch "$o/.here"
  cp -R quota_$name/scripts "$o/"
  if [ "$name" = spending ]; then
   cp -R quota_spending/R "$o/"
   cp "$D/reader/R/utils.R" "$o/R/utils.R"
   cp quota_spending/data/manifest.yaml "$o/data"
   mkdir -p "$o/data/up"
   ln -s "$PWD/quota_spending/data/mnrega" "$o/data/"
   echo 'up_path=function(f)file.path(dirname(getwd()),paste0("old_",basename(f)))' >> "$o/R/utils.R"
  elif [ "$name" = representation ]; then
   cp quota_representation/data/manifest.yaml "$o/data"
   mkdir -p "$o/data/up" "$o/data/results"
   ln -s "$PWD/quota_representation/data/raj" "$o/data/"
   echo 'up_path=function(f)file.path(dirname(getwd()),basename(f))' >> "$o/scripts/01_data/02_up_recode.R.tmp"
   sed -i '' '/^source(here("scripts\/lib\/utils.R"))/r '"$o/scripts/01_data/02_up_recode.R.tmp" "$o/scripts/01_data/02_up_recode.R"
  else
   mkdir -p "$o/data"/{bridge,audit,cohorts}
   cp quota_marriage/data/sources.json "$o/data"
   cp quota_marriage/data/bridge/ps_gp_xwalk_up* "$o/data/bridge/"
   sed -i '' 's/for (state in c("raj", "up"))/for (state in "up")/' "$o"/scripts/*.R
  fi
 done
done
