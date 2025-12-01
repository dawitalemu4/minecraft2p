# Minecraft Split-Screen Launcher

Automatically launch two Minecraft instances side-by-side for local split-screen multiplayer

*Note: Requires separate Minecraft accounts for each player or offline account mod*


## What This Does

This AutoHotkey script automates the setup of local split-screen Minecraft by:

1. **Launching multiple instances**: Starts two separate Minecraft profiles
2. **Removing window borders**: Strips away title bars and borders for a cleaner split-screen experience
3. **Auto-positioning windows**: Arranges both windows side-by-side to fill your screen
4. **Clean exit**: Closes all instances when you exit the script


## Use Cases

- **Local co-op**: Play modded Minecraft with a friend on the same PC
- **4K displays**: Take advantage of high-resolution monitors for comfortable split-screen gaming
- **Quick setup**: One-click launch instead of manually arranging windows every time (usable as non-steam game for pc console-like experience/controller support)


## Prerequisites

- **Windows** with **AutoHotkey v2** installed (ahk2exe if customizing script to your paths/preferences and want to run through steam)
- **CurseForge** launcher (or alternative Minecraft launcher)
- **Two separate Minecraft profiles** configured in CurseForge
- **Multiple Minecraft accounts** (one per player)


## Installation

#### 1. Download and install AutoHotkey v2

Get it from [autohotkey.com](https://www.autohotkey.com/)

#### 2. Create your Minecraft profiles in CurseForge

Set up two separate modded profiles (or vanilla) with different names

#### 3. Get your instance launch URLs (or other method of launching multiple minecraft instances)

1. Create desktop shortcuts for each profile from CurseForge
2. Right-click each shortcut → **Properties**
3. Copy the URL from the **Target** field (looks like `curseforge://launch-game?instanceId=...`)

#### 4. Configure the script

Update these values in the script:

```ahk
; First player's instance URL
Run("curseforge://launch-game?instanceId=YOUR_FIRST_INSTANCE_ID&gameId=432")

; Second player's instance URL
Run("curseforge://launch-game?instanceId=YOUR_SECOND_INSTANCE_ID&gameId=432")

; Window title prefix (default works for Forge)
WinWaitActive("Minecraft* Forge")

; Sleep duration - adjust based on your PC speed (milliseconds)
Sleep(25000)

; Screen positioning for 4K (3840 x 2160)
WinMove(0, 0, 1920, 2160)      # Left window
WinMove(1920, 0, 1920, 2160)   # Right window
```

> **Tip**: If you have a 1080p monitor, use `WinMove(0, 0, 960, 1080)` and `WinMove(960, 0, 960, 1080)`

#### 5. Adjust launch delay

The script waits 25 seconds for Minecraft to load. Modify the `Sleep()` values if your PC is faster or slower:

```ahk
Sleep(25000)  # 25 seconds - decrease for faster PCs, increase for slower ones
```

#### 6. Save and run

Save the script as `minecraft2p.ahk` and double-click to run. 

> For launching through Steam: Convert to exe, create non steam game and use converted exe as target


## Adding More Players

To add a third or fourth player, duplicate the launch section:

```ahk
Run("curseforge://launch-game?instanceId=THIRD_INSTANCE_ID&gameId=432")
WinWaitActive("Minecraft* Forge")
Sleep(25000)
WinSetTitle("Minecraft - Player3")
```

Then add corresponding window positioning in the `WinMove` section.


## Troubleshooting

**Script fails to find windows**: Increase the `Sleep()` duration to give Minecraft more time to load

**Windows positioned incorrectly**: Adjust the `WinMove()` coordinates based on your screen resolution

**CurseForge doesn't minimize**: Update the window title in `WaitForWindow("CurseForge")` to match your launcher


## License

This project is licensed under the Creative Commons Attribution-NonCommercial 4.0 International Public License.
