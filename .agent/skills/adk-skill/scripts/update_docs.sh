#!/usr/bin/env bash

# This script downloads the latest ADK documentation text file
# It uses paths relative to the script location to ensure it works from anywhere

# Determine the directory where this script resides
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &> /dev/null && pwd)"

# Define the resources directory relative to the script
RESOURCES_DIR="${SCRIPT_DIR}/../resources"
DOC_FILE="${RESOURCES_DIR}/llms-full.txt"

# Ensure the resources directory exists
mkdir -p "${RESOURCES_DIR}"

# Download the documentation using curl
echo "Downloading latest ADK guidelines to ${DOC_FILE}..."
curl -sSL "https://raw.githubusercontent.com/google/adk-python/main/llms-full.txt" -o "${DOC_FILE}"

if [ $? -eq 0 ]; then
    echo "Successfully downloaded ADK guidelines."
else
    echo "Failed to download ADK guidelines."
    exit 1
fi
