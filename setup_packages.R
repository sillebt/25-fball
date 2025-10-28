################################################################################
# FANTASY REPORT - PACKAGE SETUP SCRIPT
# Run this script first to install and load all required packages
################################################################################

cat("=======================================================\n")
cat("Fantasy Report 2025 - Package Setup\n")
cat("=======================================================\n\n")

# List of all required packages
required_packages <- c(
  # Core tidyverse packages
  "dplyr",
  "tidyverse",
  "purrr",
  "readr",
  "tidyr",
  "stringr",
  "tibble",
  
  # Fantasy football packages
  "ffscrapr",
  "nflverse",
  "nflreadr",
  "sleeperapi",
  
  # Data manipulation and utilities
  "stringi",
  "lubridate",
  "janitor",
  "scales",
  
  # Visualization and tables
  "gt",
  "gtExtras",
  "ggplot2",
  "patchwork",
  "tvthemes",
  
  # Fonts and styling
  "showtext",
  "sysfonts",
  
  # Report generation
  "rmarkdown",
  "knitr",
  "kableExtra",
  "flextable",
  
  # File I/O
  "readxl",
  "writexl",
  "qs",
  
  # Financial/time series (if needed)
  "tidyquant",
  "timetk"
)

# Additional packages that may be needed
optional_packages <- c(
  "lamisc"  # May need to be installed from GitHub
)

cat("Checking and installing required packages...\n\n")

# Function to install packages if not already installed
install_if_missing <- function(packages) {
  new_packages <- packages[!(packages %in% installed.packages()[,"Package"])]
  
  if(length(new_packages) > 0) {
    cat("Installing missing packages:", paste(new_packages, collapse = ", "), "\n")
    install.packages(new_packages, dependencies = TRUE, repos = "https://cran.r-project.org")
  } else {
    cat("All required packages are already installed!\n")
  }
}

# Install missing packages
install_if_missing(required_packages)

# Special handling for GitHub packages
cat("\n")
cat("Checking GitHub-hosted packages...\n")

# Check if devtools is installed for GitHub packages
if (!require("devtools", quietly = TRUE)) {
  cat("Installing devtools for GitHub package installation...\n")
  install.packages("devtools", repos = "https://cran.r-project.org")
}

# Install ffscrapr from GitHub if needed (to get latest version)
if (!require("ffscrapr", quietly = TRUE)) {
  cat("Installing ffscrapr from GitHub...\n")
  devtools::install_github("dynastyprocess/ffscrapr")
}

# Try to install lamisc if needed (check if it's available)
if (!require("lamisc", quietly = TRUE)) {
  cat("Note: 'lamisc' package not found. This may be a custom package.\n")
  cat("If needed, install manually with: devtools::install_github('repo/lamisc')\n")
}

cat("\n")
cat("=======================================================\n")
cat("Loading all packages...\n")
cat("=======================================================\n\n")

# Function to load packages with error handling
load_packages <- function(packages) {
  loaded <- character(0)
  failed <- character(0)
  
  for (pkg in packages) {
    if (suppressPackageStartupMessages(require(pkg, character.only = TRUE, quietly = TRUE))) {
      loaded <- c(loaded, pkg)
    } else {
      failed <- c(failed, pkg)
    }
  }
  
  return(list(loaded = loaded, failed = failed))
}

# Load all packages
result <- load_packages(required_packages)

# Display results
cat(sprintf("✓ Successfully loaded %d packages\n", length(result$loaded)))

if (length(result$failed) > 0) {
  cat(sprintf("✗ Failed to load %d packages: %s\n", 
              length(result$failed), 
              paste(result$failed, collapse = ", ")))
  cat("\nYou may need to install these manually.\n")
} else {
  cat("✓ All packages loaded successfully!\n")
}

cat("\n")
cat("=======================================================\n")
cat("Verifying key fantasy football packages...\n")
cat("=======================================================\n\n")

# Verify key packages
key_packages <- c("ffscrapr", "nflverse", "dplyr", "gt")
for (pkg in key_packages) {
  if (require(pkg, character.only = TRUE, quietly = TRUE)) {
    version <- as.character(packageVersion(pkg))
    cat(sprintf("✓ %s (version %s)\n", pkg, version))
  } else {
    cat(sprintf("✗ %s - NOT AVAILABLE\n", pkg))
  }
}

cat("\n")
cat("=======================================================\n")
cat("Setup Complete!\n")
cat("=======================================================\n\n")

cat("You can now run your fantasy report scripts:\n")
cat("  1. source('sleeper_functions.R')\n")
cat("  2. source('starters_old.R')\n")
cat("  3. source('run_fantasy_report.R')\n\n")

cat("Note: If you encounter any package errors:\n")
cat("  - Update R to the latest version\n")
cat("  - Run: update.packages(ask = FALSE)\n")
cat("  - Restart your R session\n\n")

# Clear cache for fantasy football packages
cat("Clearing ffscrapr cache...\n")
if (exists("ff_cache_clear", where = "package:ffscrapr", mode = "function")) {
  ffscrapr::clear_cache()
  cat("✓ Cache cleared\n")
}

# Set options
options(ffpros.cache = "memory")
cat("\n✓ Fantasy football options configured\n")

cat("\n🏈 Ready to analyze your fantasy league! 🏈\n\n")
