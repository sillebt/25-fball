################################################################################
# SLEEPER FUNCTIONS - 2025 Season (FIXED VERSION)
# 
# NOTE: Before running this script, install required packages by running:
#       source("setup_packages.R")
################################################################################

### Libraries -------------------------------------------------------------------------
library(dplyr)
library(tidyverse)
library(nflverse)
library(ffscrapr)
library(sleeperapi)
library(stringi)
library(purrr)
library(stats)
library(scales)
library(gt)
library(gtExtras)
# library(lamisc)  # Comment out if not available
library(showtext)
library(sysfonts)
library(tvthemes)
library(patchwork)

# Connection --------------------------------------------------------------------
cat("Connecting to Sleeper leagues...\n")
conn1 = ff_connect(platform = "sleeper", league_id = 591530379404427264, season = 2020)
conn2 = ff_connect(platform = "sleeper", league_id = 650064757319118848, season = 2021)
conn3 = ff_connect(platform = "sleeper", league_id = 785068521058115584, season = 2022)
conn4 = ff_connect(platform = "sleeper", league_id = 917507729030352896, season = 2023)
conn5 = ff_connect(platform = "sleeper", league_id = 1048425511736713216, season = 2024)
conn6 = ff_connect(platform = "sleeper", league_id = 1180377149789876224, season = 2025)

conn_temp <- ff_template(scoring_type = "ppr", roster_type = "1qb")

players <- sleeper_players()
position_start <- ff_starter_positions(conn_temp)

cat("✓ Connections established\n\n")

# ROSTERS BY WEEK CLEAN UP AND LOAD --------------------------------------------
cat("Fetching starter data for all seasons...\n")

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
  cat(sprintf("  - Fetching season %d...\n", details$season))
  starters_temp <- ff_starters(details$conn, week = details$weeks)
  starters_temp$season <- details$season
  starters_list[[i]] <- starters_temp
}

# Combine all starters data into a single dataframe
starters <- do.call(rbind, starters_list)

# Optionally, clean up the list of temporary dataframes if you want to free up memory
rm(starters_list)

starters$player_name <- ifelse(is.na(starters$player_name), starters$player_id, starters$player_name) 

cat("✓ Starter data loaded\n\n")

# Scoring History ---------------------------------------------------------------
cat("Fetching scoring history for all seasons...\n")

scoring1 <- ff_scoringhistory(conn1, season = 2020)
scoring2 <- ff_scoringhistory(conn2, season = 2021)
scoring3 <- ff_scoringhistory(conn3, season = 2022)
scoring4 <- ff_scoringhistory(conn4, season = 2023)
scoring5 <- ff_scoringhistory(conn5, season = 2024)
scoring6 <- ff_scoringhistory(conn6, season = 2025)

scoring <- rbind(scoring1, scoring2, scoring3, scoring4, scoring5, scoring6) |>
  filter(pos != "LB" & pos != "DB" & pos != "DL") |>
  select(season, week, sleeper_id, player_name, points, team)

cat("✓ Scoring history loaded\n\n")

# Join starters with scoring data - ROBUST VERSION
cat("Joining starters with scoring data...\n")

starters_scoring <- starters |>
  left_join(scoring, by = c("season", "week", "player_id" = "sleeper_id"))

# Select only columns that exist
available_cols <- names(starters_scoring)
desired_cols <- c("season", "week", "franchise_id", "franchise_name", "player_id", 
                  "starter_status", "points")

# Add player_name handling (could be player_name.x or player_name.y from join)
if ("player_name.y" %in% available_cols) {
  starters_scoring <- starters_scoring |>
    mutate(player_name = player_name.y)
} else if ("player_name.x" %in% available_cols) {
  starters_scoring <- starters_scoring |>
    mutate(player_name = player_name.x)
}

# Only select columns that actually exist
cols_to_select <- intersect(c(desired_cols, "player_name"), available_cols)
starters_scoring <- starters_scoring |> select(all_of(cols_to_select))

cat("✓ Starters and scoring joined\n\n")

# Franchises and Schedules ------------------------------------------------------
cat("Fetching franchises and schedules...\n")

