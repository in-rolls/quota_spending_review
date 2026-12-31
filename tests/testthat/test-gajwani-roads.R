test_that("gajwani roads follows the printed comparison", {
  x <- read_result("gajwani-roads")
  expect_equal(x$baseline_m, -83)
  expect_equal(x$endline_m, -4)
  expect_equal(x$difference_in_changes_m, 79)
  expect_equal(x$published_difference_m, 78)
})
