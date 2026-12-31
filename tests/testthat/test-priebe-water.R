test_that("the water pair repeats five estimates with four star differences", {
  x <- read_result("priebe-water")
  expect_equal(nrow(x), choose(12, 2))
  y <- subset(x, matches > 0)
  expect_equal(y$first, "Improved water")
  expect_equal(y$second, "Water satisfaction")
  expect_equal(y$matches, 5)
  expect_equal(y$different_stars_on_matches, 4)
})
