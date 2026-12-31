test_that("mortality cutoffs change deaths and preserve the fitted sample", {
  b <- read_result("bhalotra")
  deaths <- read_result("bhalotra_deaths")
  for (i in seq_len(nrow(deaths))) {
    m <- subset(b, outcome == deaths$outcome[i])
    expect_equal(unique(m$n), deaths$n[i])
    expect_equal(m$baseline * m$n, deaths$deaths[i] - c(0, deaths$boundary[i]))
  }
  expect_equal(deaths$boundary, c(500, 701))
})
