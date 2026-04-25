#!/bin/bash

# MemPalace Setup Script
# This script sets up MemPalace configuration for OpenCode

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

# Check if MemPalace directory exists
if [ -d "$HOME/.mempalace" ]; then
    print_status "MemPalace directory already exists"
    read -p "Do you want to overwrite existing configuration? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_status "Setup cancelled"
        exit 0
    fi
fi

print_status "Setting up MemPalace configuration..."

# Create MemPalace directory
mkdir -p ~/.mempalace

# Create config.json
print_status "Creating config.json..."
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
print_status "Creating wing_config.json..."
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
print_status "Creating identity.txt..."
cat > ~/.mempalace/identity.txt << 'EOF'
I am an AI assistant helping with software development tasks.
I work on various projects including web development, automation, and coding assistance.
My goal is to provide accurate, helpful, and efficient coding solutions.
EOF

# Create agents directory
mkdir -p ~/.mempalace/agents

print_success "MemPalace configuration completed!"

print_status ""
print_status "MemPalace configuration files created:"
print_status "  - ~/.mempalace/config.json"
print_status "  - ~/.mempalace/wing_config.json"  
print_status "  - ~/.mempalace/identity.txt"
print_status ""

print_status "Next steps:"
print_status "1. Install MemPalace MCP server if not already installed"
print_status "2. Add MemPalace to your OpenCode configuration"
print_status "3. Test MemPalace functionality"

print_success "MemPalace setup complete! 🎉"