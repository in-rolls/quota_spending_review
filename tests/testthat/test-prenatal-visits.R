test_that("capping restores the same 254 observations with nine visits each", {
  b <- read_result("bhalotra")
  visits <- subset(b, outcome == "AntVisits")
  expect_equal(visits$n, c(7448, 7702, 7702))
  expect_equal(diff(visits$baseline[1:2] * visits$n[1:2]), 254 * 9)
})
