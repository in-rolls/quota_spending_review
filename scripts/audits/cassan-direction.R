manifest <- read.csv("data/replication_inputs/cassan_vandewalle_inputs.csv")
entry <- subset(manifest, grepl("preference_regressions", path))
stopifnot(nrow(entry) == 1, digest::digest(entry$path, file = TRUE, algo = "sha256") == entry$sha256)
x <- subset(haven::zap_labels(haven::read_dta(entry$path)), p_res == 0)
# Recenter at each gap so the reservation coefficient includes the covariance
# between the slope change and the difference at equal preferences.
compare <- function(gap) {
  x$centered <- x$D_pref_gender - gap
  fit <- fixest::feols(
    sh_construction ~ (p_res_g + p_res_caste) * centered | villageid + item + panchayat,
    x, vcov = ~districtid
  )
  ci <- confint(fit, "p_res_g")
  data.frame(
    men_minus_women = gap, n = nobs(fit),
    difference = unname(coef(fit)["p_res_g"]), lower = ci[1, 1], upper = ci[1, 2]
  )
}
out <- do.call(rbind, lapply(c(-.1, 0, .1, mean(x$D_pref_gender)), compare))
write.csv(out, "output/replication/cassan_direction.csv", row.names = FALSE)
