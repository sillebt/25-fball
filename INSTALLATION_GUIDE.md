# INSTALLATION & SETUP GUIDE - Fantasy Report 2025

## 🚀 Quick Start

### Option 1: Run Everything at Once (Recommended)
```r
# Set your working directory first
setwd("~/Desktop/fantasy-report")  # Change this to your actual path

# Run the master script - this does everything!
source("run_all.R")
```

This single command will:
1. ✅ Install all required packages
2. ✅ Load all libraries
3. ✅ Connect to your Sleeper leagues
4. ✅ Pull all data
5. ✅ Generate analysis
6. ✅ Create your PDF report

### Option 2: Step-by-Step Installation

If you prefer to run things step by step:

#### Step 1: Install Packages
```r
source("setup_packages.R")
```

This will install and load all 30+ required packages including:
- Fantasy football packages (ffscrapr, nflverse, sleeperapi)
- Data manipulation (dplyr, tidyverse, purrr)
- Visualization (gt, gtExtras, ggplot2)
- Report generation (rmarkdown, knitr)

#### Step 2: Load Sleeper Data
```r
source("sleeper_functions.R")
```

This connects to your Sleeper leagues for all seasons (2020-2025) and pulls:
- Roster data
- Scoring history
- Draft history
- Franchise information

#### Step 3: Process and Analyze
```r
source("starters_old.R")
```

This processes the data and generates:
- Power rankings
- Team rosters
- Dynasty valuations

#### Step 4: Generate Report
```r
source("run_fantasy_report.R")
```

This creates the final PDF report in the `report/` directory.

---

## 📋 System Requirements

### R Version
- **Required:** R version 4.0.0 or higher
- **Recommended:** R version 4.3.0 or higher

Check your R version:
```r
R.version.string
```

### RStudio (Optional but Recommended)
- Latest version from: https://posit.co/download/rstudio-desktop/

---

## 📦 Package List

### Core Fantasy Football Packages
- `ffscrapr` - Fantasy football data scraping
- `nflverse` - NFL data and statistics  
- `nflreadr` - NFL data reader
- `sleeperapi` - Sleeper API wrapper

### Data Manipulation
- `dplyr` - Data manipulation
- `tidyverse` - Collection of tidy packages
- `purrr` - Functional programming
- `stringi` - String manipulation
- `lubridate` - Date/time handling
- `janitor` - Data cleaning

### Visualization & Tables
- `gt` - Grammar of tables
- `gtExtras` - Extended gt features
- `ggplot2` - Graphics
- `patchwork` - Combining plots
- `showtext` - Custom fonts
- `sysfonts` - System fonts
- `tvthemes` - TV show themes

### Report Generation
- `rmarkdown` - R Markdown
- `knitr` - Dynamic reports
- `kableExtra` - Enhanced tables
- `flextable` - Flexible tables

### File I/O
- `readxl` - Read Excel files
- `writexl` - Write Excel files
- `readr` - Read rectangular data
- `qs` - Quick serialization

---

## 🔧 Troubleshooting

### Problem: Packages won't install

**Solution 1:** Update R to the latest version
```r
# Check current version
R.version.string

# If old, download latest R from: https://cran.r-project.org/
```

**Solution 2:** Update existing packages
```r
update.packages(ask = FALSE, checkBuilt = TRUE)
```

**Solution 3:** Install from CRAN with dependencies
```r
install.packages("ffscrapr", dependencies = TRUE)
```

**Solution 4:** Install directly from GitHub
```r
install.packages("devtools")
devtools::install_github("dynastyprocess/ffscrapr")
```

### Problem: "Package not found" errors

**Solution:** Clear and reinstall
```r
# Remove the problem package
remove.packages("ffscrapr")

# Reinstall
install.packages("ffscrapr")
```

### Problem: Connection timeout errors

**Solution:** Increase timeout
```r
options(timeout = 300)  # 5 minutes
```

### Problem: "API rate limit exceeded"

**Solution:** Add delays between requests
```r
Sys.sleep(2)  # Already included in scripts
```

### Problem: Can't load data for 2025

**Possible causes:**
1. Season hasn't started yet
2. Draft hasn't been completed
3. League ID is incorrect

**Verify your league ID:**
```r
# Test connection
conn6 <- ff_connect(platform = "sleeper", 
                   league_id = 1180377149789876224, 
                   season = 2025)
print(conn6)
```

