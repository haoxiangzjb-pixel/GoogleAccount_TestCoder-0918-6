# Load CSV file and print summary statistics
# Read the CSV file (replace 'data.csv' with your actual file path)
data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print additional information about the dataset
print("Dataset Structure:")
str(data)

print("First few rows:")
head(data)