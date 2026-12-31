test_that("the engagement cell is outside the odds ratio scale", {
  x <- read_result("priebe-odds")
  expect_equal(nrow(x), 45)
  bad <- subset(x, !possible_odds_ratio)
  expect_equal(bad$outcome, "Engagement")
  expect_equal(bad$column, "F2")
  expect_equal(bad$printed, -1.599)
})
