test_that("the correlation threshold gives a two-sided p of .05", {
  x <- read_result("sathe-clustering")
  y <- subset(x, rho == 0 & rho_threshold > 0)
  z <- abs(y$gap) / (y$independent_se * sqrt(1 + 19 * y$rho_threshold))
  expect_equal(2 * pnorm(-z), rep(.05, 5))
  all_rows <- subset(x, measure == "Participation" & cohort == "All")
  expect_equal(round(unique(all_rows$rho_threshold), 4), .0211)
  expect_true(all(diff(all_rows$p) > 0))
})
