source("R/analysis.R")
d <- Sys.getenv("D")
code <- readLines("R/analysis.R")
code <- code[!grepl("report\\$deposit <-", code)]
eval(parse(text = code))
report <- run_analysis()
saveRDS(report$meta, file.path(d, "base", "meta.rds"))
for (case in c("base", "five", "all")) {
  if (case != "base") {
    master_dir <- function() file.path(d, case)
    up <- fit_winners(prepare_rural("uttar_pradesh"), "uttar_pradesh")
    report$settings$uttar_pradesh <- up
    report$rural <- bind_rows(filter(report$rural, state != "Uttar Pradesh"), mutate(up$estimates, state = "Uttar Pradesh"))
    report$meta <- run_meta(report)
  }
  write_csv(report$meta$settings, file.path(d, case, "meta.csv"))
  saveRDS(report$meta, file.path(d, case, "meta.rds"))
}
