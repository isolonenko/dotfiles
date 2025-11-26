#!/bin/bash

# Uninstall script - Removes symlinks created by install.sh

set -e

# Colors for output
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}================================${NC}"
echo -e "${BLUE}Dotfiles Uninstallation${NC}"
echo -e "${BLUE}================================${NC}"
echo ""

echo -e "${YELLOW}This will remove the following symlinks:${NC}"
echo -e "  • ~/.zshrc"
echo -e "  • ~/.gitconfig"
echo -e "  • ~/.zsh"
echo -e "  • ~/.config/nvim"
echo -e "  • ~/.config/neofetch"
echo -e "  • ~/Brewfile"
echo -e "  • ~/Library/Application Support/Code/User/settings.json"
echo -e "  • ~/Library/Application Support/Code/User/keybindings.json"
echo -e "  • ~/Library/Application Support/Code/User/snippets"
echo -e "  • ~/.oh-my-zsh/custom/themes/catppuccin.zsh-theme"
echo ""
echo -e "${RED}Backup files (.backup.*) will be preserved.${NC}"
echo ""

read -p "Are you sure you want to continue? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}Uninstallation cancelled.${NC}"
    exit 1
fi

echo ""

# Function to remove symlink
remove_symlink() {
    local target="$1"
    
    if [ -L "$target" ]; then
        rm "$target"
        echo -e "${RED}  ✗ Removed symlink: $target${NC}"
    elif [ -e "$target" ]; then
        echo -e "${YELLOW}  ! Not a symlink, skipping: $target${NC}"
    else
        echo -e "  - Does not exist: $target"
    fi
}

# Remove symlinks
remove_symlink "$HOME/.zshrc"
remove_symlink "$HOME/.gitconfig"
remove_symlink "$HOME/.zsh"
remove_symlink "$HOME/.config/nvim"
remove_symlink "$HOME/.config/neofetch"
remove_symlink "$HOME/Brewfile"
remove_symlink "$HOME/Library/Application Support/Code/User/settings.json"
remove_symlink "$HOME/Library/Application Support/Code/User/keybindings.json"
remove_symlink "$HOME/Library/Application Support/Code/User/snippets"
remove_symlink "$HOME/.oh-my-zsh/custom/themes/catppuccin.zsh-theme"

echo ""
echo -e "${BLUE}================================${NC}"
echo -e "${RED}Uninstallation complete!${NC}"
echo -e "${BLUE}================================${NC}"
echo ""
echo -e "${YELLOW}Note:${NC}"
echo -e "  • Backup files are still in place if you want to restore them"
echo -e "  • Oh My Zsh, Homebrew packages, and Catppuccin theme were NOT removed"
echo -e "  • To restore backups, rename them back to their original names"
echo ""
