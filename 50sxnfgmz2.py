import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(5,)),  # Define input shape using Input layer
    layers.Dense(10, activation='relu')  # Dense layer with 10 neurons
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

# Print confirmation that model is ready
print("Keras model with one dense layer created successfully!")
print("Model architecture defined and compiled.")