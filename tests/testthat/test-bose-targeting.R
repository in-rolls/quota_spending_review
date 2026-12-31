test_that("count and productivity comparisons have different samples and evidence", {
  x <- read_result("bose_targeting")
  stars <- function(b, se) {
    p <- 2 * pnorm(-abs(b / se))
    (p < .10) + (p < .05) + (p < .01)
  }
  expect_equal(stars(x$log_count, x$count_se), x$count_stars)
  expect_equal(stars(x$per_lakh, x$ratio_se), x$ratio_stars)
  expect_equal(x$count_stars, rep(0, 6))
  expect_equal(x$ratio_stars[x$status_2005 == "all"], c(3, 1))
  expect_true(all(x$ratio_n < x$count_n))
})
