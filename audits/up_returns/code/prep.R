library(arrow)
library(dplyr)
d <- Sys.getenv("D")
cfg <- readLines("quota_representation/scripts/lib/config.R")
eval(parse(text = cfg[261:284]))
for (case in c("base", "five", "all")) {
  dir <- file.path(d, case)
  patch <- readr::read_csv(file.path(dir, "patch.csv"), show_col_types = FALSE)
  for (v in list.files(d, pattern = "^gp_panel.*parquet$")) {
    f <- file.path(d, v)
    sha <- digest::digest(file = f, algo = "sha256")
    stopifnot(any(grepl(sha, readLines("quota_representation/data/manifest.yaml"))))
    a <- read_parquet(f)
    for (y in intersect(c(2005, 2010), as.numeric(strsplit(sub(".parquet", "", v), "_")[[1]][-(1:2)]))) {
      j <- match(a[[paste0("key_", y)]], patch$election_gp_key)
      i <- which(!is.na(j))
      if (!length(i)) next
      z <- patch[j[i], ]
      cat <- as.character(z$printed_category)
      w <- as.integer(z$printed_reserved_woman)
      label <- c(sc = "Scheduled Caste", st = "Scheduled Tribe", obc = "Other Backward Class", women = "Female", unreserved = "Unreserved")[cat]
      label[w == 1 & cat != "women"] <- paste0(label[w == 1 & cat != "women"], " - Female")
      stopifnot(!anyNA(label), all(grepl("Female", label) == w))
      a[[paste0("reserved_woman_", y)]][i] <- w
      a[[paste0("reserved_caste_", y)]][i] <- ifelse(cat %in% c("women", "unreserved"), "general", cat)
      a[[paste0("reserved_raw_cleaned_english_", y)]][i] <- label
    }
    write_parquet(a, file.path(dir, v))
    write_parquet(read_up(file.path(dir, v)), file.path(dir, paste0("old_", v)))
  }
}
