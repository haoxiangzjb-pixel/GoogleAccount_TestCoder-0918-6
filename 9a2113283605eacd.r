# Load a CSV file and print summary statistics
# Load the CSV file (assuming a file named 'data.csv' in the working directory)
# You can modify the file name as needed
data <- read.csv("data.csv")

# Print the structure of the data
cat("Data Structure:\n")
str(data)

# Print summary statistics
cat("\nSummary Statistics:\n")
print(summary(data))

# Print dimensions of the dataset
cat("\nDataset Dimensions (rows, columns):\n")
print(dim(data))

# Print column names
cat("\nColumn Names:\n")
print(names(data))