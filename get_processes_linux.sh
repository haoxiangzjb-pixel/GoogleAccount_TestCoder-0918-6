#!/bin/bash

# Script to get list of processes and save to a file with random name
# This mimics the PowerShell script behavior in a Linux environment

# Generate a random filename similar to PowerShell's GetRandomFileName()
random_name=$(openssl rand -hex 8).txt
output_path="./$random_name"

# Get list of processes and save to the file with random name
ps aux > "$output_path"

echo "Process list saved to: $output_path"