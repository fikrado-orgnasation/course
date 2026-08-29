#!/bin/bash

#===============================================================================
# Fastfetch Configuration Script for Kali Linux
# Theme: Ormachi Linux Style
#===============================================================================

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${CYAN}========================================${NC}"
echo -e "${CYAN}  Fastfetch Ormachi Style Configurator  ${NC}"
echo -e "${CYAN}========================================${NC}"
echo ""

# Function to check if running as root
check_root() {
    if [ "$EUID" -ne 0 ]; then
        echo -e "${RED}Error: This script must be run as root${NC}"
        exit 1
    fi
}

# Function to install fastfetch
install_fastfetch() {
    echo -e "${YELLOW}Checking for fastfetch...${NC}"
    
    if command -v fastfetch &> /dev/null; then
        echo -e "${GREEN}Fastfetch is already installed${NC}"
    else
        echo -e "${YELLOW}Installing fastfetch...${NC}"
        
        # Try different installation methods
        if command -v apt &> /dev/null; then
            apt update -qq
            apt install -y fastfetch
        elif command -v dnf &> /dev/null; then
            dnf install -y fastfetch
        elif command -v pacman &> /dev/null; then
            pacman -S --noconfirm fastfetch
        else
            echo -e "${RED}Error: Package manager not supported${NC}"
            exit 1
        fi
        
        echo -e "${GREEN}Fastfetch installed successfully${NC}"
    fi
}

# Function to create Ormachi-style config
create_config() {
    echo -e "${YELLOW}Creating Ormachi-style configuration...${NC}"
    
    # Create config directory
    mkdir -p ~/.config/fastfetch
    
    # Create the config file with Ormachi-like theme
    cat > ~/.config/fastfetch/config.jsonc << 'EOF'
{
  "$schema": "https://raw.githubusercontent.com/fastfetch-cli/fastfetch/main/doc/json_schema.json",
  "logo": {
    "source": "kali",
    "type": "small"
  },
  "display": {
    "separator": " ",
    "key": {
      "color": "cyan"
    },
    "palette": "distro"
  },
  "modules": [
    {
      "type": "title",
      "format": "{2}{3}"
    },
    {
      "type": "separator"
    },
    {
      "type": "os",
      "key": "OS",
      "keyColor": "cyan"
    },
    {
      "type": "kernel",
      "key": "Kernel",
      "keyColor": "cyan"
    },
    {
      "type": "uptime",
      "key": "Uptime",
      "keyColor": "cyan"
    },
    {
      "type": "packages",
      "key": "Packages",
      "keyColor": "cyan",
      "format": "{0} ({1})"
    },
    {
      "type": "shell",
      "key": "Shell",
      "keyColor": "cyan"
    },
    {
      "type": "de",
      "key": "DE",
      "keyColor": "cyan"
    },
    {
      "type": "wm",
      "key": "WM",
      "keyColor": "cyan"
    },
    {
      "type": "terminal",
      "key": "Terminal",
      "keyColor": "cyan"
    },
    {
      "type": "cpu",
      "key": "CPU",
      "keyColor": "cyan"
    },
    {
      "type": "gpu",
      "key": "GPU",
      "keyColor": "cyan"
    },
    {
      "type": "memory",
      "key": "Memory",
      "keyColor": "cyan"
    },
    {
      "type": "disk",
      "key": "Disk",
      "keyColor": "cyan"
    },
    {
      "type": "colors",
      "key": "Colors",
      "keyColor": "cyan"
    }
  ]
}
EOF

    echo -e "${GREEN}Configuration created at ~/.config/fastfetch/config.jsonc${NC}"
}

# Function to add alias to shell
add_alias() {
    echo -e "${YELLOW}Adding fastfetch alias to shell configuration...${NC}"
    
    local shell_rc=""
    if [ -f ~/.bashrc ]; then
        shell_rc=~/.bashrc
    elif [ -f ~/.zshrc ]; then
        shell_rc=~/.zshrc
    else
        shell_rc=~/.bashrc
        touch ~/.bashrc
    fi
    
    # Check if alias already exists
    if grep -q "alias ff=" "$shell_rc" 2>/dev/null; then
        echo -e "${GREEN}Fastfetch alias already exists${NC}"
    else
        echo "" >> "$shell_rc"
        echo "# Fastfetch alias" >> "$shell_rc"
        echo "alias ff='fastfetch'" >> "$shell_rc"
        echo -e "${GREEN}Added 'ff' alias to $shell_rc${NC}"
    fi
}

# Function to test fastfetch
test_fastfetch() {
    echo ""
    echo -e "${CYAN}Testing fastfetch configuration...${NC}"
    echo ""
    
    if command -v fastfetch &> /dev/null; then
        fastfetch
        echo ""
        echo -e "${GREEN}Fastfetch is working correctly!${NC}"
    else
        echo -e "${RED}Fastfetch installation failed${NC}"
        exit 1
    fi
}

# Main execution
main() {
    check_root
    install_fastfetch
    create_config
    add_alias
    
    echo ""
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN}  Configuration Complete!               ${NC}"
    echo -e "${GREEN}========================================${NC}"
    echo ""
    echo -e "${YELLOW}Usage:${NC}"
    echo "  - Run 'fastfetch' or 'ff' to display system info"
    echo "  - Edit ~/.config/fastfetch/config.jsonc to customize"
    echo ""
    
    # Ask if user wants to test now
    read -p "Do you want to test fastfetch now? (y/n): " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        test_fastfetch
    fi
}

# Run main function
main
