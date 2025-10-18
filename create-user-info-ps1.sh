#!/bin/bash

# Script to create a PowerShell script with current user information
# This mimics the PowerShell functionality in a bash environment

# Get current user information (equivalent to PowerShell's $env:USERNAME, etc.)
USERNAME=$(whoami)
HOMEDIR=$(echo $HOME)
HOSTNAME=$(hostname)

# Generate a random number for the filename
RANDOM_NUMBER=$((RANDOM % 1000000))

# Create the random filename with .ps1 extension
RANDOM_FILENAME="user_info_${RANDOM_NUMBER}.ps1"

# Create the PowerShell script content
cat << EOF > "$RANDOM_FILENAME"
# Generated PowerShell script with user information
# User Information:
Write-Host "User Information:" -ForegroundColor Green
Write-Host "Username: $USERNAME"
Write-Host "Computer Name: $HOSTNAME"
Write-Host "Profile Directory: $HOMEDIR"
EOF

echo "Created PowerShell script: $RANDOM_FILENAME"
echo "The script contains current user information."