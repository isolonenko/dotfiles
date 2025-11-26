# Dotfiles

My personal dotfiles for macOS with Catppuccin Mocha theme.

## What's Included

- **Zsh Configuration** - Custom `.zshrc` with Oh My Zsh, plugins, and aliases
- **Neovim Configuration** - Full Neovim setup with Lazy.nvim
- **Git Configuration** - Global git settings
- **Neofetch Configuration** - Custom system information display
- **Catppuccin Theme** - Beautiful pastel theme for ZSH
- **Brewfile** - All Homebrew packages, casks, and Mac App Store apps
- **VS Code Settings** - Settings, keybindings, and snippets (extensions synced via GitHub)

## Features

### Zsh Setup
- **Oh My Zsh** with useful plugins (git, z, fzf, macos, sudo, yarn, node, vscode, brew)
- **Catppuccin Mocha** theme for a beautiful terminal
- **Syntax highlighting** with zsh-syntax-highlighting
- **Auto-suggestions** with zsh-autosuggestions
- **Custom aliases** for common tasks
- **SSH tunnel management** functions

### Neovim
- Modern Neovim configuration with Lazy.nvim package manager
- Custom plugins including Neo-tree with tabs support

## Prerequisites

- macOS (tested on Apple Silicon)
- Git

## Installation

1. **Clone this repository:**
   ```bash
   git clone https://github.com/yourusername/dotfiles.git ~/Documents/GitHub/dotfiles
   cd ~/Documents/GitHub/dotfiles
   ```

2. **Run the installation script:**
   ```bash
   ./install.sh
   ```

   The script will:
   - Install Homebrew (if not already installed)
   - Install Oh My Zsh
   - Install all packages from Brewfile (includes zsh-syntax-highlighting, zsh-autosuggestions, fzf, neofetch, nvm, and more)
   - Clone and setup Catppuccin ZSH theme
   - Create symlinks from this repo to your home directory
   - Backup any existing files before overwriting

3. **Restart your terminal** or source your zshrc:
   ```bash
   source ~/.zshrc
   ```

## What Gets Symlinked

| Source | Destination |
|--------|-------------|
| `git/.gitconfig` | `~/.gitconfig` |
| `zsh/.zshrc` | `~/.zshrc` |
| `zsh/.zsh` | `~/.zsh` |
| `nvim/` | `~/.config/nvim` |
| `neofetch/` | `~/.config/neofetch` |
| `Brewfile` | `~/Brewfile` |
| `vscode/settings.json` | `~/Library/Application Support/Code/User/settings.json` |
| `vscode/keybindings.json` | `~/Library/Application Support/Code/User/keybindings.json` |
| `vscode/snippets/` | `~/Library/Application Support/Code/User/snippets/` |

## Customization

### Git Configuration
Before using, update your git user information in `git/.gitconfig`:
```bash
[user]
    name = Your Name
    email = your.email@example.com
```

### Zsh Theme
The default theme is Catppuccin Mocha. To change the flavor, edit `zsh/.zshrc`:
```bash
CATPPUCCIN_FLAVOR="mocha"  # Options: latte, frappe, macchiato, mocha
```

### Personal Functions
The `.zshrc` includes some work-specific SSH tunnel functions. You can:
- Remove them if not needed
- Customize them for your own use
- Add your own aliases and functions

### VS Code Extensions
Extensions are synced via GitHub's built-in Settings Sync feature. The repository only includes:
- `settings.json` - All VS Code settings
- `keybindings.json` - Custom keyboard shortcuts
- `snippets/` - Code snippets

## Updating

To update your dotfiles:

1. Pull the latest changes:
   ```bash
   cd ~/Documents/GitHub/dotfiles
   git pull
   ```

2. Since the files are symlinked, changes take effect immediately (you may need to restart your terminal or source `.zshrc`)

To update Catppuccin theme:
```bash
cd ~/.config/catppuccin-zsh
git pull
```

## Backup

The install script automatically backs up existing files before creating symlinks. Backups are named with timestamps (e.g., `.zshrc.backup.20251126_143000`).

## Uninstall

To uninstall, simply remove the symlinks:
```bash
rm ~/.zshrc ~/.gitconfig ~/.config/nvim ~/.config/neofetch ~/.zsh
rm ~/.oh-my-zsh/custom/themes/catppuccin.zsh-theme
```

Then restore your backups if desired.

## Dependencies

### Installed via Brewfile
The `Brewfile` contains all your Homebrew packages, casks, and Mac App Store apps. Key packages include:
- `zsh-syntax-highlighting` - Syntax highlighting for ZSH
- `zsh-autosuggestions` - Fish-like autosuggestions
- `fzf` - Fuzzy finder
- `neofetch` - System information tool
- `nvm` - Node Version Manager
- And many more development tools and applications

### Installed via Git
- [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh)
- [Catppuccin for ZSH](https://github.com/catppuccin/zsh)

## Screenshots

Your terminal will look beautiful with the Catppuccin Mocha theme! 🎨

## License

Feel free to use and modify these dotfiles for your own setup.

## Credits

- [Catppuccin](https://github.com/catppuccin/catppuccin) - Soothing pastel theme
- [Oh My Zsh](https://ohmyz.sh/) - ZSH framework
- [Neovim](https://neovim.io/) - Hyperextensible Vim-based text editor
