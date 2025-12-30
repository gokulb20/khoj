#!/bin/bash

# Stop Jarvis

echo "Stopping Jarvis..."

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
JARVIS_DIR="$( cd "$SCRIPT_DIR/.." && pwd )"

cd "$JARVIS_DIR"
docker compose -f docker-compose.jarvis.yml down

echo "Jarvis stopped."
