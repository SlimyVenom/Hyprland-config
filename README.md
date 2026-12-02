# Hyprland Config

My personal Hyprland configuration for Arch Linux, using a modular Lua-based setup.

## Structure

- `hyprland.lua` — Main configuration entry point
- `hyprland.lua.backup` — Backup configuration (if retained)
- `modules/` — Modular configuration files:
  - `appearance.lua` — Visual appearance and animations
  - `autostart.lua` — Startup applications
  - `environment.lua` — Environment variables
  - `input.lua` — Input settings
  - `keybinds.lua` — Keyboard shortcuts
  - `layouts.lua` — Window layouts
  - `misc.lua` — Miscellaneous settings
  - `monitor.lua` — Monitor configuration
  - `permission.lua` — Permission settings
  - `program.lua` — Application configuration
  - `workspaces.lua` — Workspace rules
