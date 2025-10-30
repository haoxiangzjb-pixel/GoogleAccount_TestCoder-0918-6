import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification
    """
    def __init__(self, input_size, hidden_size=64):
        super(BinaryClassifier, self).__init__()
        # Input layer to hidden layer
        self.fc1 = nn.Linear(input_size, hidden_size)
        # Hidden layer to another hidden layer
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        # Hidden layer to output (binary classification)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        # Dropout for regularization
        self.dropout = nn.Dropout(0.2)
        
    def forward(self, x):
        # Apply ReLU activation function after first layer
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        # Apply ReLU activation function after second layer
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        # Output layer with sigmoid for binary classification
        x = torch.sigmoid(self.fc3(x))
        return x

# Example usage
if __name__ == "__main__":
    # Create a model with input size of 10 features
    model = BinaryClassifier(input_size=10)
    
    # Create a random input tensor (batch_size=5, input_size=10)
    sample_input = torch.randn(5, 10)
    
    # Get predictions
    predictions = model(sample_input)
    print(f"Input shape: {sample_input.shape}")
    print(f"Output shape: {predictions.shape}")
    print(f"Sample predictions: {predictions.flatten()}")
    
    # Save the model
    torch.save(model.state_dict(), "binary_classifier.pth")
    print("Model saved as binary_classifier.pth")