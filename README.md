# SteamShortcutFixer

A lightweight Windows utility that converts default Steam `.url` internet shortcuts into proper native Windows `.lnk` shortcuts pointing directly to `steam.exe -applaunch <AppID>`.

## Why does this exist?
Windows loves to corrupt `.url` shortcut icons whenever the icon cache refreshes — shrinking them down to ugly 64x64 thumbnails with weird borders/stripes (or turning them into blank white pages), ruining a clean desktop setup. Furthermore, custom docks (Rainmeter, Nexus, RocketDock) often struggle with Steam's `.url` format.

**SteamShortcutFixer** solves this permanently by replacing `.url` files with native executable shortcuts while preserving the original game icons *(and unlocking full Windows shortcut properties so you can easily customize or swap icons yourself later)*.

## Features
* Automatically finds your Steam installation path via Windows Registry.
* Extracts the `AppID` and original game icon from `.url` files on your Desktop.
* Generates clean `.lnk` shortcuts launching via `steam.exe -applaunch <ID>` with full customization support.
* Removes old `.url` files and forces Windows Explorer to refresh the Desktop immediately.
* Zero background processes — runs, converts, shows a summary, and closes.

## How to Use
1. Go to the [**Releases**](../../releases) section on the right and download **`SteamShortcutFixer.exe`**.
2. Place your Steam `.url` game shortcuts on your Desktop.
3. Run **`SteamShortcutFixer.exe`** — your shortcuts will be converted instantly!

*(Note: Since the `.exe` is compiled from PowerShell using `ps2exe`, Windows Defender or some browsers might show a standard SmartScreen warning for unknown publishers. You can inspect the full open-source code in `SteamShazamoff.ps1` or run the script directly).*

---
Created by **ErmacShazamoff**
