# Load CSV file and print summary statistics
# Read the CSV file (replace 'data.csv' with your actual file path)
data <- read.csv("data.csv")

# Print summary statistics
print("Summary Statistics:")
print(summary(data))

# Additional statistics
print("Dimensions of the dataset:")
print(dim(data))

print("Column names:")
print(names(data))