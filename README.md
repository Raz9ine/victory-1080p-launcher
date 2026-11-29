# VIctory 1080p Frame-Time launcher

A Windows batch script for the VIctory-NVIDIA 1080p Series X Frame-Time test profile. It uses matched Balanced DLSS, 2x frame generation, and mouse and keyboard.

## Setup

1. Save `Play-SeriesX-1080p-Frame-Time.cmd` in a folder where you can keep your launcher settings.
2. Put your matching `victory-1080p-frame-time.exe` beside the launcher. This profile was tested with the local Frame-Time build based on VIctory source revision `0915e8d` plus local changes. The executable's SHA-256 is `c8096062c9a60362fc3c0dc89c837d7ac0f049376b9f9dea663bb68ffd34ef50`.
3. Put your existing game folder at `Game` beside the launcher, with `game_scarlett_master.exe` inside it. To use your installation in place, open the launcher in Notepad and set `game_folder` to the directory that contains the game executable.
4. Place your compatible NVIDIA Streamline runtime in `%LOCALAPPDATA%\VIctory\nvidia-sdk\Streamline\bin\x64`. Keep `sl.interposer.dll` with its companion DLLs. If your runtime is elsewhere, set `dlss_folder` to that directory. You can also set `candidate` to an existing executable elsewhere.
5. Double-click the launcher. From Command Prompt, add `--check` to validate the paths and show the executable's help without starting the game.

An example layout with the default paths is shown below.

```text
LauncherFolder/
  Play-SeriesX-1080p-Frame-Time.cmd
  victory-1080p-frame-time.exe
  Game/
    game_scarlett_master.exe
    ...existing game files
```

This repository contains the launcher and these instructions. Supply the executable, game files, and Streamline runtime from your own setup. The Frame-Time profile is experimental and gameplay performance depends on your system and cache state.
