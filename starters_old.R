################################################################################
# STARTERS OLD - 2025 Season Analysis
# 
# NOTE: Before running this script, install required packages by running:
#       source("setup_packages.R")
################################################################################

### Libraries -------------------------------------------------------------------------
library(dplyr)
library(tidyverse)
library(ffscrapr)
library(purrr)
library(gt)
library(gtExtras)
library(scales)
library(stringi)
library(showtext)
library(nflverse)
library(writexl)
library(readxl)

# Options -------------------------------------------------------------------------
options(ffpros.cache = "memory") 
ffscrapr::clear_cache()

# Connection --------------------------------------------------------------------
league_ids <- c("591530379404427264", "650064757319118848", "785068521058115584", 
                "917507729030352896", "1048425511736713216", "1180377149789876224")
seasons <- 2020:2025

# Connection --------------------------------------------------------------------
conn1 = ff_connect(platform = "sleeper", league_id = 591530379404427264, season = 2020)
conn2 = ff_connect(platform = "sleeper", league_id = 650064757319118848, season = 2021)
conn3 = ff_connect(platform = "sleeper", league_id = 785068521058115584, season = 2022)
conn4 = ff_connect(platform = "sleeper", league_id = 917507729030352896, season = 2023)
conn5 = ff_connect(platform = "sleeper", league_id = 1048425511736713216, season = 2024)
conn6 = ff_connect(platform = "sleeper", league_id = 1180377149789876224, season = 2025)

# Create connections for each league and season
connections <- mapply(function(id, season) ff_connect(platform = "sleeper", league_id = id, season = season), 
                     league_ids, seasons, SIMPLIFY = FALSE)

conn_temp <- ff_template(scoring_type = "ppr", roster_type = "1qb")

players <- sleeper_players()
position_start <- ff_starter_positions(conn_temp)

# ROSTERS BY WEEK CLEAN UP AND LOAD --------------------------------------------
# Define a list with the details for each season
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

# Scoring History ---------------------------------------------------------------
scoring1 <- ff_scoringhistory(conn1, season = 2020)
scoring2 <- ff_scoringhistory(conn2, season = 2021)
scoring3 <- ff_scoringhistory(conn3, season = 2022)
scoring4 <- ff_scoringhistory(conn4, season = 2023)
scoring5 <- ff_scoringhistory(conn5, season = 2024)
scoring6 <- ff_scoringhistory(conn6, season = 2025)

scoring <- rbind(scoring1, scoring2, scoring3, scoring4, scoring5, scoring6) |>
  filter(pos != "LB" & pos != "DB" &  pos != "DL") |>
  select(season, week, sleeper_id, player_name, points, team)

starters_scoring <- starters |>
  left_join(scoring, by = c("season", "week", "player_id" = "sleeper_id")) |>
  select(season, week, franchise_id, franchise_name, player_id, player_name = player_name.y, 
         lineup_slot, should_start, points)

# Full Schedule -----------------------------------------------------------------
schedule1 <- ff_schedule(conn1) %>% mutate(season = 2020)
schedule2 <- ff_schedule(conn2) %>% mutate(season = 2021)
schedule3 <- ff_schedule(conn3) %>% mutate(season = 2022)
schedule4 <- ff_schedule(conn4) %>% mutate(season = 2023)
schedule5 <- ff_schedule(conn5) %>% mutate(season = 2024)
schedule6 <- ff_schedule(conn6) %>% mutate(season = 2025)

full_schedule <- rbind(schedule1, schedule2, schedule3, schedule4, schedule5, schedule6)

# Franchises --------------------------------------------------------------------
franchises1 <- ff_franchises(conn1) %>% mutate(season = 2020)
franchises2 <- ff_franchises(conn2) %>% mutate(season = 2021)
franchises3 <- ff_franchises(conn3) %>% mutate(season = 2022)
franchises4 <- ff_franchises(conn4) %>% mutate(season = 2023)
franchises5 <- ff_franchises(conn5) %>% mutate(season = 2024)
franchises6 <- ff_franchises(conn6) %>% mutate(season = 2025)

