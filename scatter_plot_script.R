# Script to create a scatter plot and save it with a random filename
# Generate random data
set.seed(42)  # For reproducible results
x <- rnorm(100)
y <- rnorm(100)

# Create a random filename
random_name <- paste0("scatter_plot_", sample(10000:99999, 1), ".png")

# Create the scatter plot
plot(x, y, main="Scatter Plot", xlab="X values", ylab="Y values", pch=19, col="blue")

# Save the plot to a file with the random name
png(random_name, width=800, height=600)
plot(x, y, main="Scatter Plot", xlab="X values", ylab="Y values", pch=19, col="blue")
dev.off()

cat("Scatter plot saved as", random_name, "\n")