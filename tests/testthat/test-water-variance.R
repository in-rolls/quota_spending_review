test_that("separate council variances preserve the contrast and change uncertainty", {
  x <- read_result("water_variance")
  cd <- subset(read_result("water"), sample == "CD" & outcome == "combined")
  expect_equal(x$estimate, rep(cd$estimate, 2))
  welch <- subset(x, model == "Welch")
  expect_equal(welch$se^2, with(welch, reserved_sd^2 / reserved_n + open_sd^2 / open_n))
  expect_equal(round(x$p, 3), c(.023, .072))
})
