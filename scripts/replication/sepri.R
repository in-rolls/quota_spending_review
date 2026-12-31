# Keep unique district/village pairs within each survey round. No fuzzy links.
normalize <- function(x) gsub("[^A-Z0-9]", "", toupper(trimws(x)))
unique_keys <- function(x, key) {
  k <- x[key]
  x[complete.cases(k) & !vctrs::vec_duplicate_detect(k), ]
}
wave <- function(w) {
  path <- function(name) input("reds/data", w, paste0(name, ".dta"))
  keys <- c(
    "village_sr_no", "village_name", "gram_panchayat", "tehsil_taluka",
    "cd_block", "district"
  )
  terms <- read_dta(path("Village/SECTION_11_D")) |>
    unique_keys(c(keys, "s11_d1_p35_q01")) |>
    filter(s11_d1_p35_q07 %in% 1:2) |>
    transmute(across(all_of(keys)),
      term = s11_d1_p35_q01,
      year = s11_d1_p35_q03, r = as.numeric(s11_d1_p35_q07 == 1)
    )
  distance <- read_dta(path("Village/SECTION_1_3")) |>
    filter(q1_3_slno == 14) |>
    select(all_of(keys), km = p4_q3)
  current <- filter(terms, term == 1) |>
    left_join(distance, by = keys, relationship = "one-to-one")
  previous <- filter(terms, term == 2) |> select(all_of(keys), prior = r, prior_year = year)
  names_key <- c("dist", "place")
  detail <- read_dta(path("Village/VILLAGE_DETAIL"))
  history <- current |>
    inner_join(previous, by = keys, relationship = "one-to-one") |>
    filter(year > prior_year) |>
    left_join(detail, by = keys, relationship = "one-to-one") |>
    mutate(gp = paste(w, row_number()))
  # The cover sheet and schedule record alternate spellings. Require a unique
  # mapping in both directions across all four exact combinations.
  candidates <- history |>
    select(gp, r, prior, district, q1_1g, village_name, q1_1a) |>
    tidyr::pivot_longer(c(district, q1_1g), names_to = "d", values_to = "dist") |>
    tidyr::pivot_longer(c(village_name, q1_1a), names_to = "v", values_to = "place") |>
    transmute(gp, r, prior, dist = normalize(dist), place = normalize(place)) |>
    distinct()
  id <- c("state", "district", "taluk", "block", "panchayat", "village", "q1_1")
  hh <- read_dta(path("HH/SECTION01"), col_select = c(all_of(id), q1_18)) |>
    mutate(
      dist = normalize(as_factor(district)), place = normalize(as_factor(village)),
      card = ifelse(q1_18 %in% 1:2, as.numeric(q1_18 == 1), NA)
    )
  stopifnot(!vctrs::vec_duplicate_any(hh[id]), !anyNA(hh[id]))
  lookup <- distinct(hh, across(all_of(c(id[1:6], names_key)))) |>
    filter(dist != "", place != "") |>
    unique_keys(names_key) |>
    inner_join(candidates, by = names_key, relationship = "one-to-many") |>
    unique_keys(names_key) |>
    unique_keys("gp") |>
    mutate(region = paste(w, state))
  linked <- hh |>
    select(all_of(id), card) |>
    left_join(lookup, by = id[1:6], relationship = "many-to-one")
  stopifnot(nrow(linked) == nrow(hh))
  jobs <- paste0("q7_", c(24, 26, 28, 31, 34, 37))
  people <- read_dta(path("HH/SECTION07"), col_select = c(
    all_of(id), q7_1, q7_3, q7_6,
    all_of(jobs)
  ))
  linked$in_listing <- TRUE
  adults <- unique_keys(people, c(id, "q7_1")) |>
    filter(between(q7_6, 18, 65), q7_3 %in% 1:2) |>
    left_join(linked, by = id, relationship = "many-to-one") |>
    mutate(
      work = case_when(
        if_any(all_of(jobs), ~ .x == 1) ~ 1,
        if_all(all_of(jobs), ~ .x == 2) ~ 0
      ),
      nregs = ifelse(q7_34 %in% 1:2, as.numeric(q7_34 == 1), NA),
      female = as.integer(q7_3 == 2)
    )
  list(
    balance = select(current, r, km),
    households = select(linked, gp, region, r, prior, card),
    adults = select(adults, gp, region, r, prior, female, work, nregs, card),
    flow = data.frame(w,
      current = nrow(current), histories = nrow(history),
      matched = nrow(lookup), households = nrow(hh),
      linked = sum(!is.na(linked$gp)), roster = nrow(people),
      eligible = nrow(adults), no_household = sum(is.na(adults$in_listing)),
      linked_adults = sum(!is.na(adults$gp))
    )
  )
}
waves <- lapply(c("Sepri1", "Sepri2"), wave)
stack <- function(name) bind_rows(lapply(waves, "[[", name))
save_table(stack("flow"), "sepri_flow")
m <- feols(r ~ km, stack("balance"), vcov = "hetero")
record(
  "brownMitraSingh2025", "C.1", "Reservation per km to secondary school",
  m, "km", .040, .009, 161, "unadjusted balance"
)
hh <- filter(stack("households"), !is.na(gp))
people <- filter(stack("adults"), !is.na(gp), card == 1)
save_table(hh |> summarize(
  gps = n_distinct(gp), households = n(), missing = sum(is.na(card)),
  share = mean(card, na.rm = TRUE), .by = c(r, prior)
) |>
  arrange(r, prior), "sepri_cards")
m <- feols(card ~ r + prior | region, hh, vcov = ~gp)
record(
  "deiningerNagarajanSingh2020", "3", "Job card", m, "r", .012, .038, 69206,
  "within state"
)
for (j in 1:2) {
  people$y <- people[[c("work", "nregs")[j]]]
  m <- feols(y ~ prior + r + female | region, people, vcov = ~gp)
  record(
    "deiningerJinNagarajanSingh2022", "2A", c("Any work", "NREGS work")[j],
    m, "prior", c(.027, .063)[j], c(.010, .019)[j], 66362, "within state"
  )
}
