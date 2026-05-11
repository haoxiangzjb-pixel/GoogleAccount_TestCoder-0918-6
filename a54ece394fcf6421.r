# R Script to load a CSV file and print summary statistics

# Prompt user for CSV file path
file_path <- readline(prompt = "Enter the path to your CSV file: ")

# Load the CSV file
data <- read.csv(file_path)

# Print summary statistics
cat("Summary Statistics:\n")
print(summary(data))

# Display the structure of the data
cat("\nData Structure:\n")
str(data)

# Show the first few rows of the data
cat("\nFirst 6 rows:\n")
print(head(data))
