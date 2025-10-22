# R script to create a scatter plot and save it with a random filename

# Using base R graphics (no additional libraries needed)

# Generate sample data
set.seed(123)  # For reproducible random results
n <- 100
x <- rnorm(n, mean = 50, sd = 15)
y <- 2 * x + rnorm(n, mean = 0, sd = 10)  # Linear relationship with some noise
data <- data.frame(x = x, y = y)

# Create a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
filename <- paste0("scatter_plot_", random_string, ".png")

# Create the scatter plot using base R
png(filename, width = 800, height = 600, res = 100)  # Create PNG device
plot(data$x, data$y, 
     main = "Scatter Plot",
     xlab = "X Variable", 
     ylab = "Y Variable",
     col = rgb(0, 0, 1, alpha = 0.6),  # Blue color with transparency
     pch = 19)  # Solid circles
dev.off()  # Close the graphics device

cat("Scatter plot saved as:", filename, "\n")