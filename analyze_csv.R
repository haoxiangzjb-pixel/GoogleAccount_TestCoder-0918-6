# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: You'll need to replace 'your_file.csv' with the actual path to your CSV file
csv_data <- read.csv("your_file.csv")

# Print basic information about the dataset
cat("Dataset dimensions:", dim(csv_data), "\n")
cat("Column names:", names(csv_data), "\n\n")

# Print summary statistics
print(summary(csv_data))

# Additional statistics for numeric columns
numeric_cols <- sapply(csv_data, is.numeric)
if(any(numeric_cols)) {
  cat("\nAdditional statistics for numeric columns:\n")
  print(sapply(csv_data[numeric_cols], function(x) c(
    Mean = mean(x, na.rm = TRUE),
    Median = median(x, na.rm = TRUE),
    SD = sd(x, na.rm = TRUE),
    Min = min(x, na.rm = TRUE),
    Max = max(x, na.rm = TRUE)
  )))
}