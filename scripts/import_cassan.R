# ICPSR distributes a ZIP within a ZIP. Keep the authors' relative paths intact.
args <- commandArgs(trailingOnly = TRUE)
archive <- if (length(args)) args[1] else path.expand("~/Desktop/ICPSR_130324-V1.1.zip")
dest <- "data/replication/cassan_vandewalle"
hash <- "89bd0208334a6a2af75f286ba6ba9a5aa9b5da22f2af1575914631ce11132a11"
stopifnot(digest::digest(archive, file = TRUE, algo = "sha256") == hash)
dir.create(dest, recursive = TRUE, showWarnings = FALSE)
inner <- unzip(archive, exdir = dest)
stopifnot(length(inner) == 1, basename(inner) == "Reservations_data.zip")
members <- unzip(inner, list = TRUE)
paths <- unzip(inner, exdir = dest, overwrite = FALSE)
stopifnot(all(file.exists(file.path(dest, members$Name))))
unlink(inner)
