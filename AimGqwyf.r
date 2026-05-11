# R Script to load a CSV file and print summary statistics

# Prompt user for CSV file path
file_path <- readline(prompt = "Enter the path to your CSV file: ")

# Load the CSV file
data <- read.csv(file_path)

# Print summary statistics
cat("\n--- Summary Statistics ---\n")
print(summary(data))

cat("\n--- Structure of the Data ---\n")
str(data)

cat("\n--- First Few Rows ---\n")
print(head(data))
