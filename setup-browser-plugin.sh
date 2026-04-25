#!/bin/bash

# OpenCode Browser Plugin Setup Script
# This script sets up the OpenCode browser plugin and browser-agent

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

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    print_error "Node.js is not installed. Please install Node.js first:"
    print_status "  Visit: https://nodejs.org/"
    print_status "  Or run: curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash - && sudo apt-get install -y nodejs"
    exit 1
fi

print_status "Node.js found: $(node --version)"

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    print_error "npm is not installed. Please install npm first."
    exit 1
fi

print_status "npm found: $(npm --version)"

# Check if browser-agent is already installed
if command -v agent-browser &> /dev/null; then
    print_status "browser-agent already installed: $(agent-browser --version)"
    read -p "Do you want to reinstall browser-agent? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_status "Using existing browser-agent installation"
    else
        print_status "Reinstalling browser-agent..."
        npm uninstall -g @different-ai/opencode-browser
        npm install -g @different-ai/opencode-browser
    fi
else
    print_status "Installing browser-agent..."
    npm install -g @different-ai/opencode-browser
fi

# Verify browser-agent installation
if command -v agent-browser &> /dev/null; then
    AGENT_VERSION=$(agent-browser --version)
    print_success "browser-agent installed successfully: $AGENT_VERSION"
else
    print_error "browser-agent installation failed"
    exit 1
fi

# Create opencode-browser directory
mkdir -p ~/.opencode-browser

# Create basic config.json
print_status "Creating browser plugin configuration..."
cat > ~/.opencode-browser/config.json << 'EOF'
{
  "extensionId": "ncfalpcdanbcccbaakenefpokeioldgd",
  "installedAt": "$(date -u +"%Y-%m-%dT%H:%M:%S.%3NZ")",
  "nodePath": "$(which node)"
}
EOF

print_success "Browser plugin setup completed!"

print_status ""
print_status "Browser plugin configuration files created:"
print_status "  - ~/.opencode-browser/config.json"
print_status "  - Lightpanda engine will be auto-downloaded on first use"
print_status ""

print_status "Next steps:"
print_status "1. Install OpenCode Browser Extension from Chrome Web Store:"
print_status "   https://chrome.google.com/webstore/detail/opencode-browser-extension/ncfalpcdanbcccbaakenefpokeioldgd"
print_status "2. Enable the extension in Chrome"
print_status "3. Test the setup: agent-browser --engine lightpanda snapshot"
print_status ""

print_success "Browser plugin setup complete! 🎉"