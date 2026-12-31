cd <- "chattopadhyayDuflo2004"
part <- function(i) {
  read_dta(input(
    "quota_spending/data/c_d_rep",
    paste0("womenpolicymakers_part", i, ".dta")
  ))
}
a <- part("a") |> select(gpnum, womres)
stopifnot(
  nrow(a) == 166, !anyDuplicated(a$gpnum), !anyNA(a$gpnum),
  sum(is.na(a$womres)) == 5, all(na.omit(a$womres) %in% 1:2)
)
assigned <- function(x, villages = TRUE) {
  stopifnot(all(x$gpnum %in% a$gpnum), nrow(x) == if (villages) 498 else 166)
  if (villages) {
    stopifnot(!anyDuplicated(x[c("gpnum", "villnum")]), all(x$villnum %in% 1:3))
    x <- filter(x, villnum != 1)
  } else {
    stopifnot(!anyDuplicated(x$gpnum))
  }
  left_join(x, a, by = "gpnum", relationship = "many-to-one") |>
    filter(!is.na(womres)) |>
    mutate(r = as.integer(womres == 1))
}
v <- assigned(part("c"))
d <- assigned(part("d"))
b <- assigned(part("b"), FALSE)
stopifnot(
  nrow(v) == 322, all(v$prvill == "NO"), all(d$vroad %in% 1:3),
  sum(b$r) == 54, identical(sort(d$gpnum), sort(v$gpnum))
)
contrast <- function(x, y, label, target = NA, s = NA, kind = "reconstruction") {
  x$y <- as.numeric(y)
  stopifnot(!anyNA(x$y))
  fit <- feols(y ~ r, x, vcov = ~gpnum)
  means <- tapply(x$y, x$r, mean)
  stopifnot(abs(diff(means) - coef(fit)["r"]) < 1e-8)
  record(
    cd, "V", label, fit, "r", target, s, if (nrow(x) == 161) 161 else 322,
    kind, unname(means[1]), unname(means[2])
  )
}
private <- with(v, wwprbt + wwprrt + twprbt + twprrt)
public <- with(v, wwpubt + wwpurt + twpubt + twpurt)
project <- with(v, twgpbt + twgprt)
v$water <- private + public
v$irrigation <- with(v, spprrt + spprbt + sppurt + sppubt + dwprrt + dwprbt + dwpurt + dwpubt)
contrast(v, v$irrigation, "Irrigation", -.38, 1.26)
contrast(v, v$water, "Wells and hand pumps", 9.09, 4.02)
contrast(v, private, "Private", kind = "component")
contrast(v, public, "Public", kind = "component")
contrast(v, public + project, "Public plus German project", kind = "alternative")
contrast(v, v$water + project, "All including German project", 9.09, 4.02, "alternative")
contrast(v, v$water > 0, "Any construction or repair", kind = "alternative")
# Equal villages per GP make the mean contrast identical at both levels.
gp <- v |> summarize(water = mean(water), .by = c(gpnum, r))
influence <- bind_rows(lapply(gp$gpnum, function(id) {
  kept <- filter(gp, gpnum != id)
  data.frame(omitted_gp = id, estimate = unname(diff(tapply(kept$water, kept$r, mean))))
}))
save_table(arrange(influence, estimate), "water_influence")
contrast(d, d$vroad == 1, "Road good", .18, .06)
contrast(d, d$vroad <= 2, "Road good or moderate", .18, .06, "alternative")
contrast(b, b$gtubb == 1, "GP new tube well", .07, .03)
contrast(b, b$gmetb == 1 | b$gmetr == 1, "GP metal road", .19, .08)
contrast(b, b$gssk == 1, "GP education center", -.16, .07)

