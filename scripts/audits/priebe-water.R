x <- read.csv("data/audits/priebe-water.csv", colClasses = "character")
cells <- as.matrix(x[, -(1:2)])
values <- matrix(as.numeric(gsub("*", "", cells, fixed = TRUE)), nrow = nrow(x))
stopifnot(!anyNA(values))
# Search every pair so a single coincidentally repeated number is distinguishable
# from two outcomes with the same vector across the entire table.
pairs <- combn(nrow(x), 2)
result <- do.call(rbind, lapply(seq_len(ncol(pairs)), function(k) {
  a <- pairs[1, k]
  b <- pairs[2, k]
  equal <- values[a, ] == values[b, ]
  data.frame(first = x$outcome[a], second = x$outcome[b], matches = sum(equal),
             different_stars_on_matches = sum(equal & cells[a, ] != cells[b, ]))
}))
write.csv(result, "output/replication/priebe-water.csv", row.names = FALSE)
