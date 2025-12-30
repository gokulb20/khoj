#!/bin/bash

# Quick start script for Jarvis
# Run this to start Jarvis after initial setup

echo "Starting Jarvis..."

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
JARVIS_DIR="$( cd "$SCRIPT_DIR/.." && pwd )"

# Ensure Ollama is running
if ! pgrep -x "ollama" > /dev/null; then
    echo "Starting Ollama..."
    ollama serve &> /dev/null &
    sleep 2
fi

# Start Jarvis containers
cd "$JARVIS_DIR"
docker compose -f docker-compose.jarvis.yml up -d

echo ""
echo "Jarvis is starting..."
echo ""
echo "Open: http://localhost:42110"
echo ""
