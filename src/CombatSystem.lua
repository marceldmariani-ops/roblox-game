-- Combat System (Character Script)
-- M1 attacks using Mouse Click
-- Supports both PC and Mobile

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players:GetPlayerFromCharacter(script.Parent)
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- Combat Configuration
local M1_DAMAGE = 10
local M1_COOLDOWN = 0.5
local M1_RANGE = 20
local ATTACK_SPEED = 0.3 -- Animation speed

local lastM1Time = 0
local isAttacking = false

-- Get mouse for PC
local mouse = player:GetMouse()

-- Function to perform M1 attack
local function performM1Attack()
    -- Check cooldown
    if tick() - lastM1Time < M1_COOLDOWN then
        return
    end
    
    if isAttacking then
        return
    end
    
    lastM1Time = tick()
    isAttacking = true
    
    -- Create hit detection
    local hitPlayers = {}
    local attackStart = tick()
    
    -- Simple slash effect (you can replace with animation later)
    local connection
    connection = RunService.Heartbeat:Connect(function()
        if tick() - attackStart > ATTACK_SPEED then
            connection:Disconnect()
            isAttacking = false
            return
        end
        
        -- Check for nearby enemies
        local playersService = Players:GetPlayers()
        for _, otherPlayer in pairs(playersService) do
            if otherPlayer ~= player and otherPlayer.Character then
                local otherHumanoid = otherPlayer.Character:FindFirstChild("Humanoid")
                local otherRoot = otherPlayer.Character:FindFirstChild("HumanoidRootPart")
                
                if otherHumanoid and otherRoot then
                    local distance = (humanoidRootPart.Position - otherRoot.Position).Magnitude
                    
                    -- Check if in range and not already hit this attack
                    if distance < M1_RANGE and not hitPlayers[otherPlayer] then
                        hitPlayers[otherPlayer] = true
                        otherHumanoid:TakeDamage(M1_DAMAGE)
                        print(otherPlayer.Name .. " took " .. M1_DAMAGE .. " damage")
                    end
                end
            end
        end
    end)
end

-- PC Input: Mouse Click
if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) == false then
    mouse.Button1Down:Connect(function()
        if RunService:IsClient() then
            performM1Attack()
        end
    end)
end

-- Mobile Input: On-Screen Button (using UserInputService)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    -- Mobile touch input for M1
    if input.UserInputType == Enum.UserInputType.Touch then
        performM1Attack()
    end
end)

print("Combat System loaded - Click to attack (PC) or tap screen (Mobile)")