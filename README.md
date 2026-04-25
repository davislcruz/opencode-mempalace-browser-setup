# MemPalace & Browser Plugin Setup for OpenCode

This repository provides setup instructions for configuring MemPalace and the OpenCode browser plugin across different devices.

## What This Setup Includes

- **MemPalace**: Memory palace system for AI knowledge management
- **OpenCode Browser Plugin**: Browser automation and interaction tools
- **Browser-Agent**: Backend service for browser automation

## Quick Start

### 1. Clone This Repository
```bash
git clone https://github.com/YOUR_USERNAME/opencode-mempalace-browser-setup.git
cd opencode-mempalace-browser-setup
```

### 2. Install MemPalace
```bash
./setup-mempalace.sh
```

### 3. Install Browser Plugin
```bash
./setup-browser-plugin.sh
```

---

## Manual Setup Instructions

### Part 1: MemPalace Configuration

#### Create MemPalace Configuration Directory
```bash
mkdir -p ~/.mempalace
```

#### Create config.json
```json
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
```

#### Create wing_config.json
```json
{
  "default_wing": "wing_general",
  "wings": {
    "wing_general": {
      "type": "project",
      "keywords": ["general", "default"]
    }
  }
}
```

#### Create identity.txt
```bash
cat > ~/.mempalace/identity.txt << 'EOF'
I am an AI assistant helping with software development tasks.
I work on various projects including web development, automation, and coding assistance.
My goal is to provide accurate, helpful, and efficient coding solutions.
EOF
```

### Part 2: Browser Plugin Setup

#### Install Browser-Agent (Node.js required)
```bash
npm install -g @different-ai/opencode-browser
```

#### Install OpenCode Browser Extension
1. Install from Chrome Web Store: [OpenCode Browser Extension](https://chrome.google.com/webstore/detail/opencode-browser-extension/ncfalpcdanbcccbaakenefpokeioldgd)
2. The extension will automatically detect and connect to the browser-agent

#### Test Browser Plugin
```bash
agent-browser --engine lightpanda snapshot
```

---

## Testing the Setup

### Test MemPalace
```bash
# Test MemPalace functionality (if you have the MCP server installed)
mempalace-mempalace_status
```

### Test Browser Plugin
```bash
# Test browser automation
agent-browser --engine lightpanda snapshot
```

---

## Configuration Files

### MemPalace Configuration Files Location
- `~/.mempalace/config.json` - Main configuration
- `~/.mempalace/wing_config.json` - Wing configuration
- `~/.mempalace/identity.txt` - Agent identity
- `~/.mempalace/palace/` - Memory palace data (auto-created)

### Browser Plugin Configuration Files Location
- `~/.opencode-browser/config.json` - Extension configuration
- `~/.cache/lightpanda-node/` - Lightpanda browser engine (auto-created)

---

## Troubleshooting

### MemPalace Issues
```bash
# Reset MemPalace data (keeps configuration)
rm -rf ~/.mempalace/palace
```

### Browser Plugin Issues
```bash
# Clear browser-agent cache
rm -rf ~/.agent-browser

# Clear Lightpanda cache
rm -rf ~/.cache/lightpanda-node
```

### Extension Connection Issues
1. Ensure browser-agent is running: `agent-browser --version`
2. Check Chrome extension is enabled
3. Restart Chrome and browser-agent service

---

## Multi-Device Setup

### To replicate this setup on other devices:

1. **Copy configuration files:**
   ```bash
   # On source machine
   cp -r ~/.mempalace ~/mempalace-backup
   cp -r ~/.opencode-browser ~/opencode-browser-backup
   
   # Transfer to new device
   scp -r ~/mempalace-backup user@new-device:~/.mempalace
   scp -r ~/opencode-browser-backup user@new-device:~/.opencode-browser
   ```

2. **Install dependencies:**
   ```bash
   # Install Node.js if not present
   curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
   sudo apt-get install -y nodejs
   
   # Install browser-agent
   npm install -g @different-ai/opencode-browser
   ```

3. **Install Chrome extension** on the new device

---

## Architecture Overview

```
OpenCode with MemPalace & Browser Plugin
├── MemPalace (Memory Management)
│   ├── Knowledge Graph
│   ├── Memory Palace
│   └── Agent Diaries
├── Browser Plugin (Web Interaction)
│   ├── Browser Extension (Chrome)
│   ├── Browser-Agent (Node.js Service)
│   └── Lightpanda Engine
└── OpenCode (AI Assistant)
    ├── MCP Server Integration
    ├── Memory Access
    └── Browser Control
```

---

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- [OpenCode](https://opencode.ai/) - AI-powered development environment
- [MemPalace](https://github.com/mempalace-mcp) - Memory palace system for AI
- [OpenCode Browser Extension](https://chrome.google.com/webstore/detail/opencode-browser-extension) - Browser automation