### Problem: "Object not found" errors

**Solution:** Run scripts in order
```r
# Always run in this order:
source("setup_packages.R")      # 1st
source("sleeper_functions.R")   # 2nd  
source("starters_old.R")        # 3rd
source("run_fantasy_report.R")  # 4th
```

---

## 📁 Required Files & Directories

### Files You Need
```
fantasy-report/
├── setup_packages.R          # NEW - Package installation
├── run_all.R                 # NEW - Master run script
├── sleeper_functions.R       # UPDATED - Main functions
├── starters.R                # UPDATED - Starter data
├── starters_old.R            # UPDATED - Analysis
├── Untitled2.R               # UPDATED - Alt scraping
├── run_fantasy_report.R      # Generates report
├── report.Rmd                # UPDATED - Report template
└── csv/
    ├── playerprofiler.csv    # ⚠️ UPDATE THIS
    ├── values-players.csv    # ⚠️ UPDATE THIS
    └── trades_final.csv      # ⚠️ UPDATE THIS
```

### Directories to Create
```r
# Run these commands to create output directories
dir.create("output/2025", recursive = TRUE)
dir.create("output/2024", recursive = TRUE)
dir.create("output/history", recursive = TRUE)
dir.create("output/headtohead", recursive = TRUE)
dir.create("output/py_schedule", recursive = TRUE)
dir.create("output/trades", recursive = TRUE)
dir.create("report", recursive = TRUE)
```

---

## 🔄 Data Updates Required

### Before Running the Report

1. **PlayerProfiler Data** (`csv/playerprofiler.csv`)
   - Download from: https://www.playerprofiler.com/
   - Export current season player data
   - Save as `playerprofiler.csv`

2. **DynastyProcess Values** (`csv/values-players.csv`)
   - Download from: https://dynastyprocess.com/
   - Get latest player values
   - Save as `values-players.csv`

3. **Trade History** (`trades_final.csv`)
   - Add all trades from 2024 season
   - Add any 2025 trades so far
   - Format: season, date, team_1, team_2, team_1_received, team_2_received

---

## ✅ Verification Checklist

Before running your analysis:

- [ ] R version 4.0+ installed
- [ ] All packages installed (run `setup_packages.R`)
- [ ] Working directory set correctly
- [ ] All 6 league IDs are correct
- [ ] Output directories created
- [ ] PlayerProfiler CSV updated
- [ ] DynastyProcess CSV updated  
- [ ] Trades CSV updated with 2024-2025 trades
- [ ] Internet connection active (for API calls)

---

## 🎯 Expected Output

After running successfully, you should have:

### Generated Files
```
report/
└── sleeper.pdf              # Your fantasy report!

output/
├── 2025/
│   └── dynasty_roster_*.png
├── 2024/
│   └── dynasty_roster_*.png
├── history/
│   ├── power_rank_standings_yearly_*.png
│   └── combined_power_rankings.png
├── headtohead/
│   └── *_head_to_head.png
├── py_schedule/
│   └── season_results_*.png
└── trades/
    └── Franchise_Trades_*.png
```

---

## 💡 Tips for Success

1. **Run during off-peak hours** - Sleeper API is faster at night
2. **Save your work frequently** - Scripts can take 10-15 minutes
3. **Check league IDs** - Verify on Sleeper website first
4. **Update data sources** - Fresh data = better analysis
5. **Review output** - Check PNG files before generating final PDF

---

## 🆘 Getting Help

### Package Documentation
- ffscrapr: https://ffscrapr.dynastyprocess.com/
- nflverse: https://nflverse.nflverse.com/
- gt: https://gt.rstudio.com/

### Community Support
- DynastyProcess Discord
- r/DynastyFF subreddit
- Sleeper support

### Debugging Tips
```r
# Check what packages are loaded
sessionInfo()

# Clear everything and restart
rm(list = ls())
.rs.restartR()  # In RStudio

# Run setup again
source("setup_packages.R")
```

---

## 🏈 You're Ready!

Once everything is set up, just run:

```r
source("run_all.R")
```

And watch the magic happen! Your comprehensive fantasy football report will be ready in the `report/` directory.

**Good luck with your 2025 season! 🏆**

---

*Last updated: October 2025*
*For issues or questions, check the troubleshooting section above.*
