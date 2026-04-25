# Configuration Files for MemPalace & Browser Plugin

This directory contains the essential configuration files for setting up MemPalace and the OpenCode browser plugin.

## Files Structure

```
config-files/
├── mempalace/
│   ├── config.json           # Main MemPalace configuration
│   ├── wing_config.json      # Wing configuration
│   └── identity.txt          # Agent identity
└── browser-plugin/
    └── config.json           # Browser plugin configuration
```

## MemPalace Configuration

### config.json
Main configuration file that defines:
- Palace path and collection name
- Topic wings for categorizing memories
- Hall keywords for semantic routing

### wing_config.json
Defines the default wing and wing configurations for organizing memories.

### identity.txt
Contains the agent's identity and purpose statement.

## Browser Plugin Configuration

### config.json
Browser plugin configuration that includes:
- Chrome extension ID
- Installation timestamp
- Node.js executable path

## Usage

### Copy to Your System

```bash
# MemPalace config
mkdir -p ~/.mempalace
cp -r config-files/mempalace/* ~/.mempalace/

# Browser plugin config
mkdir -p ~/.opencode-browser
cp config-files/browser-plugin/config.json ~/.opencode-browser/
```

### Manual Setup

If you prefer to set up manually, you can copy the contents of these files and create them yourself.