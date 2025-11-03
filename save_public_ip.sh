#!/bin/bash

# Script to simulate Terraform output and save public IP to a random filename

# In a real scenario, you would use:
# terraform init
# terraform apply -auto-approve
# PUBLIC_IP=$(terraform output -raw public_ip)

# For this demonstration, we'll simulate the public IP from Terraform output
PUBLIC_IP="203.0.113.1"  # This would be the actual IP from your Terraform configuration

# Generate a random filename with a more descriptive name
RANDOM_FILENAME=$(mktemp --suffix=_public_ip.txt)

# Save the public IP to the randomly named file
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

echo "Public IP saved to: $RANDOM_FILENAME"
echo "Content: $PUBLIC_IP"

# List the file to confirm it was created
ls -la "$RANDOM_FILENAME"

# Show the content of the file
cat "$RANDOM_FILENAME"