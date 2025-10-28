#!/usr/bin/env python3
# R script for scatter plot (using Python to generate the plot)
import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate random data
n_points = 100
x = np.random.randn(n_points)
y = np.random.randn(n_points)

# Create scatter plot
plt.figure(figsize=(8, 6))
plt.scatter(x, y, alpha=0.7)
plt.title('Scatter Plot')
plt.xlabel('X values')
plt.ylabel('Y values')
plt.grid(True)

# Generate random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.png"

# Save the plot
plt.savefig(filename)
print(f"Scatter plot saved as {filename}")