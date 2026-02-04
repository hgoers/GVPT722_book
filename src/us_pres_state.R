# Script to collect and clean US Presidential election results data.
# https://dataverse.harvard.edu/file.xhtml?fileId=10244938&version=8.0

library(tidyverse)

us_pres_raw <- read_csv(here::here("data-raw", "1976-2020-president.csv"))
us_pres_raw

us_pres_2020 <- us_pres_raw |>
  filter(year == 2020, party_detailed %in% c("DEMOCRAT", "REPUBLICAN")) |>
  transmute(state,
    state_abb = state_po, candidate = if_else(candidate == "BIDEN, JOSEPH R. JR",
      "biden", "trump"
    ),
    vote_perc = (candidatevotes / totalvotes) * 100
  ) |>
  pivot_wider(names_from = candidate, values_from = vote_perc)

us_pres_2020

write_csv(us_pres_2020, here::here("data", "us_pres_by_state_2020.csv"))
