study <- "chaturvediDasMahajan2025"
reds <- read_dta(input("quota_sanitation/data/reds_femalehead_mechanism.dta"))
cells <- list()
for (religion in 0:1) {
  sample <- filter(reds, sex == 1, age >= 18, issuefaced_women == 1, castegroup == religion + 1)
  fit <- feols(
    approached_pradhan_women ~ womenreserved * headfemale +
      age + age_sq + totalland_v1 + totalhh + SCproportion | districtid_num,
    sample,
    vcov = ~villageid_numeric
  )
  older <- update(fit, data = filter(sample, age > 18))
  i <- religion + 1
  group <- c("Hindu", "Muslim")[i]
  used <- sample[obs(fit), ]
  cells[[i]] <- used |>
    summarize(religion = group, respondents = n(), villages = n_distinct(villageid_numeric),
              complaints = sum(approached_pradhan_women), .by = c(headfemale, womenreserved))
  # Switching the reference group estimates the reservation contrast among
  # women in female-headed households with the full coefficient covariance.
  used$male_head <- 1 - used$headfemale
  direct <- feols(
    approached_pradhan_women ~ womenreserved * male_head +
      age + age_sq + totalland_v1 + totalhh + SCproportion | districtid_num,
    used, vcov = ~villageid_numeric
  )
  terms <- c("womenreserved", "womenreserved:headfemale")
  stopifnot(abs(coef(direct)["womenreserved"] - sum(coef(fit)[terms])) < 1e-9,
            abs(vcov(direct)[1, 1] - sum(vcov(fit)[terms, terms])) < 1e-9)
  record(study, "4", group, fit, "womenreserved", comparison = "male head")
  record(study, "4", group, direct, "womenreserved", comparison = "female head")
  record(
    study, "4", c("Hindu", "Muslim")[i], fit, "womenreserved:headfemale",
    c(-.0473, .242)[i], c(.0554, .116)[i], c(7957, 440)[i], "18 and older"
  )
  record(study, "4", c("Hindu", "Muslim")[i], older, "womenreserved:headfemale",
    comparison = "older than 18"
  )
}
save_table(bind_rows(cells) |> arrange(religion, headfemale, womenreserved), "complaints")
s <- read_dta(input("quota_sanitation/data/survey_sanitation_2014.dta.gz"),
  col_select = c(
    villagecode, b1_2_, b1_4_y_, g2_9, b2_3_, selected,
    h1, g2_1_, e13_N, e8, e11_a, e11_b, e11_c, e11_d,
    e11_e, e11_h, e11_j, e11_p, e11_t
  )
) |>
  group_by(villagecode) |>
  mutate(share = mean(h1 == 2, na.rm = TRUE), female = as.integer(b1_2_ == 2)) |>
  ungroup() |>
  filter(between(b1_4_y_, 5, 65), is.na(b2_3_) | b2_3_ != 1)
checks <- list()
for (j in 1:4) {
  sample <- if (j == 1) {
    filter(s, g2_9 == 1) |> mutate(y = as.integer(g2_1_ == 1))
  } else {
    filter(s, g2_9 == 2, selected == 1) |> mutate(
      y = as.integer(e13_N %in% seq_len(j - 1)),
      y = ifelse(is.na(e13_N), NA, y)
    )
  }
  label <- c("Use", "Top priority", "Top two", "Top three")[j]
  f <- y ~ female + e11_a + e11_b + e11_c + e11_d + e11_e + e11_h +
    e11_j + e11_p + e11_t | villagecode + e8
  m <- feols(f, filter(sample, !is.na(h1)), vcov = "hetero")
  record(
    study, "C1A", label, m, "female", c(.0933, .0507, .0114, .0215)[j],
    c(.00792, .0300, .0282, .0252)[j], if (j == 1) 7731 else 1472, "known religion"
  )
  h <- feols(y ~ female + female:share + e11_a + e11_b + e11_c + e11_d + e11_e +
               e11_h + e11_j + e11_p + e11_t | villagecode + e8, sample, vcov = "hetero")
  record(
    study, "2", label, h, "female:share", c(.125, .336, .434, .378)[j],
    c(.0434, .220, .200, .184)[j], if (j == 1) 7752 else 1477
  )
  # Explicit village indicators give an independent check on absorbed effects.
  used <- sample[obs(h), ]
  ordinary <- lm(y ~ female + female:share + e11_a + e11_b + e11_c + e11_d +
                   e11_e + e11_h + e11_j + e11_p + e11_t + factor(villagecode) +
                   factor(e8), used)
  robust <- sandwich::vcovCL(ordinary, cluster = used$villagecode, type = "HC1")
  stopifnot(abs(coef(ordinary)["female:share"] - coef(h)["female:share"]) < 1e-8)
  clustered <- summary(h, vcov = ~villagecode)
  full <- summary(h, vcov = ~villagecode, ssc = ssc(K.fixef = "full"))
  independent <- sqrt(robust["female:share", "female:share"])
  stopifnot(abs(se(full)["female:share"] - independent) < 1e-7)
  checks[[j]] <- data.frame(
    outcome = label, villages = n_distinct(used$villagecode),
    hc1 = unname(se(h)["female:share"]),
    cluster = unname(se(clustered)["female:share"]),
    cluster_p = unname(pvalue(clustered)["female:share"]),
    cluster_full = unname(independent)
  )
  record(study, "2", label, clustered, "female:share",
    comparison = "cluster by village"
  )
}
save_table(bind_rows(checks), "sanitation_inference")
# Use the panel running variable preserved by the original Stata merge.
gp <- arrow::read_parquet(input("quota_spending/data/cdm/up_gp_mnrega_2015.parquet")) |>
  transmute(eleid,
    r = femalereservation, z = femaleinstrument, x = running_variable_cdm,
    y = 100 * (Labour_exp_disbursed_Lakhs2016 + Material_exp_disbursed_Lakhs2016) / tot_new
  )
stopifnot(!anyDuplicated(gp$eleid), !anyNA(gp$eleid), all(gp$z == (gp$x >= 0), na.rm = TRUE))
for (i in 1:3) {
  bw <- c(.1, .075, .05)[i]
  sample <- filter(gp, abs(x) < bw, is.finite(y)) |> mutate(w = 1 - abs(x) / bw)
  m <- estimatr::iv_robust(y ~ r + x + z:x | z + x + z:x, sample, weights = w, se_type = "HC0")
  record(
    study, "C15", paste("NREGS per capita", bw), m, "r", c(.00648, .00648, .00913)[i],
    c(.024, .0289, .0372)[i], c(8648, 6822, 4978)[i]
  )
}