franchises <- ff_franchises(conn6)
schedules <- ff_schedule(conn6)

cat("✓ Franchises and schedules loaded\n\n")

# Franchise Name Lookup ---------------------------------------------------------
franchise_short <- franchises |>
  select(user_id, franchise_id) |>
  distinct(user_id, .keep_all = TRUE)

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
            "JayPeeA" = "JP",
            "stankmasterP" = "Peter")

franchises_dynasty <- franchises |>
  mutate(season = 2025) |>  # Add season column first!
  mutate(user_name = sapply(user_id, function(x) {
    if (x %in% names(lookup)) {
      return(lookup[x])
    } else {
      return(x)
    }
  })) |>
  select(season, user_id, franchise_id, user_name)

franchise_short <- franchises_dynasty |>
  select(user_id, franchise_id) |>
  distinct(user_id, .keep_all = TRUE)

franchises_team_dynasty <- franchises_dynasty %>%
  select(season, franchise_id, user_name)

cat("✓ Franchise lookups created\n\n")

# Draft History -----------------------------------------------------------------
cat("Fetching draft history...\n")

league_ids <- c("591530380872433664", "650064757319118849", "785068521058115585", 
                "1003817666127179776", "1048425511736713217", "1180377149789876225")

draft_lookup <- c("591530380872433664" = "2020",
                  "650064757319118849" = "2021",
                  "785068521058115585" = "2022",
                  "1003817666127179776" = "2023",
                  "1048425511736713217" = "2024",
                  "1180377149789876225" = "2025")

draft_list <- list()

for (i in seq_along(league_ids)) {
  league_id <- league_ids[i]
  
  # Fetch draft picks for the current league_id
  year_drafts <- get_draft_picks(league_id)
  
  # Store in the draft_list
  draft_list[[as.character(league_id)]] <- year_drafts
}

# Combine all drafts into a single data frame
drafts_combined <- dplyr::bind_rows(draft_list) 

# Get user_id to user_name mapping directly from franchises_dynasty
franchise_draft <- franchises_dynasty |>
  select(user_id, user_name) |>
  distinct(user_id, .keep_all = TRUE)

drafts_combined <- drafts_combined |>
  left_join(franchise_draft, by = c("picked_by" = "user_id"))

# Extract player names from metadata - fixed to properly reference the column
drafts_combined <- drafts_combined |>
  rowwise() |>
  mutate(full_name = {
    meta <- metadata
    
    # Handle NULL or missing metadata
    if (is.null(meta) || length(meta) == 0) {
      NA_character_
    } else {
      # Handle missing first_name or last_name
      first <- if (!is.null(meta$first_name)) meta$first_name else ""
      last <- if (!is.null(meta$last_name)) meta$last_name else ""
      
      # If both are empty, return NA
      if (first == "" && last == "") {
        NA_character_
      } else {
        # Return the full name
        paste(first, last)
      }
    }
  }) |>
  ungroup()

draftday <- drafts_combined |>
  select(draft_id, user_name, round, pick_no, full_name) 

draftday$year <- sapply(draftday$draft_id, function(x) {
  if (x %in% names(draft_lookup)) {
    return(gsub(x, draft_lookup[x], x))
  } else {
    return(x)
  }
})

draft_history <- draftday |>
  select(year, user_name:full_name) |>
  arrange(year, round, pick_no)

rm(draftday, drafts_combined, franchise_draft)

cat("✓ Draft history loaded\n\n")

# Draft Picks -------------------------------------------------------------------
cat("Fetching future draft picks...\n")

draft_assets <- ff_draftpicks(platform = "sleeper", conn6)

draft_assets_transformed <- draft_assets %>%
  mutate(player_name = paste("Draft Pick:", round),
         pos = "PICK",
         age = NA,
         fp_posrank = NA,
         pp_lifetime = NA) %>%
  select(franchise_id, season, player_name, pos, age, fp_posrank, pp_lifetime)

cat("✓ Draft picks loaded\n\n")

cat("════════════════════════════════════════════════════════════\n")
cat("✓ All data loaded successfully!\n")
cat("════════════════════════════════════════════════════════════\n\n")
