# Load a CSV file and print summary statistics

# Load the CSV file
# Replace 'data.csv' with the path to your actual CSV file
data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
print(str(data))

# Print dimensions of the data
print(paste("Data Dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# If the dataset is numeric, also calculate additional statistics
if(is.data.frame(data) && all(sapply(data, is.numeric))) {
  print("Additional Statistics for Numeric Data:")
  print(paste("Mean of numeric columns:", sapply(data, mean, na.rm = TRUE)))
  print(paste("Standard Deviation of numeric columns:", sapply(data, sd, na.rm = TRUE)))
}