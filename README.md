# Imperative Dots (Vicinae Edition)

A modified version of [ilyamiro/imperative-dots](https://github.com/ilyamiro/imperative-dots) with **Vicinae** app launcher integration.

## Key Changes
- **Vicinae Integration**: Replaced the default Quickshell app launcher with Vicinae.
- **Centralized Redirection**: Modified `qs_manager.sh` to route launcher requests to Vicinae.
- **Super Key Toggle**: Added `Super_L` release binding for Vicinae.
- **Optimized Startup**: Cleaned up startup and window rules for a smoother experience.

## Included Configs
- **Hyprland**: Core tiling window manager setup.
- **Quickshell**: Top bar and widgets.
- **SwayOSD**: On-screen display for volume/brightness.
- **Kitty**: Terminal emulator.
- **Fish/Zsh**: Shell configurations.
- **wlogout**: Logout menu.

## Installation
*Note: This repository is intended for archival/sharing purposes. To use these dots, you should follow the original installation method for `imperative-dots` and then apply these specific configuration files.*

1. Install [Vicinae](https://vicinae.com/).
2. Copy the `.config/` contents to your `~/.config/` directory.
3. Update `~/.config/hypr/scripts/quickshell/calendar/.env` with your OpenWeather API key.
