test_that("the seven percent water comparison is specific to one subgroup", {
  x <- read_result("bose_water")
  p <- 2 * pnorm(-abs(x$estimate / x$se))
  selected <- x$phase == 1 & x$status_2005 == "unreserved"
  expect_equal(sum(selected), 1L)
  expect_equal(p < .10, selected)
  expect_equal(x$stars > 0, selected)
  expect_true(all(p > .05))
  expect_equal(round(100 * expm1(x$estimate[selected]), 2), 7.14)
  for (i in 1:2) {
    z <- subset(x, phase == i)
    expect_equal(z$n[z$status_2005 == "all"], sum(z$n[z$status_2005 != "all"]))
  }
})
