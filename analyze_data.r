# R script to load CSV file and print summary statistics

# Load required library (if needed for additional functionality)
# library(readr)  # Alternative CSV loading library

# Load CSV file - replace 'data.csv' with your actual file path
# For demonstration, I'll use a generic approach that takes filename as input
args <- commandArgs(trailingOnly = TRUE)

if (length(args) == 0) {
  # Default CSV file name if none provided
  csv_file <- "data.csv"
  cat("No file specified, using default:", csv_file, "\n")
} else {
  csv_file <- args[1]
  cat("Loading file:", csv_file, "\n")
}

# Load the CSV file into a data frame
data <- read.csv(csv_file, header = TRUE, stringsAsFactors = FALSE)

# Print basic information about the dataset
cat("\nDataset dimensions:", nrow(data), "rows and", ncol(data), "columns\n")
cat("\nColumn names:\n")
print(names(data))

cat("\nFirst few rows of the dataset:\n")
print(head(data))

cat("\nSummary statistics:\n")
print(summary(data))

cat("\nData types of each column:\n")
print(sapply(data, class))

# If there are numeric columns, calculate additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  cat("\nAdditional statistics for numeric columns:\n")
  
  # Correlation matrix for numeric columns (if more than one)
  numeric_data <- data[, numeric_cols, drop = FALSE]
  if(ncol(numeric_data) > 1) {
    cat("\nCorrelation matrix:\n")
    print(cor(numeric_data, use = "complete.obs"))
  }
}

cat("\nScript completed successfully!\n")