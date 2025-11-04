# Corne Keyboard Layout

A thoughtfully crafted QMK keymap for the Corne (CRKBD) split keyboard with OLED animations and a 4-layer layout optimized for programming and macOS.

## Quick Start

**First time or coming back after months/years?** Here's everything you need:

```bash
# 1. Install QMK and get the firmware (if not already done)
brew install qmk/qmk/qmk  # macOS (see Prerequisites for other OS)
qmk setup

# 2. Clone this keymap into the right place
cd ~/qmk_firmware/keyboards/crkbd/keymaps/
git clone https://github.com/borisbanach/boris-corne-layout.git

# 3. Compile and flash
cd ~/qmk_firmware
qmk flash -kb crkbd/rev1 -km boris_corne_layout
```

**That's it!** Press reset when prompted, and your keyboard is ready.

Alternatively, use the included `install.sh` script for automated setup:
```bash
git clone https://github.com/borisbanach/boris-corne-layout.git
cd boris_corne_layout
./install.sh
```

## Features

- **4-Layer Layout**: Base, Symbols, Numbers, and RGB Control layers
- **OLED Display Support**:
  - Master half shows current layer and keylog
  - Slave half displays animated demon character (WPM-responsive)
- **macOS-optimized**: Includes Option/Command key shortcuts
- **RGB Underglow**: Full RGB lighting support with control layer
- **Mouse Keys**: Enabled for cursor control from the keyboard

## Layout Overview

### Layer 0: Base Layer (QWERTY)
Standard QWERTY layout with modifier keys:
- Left thumb: Option, Command, MO(1) → Symbols layer
- Right thumb: MO(2) → Numbers layer, Space, Escape
- Left pinky column: Control, Shift, Tab
- Right pinky column: Backspace, Enter, Shift

### Layer 1: Symbols & Navigation
- Special characters: !, @, #, $, %, etc.
- Arrow keys on right hand: Left, Down, Up, Right
- Various macOS shortcuts with Option modifiers
- Brackets and symbols for coding

### Layer 2: Numbers & Punctuation
- Number row (1-5) on left hand
- Symbols (^, &, *, (, )) on right hand
- Additional brackets and special characters
- Pipe, backslash, backtick, and more

### Layer 3: RGB Control & System
- QK_BOOT: Reset for flashing firmware
- RGB controls:
  - RGB_TOG: Toggle RGB on/off
  - RGB_HUI/HUD: Hue up/down
  - RGB_SAI/SAD: Saturation up/down
  - RGB_VAI/VAD: Brightness up/down
  - RGB_MOD: Cycle through RGB modes

## Installation (Detailed)

### Prerequisites

This keymap requires the QMK firmware repository. You need to install QMK CLI first:

#### macOS
```bash
brew install qmk/qmk/qmk
```

#### Linux
```bash
python3 -m pip install --user qmk
```

#### Windows
```bash
python -m pip install qmk
```

#### Setup QMK (All platforms)
```bash
qmk setup
```

This will clone the QMK firmware repository to `~/qmk_firmware/` and install dependencies.

### Installing This Keymap

After QMK is set up, install this keymap:

```bash
# Navigate to the keymaps directory
cd ~/qmk_firmware/keyboards/crkbd/keymaps/

# Clone this repository
git clone https://github.com/borisbanach/boris-corne-layout.git

# Go back to QMK root
cd ~/qmk_firmware
```

Your keymap is now ready to compile!

## Compilation

### From the QMK firmware root directory

To compile this keymap, run the following command from the **root of the qmk_firmware directory**:

```bash
qmk compile -kb crkbd/rev1 -km boris_corne_layout
```

This will generate a `.hex` file at:
```
.build/crkbd_rev1_boris_corne_layout.hex
```

### Using qmk config (recommended for repeated use)

You can set default keyboard and keymap to avoid typing them every time:

```bash
qmk config user.keyboard=crkbd/rev1
qmk config user.keymap=boris_corne_layout
```

