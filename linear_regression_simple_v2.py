import tensorflow as tf
import numpy as np

# Set random seed for reproducibility
tf.random.set_seed(42)
np.random.seed(42)

# Generate synthetic data for linear regression
num_samples = 500  # Reduced size for faster execution
X = np.random.randn(num_samples, 1).astype(np.float32)
# True parameters: slope = 2.5, intercept = 1.0
y = 2.5 * X + 1.0 + 0.2 * np.random.randn(num_samples, 1).astype(np.float32)

# Split data into train and test sets
train_size = int(0.8 * num_samples)
X_train, X_test = X[:train_size], X[train_size:]
y_train, y_test = y[:train_size], y[train_size:]

print(f"Training samples: {len(X_train)}")
print(f"Testing samples: {len(X_test)}")

# Build the linear regression model using Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,), name='linear_layer')
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model architecture
model.summary()

# Train the model with fewer epochs for faster execution
print("\nTraining the model...")
history = model.fit(
    X_train, y_train,
    epochs=20,  # Reduced epochs for faster execution
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Evaluate the model
print("\nEvaluating the model on test set...")
test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
print(f"Test Loss (MSE): {test_loss:.4f}")
print(f"Test MAE: {test_mae:.4f}")

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned parameters:")
print(f"Slope (weight): {weights[0][0]:.4f}")
print(f"Intercept (bias): {bias[0]:.4f}")
print(f"True parameters: slope=2.5, intercept=1.0")

# Make predictions
predictions = model.predict(X_test[:5])  # Just first 5 for demonstration
print(f"\nFirst 5 actual values: {y_test[:5].flatten()}")
print(f"First 5 predicted values: {predictions.flatten()}")

print("\nLinear regression model successfully built and trained!")