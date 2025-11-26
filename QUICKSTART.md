# Quick Start Guide

## For a Fresh macOS Setup

```bash
# 1. Clone the repository
git clone https://github.com/yourusername/dotfiles.git ~/Documents/GitHub/dotfiles

# 2. Navigate to the directory
cd ~/Documents/GitHub/dotfiles

# 3. Run the install script
./install.sh

# 4. Restart your terminal
```

That's it! Your terminal should now have:
- ✅ Oh My Zsh with useful plugins
- ✅ Catppuccin Mocha theme
- ✅ Syntax highlighting and autosuggestions
- ✅ Neovim with custom configuration
- ✅ Neofetch for beautiful system info
- ✅ All your custom aliases and functions

## Repository Structure

```
dotfiles/
├── git/                    # Git configuration
│   └── .gitconfig
├── nvim/                   # Neovim configuration
│   ├── init.lua
│   ├── lazy-lock.json
│   └── lua/custom/plugins/
├── neofetch/              # Neofetch configuration
│   └── config.conf
├── zsh/                   # Zsh configuration
│   ├── .zshrc
│   └── .zsh/
│       └── catppuccin_mocha-zsh-syntax-highlighting.zsh
├── install.sh             # Installation script
├── uninstall.sh          # Uninstallation script
├── update.sh             # Update checker script
└── README.md             # Full documentation
```

## What Gets Installed

### Homebrew Packages
- `zsh-syntax-highlighting` - Beautiful syntax highlighting
- `zsh-autosuggestions` - Fish-like suggestions
- `fzf` - Fuzzy finder for files and history
- `neofetch` - System information display
- `nvm` - Node Version Manager

### Git Repositories
- **Oh My Zsh** - ZSH framework from `https://github.com/ohmyzsh/ohmyzsh`
- **Catppuccin ZSH** - Theme from `https://github.com/catppuccin/zsh`

## Customizing After Install

### 1. Update Git Config
Edit `git/.gitconfig` with your information:
```bash
vim ~/Documents/GitHub/dotfiles/git/.gitconfig
```

### 2. Add Personal Aliases
Edit `zsh/.zshrc`:
```bash
vim ~/Documents/GitHub/dotfiles/zsh/.zshrc
```

Since files are symlinked, changes take effect immediately (just `source ~/.zshrc`)

### 3. Install Node.js
```bash
nvm install node
nvm use node
```

## Daily Workflow

When you make changes to your configs:

1. Changes are automatically reflected in the repo (because of symlinks)
2. Check what changed: `./update.sh`
3. Commit and push:
   ```bash
   git add .
   git commit -m "Update configuration"
   git push
   ```

## Troubleshooting

### Theme not loading?
```bash
source ~/.zshrc
```

### Catppuccin theme not found?
```bash
cd ~/.config/catppuccin-zsh
git pull
```

### Want to start fresh?
```bash
./uninstall.sh
./install.sh
```

## Files That Are Symlinked

| Your Config | Points To |
|-------------|-----------|
| `~/.zshrc` | `~/Documents/GitHub/dotfiles/zsh/.zshrc` |
| `~/.gitconfig` | `~/Documents/GitHub/dotfiles/git/.gitconfig` |
| `~/.zsh` | `~/Documents/GitHub/dotfiles/zsh/.zsh` |
| `~/.config/nvim` | `~/Documents/GitHub/dotfiles/nvim` |
| `~/.config/neofetch` | `~/Documents/GitHub/dotfiles/neofetch` |

This means editing files in either location updates both!

## Safety Features

- ✅ Backs up existing files before overwriting
- ✅ Creates directories as needed
- ✅ Checks if software is already installed
- ✅ Non-destructive uninstall (keeps backups)

## Credits

Built with 💜 using:
- [Catppuccin](https://github.com/catppuccin) - Soothing pastel theme
- [Oh My Zsh](https://ohmyz.sh/) - ZSH framework
