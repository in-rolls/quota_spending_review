source("R/analysis.R")
state <- "uttar_pradesh"
for (case in c("base", "five", "all")) {
  out <- file.path(Sys.getenv("D"), case)
  master_dir <- function() out
  z <- fit_winners(prepare_rural(state), state)
  write_csv(z$estimates, file.path(out, "elite.csv"))
  write_csv(missing_education_bounds(z$analysis, z$estimates, state), file.path(out, "bounds.csv"))
}
