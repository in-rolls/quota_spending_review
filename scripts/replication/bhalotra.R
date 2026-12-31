study <- "bhalotraClotsFigueras2014"
read_bf <- function(name) {
  zap_labels(read_dta(input(
    "data/replication/bhalotra_clots_figueras",
    "AEJPol2012-0139_paperdata/Data", paste0(name, ".dta")
  )))
}
margins <- paste0("marginseq", 1:7)
controls <- c(
  "totalclose35prop", paste0("dum", 1:7), margins,
  paste0(margins, "2"), paste0(margins, "3")
)
prepare <- function(x) {
  for (i in seq_along(margins)) {
    name <- margins[i]
    x[[paste0("dum", i)]] <- as.integer(!is.na(x[[name]]))
    x[[name]][is.na(x[[name]])] <- 0
    x[[paste0(name, "2")]] <- x[[name]]^2
    x[[paste0(name, "3")]] <- x[[name]]^3
  }
  filter(x, caseid != "", yearint - yrs_res < yearm + agebirth1)
}
iv <- function(x, extra, effects, adjust = controls, retain = FALSE) {
  f <- as.formula(paste(
    "y ~", paste(c(adjust, extra), collapse = " + "),
    "|", effects, "| womenseatsprop ~ womenclose35prop"
  ))
  feols(f, x,
    vcov = ~distcode, notes = FALSE, nthreads = 2,
    fixef.rm = if (retain) "none" else "singleton",
    ssc = ssc(K.adj = FALSE, G.adj = FALSE)
  )
}
term <- "fit_womenseatsprop"
v <- read_bf("DB2") |> filter(!is.na(popvill))
stopifnot(nrow(v) == 1558)
# The questionnaire assigns code 95 to facilities in the village for Q15.
# Preserve the authors' distance threshold and change one coding choice at a time.
facilities <- c(paste0("v14", letters[1:5]), "v12", "d_bank", "d_postoff", "d_telegraph", "d_STDbooth")
targets <- c(3.4769, 2.2365, 1.8871, 1.7857, .5682, .9865, -2.4616, -2.1704, .6037, -.9293)
errors <- c(2.215, 1.120, .849, .900, .311, 1.225, 1.494, 2.218, 1.241, 1.589)
facility_fit <- function(x) iv(x, "popvill", "yearc + distcode", retain = TRUE)
for (j in seq_along(facilities)) {
  name <- facilities[j]
  d <- v[[name]]
  v$y <- if (j <= 5) as.numeric(d %in% 0) else if (j == 6) d else as.numeric(d %in% 0:3)
  m <- facility_fit(v)
  record(study, "8", name, m, term, targets[j], errors[j], 1558, "source", mean(v$y))
  if (j > 6) {
    for (variant in c("include 95", "in village only", "exclude missing")) {
      v$y <- switch(variant,
        "include 95" = as.numeric(d %in% c(0:3, 95)),
        "in village only" = as.numeric(d == 95),
        "exclude missing" = as.numeric(d <= 3 | d == 95)
      )
      record(study, "8", name, facility_fit(v), term,
        comparison = variant,
        baseline = mean(v$y, na.rm = TRUE)
      )
    }
  }
}
support <- v |>
  summarize(
    n = n(), years = n_distinct(yearc), values = n_distinct(womenclose35prop),
    .by = distcode
  )
save_table(count(support, years, values, wt = NULL, name = "districts"), "bhalotra_support")
omissions <- list()
for (id in c(NA, support$distcode[support$values > 1])) {
  sub <- if (is.na(id)) v else filter(v, distcode != id)
  for (outcome in c("bank_source", "bank_including_95", "primary_health_center")) {
    sub$y <- switch(outcome,
      bank_source = as.numeric(sub$d_bank %in% 0:3),
      bank_including_95 = as.numeric(sub$d_bank %in% c(0:3, 95)),
      primary_health_center = as.numeric(sub$v14b %in% 0)
    )
    fit <- facility_fit(sub)
    first <- summary(fit, stage = 1)
    omissions[[length(omissions) + 1]] <- data.frame(
      omitted = id, outcome, n = nobs(fit), estimate = unname(coef(fit)[term]),
      se = unname(se(fit)[term]), first_stage = unname(coef(first)["womenclose35prop"])
    )
  }
}
save_table(bind_rows(omissions), "bhalotra_omissions")
births <- prepare(read_bf("DB1"))
demog <- c(
  "litratewi", "litratemi", "scstpropi", "urbanpi", "propfemalei",
  "female", "sc", "st", "muslim", "xian", "reloth", "rural"
)
birth_controls <- c(demog, "i(bord)", "i(mult)", "i(state, yearc)")
deaths <- list()
for (j in 1:2) {
  outcome <- c("neo", "infant")[j]
  eligible <- births[births[[paste0(outcome, "_exp")]] %in% 1, ]
  eligible$y <- eligible[[outcome]]
  model <- iv(eligible, birth_controls, "seqid + yearc")
  sample <- eligible[obs(model), ]
  cutoff <- c(1, 12)[j]
  stopifnot(all(sample$y == (sample$b7 %in% 0:cutoff)))
  record(
    study, "2", outcome, model, term, c(-.2061, -.1916)[j], c(.078, .104)[j],
    c(71498, 68665)[j], "source", mean(sample$y)
  )
  deaths[[j]] <- data.frame(outcome,
    eligible = nrow(eligible), n = nrow(sample),
    mothers = n_distinct(sample$seqid), deaths = sum(sample$y),
    boundary = sum(sample$b7 == cutoff, na.rm = TRUE)
  )
  sample$y <- as.numeric(sample$b7 %in% 0:(cutoff - 1))
  strict <- iv(sample, birth_controls, "seqid + yearc")
  record(study, "2", outcome, strict, term,
    comparison = "completed months below cutoff",
    baseline = mean(sample$y)
  )
}
save_table(bind_rows(deaths), "bhalotra_deaths")

