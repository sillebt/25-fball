################################################################################
# FANTASY REPORT 2025 - MASTER RUN SCRIPT
# This script sets up packages and runs the full analysis
################################################################################

cat("\n")
cat("████████████████████████████████████████████████████████████████\n")
cat("█                                                              █\n")
cat("█           FANTASY REPORT 2025 - MASTER SCRIPT               █\n")
cat("█                                                              █\n")
cat("████████████████████████████████████████████████████████████████\n")
cat("\n")

# Set working directory (update this to your actual path)
# setwd("~/Desktop/fantasy-report")

cat("Step 1: Installing and loading required packages...\n")
cat("────────────────────────────────────────────────────────────────\n")
source("setup_packages.R")

cat("\n")
cat("Step 2: Loading Sleeper data and functions...\n")
cat("────────────────────────────────────────────────────────────────\n")
source("sleeper_functions.R")

cat("\n")
cat("Step 3: Processing starters and generating analysis...\n")
cat("────────────────────────────────────────────────────────────────\n")
source("starters_old.R")

cat("\n")
cat("Step 4: Generating PDF report...\n")
cat("────────────────────────────────────────────────────────────────\n")
source("run_fantasy_report.R")

cat("\n")
cat("████████████████████████████████████████████████████████████████\n")
cat("█                                                              █\n")
cat("█                  ANALYSIS COMPLETE! 🏈                      █\n")
cat("█                                                              █\n")
cat("████████████████████████████████████████████████████████████████\n")
cat("\n")
cat("Your report has been generated in the report/ directory!\n")
cat("\n")
