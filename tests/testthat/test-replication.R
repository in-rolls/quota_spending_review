sources <- read.csv(file.path("..", "..", "data", "replication_sources.csv"))

test_that("every review study has one source record and every run has inputs", {
  keys <- list.files(file.path("..", "..", "lit", "studies"), pattern = "[.]yaml$")
  expect_setequal(sources$study, tools::file_path_sans_ext(keys))
  expect_false(anyDuplicated(sources$study) > 0)
  for (module in unique(sources$module[sources$module != ""])) {
    results <- read_result(module)
    expect_setequal(results$study, sources$study[sources$module == module])
    expect_true(all(results$se > 0 & results$n > 0))
    inputs <- read.csv(file.path("..", "..", "data", "replication_inputs", paste0(module, "_inputs.csv")))
    expect_true(all(nchar(inputs$sha256) == 64 & inputs$bytes > 0))
  }
})
