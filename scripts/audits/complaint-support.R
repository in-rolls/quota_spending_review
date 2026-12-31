library(fixest)
manifest <- read.csv("data/replication_inputs/sanitation_inputs.csv")
entry <- subset(manifest, grepl("reds_femalehead", path))
path <- file.path(Sys.getenv("QUOTA_ROOT", ".."), entry$path)
stopifnot(nrow(entry) == 1, digest::digest(path, file = TRUE, algo = "sha256") == entry$sha256)
x <- haven::zap_labels(haven::read_dta(path))
x <- subset(x, sex == 1 & age >= 18 & issuefaced_women == 1 & castegroup == 2)
fit <- function(data) {
  feols(
    approached_pradhan_women ~ womenreserved * headfemale +
      age + age_sq + totalland_v1 + totalhh + SCproportion | districtid_num,
    data, vcov = ~villageid_numeric, notes = FALSE
  )
}
x <- x[obs(fit(x)), ]
stopifnot(nrow(x) == 440)
# Count districts containing both reservation states for each household type.
cells <- with(x, table(districtid_num, womenreserved, headfemale))
both <- apply(cells > 0, c(1, 3), all)
support <- data.frame(
  districts = nrow(cells), both_male = sum(both[, 1]), both_female = sum(both[, 2]),
  all_four = sum(rowSums(both) == 2), respondents_all_four = sum(cells[rowSums(both) == 2, , ])
)
write.csv(support, "output/replication/complaint_support.csv", row.names = FALSE)
check <- function(data) {
  m <- fit(data)
  term <- "womenreserved:headfemale"
  ci <- confint(m, term)
  data.frame(
    n = nobs(m), estimate = unname(coef(m)[term]), lower = ci[1, 1], upper = ci[1, 2],
    female_head = unname(coef(m)["womenreserved"] + coef(m)[term])
  )
}
omit <- function(ids) {
  results <- do.call(rbind, lapply(unique(ids), function(id) check(x[ids != id, ])))
  data.frame(
    omissions = nrow(results), min_estimate = min(results$estimate),
    max_estimate = max(results$estimate), intervals_cover_zero = sum(results$lower <= 0 & results$upper >= 0),
    min_female = min(results$female_head), max_female = max(results$female_head)
  )
}
results <- rbind(village = omit(x$villageid_numeric), district = omit(x$districtid_num))
write.csv(data.frame(unit = rownames(results), results), "output/replication/complaint_omissions.csv", row.names = FALSE)

# Only districts with both reservation states for female-headed households
# contribute direct variation in their reservation indicator after this adjustment.
mixed <- rownames(both)[both[, 2]]
direct <- subset(x, districtid_num %in% mixed & headfemale == 1)
counts <- aggregate(approached_pradhan_women ~ womenreserved, direct, sum)
counts$respondents <- as.numeric(table(direct$womenreserved))
write.csv(counts, "output/replication/complaint_direct.csv", row.names = FALSE)
# Keep singleton cells in the reported N. Demeaning gives them zero weight.
adjusted <- feols(
  approached_pradhan_women ~ womenreserved + womenreserved:headfemale +
    age + age_sq + totalland_v1 + totalhh + SCproportion | districtid_num^headfemale,
  x, vcov = ~villageid_numeric, fixef.rm = "none"
)
term <- "womenreserved:headfemale"
ci <- confint(adjusted, term)
row <- data.frame(
  n = nobs(adjusted), estimate = unname(coef(adjusted)[term]),
  lower = ci[1, 1], upper = ci[1, 2],
  female_head = unname(coef(adjusted)["womenreserved"] + coef(adjusted)[term])
)
# Explicit district-by-head indicators check the absorbed regression independently.
explicit <- lm(
  approached_pradhan_women ~ womenreserved * headfemale + age + age_sq +
    totalland_v1 + totalhh + SCproportion + factor(districtid_num) * headfemale, x
)
stopifnot(abs(coef(explicit)[term] - row$estimate) < 1e-8)
models <- rbind(check(x), row, check(x[x$districtid_num %in% rownames(both)[rowSums(both) == 2], ]))
models$model <- c("original", "district by head", "all four cells only")
write.csv(models, "output/replication/complaint_models.csv", row.names = FALSE)
