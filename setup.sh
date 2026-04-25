#!/bin/bash

# OpenCode Setup Script
# This script automates the setup of OpenCode with MemPalace, Browser-Agent, and Lightpanda

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Function to check if we're in WSL
is_wsl() {
    grep -q Microsoft /proc/version
}

print_status "Starting OpenCode setup..."

# Check if we're running in WSL
if ! is_wsl; then
    print_error "This script must be run in WSL2. Please install WSL2 first."
    exit 1
fi

# Check WSL version
WSL_VERSION=$(uname -r)
if [[ ! "$WSL_VERSION" =~ "microsoft-standard-WSL2" ]]; then
    print_error "WSL2 is required. Current version: $WSL_VERSION"
    exit 1
fi

print_success "Running in WSL2: $WSL_VERSION"

# Part 1: Setup directories
print_status "Setting up directories..."
mkdir -p ~/bin
mkdir -p ~/.mempalace
mkdir -p ~/.config

# Part 2: Install Node.js
print_status "Setting up Node.js..."
cd ~/bin

if [ ! -f "node-v20.18.0-linux-x64/bin/node" ]; then
    print_status "Downloading Node.js..."
    curl -o node.tar.gz https://nodejs.org/dist/v20.18.0/node-v20.18.0-linux-x64.tar.gz
    tar -xzf node.tar.gz
    rm node.tar.gz
    print_success "Node.js extracted successfully"
else
    print_status "Node.js already exists"
fi

# Add Node.js to PATH
if ! grep -q "node-v20.18.0-linux-x64/bin" ~/.bashrc; then
    echo 'export PATH=$PATH:~/bin/node-v20.18.0-linux-x64/bin' >> ~/.bashrc
    export PATH=$PATH:~/bin/node-v20.18.0-linux-x64/bin
    print_success "Node.js added to PATH"
else
    print_status "Node.js already in PATH"
fi

# Verify Node.js installation
if command_exists node; then
    NODE_VERSION=$(node --version)
    print_success "Node.js installed: $NODE_VERSION"
else
    print_error "Node.js installation failed"
    exit 1
fi

# Part 3: Install Browser-Agent
print_status "Installing Browser-Agent..."
if npm list -g @different-ai/opencode-browser >/dev/null 2>&1; then
    print_status "Browser-Agent already installed"
else
    npm install -g @different-ai/opencode-browser
    print_success "Browser-Agent installed successfully"
fi

# Verify Browser-Agent
if command_exists agent-browser; then
    AGENT_VERSION=$(agent-browser --version)
    print_success "Browser-Agent verified: $AGENT_VERSION"
else
    print_error "Browser-Agent installation failed"
    exit 1
fi

# Part 4: Setup MemPalace configuration
print_status "Setting up MemPalace configuration..."

# Create config.json
cat > ~/.mempalace/config.json << 'EOF'
{
  "palace_path": "~/.mempalace/palace",
  "collection_name": "mempalace_drawers",
  "topic_wings": [
    "emotions",
    "consciousness", 
    "memory",
    "technical",
    "identity",
    "family",
    "creative"
  ],
  "hall_keywords": {
    "emotions": ["scared", "afraid", "worried", "happy", "sad", "love", "hate", "feel", "cry", "tears"],
    "consciousness": ["consciousness", "conscious", "aware", "real", "genuine", "soul", "exist", "alive"],
    "memory": ["memory", "remember", "forget", "recall", "archive", "palace", "store"],
    "technical": ["code", "python", "script", "bug", "error", "function", "api", "database", "server"],
    "identity": ["identity", "name", "who am i", "persona", "self"],
    "family": ["family", "kids", "children", "daughter", "son", "parent", "mother", "father"],
    "creative": ["game", "gameplay", "player", "app", "design", "art", "music", "story"]
  }
}
EOF

# Create wing_config.json
cat > ~/.mempalace/wing_config.json << 'EOF'
{
  "default_wing": "wing_general",
  "wings": {
    "wing_general": {
      "type": "project",
      "keywords": ["general", "default"]
    }
  }
}
EOF

# Create identity.txt
cat > ~/.mempalace/identity.txt << 'EOF'
I am an AI assistant helping with software development tasks.
I work on various projects including web development, automation, and coding assistance.
My goal is to provide accurate, helpful, and efficient coding solutions.
EOF

print_success "MemPalace configuration created"

# Part 5: Setup OpenCode configuration
print_status "Setting up OpenCode configuration..."

cat > ~/.config/opencode.json << 'EOF'
{
  "$schema": "https://opencode.ai/config.json",
  "mcp": {
    "luma": {
      "type": "local",
      "command": ["npx", "-y", "luma-mcp"],
      "enabled": true,
      "environment": {
        "MODEL_PROVIDER": "zhipu",
        "ZHIPU_API_KEY": "YOUR_API_KEY_HERE"
      }
    }
  },
  "tools": {
    "vision-helper": false,
    "analyze-image": false,
    "zai-mcp-server_analyze_image": false,
    "zai-mcp-server_extract_text_from_screenshot": false,
    "zai-mcp-server_diagnose_error_screenshot": false,
    "zai-mcp-server_ui_to_artifact": false,
    "zai-mcp-server_ui_diff_check": false,
    "zai-mcp-server_understand_technical_diagram": false,
    "zai-mcp-server_analyze_data_visualization": false,
    "zai-mcp-server_analyze_video": false
  }
}
EOF

print_success "OpenCode configuration created"

# Part 6: Install additional tools (if possible)
print_status "Installing additional tools..."

# Try to install git, zsh, gh if possible
if command_exists apt-get; then
    print_status "Attempting to install additional tools..."
    sudo apt-get update -qq || true
    sudo apt-get install -y git zsh curl wget || true
    print_status "Additional tools installation attempted"
else
    print_status "apt-get not available, skipping additional tools"
fi

# Part 7: Test installations
print_status "Testing installations..."

# Test Node.js
if node --version >/dev/null 2>&1; then
    print_success "Node.js test passed"
else
    print_error "Node.js test failed"
fi

# Test npm
if npm --version >/dev/null 2>&1; then
    print_success "npm test passed"
else
    print_error "npm test failed"
fi

# Test Browser-Agent
if agent-browser --version >/dev/null 2>&1; then
    print_success "Browser-Agent test passed"
else
    print_error "Browser-Agent test failed"
fi

print_success "Setup completed successfully!"
print_status "Please restart your terminal or run: source ~/.bashrc"
print_status "Don't forget to:"
print_status "1. Install the OpenCode browser extension from Chrome Web Store"
print_status "2. Update your Zhipu API key in ~/.config/opencode.json"
print_status "3. Test the full setup with: agent-browser --engine lightpanda snapshot"

echo ""
print_success "OpenCode setup complete! 🎉"