test_that("village codes account for the facility counts", {
  d <- read_result("bhalotra_distances")
  b <- read_result("bhalotra")
  expect_equal(with(d, missing + inside + zero + one_to_three + over_three), rep(1558, 4))
  for (i in seq_len(nrow(d))) {
    m <- subset(b, outcome == d$name[i] & comparison %in% c("source", "include 95"))
    expect_equal(diff(m$baseline * m$n), d$inside[i])
  }
  expect_equal(d$inside[d$name == "d_bank"], 291)
})
