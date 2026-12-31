# Run one module by passing its basename, or run all from the review root.
suppressPackageStartupMessages({
  library(dplyr)
  library(fixest)
  library(haven)
})
root <- Sys.getenv("QUOTA_ROOT", "..")
out <- "output/replication"
dir.create(out, recursive = TRUE, showWarnings = FALSE)
save_table <- function(x, name) {
  path <- file.path(out, paste0(name, ".csv"))
  temp <- tempfile(tmpdir = out)
  write.csv(x, temp, row.names = FALSE, na = "")
  stopifnot(nrow(read.csv(temp)) == nrow(x), file.rename(temp, path))
}
run_module <- function(module) {
  manifest <- read.csv(file.path("data/replication_inputs", paste0(module, "_inputs.csv")))
  base <- if (module %in% c("cassan_vandewalle", "bhalotra")) "." else root
  paths <- file.path(base, manifest$path)
  for (i in seq_along(paths)) {
    path <- paths[i]
    if (!file.exists(path)) stop("Missing input ", path)
    if (file.size(path) != manifest$bytes[i] ||
          digest::digest(path, file = TRUE, algo = "sha256") != manifest$sha256[i]) {
      stop("File differs from the replication manifest ", path)
    }
  }
  input <- function(...) {
    path <- file.path(base, ...)
    stopifnot(path %in% paths)
    path
  }
  run <- new.env()
  run$estimates <- list()
  record <- function(study, exhibit, outcome, model, term, published = NA,
                     paper_se = NA, paper_n = NA, comparison = "reconstruction",
                     baseline = NA, exposed = NA) {
    stopifnot(term %in% names(coef(model)))
    interval <- confint(model, level = .95)[term, ]
    run$estimates[[length(run$estimates) + 1L]] <- data.frame(
      study, exhibit, outcome, comparison, published, paper_se, paper_n,
      estimate = unname(coef(model)[term]), se = sqrt(vcov(model)[term, term]),
      n = nobs(model), baseline, exposed, lower = unname(interval[1]), upper = unname(interval[2])
    )
  }
  source(file.path("scripts/replication", paste0(module, ".R")), local = TRUE)
  results <- bind_rows(run$estimates)
  stopifnot(nrow(results) > 0, all(is.finite(results$estimate)), all(results$se > 0))
  print(results, digits = 5, row.names = FALSE)
  save_table(results, module)
}
modules <- commandArgs(trailingOnly = TRUE)
available <- tools::file_path_sans_ext(list.files("scripts/replication", pattern = "[.]R$"))
if (!length(modules)) modules <- available
stopifnot(all(modules %in% available))
for (module in modules) run_module(module)
