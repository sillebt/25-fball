# Load necessary libraries
library(ffscrapr)
library(dplyr)
library(purrr)
library(readr)
library(lubridate)
library(qs)

# Set constants
SEASONS <- 2020:2025
SLEEPER_LEAGUE_IDS <- c(591530379404427264, 650064757319118848, 785068521058115584, 
                        917507729030352896, 1048425511736713216, 1180377149789876224)

ffscrapr::clear_cache()

# Function to manage IO operations
manage_io_operations <- function(conn, f, data_type, overwrite = FALSE, ...) {
  season <- conn$season
  message(sprintf('Scraping %s scores for season = %s.', data_type, conn$season))
  
  res <- f(conn, ...)
  Sys.sleep(runif(1, 1, 3))
  res
}

# Helper function to add season column
.add_season_col <- function(df, conn) {
  df |> 
    dplyr::mutate(
      season = as.integer(conn$season),
      .before = 1
    )
}

# Lookup table for cleaning user names
lookup <- c("nhosta" = "Hosta",
            "bellist" = "Tom",
            "tbellis" = "Tom",
            "pdpablo" = "Patrick",
            "zacgeoffray" = "Zac",
            "naaderbanki" = "Naad",
            "ttsao" = "Tommy",
            "elrandal" = "Randal",
            "Alanasty" = "JP",
            "JohnWickMD" = "Aviel",
            "slobonmynoblin" = "Logan",
            "asmontalvo" = "Montel",
            "cpmadden1" = "Conor",
            "patrickliou" = "Pat Liou",
            "JayPeeA" = "JP")

# Function to clean user names using lookup
.clean_user_name <- function(x) {
  if (x %in% names(lookup)) {
    return(lookup[x])
  } else {
    return(gsub('\\s.*', '', x))
  }
}

# Create connections for all seasons
connections <- purrr::map2(
  SLEEPER_LEAGUE_IDS,
  SEASONS,
  ~ff_connect(platform = "sleeper", league_id = .x, season = .y)
)

# Function to scrape and process data
scrape_ff_data <- function(conn) {
  list(
    franchises = manage_io_operations(conn, ff_franchises, 'franchises') |> .add_season_col(conn),
    schedules = manage_io_operations(conn, ff_schedule, 'schedules') |> .add_season_col(conn),
    player_scores = manage_io_operations(conn, ff_playerscores, 'player_scores') |> .add_season_col(conn)
  )
}

# Scrape data for all seasons
ff_data <- purrr::map(connections, scrape_ff_data)

# Helper function to combine data across seasons
map_dfr_ff_data <- function(data_list, element_name) {
  data_list |> 
    purrr::map(~.x[[element_name]]) |> 
    purrr::list_rbind()
}

# Combine all data
franchises <- map_dfr_ff_data(ff_data, 'franchises')
schedules <- map_dfr_ff_data(ff_data, 'schedules')
weekly_player_scores <- map_dfr_ff_data(ff_data, 'player_scores')

# Connection --------------------------------------------------------------------
conn1 = ff_connect(platform = "sleeper", league_id = 591530379404427264, season = 2020)
conn2 = ff_connect(platform = "sleeper", league_id = 650064757319118848, season = 2021)
conn3 = ff_connect(platform = "sleeper", league_id = 785068521058115584, season = 2022)
conn4 = ff_connect(platform = "sleeper", league_id = 917507729030352896, season = 2023)
conn5 = ff_connect(platform = "sleeper", league_id = 1048425511736713216, season = 2024)
conn6 = ff_connect(platform = "sleeper", league_id = 1180377149789876224, season = 2025)

conn_temp <- ff_template(scoring_type = "ppr", roster_type = "1qb")

players <- sleeper_players()
position_start <- ff_starter_positions(conn_temp)

season_details <- list(
  list(conn = conn1, weeks = 1:17, season = 2020),
  list(conn = conn2, weeks = 1:18, season = 2021),
  list(conn = conn3, weeks = 1:18, season = 2022),
  list(conn = conn4, weeks = 1:18, season = 2023),
  list(conn = conn5, weeks = 1:18, season = 2024),
  list(conn = conn6, weeks = 1:18, season = 2025)
)

# Initialize an empty list to store starters data for each season
starters_list <- list()

# Loop over the season_details list to fetch and process starters data
for (i in seq_along(season_details)) {
  details <- season_details[[i]]
  starters_temp <- ff_starters(details$conn, week = details$weeks)
  starters_temp$season <- details$season
  starters_list[[i]] <- starters_temp
}

# Combine all starters data into a single dataframe
starters <- do.call(rbind, starters_list)

# Optionally, clean up the list of temporary dataframes if you want to free up memory
rm(starters_list)

starters$player_name <- ifelse(is.na(starters$player_name), starters$player_id, starters$player_name) 

# Scoring History
scoring1 <- ff_scoringhistory(conn1, season = 2020)
scoring2 <- ff_scoringhistory(conn2, season = 2021)
scoring3 <- ff_scoringhistory(conn3, season = 2022)
scoring4 <- ff_scoringhistory(conn4, season = 2023)
scoring5 <- ff_scoringhistory(conn5, season = 2024)
scoring6 <- ff_scoringhistory(conn6, season = 2025)

scoring <- rbind(scoring1, scoring2, scoring3, scoring4, scoring5, scoring6)
