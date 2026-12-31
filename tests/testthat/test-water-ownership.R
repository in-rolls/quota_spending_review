test_that("ownership components account for the water contrast in every sample", {
  water <- read_result("water")
  for (sample in split(water, water$sample)) {
    effect <- setNames(sample$estimate, sample$outcome)
    expect_equal(effect[["combined"]], effect[["private"]] + effect[["public"]])
    expect_equal(effect[["private_minus_public"]], effect[["private"]] - effect[["public"]])
  }
  cd <- subset(water, sample == "CD")
  expect_equal(cd$estimate[cd$outcome == "private_pump_repaired"], 1253 / 108 - 1145 / 214)
  expect_equal(cd$estimate[cd$outcome == "combined"], 2591 / 108 - 3154 / 214)
})
