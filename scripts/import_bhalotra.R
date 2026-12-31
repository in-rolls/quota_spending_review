args <- commandArgs(trailingOnly = TRUE)
archive <- if (length(args)) args[1] else path.expand("~/Desktop/114855-V1.zip")
dest <- "data/replication/bhalotra_clots_figueras"
hash <- "782446fef4dd1dccc94168bb81be1d3ad904f85b02f22220ad7ef103fd1b0994"
stopifnot(digest::digest(archive, file = TRUE, algo = "sha256") == hash)
dir.create(dest, recursive = TRUE, showWarnings = FALSE)
members <- unzip(archive, list = TRUE)
unzip(archive, exdir = dest, overwrite = FALSE)
stopifnot(all(file.size(file.path(dest, members$Name[members$Length > 0])) ==
  members$Length[members$Length > 0]))
