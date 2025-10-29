# Script to create a scatter plot and save it to a file with a random name

# Generate random data
set.seed(42)  # For reproducible results
n <- 100
x <- rnorm(n)
y <- rnorm(n)

# Create a random filename
random_name <- paste0("scatter_plot_", sample(c(0:9, letters, LETTERS), 8, replace = TRUE), ".png")
random_name <- paste0(random_name, collapse = "")

# Open a PNG graphics device
png(filename = random_name, width = 800, height = 600)

# Create the scatter plot
plot(x, y, main = "Scatter Plot", xlab = "X values", ylab = "Y values", pch = 19, col = "blue")

# Close the graphics device to save the file
dev.off()

cat("Scatter plot saved as:", random_name, "\n")