library(arrow)
library(dplyr)
library(purrr)
source("R/mnrega.R")
d <- Sys.getenv("D")
expanded <- read_parquet(file.path(d, "all/spending/data/up/mnrega_elex_up_05_10.parquet"), col_select = c("key_2010", "state_key"))
for (case in c("base", "five", "all")) {
  root <- file.path(d, case)
  a <- read_parquet(file.path(root, "spending/data/up/mnrega_elex_up_05_10.parquet"))
  for (y in c(2005, 2010)) {
    test <- grepl("Female", a[[paste0("gp_res_status_fin_eng_", y)]])
    print(c(case, y, sum(test != a[[paste0("women_reserved_", y)]])))
    a[[paste0("female_res_", y)]] <- test
  }
  if (case == "base") base <- a
  b <- a |> add_mnrega_period_totals(list(tot_11_14 = "201[1-4]$"))
  rhs <- "female_res_2005 + female_res_2010"
  outcomes <- paste0(MNREGA_MAIN_FIVE, "_comp_project_tot_11_14")
  common <- inner_join(b, select(base, key_2010, state_key), by = c("key_2010", "state_key"), relationship = "one-to-one")
  common <- semi_join(common, expanded, by = c("key_2010", "state_key"))
  write.csv(bind_rows(lapply(list(full = b, common = common, bd = filter(b, phase_1_bose_2005 | phase_2_bose_2005)), function(s) {
    imap_dfr(fit_mnrega_models(s, outcomes, rhs), function(f, nm) mutate(broom::tidy(f), outcome = nm, n = nobs(f)))
  }), .id = "sample"), file.path(root, "works.csv"), row.names = FALSE)
}
