#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get the disk usage percentage (removing the % symbol)
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is numeric
if [[ $USAGE =~ ^[0-9]+$ ]]; then
    if [ $USAGE -gt $THRESHOLD ]; then
        echo "ALERT: Disk usage is ${USAGE}% which is over the threshold of ${THRESHOLD}%!"
        # You can add additional alert mechanisms here (email, logging, etc.)
    else
        echo "Disk usage is ${USAGE}%, which is under the threshold of ${THRESHOLD}%."
    fi
else
    echo "Error: Could not determine disk usage properly."
    exit 1
fi