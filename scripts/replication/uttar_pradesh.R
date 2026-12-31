phase1 <- c("BARABANKI", "CHITRAKOOT", "FATEHPUR", "HARDOI", "KHERI")
districts <- c(phase1, "AMBEDKAR NAGAR", "BASTI", "ETAH", "JHANSI")
key <- c("district", "block", "panchayat")
normalize <- function(x) toupper(trimws(x))
elections <- bind_rows(lapply(districts, function(d) {
  path <- input(
    "quota_spending/data/up/dunning/by_district",
    paste0("Uttar Pradesh_panchayats_", d, ".dta")
  )
  read_dta(path) |>
    transmute(
      district = Districtname, block = BlockName, panchayat = VillagePanchayatname,
      r = female_reserved_10, caste05 = caste_reserved_05, caste10 = caste_reserved_10,
      female = Tot__population_Female / Total_Population,
      sc = Scheduled_Caste_Population / Total_Population,
      sc_female = Scheduled_Caste_Population_Femal / Total_Population,
      population = Total_Population
    )
})) |>
  mutate(across(all_of(key), normalize),
    phase = ifelse(district %in% phase1, 1, 2),
    gp = row_number(), ambiguous = vctrs::vec_duplicate_detect(pick(all_of(key)))
  )
years <- 2010:2012
reports <- list(
  cards = c("r1", "number_of_jobcards_issued_"),
  demand = c("r3", "yearly_household_"),
  women = c("r5", "x5_e_no_of_persondays_generated_women_")
)
flow <- list()
for (outcome in names(reports)) {
  spec <- reports[[outcome]]
  columns <- paste0(spec[2], years)
  path <- input("quota_spending/data/mnrega", paste0("mnrega_", spec[1], ".parquet"))
  admin <- arrow::read_parquet(path, col_select = all_of(c("state", key, columns))) |>
    filter(state == "UTTAR PRADESH") |>
    mutate(across(all_of(key), normalize)) |>
    filter(district %in% districts, !vctrs::vec_duplicate_detect(pick(all_of(key)))) |>
    mutate(matched = TRUE)
  joined <- elections |>
    filter(r %in% 0:1) |>
    left_join(admin, by = key, relationship = "many-to-one", na_matches = "never") |>
    mutate(link = !ambiguous & !is.na(matched) & block != "" & panchayat != "")
  flow[[outcome]] <- joined |>
    summarize(outcome = outcome, eligible = n(), matched = sum(link), .by = c(phase, r))
  panel <- joined |>
    filter(
      link, caste05 %in% 0:1, caste10 %in% 0:1, population > 99,
      between(female, 0, 1), between(sc, 0, 1), between(sc_female, 0, sc)
    ) |>
    tidyr::pivot_longer(all_of(columns), names_to = "year", values_to = "y")
  stopifnot(!anyDuplicated(panel[c("gp", "year")]))
  for (i in 1:2) {
    sample <- filter(panel, phase == i, y > 0)
    m <- feols(log(y) ~ r + female + sc + sc_female + caste05 + caste10 |
                 district^block + year, sample, vcov = ~gp)
    targets <- list(
      cards = c(.039, .002, .013, .016), demand = c(.028, -.010, .013, .016),
      women = c(.048, -.035, .034, .032)
    )[[outcome]]
    used <- sample[obs(m), ]
    record(
      "boseDas2018", "4", paste(outcome, "phase", i), m, "r",
      targets[i], targets[i + 2], c(9797, 6598)[i],
      if (outcome == "demand") "monthly sum proxy" else "exact name subset",
      mean(used$y[used$r == 0]), mean(used$y[used$r == 1])
    )
  }
}
save_table(bind_rows(flow) |> arrange(outcome, phase, r), "uttar_pradesh_flow")
