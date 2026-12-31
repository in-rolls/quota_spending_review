.PHONY: run test lint check

run:
	Rscript --vanilla scripts/run_all.R

test:
	Rscript --vanilla -e 'testthat::test_dir("tests/testthat", stop_on_failure = TRUE)'

lint:
	Rscript --vanilla -e 'l <- unlist(lapply(c("lit", "tests/testthat"), lintr::lint_dir), recursive = FALSE); print(l); stopifnot(length(l) == 0L)'

check: lint test

.PHONY: replicate
replicate:
	sh scripts/fetch_qss.sh
	Rscript --vanilla scripts/replicate.R
