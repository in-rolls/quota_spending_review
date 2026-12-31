library(dplyr)
library(arrow)
source("scripts/lib/config.R")
source("scripts/lib/inference.R")
d <- Sys.getenv("D")
root <- Sys.getenv("ROOT")
old <- read_parquet(file.path(root, "quota_representation/data/up/shrug_gp_up_05_10_block.parquet")) |>
  select(LGD_code = lgd_gp_code, shrid2:last_col()) |>
  filter(!is.na(LGD_code), !is.na(shrid2)) |>
  distinct()
stopifnot(!anyDuplicated(old$LGD_code))
new <- read_parquet(file.path(d, "all/gp_lgd_bridge.parquet"))$lgd_gp_code
keep <- c(setdiff(na.omit(new), old$LGD_code), head(old$LGD_code, 100))
reader <- new.env()
sys.source(file.path(d, "reader/R/utils.R"), reader)
reader$.manifest <- function() yaml::read_yaml(file.path(root, "quota_spending/data/manifest.yaml"))
Sys.setenv(INDIA_DATA_HOME = file.path(root, "data"))
code <- readLines("scripts/lib/census.R")
code[46] <- '  shrug_pca <- reader$read_shrug("shrug-pca01-csv/pc01_pca_clean_shrid.csv.zip")'
code[47] <- '  shrug_vd <- reader$read_shrug("shrug-vd01-csv/pc01_vd_clean_shrid.csv.zip")'
code[49] <- "    dplyr::filter(tolower(.data$state_name)==tolower(.env$state_name),LGD_code %in% keep)"
eval(parse(text = code))
add <- load_shrug_gp_covariates("uttar pradesh")
test <- inner_join(old, add, by = "LGD_code")
print(nrow(test))
stopifnot(nrow(test) == 100)
for (v in c("shrid2", "pc01_vd_t_p", "n_villages", "pc01_vd_power_supl", "pc01_vd_dist_town")) {
  a <- test[[paste0(v, ".x")]]
  b <- test[[paste0(v, ".y")]]
  stopifnot(isTRUE(all.equal(a, b, check.attributes = FALSE, tolerance = 1e-6)))
}
saveRDS(bind_rows(old, anti_join(add, old, by = "LGD_code")), file.path(d, "covars.rds"))
