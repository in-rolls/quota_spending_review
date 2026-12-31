test_that("road definitions reproduce the two sets of village counts", {
  x <- subset(read_result("birbhum"), grepl("^Road good", outcome))
  expect_equal(x$baseline * 214, c(23, 50))
  expect_equal(x$exposed * 108, c(22, 44))
  expect_equal(x$estimate, x$exposed - x$baseline)
})