beaman <- "beamanEtAl2011"
survey <- function(name) {
  read_dta(input(
    "quota_aspirations/data/beaman",
    paste0("powerful_women_in_india_", name, ".dta")
  ))
}
pra <- survey("participatory_resource_appraisal")
seats <- survey("pradhan_seats_reserved_for_women")
stopifnot(
  nrow(pra) == 495, nrow(seats) == 165, !anyDuplicated(seats$AA0_2b),
  all(table(pra$temp_id) == 3), sum(pra$temp_id != pra$AA0_2b) == 2,
  all(seats$res_woman %in% 1:2), all(seats$prev_res_woman %in% 1:2)
)
for (key in c("temp_id", "AA0_2b")) {
  x <- pra
  x$id <- x[[key]]
  stopifnot(setequal(x$id, seats$AA0_2b))
  x <- left_join(x, select(seats, AA0_2b, res_woman, prev_res_woman),
    by = c("id" = "AA0_2b"), relationship = "many-to-one"
  ) |>
    mutate(r = as.integer(res_woman == 1), history = 2 * r + (prev_res_woman == 1))
  check <- function(y, label, target, s, n, history_targets = NULL) {
    x$y <- as.numeric(y)
    m <- feols(y ~ r | AA0_1b, x, vcov = ~id, notes = FALSE)
    record(
      beaman, "6A", label, m, "r", target, s, n, key,
      mean(x$y[x$r == 0], na.rm = TRUE), mean(x$y[x$r == 1], na.rm = TRUE)
    )
    if (!is.null(history_targets) && key == "temp_id") {
      h <- feols(y ~ i(history, ref = 0) | AA0_1b, x, vcov = ~id, notes = FALSE)
      for (i in 1:3) {
        record(
          beaman, "6A", label, h, paste0("history::", i),
          history_targets[i], history_targets[i + 3], n,
          c("1998 only", "2003 only", "both")[i],
          mean(x$y[x$history == 0], na.rm = TRUE),
          mean(x$y[x$history == i], na.rm = TRUE)
        )
      }
    }
  }
  check(
    x$B2_2_11 > 0, "Tube well built", .131, .052, 495,
    c(.073, .152, .160, .063, .066, .088)
  )
  check(
    ifelse(x$B2_2_1 > 0, x$B2_2_6 > 0, NA), "Tube well repaired",
    .120, .052, 482, c(.130, .208, .080, .064, .067, .089)
  )
  if (key == "temp_id") {
    stopifnot(all(x$B2_2_11 == x$B2_2_a_11 + x$B2_2_b_11 + x$B2_2_c_11))
    check(x$B2_2_a_11 > 0, "Private tube well built", NA, NA, 495)
    check(x$B2_2_b_11 > 0, "Public tube well built", NA, NA, 495)
    check(x$B2_2_c_11 > 0, "German project built", NA, NA, 495)
    repair <- function(stems) {
      stock <- rowSums(x[paste0(stems, "_1")])
      ifelse(stock > 0, rowSums(x[paste0(stems, "_6")]) > 0, NA)
    }
    schools <- paste0("B4_", c(1, 2, 3, 5, 7, 9, 10))
    check(rowSums(x[paste0(schools, "_11")]) > 0, "Education built", .053, .032, 495)
    check(repair(schools), "Education repair", .094, .057, 465)
    check(repair(paste0("B1_", 1:2)), "Pump repair", .103, .072, 319)
    check(repair(paste0("B3_", 1:4)), "Sanitation repair", .110, .048, 396)
    check(x$B6_1_6 + x$B6_1_11, "Metal road km", .189, .084, 495)
    check(x$B5_1_6 + x$B5_2_6 > 0, "Health repair", .051, .018, 495)
    check(x$B5_1_11 + x$B5_2_11 > 0, "Health built", .002, .009, 495)
    check(x$B1_1_11 + x$B1_2_11 > 0, "Irrigation pump built", .081, .040, 495)
    check(
      x$B3_1_11 + x$B3_2_11 + x$B3_3_11 + x$B3_4_11 > 0,
      "Sanitation built", .089, .054, 495
    )
  }
}

