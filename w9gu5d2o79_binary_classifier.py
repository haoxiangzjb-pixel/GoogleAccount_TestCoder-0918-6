import torch
import torch.nn as nn
import torch.nn.functional as F
import torch.optim as optim

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model can be used for binary classification tasks.
    """
    
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        """
        Initialize the neural network.
        
        Args:
            input_size (int): Number of input features
            hidden_size1 (int): Size of first hidden layer
            hidden_size2 (int): Size of second hidden layer
            dropout_rate (float): Dropout rate for regularization
        """
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (single output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        """
        Forward pass of the neural network.
        
        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size)
            
        Returns:
            torch.Tensor: Output tensor of shape (batch_size, 1)
        """
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

def train_model(model, train_loader, num_epochs=100, learning_rate=0.001):
    """
    Train the binary classification model.
    
    Args:
        model: The neural network model to train
        train_loader: DataLoader containing training data
        num_epochs (int): Number of training epochs
        learning_rate (float): Learning rate for optimizer
    """
    # Define loss function and optimizer
    criterion = nn.BCELoss()  # Binary Cross Entropy Loss
    optimizer = optim.Adam(model.parameters(), lr=learning_rate)
    
    # Training loop
    model.train()
    for epoch in range(num_epochs):
        total_loss = 0
        for batch_features, batch_labels in train_loader:
            # Zero gradients
            optimizer.zero_grad()
            
            # Forward pass
            outputs = model(batch_features)
            loss = criterion(outputs.squeeze(), batch_labels.float())
            
            # Backward pass and optimization
            loss.backward()
            optimizer.step()
            
            total_loss += loss.item()
        
        if (epoch + 1) % 20 == 0:
            print(f'Epoch [{epoch+1}/{num_epochs}], Loss: {total_loss/len(train_loader):.4f}')

def evaluate_model(model, test_loader):
    """
    Evaluate the binary classification model.
    
    Args:
        model: The trained neural network model
        test_loader: DataLoader containing test data
        
    Returns:
        float: Accuracy of the model on test data
    """
    model.eval()
    correct = 0
    total = 0
    
    with torch.no_grad():
        for batch_features, batch_labels in test_loader:
            outputs = model(batch_features)
            predicted = (outputs.squeeze() > 0.5).float()  # Apply threshold for binary classification
            total += batch_labels.size(0)
            correct += (predicted == batch_labels.float()).sum().item()
    
    accuracy = 100 * correct / total
    return accuracy

# Example usage:
if __name__ == "__main__":
    # Example: Create a model for binary classification with 10 input features
    model = BinaryClassifier(input_size=10)
    
    # Print model architecture
    print("Model Architecture:")
    print(model)
    
    # Example of how to use the model
    sample_input = torch.randn(32, 10)  # Batch of 32 samples with 10 features each
    output = model(sample_input)
    print(f"\nSample output shape: {output.shape}")
    print(f"Sample output (first 5): {output[:5].squeeze()}")