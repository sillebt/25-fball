# Fantasy Report - 2025 Season 🏈

> Comprehensive dynasty fantasy football analysis and reporting system for Sleeper leagues

## 🎯 What This Does

Automatically generates a professional PDF report with:
- 📊 Power rankings across all seasons (2020-2025)
- 🏆 Dynasty roster valuations
- 📈 Head-to-head records
- 📅 Schedule analysis
- 💰 Trade history
- 🎲 Draft history

## 🚀 Quick Start

### Super Easy Mode (Recommended!)
```r
# 1. Set your working directory
setwd("~/Desktop/fantasy-report")

# 2. Run this ONE file
source("run_all.R")

# That's it! Your report will be in the report/ folder!
```

### Manual Mode
```r
# Step 1: Install packages
source("setup_packages.R")

# Step 2: Pull data
source("sleeper_functions.R")

# Step 3: Analyze
source("starters_old.R")

# Step 4: Generate report
source("run_fantasy_report.R")
```

## 📋 Requirements

- **R version:** 4.0.0 or higher (4.3.0+ recommended)
- **RStudio:** Latest version (optional but recommended)
- **Internet connection:** For API calls to Sleeper
- **Updated data files:** PlayerProfiler, DynastyProcess, Trade history

## 📦 Installation

### First Time Setup
```r
# Run the setup script to install all packages automatically
source("setup_packages.R")
```

This installs 30+ required packages including:
- ffscrapr, nflverse, sleeperapi (fantasy football data)
- dplyr, tidyverse, purrr (data manipulation)
- gt, gtExtras, ggplot2 (visualization)
- rmarkdown, knitr (report generation)

**See [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md) for detailed setup instructions.**

## 📁 Project Structure

```
fantasy-report/
├── 📄 setup_packages.R       ⭐ NEW - Install all packages
├── 📄 run_all.R              ⭐ NEW - Run everything at once
├── 📄 sleeper_functions.R    - Main data collection
├── 📄 starters_old.R         - Data analysis
├── 📄 run_fantasy_report.R   - Report generation
├── 📄 report.Rmd             - Report template
├── 📂 csv/
│   ├── playerprofiler.csv    - Player valuations
│   ├── values-players.csv    - Dynasty values
│   └── trades_final.csv      - Trade history
└── 📂 output/                - Generated images and tables
```

## 🔧 Configuration

### League IDs (2025 Season)
- 2020: `591530379404427264`
- 2021: `650064757319118848`
- 2022: `785068521058115584`
- 2023: `917507729030352896`
- 2024: `1048425511736713216`
- 2025: `1180377149789876224` ✨

### Update These Files Before Running
1. **csv/playerprofiler.csv** - Download latest from PlayerProfiler
2. **csv/values-players.csv** - Download latest from DynastyProcess
3. **csv/trades_final.csv** - Add your 2024-2025 trades

## 📖 Documentation

- 📘 [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md) - Complete setup guide
- 📗 [QUICK_REFERENCE.md](QUICK_REFERENCE.md) - Quick start commands
- 📙 [2025_UPDATE_README.md](2025_UPDATE_README.md) - What's new in 2025

## 🐛 Troubleshooting

### "Package not found" error
```r
source("setup_packages.R")  # This fixes most issues!
```

### Connection timeout
```r
options(timeout = 300)
```

### Can't load 2025 data
- Verify league ID is correct
- Check that draft is complete
- Ensure season has started

**See [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md) for more troubleshooting.**

## 🎨 Output

After running, you'll get:

### Main Report
- `report/sleeper.pdf` - Your comprehensive fantasy report!

### Generated Images
- Power rankings by season
- Dynasty roster tables
- Head-to-head records
- Schedule results
- Trade visualizations

## 🔄 Updating for New Seasons

When 2026 rolls around:
1. Add new league ID to all scripts
2. Update season ranges (2020:2026)
3. Add new connection (conn7)
4. Update report.Rmd dates
5. Run the setup again!

## 💡 Tips

1. **Run during off-peak hours** - API is faster at night
2. **Update your data** - Fresh data = better analysis
3. **Check your league IDs** - Verify on Sleeper first
4. **Be patient** - Full run takes 10-15 minutes

## 🆘 Need Help?

1. Check [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)
2. Review [QUICK_REFERENCE.md](QUICK_REFERENCE.md)
3. Read package documentation:
   - [ffscrapr](https://ffscrapr.dynastyprocess.com/)
   - [nflverse](https://nflverse.nflverse.com/)

## 📊 Data Sources

- **Sleeper API** - League data, rosters, scores
- **PlayerProfiler** - Player valuations
- **DynastyProcess** - Dynasty rankings
- **nflverse** - NFL statistics

## 🏆 Features

- ✅ Multi-season analysis (2020-2025)
- ✅ Automatic package installation
- ✅ Power rankings with custom formula
- ✅ Dynasty roster valuations
- ✅ Trade history tracking
- ✅ Draft analysis
- ✅ Head-to-head records
- ✅ Schedule visualization
- ✅ Professional PDF output

## 📝 License

This is a personal fantasy football analysis tool. Modify as needed for your league!

## 🙏 Credits

Built using:
- [ffscrapr](https://ffscrapr.dynastyprocess.com/) by DynastyProcess
- [nflverse](https://nflverse.nflverse.com/) by nflverse team
- [Sleeper API](https://docs.sleeper.com/) by Sleeper

---

**Ready to dominate your dynasty league? Run `source("run_all.R")` and let's go! 🏈🏆**
