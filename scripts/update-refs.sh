#!/bin/bash

# Script to update all git submodules to their latest commits
# This will pull the latest changes from the remote for each submodule

set -e  # Exit on error

# Color codes for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}╔════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  Updating all reference repository submodules  ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════╝${NC}\n"

# Update all submodules to their latest commit on the tracked branch
echo -e "${YELLOW}→ Fetching latest changes from all submodules...${NC}"
git submodule update --remote --merge

echo ""
echo -e "${GREEN}✓ All submodules updated successfully!${NC}\n"

# Show status of what changed
echo -e "${BLUE}Status of submodules:${NC}"
git submodule status

echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "  1. Review the changes: git status"
echo "  2. If you want to commit these updates:"
echo "     git add ."
echo "     git commit -m 'Update all reference submodules to latest'"
echo "  3. Push to remote (if applicable):"
echo "     git push"
