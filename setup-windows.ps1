# OpenCode Setup Script for Windows
# This script sets up the Windows environment for OpenCode integration

param(
    [switch]$Force = $false,
    [switch]$Verbose = $false
)

# Functions for colored output
function Write-Status($message) {
    Write-Host "[INFO] " -ForegroundColor Blue -NoNewline
    Write-Host $message
}

function Write-Success($message) {
    Write-Host "[SUCCESS] " -ForegroundColor Green -NoNewline
    Write-Host $message
}

function Write-Error($message) {
    Write-Host "[ERROR] " -ForegroundColor Red -NoNewline
    Write-Host $message
}

# Check if running as administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Error "This script must be run as administrator. Please restart PowerShell as administrator."
    exit 1
}

Write-Status "Starting OpenCode Windows setup..."

# Check if WSL is installed
$wslInstalled = $false
try {
    $wslVersion = wsl --version 2>$null
    if ($wslVersion) {
        $wslInstalled = $true
        Write-Success "WSL is already installed"
    }
} catch {
    Write-Status "WSL not found, installing..."
}

# Install WSL if not present
if (-not $wslInstalled) {
    Write-Status "Installing WSL..."
    try {
        wsl --install
        Write-Success "WSL installation started. Please restart your computer after installation completes."
        Write-Status "After restart, run this script again."
        exit 0
    } catch {
        Write-Error "Failed to install WSL. Please install manually from Microsoft Store or PowerShell."
        exit 1
    }
}

# Update WSL
Write-Status "Updating WSL..."
try {
    wsl --update
    Write-Success "WSL updated successfully"
} catch {
    Write-Error "Failed to update WSL"
    exit 1
}

# Set WSL2 as default
Write-Status "Setting WSL2 as default..."
try {
    wsl --set-default-version 2
    Write-Success "WSL2 set as default version"
} catch {
    Write-Error "Failed to set WSL2 as default"
    exit 1
}

# Check if Debian is installed
$debianInstalled = $false
try {
    $debianList = wsl --list --verbose
    if ($debianList -match "Debian") {
        $debianInstalled = $true
        Write-Success "Debian is already installed"
    }
} catch {
    Write-Error "Failed to check installed distributions"
    exit 1
}

# Install Debian if not present
if (-not $debianInstalled) {
    Write-Status "Installing Debian..."
    try {
        wsl --install -d Debian
        Write-Success "Debian installation started"
        Write-Status "Debian will start automatically after installation. Please complete the initial setup."
        Write-Status "After setup, run this script again to continue with configuration."
        exit 0
    } catch {
        Write-Error "Failed to install Debian"
        exit 1
    }
}

# Check if Python is installed
$pythonInstalled = $false
try {
    $pythonVersion = python --version 2>$null
    if ($pythonVersion) {
        $pythonInstalled = $true
        Write-Success "Python is already installed: $pythonVersion"
    }
} catch {
    Write-Status "Python not found, checking for Python 3..."
}

if (-not $pythonInstalled) {
    try {
        $pythonVersion = python3 --version 2>$null
        if ($pythonVersion) {
            $pythonInstalled = $true
            Write-Success "Python 3 is installed: $pythonVersion"
        }
    } catch {
        Write-Status "Python 3 not found, installing..."
    }
}

# Install Python if not present
if (-not $pythonInstalled) {
    Write-Status "Installing Python..."
    try {
        # Download Python installer
        $pythonUrl = "https://www.python.org/ftp/python/3.12.0/python-3.12.0-amd64.exe"
        $pythonInstaller = "$env:TEMP\python-installer.exe"
        Invoke-WebRequest -Uri $pythonUrl -OutFile $pythonInstaller
        
        # Install Python silently
        Start-Process -FilePath $pythonInstaller -ArgumentList "/quiet InstallAllUsers=1 PrependPath=1" -Wait
        
        # Remove installer
        Remove-Item $pythonInstaller -Force
        
        Write-Success "Python installed successfully"
    } catch {
        Write-Error "Failed to install Python. Please install manually from python.org"
        exit 1
    }
}

# Install pexpect for Python
Write-Status "Installing pexpect..."
try {
    pip install pexpect
    Write-Success "pexpect installed successfully"
} catch {
    Write-Error "Failed to install pexpect"
    exit 1
}

# Create OpenCode configuration directory
Write-Status "Creating OpenCode configuration..."
$opencodeConfigPath = "$env:USERPROFILE\.config\opencode"
if (-not (Test-Path $opencodeConfigPath)) {
    New-Item -ItemType Directory -Path $opencodeConfigPath -Force | Out-Null
    Write-Success "OpenCode configuration directory created"
} else {
    Write-Status "OpenCode configuration directory already exists"
}

# Create opencode.json
$opencodeConfig = @"
{
  "`$schema": "https://opencode.ai/config.json",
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
"@

$opencodeConfigPath = "$env:USERPROFILE\opencode.json"
if (-not (Test-Path $opencodeConfigPath)) {
    $opencodeConfig | Out-File -FilePath $opencodeConfigPath -Encoding UTF8
    Write-Success "OpenCode configuration created at $opencodeConfigPath"
} else {
    Write-Status "OpenCode configuration already exists at $opencodeConfigPath"
}

# Instructions for next steps
Write-Status ""
Write-Success "Windows setup completed successfully!"
Write-Status ""
Write-Status "Next steps:"
Write-Status "1. Open WSL terminal: wsl -d Debian"
Write-Status "2. Run the Linux setup script: ./setup.sh"
Write-Status "3. Install OpenCode browser extension from Chrome Web Store"
Write-Status "4. Update your Zhipu API key in opencode.json"
Write-Status "5. Test the setup with: agent-browser --engine lightpanda snapshot"
Write-Status ""
Write-Success "Setup complete! 🎉"