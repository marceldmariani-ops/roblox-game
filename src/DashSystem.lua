-- Dash System (Character Script)
-- Mobile-friendly dash system
-- PC: Space bar / Mobile: Two-finger tap or button

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players:GetPlayerFromCharacter(script.Parent)
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- Dash Configuration
local DASH_SPEED = 100
local DASH_DURATION = 0.5
local DASH_COOLDOWN = 1
local DASH_DISTANCE = DASH_SPEED * DASH_DURATION

local lastDashTime = 0
local isDashing = false

-- Function to perform dash
local function performDash()
    -- Check if already dashing or on cooldown
    if isDashing or tick() - lastDashTime < DASH_COOLDOWN then
        return
    end
    
    lastDashTime = tick()
    isDashing = true
    
    -- Get direction based on character facing
    local moveDirection = humanoidRootPart.CFrame.LookVector
    
    -- Create velocity for dash
    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Velocity = moveDirection * DASH_SPEED
    bodyVelocity.MaxForce = Vector3.new(100000, 0, 100000) -- Only horizontal movement
    bodyVelocity.Parent = humanoidRootPart
    
    -- Remove velocity after dash duration
    game:GetService("Debris"):AddItem(bodyVelocity, DASH_DURATION)
    
    -- Reset dash state
    task.wait(DASH_DURATION)
    isDashing = false
    
    print("Dashed!")
end

-- PC Input: Space bar
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    -- Space for dash (PC)
    if input.KeyCode == Enum.KeyCode.Space then
        performDash()
    end
end)

-- Mobile Input: Double-tap or long press
local lastTouchTime = 0
local touchCount = 0

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    -- Mobile touch - double tap for dash
    if input.UserInputType == Enum.UserInputType.Touch then
        local currentTime = tick()
        
        -- Check if double tap (within 0.3 seconds)
        if currentTime - lastTouchTime < 0.3 then
            touchCount = touchCount + 1
            if touchCount >= 2 then
                performDash()
                touchCount = 0
            end
        else
            touchCount = 1
        end
        
        lastTouchTime = currentTime
    end
end)

print("Dash System loaded - Press Space (PC) or double-tap screen (Mobile) to dash")