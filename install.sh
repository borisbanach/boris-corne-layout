#!/bin/bash

# Corne Layout - Automated Installation Script
# This script installs the keymap into QMK firmware and optionally compiles it

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Corne Keyboard Layout Installer${NC}"
echo -e "${BLUE}========================================${NC}\n"

# Step 1: Check if QMK CLI is installed
echo -e "${YELLOW}[1/5]${NC} Checking for QMK CLI..."
if ! command -v qmk &> /dev/null; then
    echo -e "${RED}Error: QMK CLI is not installed.${NC}"
    echo -e "Please install it first:"
    echo -e "  macOS:   ${GREEN}brew install qmk/qmk/qmk${NC}"
    echo -e "  Linux:   ${GREEN}python3 -m pip install --user qmk${NC}"
    echo -e "  Windows: ${GREEN}python -m pip install qmk${NC}"
    exit 1
fi
echo -e "${GREEN}✓ QMK CLI found${NC}\n"

# Step 2: Find QMK firmware directory
echo -e "${YELLOW}[2/5]${NC} Looking for QMK firmware directory..."
QMK_HOME=$(qmk config user.qmk_home 2>/dev/null | cut -d'=' -f2 | xargs)

if [ -z "$QMK_HOME" ] || [ ! -d "$QMK_HOME" ]; then
    # Try default location
    QMK_HOME="$HOME/qmk_firmware"
fi

if [ ! -d "$QMK_HOME" ]; then
    echo -e "${YELLOW}QMK firmware not found. Setting it up now...${NC}"
    qmk setup -y
    QMK_HOME=$(qmk config user.qmk_home | cut -d'=' -f2 | xargs)
fi

if [ ! -d "$QMK_HOME" ]; then
    echo -e "${RED}Error: Could not find or setup QMK firmware directory.${NC}"
    echo -e "Please run: ${GREEN}qmk setup${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Found QMK at: $QMK_HOME${NC}\n"

# Step 3: Install keymap
echo -e "${YELLOW}[3/5]${NC} Installing keymap..."
KEYMAP_DIR="$QMK_HOME/keyboards/crkbd/keymaps/boris_corne_layout"

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Create keymaps directory if it doesn't exist
mkdir -p "$QMK_HOME/keyboards/crkbd/keymaps/"

# Copy files (excluding .git directory if present)
if [ -d "$KEYMAP_DIR" ]; then
    echo -e "${YELLOW}Keymap directory already exists. Updating...${NC}"
fi

rsync -av --exclude='.git' --exclude='install.sh' "$SCRIPT_DIR/" "$KEYMAP_DIR/"

echo -e "${GREEN}✓ Keymap installed to: $KEYMAP_DIR${NC}\n"

# Step 4: Ask if user wants to compile
echo -e "${YELLOW}[4/5]${NC} Would you like to compile the firmware now? (y/n)"
read -r COMPILE_NOW

if [[ "$COMPILE_NOW" =~ ^[Yy]$ ]]; then
    echo -e "\n${BLUE}Compiling...${NC}"
    cd "$QMK_HOME"
    qmk compile -kb crkbd/rev1 -km boris_corne_layout
    echo -e "${GREEN}✓ Compilation complete!${NC}\n"

    # Step 5: Ask if user wants to flash
    echo -e "${YELLOW}[5/5]${NC} Would you like to flash the firmware now? (y/n)"
    read -r FLASH_NOW

    if [[ "$FLASH_NOW" =~ ^[Yy]$ ]]; then
        echo -e "\n${BLUE}Flashing firmware...${NC}"
        echo -e "${YELLOW}Press the reset button on your keyboard when prompted.${NC}\n"
        qmk flash -kb crkbd/rev1 -km boris_corne_layout
        echo -e "${GREEN}✓ Flashing complete!${NC}\n"
    else
        echo -e "\nYou can flash later with:"
        echo -e "${GREEN}cd $QMK_HOME && qmk flash -kb crkbd/rev1 -km boris_corne_layout${NC}\n"
    fi
else
    echo -e "\nYou can compile later with:"
    echo -e "${GREEN}cd $QMK_HOME && qmk compile -kb crkbd/rev1 -km boris_corne_layout${NC}\n"
fi

echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}Installation complete!${NC}"
echo -e "${BLUE}========================================${NC}\n"

echo -e "Keymap location: ${GREEN}$KEYMAP_DIR${NC}"
echo -e "\nTo make changes:"
echo -e "  1. Edit: ${GREEN}$KEYMAP_DIR/keymap.c${NC}"
echo -e "  2. Compile: ${GREEN}cd $QMK_HOME && qmk compile -kb crkbd/rev1 -km boris_corne_layout${NC}"
echo -e "  3. Flash: ${GREEN}qmk flash -kb crkbd/rev1 -km boris_corne_layout${NC}\n"
