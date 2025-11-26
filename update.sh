#!/bin/bash

# Update script - Updates the repo with current configs from home directory
# Use this when you've made changes to your configs and want to update the repo

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Get the directory where this script is located
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo -e "${BLUE}================================${NC}"
echo -e "${BLUE}Dotfiles Update${NC}"
echo -e "${BLUE}================================${NC}"
echo ""

# Since files are symlinked, we just need to check for new files or git status
cd "$DOTFILES_DIR"

echo -e "${BLUE}Checking git status...${NC}"
git status

echo ""
echo -e "${YELLOW}Files are symlinked, so changes are already reflected in the repo.${NC}"
echo -e "${YELLOW}Review the changes above and commit them if desired:${NC}"
echo ""
echo -e "${GREEN}  git add .${NC}"
echo -e "${GREEN}  git commit -m 'Update dotfiles'${NC}"
echo -e "${GREEN}  git push${NC}"
echo ""
