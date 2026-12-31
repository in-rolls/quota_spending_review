test_that("tail comparisons omit whole councils symmetrically", {
  expect_equal(nrow(read_result("water_influence")), 161L)
  x <- subset(read_result("water_trimmed"), outcome == "combined")
  expect_equal(x$councils, 161 - 2 * c(0:3, 5))
  expect_equal(x$villages, 2 * x$councils)
  expect_equal(round(x$estimate[4], 2), 3.84)
})
