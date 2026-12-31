test_that("priebe vote follows the printed comparison", {
  x <- read_result("priebe-vote")
  expect_equal(x$odds_increase_percent, 357)
  expect_equal(x$raw_gap, .07)
  expect_equal(x$implied_at_reference, 9 * 4.57 / (1 + 9 * 4.57))
  expect_gt(x$literal_claim, 1)
})
