
-- VoidMate SFA
-- Interface foundation

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "VoidMateSFA"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- Open button
local openButton = Instance.new("TextButton")
openButton.Name = "OpenMenu"
openButton.Size = UDim2.fromOffset(52, 52)
openButton.Position = UDim2.new(0, 20, 0.5, -26)
openButton.BackgroundColor3 = Color3.fromRGB(130, 65, 220)
openButton.Text = "V"
openButton.TextColor3 = Color3.new(1, 1, 1)
openButton.TextSize = 25
openButton.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = openButton

-- Main menu
local menu = Instance.new("Frame")
menu.Size = UDim2.fromOffset(260, 220)
menu.Position = UDim2.new(0.5, -130, 0.5, -110)
menu.BackgroundColor3 = Color3.fromRGB(25, 20, 35)
menu.Visible = false
menu.Parent = gui

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 12)
menuCorner.Parent = menu

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "VOIDMATE SFA"
title.TextColor3 = Color3.fromRGB(190, 130, 255)
title.TextSize = 20
title.Parent = menu

openButton.MouseButton1Click:Connect(function()
    menu.Visible = not menu.Visible
end)

local function addButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -20, 0, 38)
    button.Position = UDim2.fromOffset(10, y)
    button.BackgroundColor3 = Color3.fromRGB(75, 45, 105)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name .. ": OFF"
    button.Parent = menu

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = name .. (enabled and ": ON" or ": OFF")
    end)
end

addButton("Auto Farm", 55)
addButton("Power", 100)
addButton("ESP", 145)
