# Fantasy Report 2025 Season Updates

## Overview
This document outlines all updates made to the fantasy-report repository to support the 2025 NFL fantasy football season.

## Key Changes

### 1. League ID Updates
**New 2025 League ID Added:** `1180377149789876224`

All connection files now include:
- 2020: `591530379404427264`
- 2021: `650064757319118848`
- 2022: `785068521058115584`
- 2023: `917507729030352896`
- 2024: `1048425511736713216`
- 2025: `1180377149789876224` ✨ NEW

### 2. Updated Files

#### `sleeper_functions.R`
- Added `conn6` for 2025 season
- Extended `season_details` list to include 2024 and 2025
- Added `scoring6` for 2025 scoring history
- Updated all `rbind()` operations to include 2024 and 2025 data
- Updated draft league IDs to include 2024 and 2025 draft IDs

#### `starters.R`
- Updated `league_ids` vector to include 2024 and 2025 IDs
- Changed `seasons` to `2020:2025`
- Updated `connections` to create all 6 season connections

#### `starters_old.R`
- Added `conn6` for 2025
- Updated `league_ids` and `seasons` arrays
- Extended `season_details` to include weeks for 2024 and 2025
- Added `scoring6` for 2025 scoring history
- Added `schedule6` and `franchises6` for 2025
- Updated all combined dataframes to include 2024 and 2025 data
- Updated roster fetching to use `conn6` for current season (2025)

#### `Untitled2.R`
- Updated `SEASONS` constant to `2020:2025`
- Added 2024 and 2025 league IDs to `SLEEPER_LEAGUE_IDS`
- Extended `season_details` to include 2024 and 2025
- Added `conn6` for 2025 season
- Added `scoring6` for 2025 scoring history

#### `report.Rmd`
- Updated all year references from 2023/2022 to 2025/2024
- Changed roster comparison text to "2025 Proj. & 2024 Final Rosters"
- Updated image paths to reference 2025 and 2024 directories
- Updated schedule references to 2024

### 3. Season Configuration

**Week Ranges:**
- 2020: 17 weeks (COVID-shortened season)
- 2021-2025: 18 weeks (standard)

**Connection Pattern:**
```r
conn6 = ff_connect(platform = "sleeper", league_id = 1180377149789876224, season = 2025)
```

### 4. Draft League IDs
Updated draft lookup to include:
- 2024 Draft: `1048425511736713217`
- 2025 Draft: `1180377149789876225`

### 5. Data Collection Updates

All scoring history now collected for 6 seasons:
```r
scoring1 <- ff_scoringhistory(conn1, season = 2020)
scoring2 <- ff_scoringhistory(conn2, season = 2021)
scoring3 <- ff_scoringhistory(conn3, season = 2022)
scoring4 <- ff_scoringhistory(conn4, season = 2023)
scoring5 <- ff_scoringhistory(conn5, season = 2024)
scoring6 <- ff_scoringhistory(conn6, season = 2025)  # NEW
```

### 6. Franchise and Schedule Data
All franchise and schedule pulls now include 2024 and 2025:
```r
franchises6 <- ff_franchises(conn6) %>% mutate(season = 2025)
schedule6 <- ff_schedule(conn6) %>% mutate(season = 2025)
```

## Important Notes

### Data Dependencies
1. **Player Values CSV**: Ensure `playerprofiler.csv` is updated with 2025 player data
2. **Dynasty Values**: Update `values-players.csv` from DynastyProcess
3. **Trade Data**: `trades_final.csv` needs to be updated with:
   - All 2024 trades
   - Ongoing 2025 trades

### Output Directories
Ensure these directories exist for the report generation:
- `output/2025/` - for 2025 roster images
- `output/2024/` - for 2024 roster images
- `output/history/` - for power rankings
- `output/headtohead/` - for head-to-head records
- `output/py_schedule/` - for schedule results
- `output/trades/` - for trade visualizations

### Package Updates
Before running, update key packages:
```r
install.packages(c("ffscrapr", "nflverse", "nflreadr", "dplyr", "tidyverse"))
```

## Running the Updated Code

1. **Update Data Files**
   - Download latest player values from PlayerProfiler
   - Download latest dynasty values from DynastyProcess
   - Update `trades_final.csv` with recent trades

2. **Run Data Collection**
   ```r
   source("sleeper_functions.R")
   source("starters_old.R")
   ```

3. **Generate Report**
   ```r
   source("run_fantasy_report.R")
   ```

## Troubleshooting

### Common Issues

1. **League ID Not Found**
   - Verify the 2025 league ID is correct: `1180377149789876224`
   - Check if the league has started and data is available

2. **Missing Weeks**
   - 2025 season should have 18 weeks
   - If the season hasn't started, some weeks will be NA

3. **Player Data Errors**
   - Run `players <- sleeper_players()` to refresh player database
   - Ensure `ffscrapr` package is up to date

4. **Roster Data Missing**
   - Verify all team managers have set their rosters
   - Check that the 2025 draft has been completed

## Testing Checklist

- [ ] All 6 connections (conn1-conn6) successfully created
- [ ] Scoring history pulls data for all seasons 2020-2025
- [ ] Starters data includes all 6 seasons
- [ ] Power rankings calculate correctly for each season
- [ ] Report.Rmd generates without errors
- [ ] All image paths reference correct years (2025/2024)
- [ ] Trade data includes recent transactions
- [ ] Dynasty rosters reflect current 2025 lineups

## Next Steps for Future Seasons

When adding a new season (e.g., 2026):

1. Add new league ID to all connection files
2. Create `conn7` connection object
3. Add to `season_details` list with appropriate weeks
4. Add `scoring7` to scoring history
5. Update all `rbind()` operations to include new season
6. Update `SEASONS` constant
7. Update `report.Rmd` year references
8. Add draft league ID to draft lookup
9. Update output directory structure

## Contact

For questions or issues with these updates, please refer to the ffscrapr documentation:
https://ffscrapr.dynastyprocess.com/

---
**Last Updated:** October 2025
**Supported Seasons:** 2020-2025
**Current League ID:** 1180377149789876224
