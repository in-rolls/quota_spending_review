test_that("visit dates cover the entire Birbhum appraisal", {
  x <- read_result("beaman_year")
  expect_equal(unique(x$year), 2006)
  expect_equal(x$month, 3:6)
  expect_equal(x$Freq, c(132, 288, 73, 2))
  expect_equal(sum(x$Freq), 165 * 3)
})