Then simply run:
```bash
qmk compile
```

## Flashing

### Flash to keyboard

Connect your keyboard via USB, then run:

```bash
qmk flash -kb crkbd/rev1 -km boris_corne_layout
```

Or if you've set the defaults:
```bash
qmk flash
```

### Entering bootloader mode

When prompted by QMK to reset the keyboard:
1. Press the reset button on your keyboard PCB, OR
2. Use the QK_BOOT key (top-left key on Layer 3: hold both layer keys, then tap Q)

Flash each half of the split keyboard separately.

## Making Changes

**Coming back to update your layout?** Here's the workflow:

```bash
# 1. Navigate to your keymap
cd ~/qmk_firmware/keyboards/crkbd/keymaps/boris_corne_layout/

# 2. Pull latest changes from your GitHub (if any)
git pull

# 3. Edit your keymap
nano keymap.c  # or use your preferred editor

# 4. Compile to test
cd ~/qmk_firmware
qmk compile -kb crkbd/rev1 -km boris_corne_layout

# 5. Flash to keyboard
qmk flash -kb crkbd/rev1 -km boris_corne_layout

# 6. Commit and push your changes
cd keyboards/crkbd/keymaps/boris_corne_layout/
git add keymap.c
git commit -m "Update layout"
git push
```

## Files Structure

```
boris_corne_layout/
├── keymap.c           # Main keymap definition and OLED code
├── config.h           # Hardware configuration and feature settings
├── rules.mk           # Build rules and feature flags
├── demon.c            # OLED demon animation (WPM-responsive)
├── animation-utils.c  # Animation helper functions
├── install.sh         # Automated installation script
└── README.md          # This file
```

## Customization

### Changing the OLED animation

The demon animation is included in `keymap.c` at line 36:
```c
#include "demon.c"
```

You can replace this with your own animation file following the same structure.

### Animation configuration

Animation settings (lines 31-33 in `keymap.c`):
```c
#define ANIM_INVERT false        // Invert animation colors
#define ANIM_RENDER_WPM true     // Show WPM counter
#define FAST_TYPE_WPM 45         // WPM threshold for fast animation
```

### Modifying layers

Edit the `keymaps` array in `keymap.c` starting at line 51. Use [QMK Configurator](https://config.qmk.fm/#/crkbd/rev1/LAYOUT_split_3x6_3) for visual editing.

### Enabling/disabling features

Edit `rules.mk` to toggle features:
```makefile
MOUSEKEY_ENABLE = yes      # Mouse keys
RGBLIGHT_ENABLE = yes      # RGB underglow
OLED_ENABLE = yes          # OLED displays
OLED_DRIVER = ssd1306      # OLED driver type
LTO_ENABLE = yes           # Link time optimization
```

## Troubleshooting

### Compilation fails
- Ensure you're in the qmk_firmware root directory
- Run `qmk doctor` to check your setup
- Try `make git-submodule` to update dependencies

### Flashing fails
- Check USB connection
- Try a different USB cable or port
- Ensure you're pressing reset at the right time
- On macOS, you may need to allow the device in System Settings > Privacy & Security

### OLED not working
- Verify OLED_ENABLE = yes in rules.mk
- Check OLED connections on your PCB
- Ensure config.h has correct OLED settings

### RGB not working
- Verify RGBLIGHT_ENABLE = yes in rules.mk
- Check RGB LED connections
- Try toggling RGB with the RGB_TOG key (Layer 3)

## Resources

- [QMK Documentation](https://docs.qmk.fm/)
- [Corne Keyboard GitHub](https://github.com/foostan/crkbd)
- [QMK Keycodes Reference](https://docs.qmk.fm/#/keycodes)
- [QMK OLED Documentation](https://docs.qmk.fm/#/feature_oled_driver)

## License

This keymap is based on the default Corne layout and follows the GPL v2 license.

---

**Keyboard**: Corne (CRKBD) Rev1
**Last Updated**: November 2025
