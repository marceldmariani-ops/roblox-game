-- Player Manager (Server Script in ServerScriptService)
-- Handles respawning players

local Players = game:GetService("Players")
local RESPAWN_DELAY = 5 -- seconds

-- Function to respawn a player
local function respawnPlayer(player)
    if not player.Character then
        -- Wait for character to load
        player.CharacterAdded:Wait()
    end
    
    local character = player.Character
    local humanoid = character:WaitForChild("Humanoid")
    
    -- When player dies
    humanoid.Died:Connect(function()
        print(player.Name .. " died. Respawning in " .. RESPAWN_DELAY .. " seconds...")
        
        -- Wait before respawning
        task.wait(RESPAWN_DELAY)
        
        -- Respawn player
        player:LoadCharacter()
    end)
end

-- Handle new players
Players.PlayerAdded:Connect(function(player)
    print(player.Name .. " joined the game")
    
    -- Respawn when character loads
    player.CharacterAdded:Connect(function()
        print(player.Name .. " character loaded")
        respawnPlayer(player)
    end)
end)

-- Handle existing players on game start
for _, player in pairs(Players:GetPlayers()) do
    respawnPlayer(player)
end

print("Player Manager loaded")