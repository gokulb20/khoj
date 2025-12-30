#!/bin/bash

# ============================================
# Jarvis Setup Script for M4 Mac
# ============================================
# This script sets up your personal AI assistant
# to run completely locally on your MacBook.
# ============================================

set -e

echo ""
echo "=========================================="
echo "  JARVIS - Personal AI Assistant Setup"
echo "=========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Helper functions
print_step() {
    echo -e "${BLUE}▶ $1${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# ============================================
# Step 1: Check for Homebrew
# ============================================
print_step "Checking for Homebrew..."

if ! command -v brew &> /dev/null; then
    print_warning "Homebrew not found. Installing..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

    # Add Homebrew to PATH for Apple Silicon
    if [[ $(uname -m) == 'arm64' ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
else
    print_success "Homebrew is installed"
fi

# ============================================
# Step 2: Install Docker Desktop
# ============================================
print_step "Checking for Docker..."

if ! command -v docker &> /dev/null; then
    print_warning "Docker not found. Installing Docker Desktop..."
    brew install --cask docker
    echo ""
    print_warning "Docker Desktop installed!"
    print_warning "Please open Docker Desktop from Applications and wait for it to start."
    print_warning "Then run this script again."
    echo ""
    open -a Docker
    exit 0
else
    # Check if Docker daemon is running
    if ! docker info &> /dev/null; then
        print_warning "Docker is installed but not running."
        print_warning "Starting Docker Desktop..."
        open -a Docker
        echo "Waiting for Docker to start..."
        while ! docker info &> /dev/null; do
            sleep 2
        done
    fi
    print_success "Docker is installed and running"
fi

# ============================================
# Step 3: Install Ollama
# ============================================
print_step "Checking for Ollama..."

if ! command -v ollama &> /dev/null; then
    print_warning "Ollama not found. Installing..."
    brew install ollama
else
    print_success "Ollama is installed"
fi

# ============================================
# Step 4: Start Ollama and pull model
# ============================================
print_step "Setting up Ollama with local AI model..."

# Start Ollama service if not running
if ! pgrep -x "ollama" > /dev/null; then
    print_warning "Starting Ollama service..."
    ollama serve &> /dev/null &
    sleep 3
fi

# Check if llama3.2 is already downloaded
if ! ollama list 2>/dev/null | grep -q "llama3.2"; then
    echo ""
    print_step "Downloading AI model (llama3.2)..."
    print_warning "This may take a few minutes on first run..."
    echo ""
    ollama pull llama3.2
else
    print_success "AI model (llama3.2) is ready"
fi

# ============================================
# Step 5: Navigate to Jarvis directory
# ============================================
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
JARVIS_DIR="$( cd "$SCRIPT_DIR/.." && pwd )"

print_step "Jarvis directory: $JARVIS_DIR"
cd "$JARVIS_DIR"

# ============================================
# Step 6: Start Jarvis
# ============================================
echo ""
print_step "Starting Jarvis..."
echo ""

docker compose -f docker-compose.jarvis.yml up -d

# ============================================
# Step 7: Wait for services to be ready
# ============================================
print_step "Waiting for Jarvis to be ready..."

MAX_ATTEMPTS=30
ATTEMPT=0

while [ $ATTEMPT -lt $MAX_ATTEMPTS ]; do
    if curl -s http://localhost:42110/api/health > /dev/null 2>&1; then
        break
    fi
    ATTEMPT=$((ATTEMPT + 1))
    echo -n "."
    sleep 2
done

echo ""

if [ $ATTEMPT -eq $MAX_ATTEMPTS ]; then
    print_warning "Jarvis is still starting up. Check Docker logs if needed."
else
    print_success "Jarvis is ready!"
fi

# ============================================
# Done!
# ============================================
echo ""
echo "=========================================="
echo -e "${GREEN}  JARVIS SETUP COMPLETE!${NC}"
echo "=========================================="
echo ""
echo "  Open your browser and go to:"
echo ""
echo -e "  ${BLUE}http://localhost:42110${NC}"
echo ""
echo "  Admin credentials:"
echo "  Email:    admin@jarvis.local"
echo "  Password: jarvis_admin_2024"
echo ""
echo "=========================================="
echo ""
echo "  Useful commands:"
echo ""
echo "  Stop Jarvis:"
echo "    docker compose -f docker-compose.jarvis.yml down"
echo ""
echo "  Start Jarvis:"
echo "    docker compose -f docker-compose.jarvis.yml up -d"
echo ""
echo "  View logs:"
echo "    docker compose -f docker-compose.jarvis.yml logs -f server"
echo ""
echo "=========================================="
echo ""
