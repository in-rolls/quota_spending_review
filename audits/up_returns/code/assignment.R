source("scripts/load_project.R")
state <- "uttar_pradesh"
out <- file.path(Sys.getenv("D"), commandArgs(TRUE)[1])
seats <- arrow::read_parquet(file.path(out, "master_uttar_pradesh.parquet"))
reservation_cycles <- reservation_cycles[state]
table_dir <- figure_dir <- out
build_dir <- out
p <- build_panel(seats, reservation_cycles[[state]])
write_build(p$panel, file.path(out, state), "panel")
source("scripts/02_estimate.R")
source("scripts/04_figures.R")
write_report(state, transitions, readr::read_csv(file.path(out, "uttar_pradesh_benchmarks.csv"), show_col_types = FALSE), file.path(out, "assignment.md"), FALSE)
for (y in c(2001, 2011)) {
  g <- arrow::read_parquet(paste0("data/build/caste/uttar_pradesh_", y, "_gps.parquet"))
  linked <- link_caste_elections(seats, g, reservation_cycles[[state]])
  for (category in c("sc", "st")) readr::write_csv(summarize_caste_geography(linked, category), file.path(out, paste0(y, category, ".csv")))
}