franchises_all <- rbind(franchises1, franchises2, franchises3, franchises4, franchises5, franchises6)

# Power Rankings Function -------------------------------------------------------
calculate_power_rankings_all <- function(schedule_data) {
  power_rankings <- schedule_data %>%
    group_by(franchise_id, franchise_name) %>%
    summarise(
      wins = sum(result == "W", na.rm = TRUE),
      losses = sum(result == "L", na.rm = TRUE),
      ties = sum(result == "T", na.rm = TRUE),
      total_games = n(),
      win_pct = round((wins + 0.5 * ties) / total_games, 3),
      avg_pf = round(mean(franchise_score, na.rm = TRUE), 2),
      sd_pf = round(sd(franchise_score, na.rm = TRUE), 2),
      .groups = "drop"
    ) %>%
    mutate(
      cv_pf = ifelse(avg_pf != 0, round((sd_pf / avg_pf) * 100, 2), 0),
      power = round((0.6 * avg_pf) + (0.2 * (win_pct * 100)) + (0.2 * (100 - cv_pf)), 2)
    ) %>%
    select(franchise_id, franchise_name, wins, losses, win_pct, avg_pf, cv_pf, power) %>%
    mutate(power_ranking = rank(-power, ties.method = "min")) %>%
    arrange(-power)
  
  return(power_rankings)
}

generate_and_save_table <- function(power_rankings, season_year, file_path) {
  gt_table <- power_rankings %>%
    gt() %>%
    tab_header(title = md(paste(season_year, "Power Rankings")),
               subtitle = "Adj by League Season Avg") %>%
    gt_theme_schedule() %>%
    cols_align("center", columns = 1:3) %>%
    tab_options(data_row.padding = px(5)) %>%
    tab_source_note(md("**Calc**: 60% Avg PF, 20% Win %, 20% PF Variance"))
  
  gtsave(gt_table, file_path)
}

generate_and_save_combined_table <- function(combined_power_rankings, file_path) {
  gt_table <- combined_power_rankings %>%
    gt() %>%
    tab_header(title = md("All Seasons Power Rankings"),
               subtitle = "Adj by League Season Avg") %>%
    gt_theme_schedule() %>%
    cols_align("center", columns = 1:3) %>%
    tab_options(data_row.padding = px(5)) %>%
    tab_source_note(md("**Calc**: 60% Avg PF, 20% Win %, 20% PF Variance"))
  
  gtsave(gt_table, file_path)
}

# Get unique seasons from the full schedule
season_years <- unique(full_schedule$season)

for (season_year in season_years) {
  power_rankings <- calculate_power_rankings_all(full_schedule %>% filter(season == season_year))
  file_path <- paste0('output/history/power_rank_standings_yearly_', season_year, 'v3_.png')
  generate_and_save_table(power_rankings, season_year, file_path)
}

# Calculate power rankings for all seasons
combined_power_rankings <- calculate_power_rankings_all(full_schedule)

# Save the combined power rankings table
file_path_combined <- 'output/history/combined_power_rankings.png'
generate_and_save_combined_table(combined_power_rankings, file_path_combined)

#### Summary Teams --------------------------------------------------------------

# Fetch and process 2025 rosters
new_year_rosters <- ff_rosters(conn6)

player_values <- dp_values("values-players.csv")

# Player ID mappings
id_map <- dp_playerids()

# Get FantasyPros data
ffpros <- dp_values() %>%
  filter(pos %in% c("QB", "RB", "WR", "TE"))

# Lookup for franchise names
lookup1 <- c("1" = "Tom",
            "2" = "Monty",
            "3" = "Tommy",
            "4" = "JP",
            "5" = "Patrick",
            "6" = "Aviel",
            "7" = "Conor",
            "8" = "Hosta",
            "9" = "Naad",
            "10" = "Zac",
            "11" = "PatL",
            "12" = "Randy")

franchises_dynasty <- franchises6 %>%
  distinct(season, user_id, .keep_all = TRUE)

franchises_team_dynasty <- franchises_dynasty %>%
  select(season, franchise_id, user_name)

