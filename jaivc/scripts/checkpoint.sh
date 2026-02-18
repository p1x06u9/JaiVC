#!/bin/bash
# checkpoint.sh - Save a summary and create a jj checkpoint

MESSAGE=$1
SUMMARY=$2
INSTANCE_ID=$3

if [ -z "$MESSAGE" ]; then
    echo "Usage: $0 \"commit message\" \"[optional summary content]\" \"[optional instance id]\""
    exit 1
fi

# Add prefix if instance id exists
if [ ! -z "$INSTANCE_ID" ]; then
    MESSAGE="[$INSTANCE_ID] $MESSAGE"
fi

# Create docs directory if it doesn't exist
mkdir -p docs

# Append summary to dialogue history if provided
if [ ! -z "$SUMMARY" ]; then
    echo -e "\n## $(date)\n$SUMMARY" >> docs/dialogue_history.md
fi

# Use jj to describe and create a new change
jj desc -m "$MESSAGE"
jj new -m "Next task"

echo "Checkpoint created: $MESSAGE"
