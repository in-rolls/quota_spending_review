test_that("Table 11 counts distinguish the archived file from eligible rows", {
  x <- subset(read_result("cassan_vandewalle"), exhibit == 11)
  expect_equal(x$paper_n, c(20332, 20332))
  expect_equal(x$n, rep(20325 - 3, 2))
  expect_equal(round(x$estimate, 2), x$published)
})

test_that("the archived politics file explains only three exclusions", {
  path <- file.path(
    "..", "..", "data", "replication", "cassan_vandewalle", "Reservations_data",
    "reservations", "constructed data", "gender_politics.dta"
  )
  skip_if_not(file.exists(path), "Requires the ICPSR deposit")
  x <- haven::read_dta(path)
  expect_equal(nrow(x), 20325)
  expect_equal(sum(is.na(x$age)), 3)
  expect_equal(complete.cases(x), !is.na(x$age))
})
