# FiveM Standalone Crouch Script

A lightweight, standalone crouch script for FiveM that allows players to toggle crouching using a keybind or a chat command.

## Features
- **Standalone:** Works with any framework (ESX, QBCore, or standalone servers) with zero dependencies.
- **Optimized:** Runs at `0.01ms` idle.
- **Customizable Keybind:** Uses `RegisterKeyMapping` so players can rebind the crouch key directly in their GTA V settings.
- **Safety Checks:** Prevents crouching while dead or inside a vehicle.

## Default Controls & Commands
- **Keybind:** `C` (can be changed in `client.lua` or in-game GTA V keybind settings)
- **Command:** `/crouch` (can be changed as well in `client.lua`)

## Installation
1. Download this repository into your server's `resources` folder.
2. Add the following line to your `server.cfg`:
   ensure crouch
3. Restart your server or run `refresh` and `ensure crouch` in the server console.

## Configuration
To change the default keybind or command name, edit `client.lua`:

## Author
- **psmajami**
