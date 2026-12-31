test_that("Cassan comparisons separate selection from the preference measure", {
  p <- read_result("cassan_preferences")
  x <- subset(p, label %in% c(
    "Same sample, original gaps", "Outside gender only",
    "Outside caste only", "Both outside"
  ))
  expect_equal(unique(x$n), 231 * 6)
  expect_equal(unique(x$districts), 67)
  changes <- read_result("cassan_changes")
  expect_equal(changes$external - changes$original, changes$change)
  expect_equal(
    changes$change[changes$outcome == "sh_construction"],
    x$estimate[x$label == "Both outside"] - x$estimate[x$label == "Same sample, original gaps"]
  )
})
