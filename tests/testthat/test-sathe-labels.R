test_that("sathe labels follows the printed comparison", {
  x <- read_result("sathe-labels")
  expect_equal(x$row[!x$agrees], 5)
  r <- subset(x, row == 5)
  expect_equal(r$difference, 8.84)
  expect_true(r$working_paper_significant)
  expect_lt(r$p, .000001)
  expect_lt(2 * pnorm(-8.82 / sqrt(16.57^2 / 220 + 12.37^2 / 100)), .000001)
})
