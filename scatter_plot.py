import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random data
np.random.seed(42)  # For reproducible results
n = 100
x = np.random.randn(n)
y = np.random.randn(n)

# Create a random filename
random_name = 'scatter_plot_' + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + '.png'

# Create the scatter plot
plt.figure(figsize=(8, 6))
plt.scatter(x, y, c='blue', alpha=0.6)
plt.title('Scatter Plot')
plt.xlabel('X values')
plt.ylabel('Y values')

# Save the plot to the file with random name
plt.savefig(random_name)
plt.close()

print(f"Scatter plot saved as: {random_name}")