# An independent calculation estimates the ratio of the residual instrument's
# association with each outcome to its association with the female seat share.
a <- model.matrix(~ factor(distcode) + factor(yearc) + popvill, v)
z <- v$womenclose35prop
stopifnot(sum(v$d_bank == 95, na.rm = TRUE) == 291)
ratios <- lapply(0:3, function(degree) {
  cols <- controls[seq_len(8 + 7 * degree)]
  design <- cbind(a, as.matrix(v[cols]))
  parts <- qr(design)
  residual <- qr.resid(parts, z)
  denom <- sum(residual * v$womenseatsprop)
  ratio <- function(y) sum(residual * y) / denom
  data.frame(degree,
    rank = parts$rank, columns = ncol(design),
    first_stage = denom / sum(residual^2), bank = ratio(v$d_bank %in% 0:3),
    including_95 = ratio(v$d_bank %in% c(0:3, 95)), clinic = ratio(v$v14b %in% 0)
  )
})
ratios <- bind_rows(ratios)
stopifnot(max(abs(unlist(ratios[4, 5:7]) - bind_rows(omissions)$estimate[1:3])) < 1e-4)
save_table(ratios, "bhalotra_margin_controls")
save_table(bind_rows(lapply(facilities[7:10], function(name) {
  d <- v[[name]]
  data.frame(name,
    missing = sum(is.na(d)), inside = sum(d %in% 95),
    zero = sum(d %in% 0), one_to_three = sum(d %in% 1:3),
    over_three = sum(d %in% 4:90)
  )
})), "bhalotra_distances")

# Table 7 uses a median split of height in the full eligible birth file.
care <- prepare(read_bf("DB1r"))
care$short <- as.numeric(care$height <= median(care$height, na.rm = TRUE))
care$educated <- as.numeric(is.na(care$educf) | care$educf >= 2)
care$group <- with(care, interaction(short, educated, yearm, rural, sc, st, obc, highcaste, drop = TRUE))
care$firstbfed2 <- as.numeric(care$firstbfed <= 24)
services <- c("AntVisits", "iron", "firstbfed2", "deliv_gov")
care_controls <- c(setdiff(demog, c("sc", "st")), "i(bord)", "i(mult)")
# The Stata macro repeats the seventh squared margin in place of the cube.
care_margins <- setdiff(controls, "marginseq73")
for (j in seq_along(services)) {
  y <- services[j]
  care$y <- care[[y]]
  if (j == 1) care$y[care$y > 9] <- NA
  m <- iv(care, care_controls, "yearc + distcode + group", care_margins, TRUE)
  record(
    study, "7", y, m, term, c(2.7745, .9518, 1.3406, 1.0904)[j],
    c(1.662, .429, .535, .394)[j], c(7448, 8429, 8062, 8408)[j],
    "mother groups", mean(care$y[obs(m)])
  )
  if (j == 1) {
    care$y <- pmin(care$AntVisits, 9)
    capped <- iv(care, care_controls, "yearc + distcode + group", care_margins, TRUE)
    record(study, "7", y, capped, term,
      comparison = "cap visits at nine",
      baseline = mean(care$y[obs(capped)])
    )
    care$y <- care$AntVisits
    extended <- iv(care, care_controls, "yearc + distcode + group", care_margins, TRUE)
    record(study, "7", y, extended, term,
      comparison = "retain visits above nine",
      baseline = mean(care$y[obs(extended)])
    )
  }
}
