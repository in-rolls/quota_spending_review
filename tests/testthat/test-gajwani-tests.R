test_that("gajwani tests follows the printed comparison", {
  x <- read_result("gajwani-tests")
  expect_equal(as.integer(table(x$model)), c(10L, 10L))
  expect_equal(x$outcome[x$holm < .05], rep("Schools", 2))
  expect_true(all(x$holm >= x$p))
  roads <- subset(x, outcome == "Concrete road distance")
  expect_true(all(roads$p > .05 & roads$p < .1))
  expect_equal(round(roads$holm, 3), c(.534, .786))
})
