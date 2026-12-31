test_that("reservation contrasts equal the intercept plus the change in slope", {
  d <- read_result("cassan_direction")
  m <- subset(read_result("cassan_vandewalle"), exhibit == 4 & outcome == "sh_construction")
  b <- setNames(m$estimate, m$comparison)
  expect_equal(d$difference, b[["reservation at equal preferences"]] + d$men_minus_women * b[["D_pref_gender"]])
  expect_equal(b[["women-reserved slope"]] - b[["unreserved slope"]], b[["D_pref_gender"]])
  expect_equal(d$men_minus_women[4], subset(read_result("cassan_descriptives"), name == "D_pref_gender")$mean)
})
