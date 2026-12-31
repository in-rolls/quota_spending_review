test_that("the inference comparison holds respondents and coefficients fixed", {
  x <- subset(read_result("sanitation"), exhibit == "2")
  clustered <- subset(x, comparison == "cluster by village")
  ordinary <- subset(x, comparison == "reconstruction")
  expect_equal(clustered$n, ordinary$paper_n)
  expect_equal(clustered$estimate, ordinary$estimate)
  expect_equal(signif(ordinary$se, 3), ordinary$paper_se)
  expect_equal(clustered$se, read_result("sanitation_inference")$cluster)
})
