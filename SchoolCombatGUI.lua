-- School Combat GUI
-- Place this LocalScript in StarterPlayerScripts

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "CombatMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(300, 390)
main.Position = UDim2.new(0.5, -150, 0.5, -195)
main.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = main

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundColor3 = Color3.fromRGB(130, 20, 35)
title.Text = "SCHOOL COMBAT"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = main

local features = {
    "Hitbox Extender",
    "Weave Glide",
    "Loop Speed",
    "Punch Speed",
    "Style Changer",
    "Crit Booster"
}

local enabled = {}

for i, name in ipairs(features) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -24, 0, 43)
    button.Position = UDim2.fromOffset(12, 55 + (i - 1) * 51)
    button.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.Gotham
    button.Text = name .. ": OFF"
    button.Parent = main

    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 7)
    buttonCorner.Parent = button

    enabled[name] = false

    button.MouseButton1Click:Connect(function()
        enabled[name] = not enabled[name]
        button.Text = name .. (enabled[name] and ": ON" or ": OFF")
        button.BackgroundColor3 = enabled[name]
            and Color3.fromRGB(150, 25, 40)
            or Color3.fromRGB(35, 35, 42)
    end)
end

-- Dragging
local UIS = game:GetService("UserInputService")
local dragging = false
local dragStart
local startPos

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
