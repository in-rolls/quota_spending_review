library(here)
library(dplyr)
library(arrow)
source("scripts/00_sources.R")
source("scripts/receiving_helpers.R")
g <- receiving_geography("up") |>
  group_by(lgd_gp_code) |>
  filter(n() == 1) |>
  ungroup()
b <- read_parquet("data/bridge/ps_treatment_up.parquet") |>
  select(lgd_gp_code, starts_with("treat_")) |>
  distinct() |>
  inner_join(g, by = "lgd_gp_code", relationship = "one-to-one")
stopifnot(all(b$treat_2005 == b$source_treat_2005), all(b$treat_2010 == b$source_treat_2010))
for (name in c("receiving_up", "parental_up", "receiving_stages_up")) {
  path <- paste0("data/cohorts/", name, ".parquet")
  a <- read_parquet(file.path(Sys.getenv("ROOT"), "quota_marriage", path))
  same <- inner_join(a |> distinct(lgd_gp_code, treat_2005, treat_2010), b, by = "lgd_gp_code")
  print(c(name, nrow(same), sum(same$treat_2005.x != same$treat_2005.y), sum(same$treat_2010.x != same$treat_2010.y), nrow(b), n_distinct(a$lgd_gp_code)))
  z <- a |>
    select(-any_of(setdiff(names(b), "lgd_gp_code"))) |>
    inner_join(b, by = "lgd_gp_code", relationship = "many-to-one")
  stopifnot(nrow(z) == nrow(a))
  write_parquet(z, path)
}
