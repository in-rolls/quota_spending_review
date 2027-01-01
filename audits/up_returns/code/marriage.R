library(here)
library(dplyr)
library(arrow)
source("scripts/00_sources.R")
out <- dirname(getwd())
patch <- readr::read_csv(file.path(out, "patch.csv"), show_col_types = FALSE)
for (tag in c("2005_2010", "2005_2010_2015_2021")) {
  a <- read_parquet(source_path(paste0("up_panel_", tag)))
  for (y in c(2005, 2010)) {
    j <- match(a[[paste0("key_", y)]], patch$election_gp_key)
    i <- which(!is.na(j))
    if (!length(i)) next
    z <- patch[j[i], ]
    cat <- z$printed_category
    w <- as.integer(z$printed_reserved_woman)
    a[[paste0("women_reserved_", y)]][i] <- w
    a[[paste0("reservation_class_", y)]][i] <- ifelse(cat %in% c("women", "unreserved"), "general", cat)
    a[[paste0("gp_res_status_fin_eng_", y)]][i] <- paste0(c(sc = "Scheduled Caste", st = "Scheduled Tribe", obc = "Other Backward Class", women = "Female", unreserved = "Unreserved")[cat], ifelse(w == 1 & cat != "women", " - Female", ""))
  }
  write_parquet(a, file.path(out, paste0("marriage_", tag, ".parquet")))
}
