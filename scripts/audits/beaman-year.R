manifest <- read.csv("data/replication_inputs/birbhum_inputs.csv")
entry <- subset(manifest, grepl("participatory_resource_appraisal", path))
path <- file.path(Sys.getenv("QUOTA_ROOT", ".."), entry$path)
stopifnot(nrow(entry) == 1, digest::digest(path, file = TRUE, algo = "sha256") == entry$sha256)
x <- haven::read_dta(path, col_select = c("AA0_8month", "AA0_8year", "temp_id"))
stopifnot(
  attr(x$AA0_8year, "label") == "Year of visit",
  attr(x$AA0_8month, "label") == "Month of visit",
  !anyNA(x), nrow(x) == 495, all(table(x$temp_id) == 3)
)
visits <- as.data.frame(table(year = x$AA0_8year, month = x$AA0_8month))
write.csv(visits, "output/replication/beaman_year.csv", row.names = FALSE)