# Compare counts in both surveys. Keep wells, tube wells and German projects distinct.
counts <- function(x, id, block, fields) {
  y <- as.data.frame(x[fields])
  stopifnot(!anyNA(y), all(y >= 0))
  names(y) <- c(
    "private_well_built", "private_well_repaired", "private_pump_built",
    "private_pump_repaired", "public_well_built", "public_well_repaired",
    "public_pump_built", "public_pump_repaired", "german_built", "german_repaired"
  )
  y$private <- rowSums(y[1:4])
  y$public <- rowSums(y[5:8])
  y$combined <- y$private + y$public
  y$public_including_german <- y$public + y$german_built + y$german_repaired
  y$private_minus_public <- y$private - y$public
  y$any_private <- as.integer(y$private > 0)
  y$any_public <- as.integer(y$public > 0)
  y$any_private_minus_any_public <- y$any_private - y$any_public
  y$any_private_pump_built <- as.integer(y$private_pump_built > 0)
  y$any_public_pump_built <- as.integer(y$public_pump_built > 0)
  y$private_minus_public_new_pump_indicator <- y$any_private_pump_built - y$any_public_pump_built
  data.frame(id, block, r = x$r, y)
}
early <- counts(v, v$gpnum, 1, c(
  "wwprbt", "wwprrt", "twprbt", "twprrt",
  "wwpubt", "wwpurt", "twpubt", "twpurt", "twgpbt", "twgprt"
))
pra$r <- as.integer(seats$res_woman[match(pra$temp_id, seats$AA0_2b)] == 1)
later <- counts(
  pra, pra$temp_id, pra$AA0_1b,
  paste0(rep(c("B2_1_a_", "B2_2_a_", "B2_1_b_", "B2_2_b_", "B2_2_c_"),
           each = 2
         ), c(11, 6))
)
stopifnot(all(early$combined == v$water), all(pra$A1 %in% 1:2))
water <- function(x, sample, adjust = FALSE) {
  bind_rows(lapply(names(x)[-(1:3)], function(outcome) {
    x$y <- x[[outcome]]
    f <- if (adjust) y ~ r | block else y ~ r
    fit <- feols(f, x, vcov = ~id)
    ci <- confint(fit, "r")
    data.frame(sample, outcome,
      villages = nobs(fit), councils = n_distinct(x$id),
      control = mean(x$y[x$r == 0]), reserved = mean(x$y[x$r == 1]),
      estimate = unname(coef(fit)["r"]), se = unname(se(fit)["r"]),
      lower = ci[1, 1], upper = ci[1, 2]
    )
  }))
}
save_table(
  bind_rows(
    water(early, "CD"),
    water(later, "Beaman"),
    water(later, "Beaman within block", TRUE),
    water(later[pra$A1 == 2, ], "Beaman outside leader village")
  ),
  "water"
)

# Outcome-based exclusions only measure sensitivity to the upper tail.
trimmed <- bind_rows(lapply(c(0, 1, 2, 3, 5), function(k) {
  ids <- gp |>
    arrange(desc(water), gpnum) |>
    group_by(r) |>
    slice_head(n = k)
  kept <- filter(early, !id %in% ids$gpnum)
  water(kept, paste("Omit per arm", k)) |>
    filter(outcome %in% c("combined", "private", "public", "private_minus_public"))
}))
save_table(trimmed, "water_trimmed")

# QSS renumbers the councils consecutively and reverses the village order.
qss <- read.csv("data/replication/qss.csv")
stopifnot(nrow(qss) == 322, !anyDuplicated(qss[c("GP", "village")]))
paired <- v |>
  transmute(GP = dense_rank(gpnum), village = 4 - villnum, r, water, irrigation) |>
  inner_join(qss, by = c("GP", "village"), relationship = "one-to-one")
stopifnot(
  nrow(paired) == 322, all(paired$r == paired$reserved),
  all(paired$water.x == paired$water.y), all(paired$irrigation.x == paired$irrigation.y)
)