# Join data to create team_dynasty
team_dynasty <- new_year_rosters %>%
  select(-franchise_name) %>%
  mutate(season = 2025, franchise_id = as.integer(franchise_id)) %>%
  left_join(id_map, by = c("player_id" = "sleeper_id")) %>%
  filter(pos != "DEF" & pos != "K") %>%
  relocate(fp_id) %>%
  left_join(ffpros, by = c("fp_id")) %>%
  select(season, franchise_id, fp_id, player_id, player_name = player_name.x, name = player_name.y, 
         age = age.x, pos = pos.x, team = team.x, fp_rank:headshot) %>%
  arrange(fp_tier, -dp_value) %>%
  left_join(franchises_team_dynasty, by = c("season", "franchise_id")) %>%
  relocate(user_name, .before = 2)

# Apply team name lookup
team_dynasty$team_name <- sapply(team_dynasty$franchise_id, function(x) {
  if (x %in% names(lookup1)) {
    return(lookup1[as.character(x)])
  } else {
    return(x)
  }
})

# Load and process PlayerProfiler data
playerprofiler <- read.csv('~/Desktop/fantasy-report/csv/playerprofiler.csv') %>%
  select(name = Full.Name, team = Team.Abbrev, pp_posrank = Positional.Rank, pp_lifetime = Lifetime.Value) %>%
  mutate(
    name = gsub("Kenneth Walker Iii", "Kenneth Walker", name),
    name = gsub("Kenneth Walker III", "Kenneth Walker", name)
  )

# Create team_dynasty_rosters
team_dynasty_rosters <- team_dynasty %>%
  left_join(playerprofiler, by = c("player_name" = "name")) %>%
  select(team_name, franchise_id:pos, team = team.x, fp_tier, fp_posrank, pp_posrank, pp_lifetime, 
         fp_rank:fp_ecr, dp_ecr:dp_value, headshot) %>%
  mutate(season = "2025") %>%
  arrange(team_name, fp_tier, -pp_lifetime)

# TEAM ROSTER IMAGES ------------------------------------------------------------
team_dynasty_rosters_df <- team_dynasty_rosters %>%
  select(headshot, team_name, name, team, pos, fp_posrank, fp_tier, fp_rank, fp_ecr, 
         playerprofiler = pp_lifetime, dynastypros = dp_value)

gt_theme_pff <- function(data, ...) {
  data %>%
    opt_all_caps() %>%
    opt_table_font(
      font = list(
        google_font("Chivo"),
        default_fonts()
      )
    ) %>%
    tab_style(
      style = cell_borders(
        sides = "bottom", color = "transparent", weight = px(2)
      ),
      locations = cells_body(
        columns = everything(),
        rows = nrow(data$`_data`)
      )
    ) %>%
    tab_options(
      column_labels.background.color = "white",
      table.border.top.width = px(3),
      table.border.top.color = "transparent",
      table.border.bottom.color = "transparent",
      table.border.bottom.width = px(3),
      column_labels.border.top.width = px(3),
      column_labels.border.top.color = "transparent",
      column_labels.border.bottom.width = px(3),
      column_labels.border.bottom.color = "black",
      data_row.padding = px(3),
      source_notes.font.size = 12,
      table.font.size = 16,
      heading.align = "left",
      ...
    )
}

# Team Dynasty Simplified -------------------------------------------------------
team_dynasty_simplified <- team_dynasty_rosters %>%
  select(franchise_id, season, player_name, pos, age, fp_posrank, pp_lifetime)

team_dynasty_simplified <- team_dynasty_simplified |>
  mutate(pos = factor(pos, levels = c("QB", "RB", "WR", "TE"))) %>%
  arrange(franchise_id, pos, -pp_lifetime)

full_roster_with_draft_picks <- bind_rows(team_dynasty_simplified, draft_assets_transformed) |>
  left_join(franchise_short, by = "franchise_id") |>
  select(user_name, season:pp_lifetime)

user_names <- unique(franchise_short$user_name)

for (name in user_names) {
  
  sysfonts::font_add_google("Bebas Neue", "Bebas Neue")
  showtext_auto()
  
  # Add roster generation code here for each user
}
