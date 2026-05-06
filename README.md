# RCT3 Resolution Zenith

A lightweight utility for optimizing the resolution of Rollercoaster Tycoon 3 (RCT3) for modern displays, including Widescreen, 4K, 5K, and Ultrawide monitors.

## Features
- **Modern Resolution Tiers:** Quickly apply optimized resolutions (1440p, 4K, 5K).
- **Ultrawide Support:** Presets for 21:9 and 32:9 cinematic displays.
- **Custom Entry:** Manually enter any resolution.
- **Auto-Backup:** Automatically archives your original `options.txt` before making changes.
- **Steam Integration:** Directly launch the game through the tool.

## Prerequisites
- **Windows OS**
- **PowerShell** (Standard on Windows 7 and later)
- **Rollercoaster Tycoon 3** (Installed and run at least once to generate configuration)

## How to Use
1. Download or clone this repository.
2. Double-click `rct3_resolution_zenith.bat`.
3. Select your desired resolution from the menu.
4. (Optional) Choose `[L]` to launch the game via Steam.

## How it Works
The tool modifies the `options.txt` file located in your `%APPDATA%\Frontier\RCT3` directory. It uses PowerShell regex to safely replace the existing `Resolution` line with your selected dimensions.

## Troubleshooting
- **options.txt not found:** Ensure you have launched the game at least once.
- **Permission Denied:** Run the batch script as an administrator if your user profile has restricted write access to AppData.
- **Process Conflict:** Close the game before applying changes to prevent them from being overwritten.
