#!/bin/bash

# Dotfiles Installation Script
# This script creates symlinks from the repository to your home directory

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Get the directory where this script is located
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo -e "${BLUE}================================${NC}"
echo -e "${BLUE}Dotfiles Installation${NC}"
echo -e "${BLUE}================================${NC}"
echo ""
echo -e "Installing from: ${GREEN}$DOTFILES_DIR${NC}"
echo ""

# Function to create symlink with backup
create_symlink() {
    local source="$1"
    local target="$2"
    
    # Create parent directory if it doesn't exist
    mkdir -p "$(dirname "$target")"
    
    if [ -e "$target" ] || [ -L "$target" ]; then
        if [ -L "$target" ]; then
            echo -e "${YELLOW}  → Removing existing symlink: $target${NC}"
            rm "$target"
        else
            echo -e "${YELLOW}  → Backing up existing file: $target${NC}"
            mv "$target" "${target}.backup.$(date +%Y%m%d_%H%M%S)"
        fi
    fi
    
    ln -sf "$source" "$target"
    echo -e "${GREEN}  ✓ Linked: $target → $source${NC}"
}

# Install Homebrew if not installed
echo -e "${BLUE}Checking Homebrew...${NC}"
if ! command -v brew &> /dev/null; then
    echo -e "${YELLOW}Homebrew not found. Installing Homebrew...${NC}"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    echo -e "${GREEN}  ✓ Homebrew already installed${NC}"
fi

# Install Oh My Zsh if not installed
echo ""
echo -e "${BLUE}Checking Oh My Zsh...${NC}"
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo -e "${YELLOW}Oh My Zsh not found. Installing Oh My Zsh...${NC}"
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo -e "${GREEN}  ✓ Oh My Zsh already installed${NC}"
fi

# Install packages from Brewfile
echo ""
echo -e "${BLUE}Installing packages from Brewfile...${NC}"
if [ -f "$DOTFILES_DIR/Brewfile" ]; then
    cd "$DOTFILES_DIR"
    brew bundle install
    echo -e "${GREEN}  ✓ All packages from Brewfile installed${NC}"
else
    echo -e "${RED}  ✗ Brewfile not found!${NC}"
fi

# Install Catppuccin ZSH theme
echo ""
echo -e "${BLUE}Installing Catppuccin ZSH theme...${NC}"
CATPPUCCIN_DIR="$HOME/.config/catppuccin-zsh"
if [ ! -d "$CATPPUCCIN_DIR" ]; then
    echo -e "${YELLOW}  → Cloning Catppuccin ZSH theme...${NC}"
    git clone https://github.com/catppuccin/zsh.git "$CATPPUCCIN_DIR"
    echo -e "${GREEN}  ✓ Catppuccin ZSH theme installed${NC}"
else
    echo -e "${GREEN}  ✓ Catppuccin ZSH theme already installed${NC}"
    echo -e "${YELLOW}  → Updating Catppuccin ZSH theme...${NC}"
    (cd "$CATPPUCCIN_DIR" && git pull)
fi

# Link Catppuccin theme to Oh My Zsh custom themes
create_symlink "$CATPPUCCIN_DIR/catppuccin.zsh-theme" "$HOME/.oh-my-zsh/custom/themes/catppuccin.zsh-theme"

# Create symlinks for dotfiles
echo ""
echo -e "${BLUE}Creating symlinks for dotfiles...${NC}"

# Git config
if [ -f "$DOTFILES_DIR/git/.gitconfig" ]; then
    create_symlink "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
fi

# Zsh config
if [ -f "$DOTFILES_DIR/zsh/.zshrc" ]; then
    create_symlink "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
fi

# Zsh custom directory
if [ -d "$DOTFILES_DIR/zsh/.zsh" ]; then
    create_symlink "$DOTFILES_DIR/zsh/.zsh" "$HOME/.zsh"
fi

# Neovim config
if [ -d "$DOTFILES_DIR/nvim" ]; then
    create_symlink "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
fi

# Neofetch config
if [ -d "$DOTFILES_DIR/neofetch" ]; then
    create_symlink "$DOTFILES_DIR/neofetch" "$HOME/.config/neofetch"
fi

# Brewfile
if [ -f "$DOTFILES_DIR/Brewfile" ]; then
    create_symlink "$DOTFILES_DIR/Brewfile" "$HOME/Brewfile"
fi

# VS Code settings
echo ""
echo -e "${BLUE}Setting up VS Code configuration...${NC}"
VSCODE_USER_DIR="$HOME/Library/Application Support/Code/User"
if [ -d "$VSCODE_USER_DIR" ]; then
    if [ -f "$DOTFILES_DIR/vscode/settings.json" ]; then
        create_symlink "$DOTFILES_DIR/vscode/settings.json" "$VSCODE_USER_DIR/settings.json"
    fi
    if [ -f "$DOTFILES_DIR/vscode/keybindings.json" ]; then
        create_symlink "$DOTFILES_DIR/vscode/keybindings.json" "$VSCODE_USER_DIR/keybindings.json"
    fi
    if [ -d "$DOTFILES_DIR/vscode/snippets" ]; then
        create_symlink "$DOTFILES_DIR/vscode/snippets" "$VSCODE_USER_DIR/snippets"
    fi
else
    echo -e "${YELLOW}  ! VS Code not found, skipping VS Code configuration${NC}"
fi

# Setup NVM
echo ""
echo -e "${BLUE}Setting up NVM...${NC}"
if [ ! -d "$HOME/.nvm" ]; then
    echo -e "${YELLOW}  → Creating NVM directory...${NC}"
    mkdir -p "$HOME/.nvm"
fi
echo -e "${GREEN}  ✓ NVM directory ready${NC}"

# Install fzf key bindings
echo ""
echo -e "${BLUE}Setting up fzf key bindings...${NC}"
if [ -f "/opt/homebrew/opt/fzf/install" ]; then
    /opt/homebrew/opt/fzf/install --key-bindings --completion --no-update-rc
    echo -e "${GREEN}  ✓ fzf key bindings installed${NC}"
fi

# Final message
echo ""
echo -e "${BLUE}================================${NC}"
echo -e "${GREEN}Installation complete!${NC}"
echo -e "${BLUE}================================${NC}"
echo ""
echo -e "${YELLOW}Please note:${NC}"
echo -e "  • Review your ${GREEN}.gitconfig${NC} to ensure your name and email are correct"
echo -e "  • Restart your terminal or run: ${GREEN}source ~/.zshrc${NC}"
echo -e "  • If you use Java, ensure JAVA_HOME is set correctly in .zshrc"
echo ""
echo -e "${BLUE}Optional next steps:${NC}"
echo -e "  • Install Node.js via nvm: ${GREEN}nvm install node${NC}"
echo -e "  • Customize your .zshrc with personal aliases and functions"
echo ""
