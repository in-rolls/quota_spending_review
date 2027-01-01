library(dplyr)
library(stringr)
library(arrow)
library(tidyr)
d <- Sys.getenv("D")
s <- readLines("quota_representation/scripts/04_extensions/11_rural_coverage.R")
for (case in c("base", "five", "all")) {
  out <- file.path(d, case)
  rows <- frames <- list()
  read_master <- function(name, col_select = NULL) {
    if (name == "supplemental_seat_links") {
      return(read_parquet(file.path(d, "seat.parquet")) |> filter(tolower(state) == "uttar pradesh"))
    }
    if (is.null(col_select)) {
      return(read_parquet(file.path(out, paste0(name, ".parquet"))))
    }
    read_parquet(file.path(out, paste0(name, ".parquet")), col_select = all_of(col_select))
  }
  states <- "uttar_pradesh"
  eval(parse(text = s[104:132]))
  if (!"winner_woman_probability" %in% names(extras)) extras$winner_woman_probability <- NA_real_
  eval(parse(text = s[133:215]))
  readr::write_csv(bind_rows(rows), file.path(out, "national_coverage.csv"))
}
