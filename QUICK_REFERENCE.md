# 2025 Fantasy Report Updates - Quick Reference

## 🆕 New Files Added

### 1. setup_packages.R ⭐
**Purpose:** One-click installation of all required packages
**What it does:**
- Checks for missing packages
- Installs everything you need automatically
- Loads all libraries
- Configures options

**Run this FIRST:**
```r
source("setup_packages.R")
```

### 2. run_all.R ⭐
**Purpose:** Master script that runs everything
**What it does:**
- Runs setup_packages.R
- Runs sleeper_functions.R
- Runs starters_old.R
- Generates final report

**Easiest way to run everything:**
```r
source("run_all.R")
```

## Files Updated

### 1. sleeper_functions.R
**Purpose:** Main data collection and connection management
**Key Changes:**
- Added conn6 for 2025 season (League ID: 1180377149789876224)
- Extended season_details to include 2024-2025 entries
- Added scoring6 for 2025 scoring history
- Updated draft league IDs for 2024-2025

### 2. starters.R
**Purpose:** Simplified starter data collection
**Key Changes:**
- Updated seasons vector: 2020:2025
- Added 2024-2025 league IDs
- Extended connections to all 6 seasons

### 3. starters_old.R
**Purpose:** Comprehensive data processing and roster generation
**Key Changes:**
- Added conn6, scoring6, schedule6, franchises6
- Updated all season ranges to 2020:2025
- Modified roster pulling to use 2025 data
- Updated power rankings to include all 6 seasons

### 4. Untitled2.R
**Purpose:** Alternative data scraping approach
**Key Changes:**
- Updated SEASONS constant to 2020:2025
- Added 2024-2025 league IDs
- Extended season_details for new seasons

### 5. report.Rmd
**Purpose:** Generate PDF fantasy report
**Key Changes:**
- All year references updated: 2023→2025, 2022→2024
- Image paths updated to reference 2025/2024 directories
- Roster comparison headers updated

## New League ID for 2025
```
1180377149789876224
```

## Quick Start Guide (The Easiest Way!)

### Option 1: Run Everything at Once (Recommended) 🚀
```r
# Just run this one file and everything happens automatically!
source("run_all.R")
```
This installs packages, pulls data, and generates your report!

### Option 2: Step by Step
```r
# Step 1: Install all packages (do this first!)
source("setup_packages.R")

# Step 2: Load data from Sleeper
source("sleeper_functions.R")

# Step 3: Process and analyze
source("starters_old.R")

# Step 4: Generate PDF report
source("run_fantasy_report.R")
```

## What's Different from Before?

**Before:** You had to manually install 30+ packages one by one 😰

**Now:** Just run `source("setup_packages.R")` and it installs everything! 🎉

Or even better: Run `source("run_all.R")` and everything happens automatically! 🚀

1. **Download all updated files**
2. **Replace old files in your repository**
3. **Update data dependencies:**
   - playerprofiler.csv
   - values-players.csv
   - trades_final.csv (add 2024-2025 trades)

4. **Create output directories if they don't exist:**
   ```r
   dir.create("output/2025", recursive = TRUE)
   dir.create("output/2024", recursive = TRUE)
   ```

5. **Run the main script:**
   ```r
   source("sleeper_functions.R")
   source("run_fantasy_report.R")
   ```

## Critical Configuration Values

### League IDs by Season
| Season | League ID |
|--------|-----------|
| 2020   | 591530379404427264 |
| 2021   | 650064757319118848 |
| 2022   | 785068521058115584 |
| 2023   | 917507729030352896 |
| 2024   | 1048425511736713216 |
| 2025   | 1180377149789876224 |

### Week Counts
- 2020: 17 weeks
- 2021-2025: 18 weeks each

## Files Included in This Update

1. ✅ **setup_packages.R** ⭐ NEW - Package installation script
2. ✅ **run_all.R** ⭐ NEW - Master run script  
3. ✅ sleeper_functions.R - Updated for 2025
4. ✅ starters.R - Updated for 2025
5. ✅ starters_old.R - Updated for 2025
6. ✅ Untitled2.R - Updated for 2025
7. ✅ report.Rmd - Updated for 2025
8. ✅ 2025_UPDATE_README.md - Detailed documentation
9. ✅ QUICK_REFERENCE.md - This file
10. ✅ **INSTALLATION_GUIDE.md** ⭐ NEW - Complete setup guide

## Next Actions Required

- [ ] Update playerprofiler.csv with 2025 player data
- [ ] Update values-players.csv from DynastyProcess
- [ ] Add 2024 trades to trades_final.csv
- [ ] Create 2025/2024 output directories
- [ ] Test run sleeper_functions.R
- [ ] Generate report with run_fantasy_report.R

## Support

For ffscrapr issues: https://ffscrapr.dynastyprocess.com/
For DynastyProcess data: https://dynastyprocess.com/
For PlayerProfiler data: https://www.playerprofiler.com/

---
All code has been updated and is ready to use for the 2025 season!
