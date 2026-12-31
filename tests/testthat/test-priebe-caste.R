test_that("the two leader contrasts share the same base group", {
  x <- read_result("priebe-caste")
  expect_equal(x$other * x$f3, x$f2)
  expect_equal(x$sc_st / x$other, x$ratio_of_odds_ratios)
  expect_equal(round(x$other[x$outcome == "Vote"], 3), 3.294)
  expect_equal(sum(x$other > 1), 8)
})
