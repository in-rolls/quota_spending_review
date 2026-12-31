folder <- file.path("..", "..", "output", "replication")
read_result <- function(name) read.csv(file.path(folder, paste0(name, ".csv")))
