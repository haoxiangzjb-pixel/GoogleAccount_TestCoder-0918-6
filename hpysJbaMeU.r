# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current working directory)
# Replace 'data.csv' with your actual CSV file name
csv_file <- "data.csv"
data <- read.csv(csv_file)

# Print basic information about the dataset
cat("Dataset dimensions:", dim(data), "\n")
cat("Column names:", names(data), "\n\n")

# Print summary statistics
print(summary(data))

# Print structure of the dataset
str(data)