# Load CSV file and print summary statistics
# Replace 'your_file.csv' with the path to your actual CSV file
data <- read.csv('your_file.csv')

# Print the first few rows of the data
print('First 6 rows of the data:')
print(head(data))

# Print summary statistics
print('Summary statistics:')
print(summary(data))