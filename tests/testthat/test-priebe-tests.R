test_that("priebe tests follows the printed comparison", {
  x <- read_result("priebe-tests")
  expect_equal(nrow(x), 11)
  expect_false(any(x$two_sided))
  expect_equal(sum(x$female_lower), 8)
  expect_equal(sum(x$female_higher), 1)
  expect_lt(x$max_two[x$service == "Self help groups"], .04)
  expect_true(all(x$min_two <= x$max_two))
})
