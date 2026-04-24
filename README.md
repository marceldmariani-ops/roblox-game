# Roblox Battlegrounds Game

Core combat mechanics for a multiplayer battlegrounds game.

## Features

- **M1 Attacks** - Click mouse to attack (PC) or tap screen (Mobile)
- **Dash Ability** - Press Space (PC) or double-tap screen (Mobile) to dash
- **Respawn System** - Players respawn 5 seconds after dying
- **Mobile Support** - Touch controls for mobile devices

## Setup Instructions

### 1. PlayerManager Script
- **Location**: ServerScriptService
- **Type**: Server Script
- **Purpose**: Manages player respawning

### 2. CombatSystem Script
- **Location**: StarterPlayer → StarterCharacterScripts
- **Type**: Local Script (Character Script)
- **Purpose**: Handles M1 attacks with mouse click

### 3. DashSystem Script
- **Location**: StarterPlayer → StarterCharacterScripts
- **Type**: Local Script (Character Script)
- **Purpose**: Handles dash ability

## Controls

### PC
- **Mouse Click** - M1 Attack (deals 10 damage)
- **Space Bar** - Dash (fast movement, 1 second cooldown)

### Mobile
- **Tap Screen** - M1 Attack (deals 10 damage)
- **Double-Tap Screen** - Dash (fast movement, 1 second cooldown)

## Configuration

You can adjust these values in the scripts:

### CombatSystem.lua
```lua
local M1_DAMAGE = 10          -- Damage per hit
local M1_COOLDOWN = 0.5       -- Time between attacks (seconds)
local M1_RANGE = 20           -- Attack range (studs)
local ATTACK_SPEED = 0.3      -- Hit detection duration
```

### DashSystem.lua
```lua
local DASH_SPEED = 100        -- How fast to dash
local DASH_DURATION = 0.5     -- How long dash lasts (seconds)
local DASH_COOLDOWN = 1       -- Time between dashes (seconds)
```

### PlayerManager.lua
```lua
local RESPAWN_DELAY = 5       -- Seconds before respawn
```

## Notes

- ✅ **Mobile Optimized** - Works on both PC and mobile
- ✅ **No Characters/Maps/Sounds** - Focus is on core mechanics only
- ✅ **Customizable** - Easy to adjust damage, cooldowns, and speeds
- ⚠️ **Requires SpawnLocation** - Make sure you have a SpawnLocation part in Workspace
- ⚠️ **Team Feature** - Need to add team damage prevention (optional)

## Next Steps for Your Team

1. Add character models
2. Create map designs
3. Add sound effects
4. Implement team system
5. Add UI/HUD
6. Add more abilities

## Troubleshooting

- **Attacks not working?** Make sure scripts are in the correct locations
- **Mobile not working?** Check that UserInputService is enabled on mobile
- **Players not respawning?** Verify PlayerManager is in ServerScriptService

Good luck with your battlegrounds game! 🎮