# Auto Admin Shortcut

Automatically enables **Run as administrator** for newly created Desktop shortcuts (`.lnk`) on Windows.

## Features

* Monitors the Desktop for new shortcut files.
* Automatically modifies new shortcuts.
* Runs silently in the background.
* Useful for frequently creating shortcuts via "Send to → Desktop (Create shortcut)".

## Requirements

* Windows 10 / Windows 11
* PowerShell

## Installation

1. Download or clone this repository.
2. Run:

StartAutoAdmin.bat

3. To start automatically with Windows:

   * Press `Win + R`
   * Type:

shell:startup

* Place a shortcut to `StartAutoAdmin.bat` in that folder.

## Files

* `AutoAdminShortcut.ps1` — Desktop watcher script.
* `StartAutoAdmin.bat` — Launcher.

## License

MIT
