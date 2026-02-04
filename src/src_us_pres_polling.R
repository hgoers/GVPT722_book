# https://www.270towin.com/2020-polls-biden-trump/

us_pres_polls_2020 <- tibble(
  state = c(
    "ALABAMA", "ALASKA", "ARIZONA", "ARKANSAS", "CALIFORNIA", "COLORADO",
    "CONNECTICUT", "DELAWARE", "DISTRICT OF COLUMBIA", "FLORIDA",
    "GEORGIA", "HAWAII", "IDAHO", "ILLINOIS", "INDIANA", "IOWA",
    "KANSAS", "KENTUCKY", "LOUISIANA", "MAINE", "MAINE Dist. 1", "MAINE Dist. 2",
    "MARYLAND", "MASSACHUSETTS", "MICHIGAN", "MINNESOTA", "MISSISSIPPI", "MISSOURI", "MONTANA",
    "NEBRASKA", "NEBRASKA Dist. 2", "NEVADA", "NEW HAMPSHIRE", "NEW JERSEY", "NEW MEXICO",
    "NEW YORK", "NORTH CAROLINA", "NORTH DAKOTA", "OHIO", "OKLAHOMA",
    "OREGON", "PENNSYLVANIA", "RHODE ISLAND", "SOUTH CAROLINA", "SOUTH DAKOTA",
    "TENNESSEE", "TEXAS", "UTAH", "VERMONT", "VIRGINIA", "WASHINGTON",
    "WEST VIRGINIA", "WISCONSIN", "WYOMING"
  ),
  biden = c(
    39, 44, 48, 35, 62, 52, 60, 58, 94, 49, 48, 64, 40, 56, 42, 46, 43,
    40, 36, 52, 58, 46, 60, 65, 50, 52, 40, 44, 45, 43, 50, 49, 53, 57,
    54, 61, 48, 39, 47, 39, 59, 49, 62, 43, 42, 45, 48, 41, 71, 53, 58,
    39, 52, 33
  ),
  trump = c(
    58, 49, 46, 60, 32, 41, 38, 36, 05, 46, 47, 30, 58, 38, 51, 48, 52,
    57, 57, 40, 35, 45, 32, 29, 44, 42, 57, 51, 50, 55, 47, 44, 42, 37,
    41, 33, 48, 59, 48, 59, 39, 46, 36, 50, 53, 54, 49, 51, 26, 41, 36,
    56, 43, 62
  )
) |>
  # Account for separate Maine and Nebraska districts
  mutate(state = str_remove(state, " Dist. [0-9]")) |>
  group_by(state) |>
  summarise(across(biden:trump, ~ mean(.x)))

us_pres_polls_2020

write_csv(
  us_pres_polls_2020,
  here::here("data", "us_pres_polling_by_state_2020.csv")
)
