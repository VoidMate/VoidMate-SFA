
-- VOIDMATE SFA | UI v2

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "VoidMateSFA"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local purple = Color3.fromRGB(145, 75, 255)
local dark = Color3.fromRGB(22, 18, 32)

-- Open button
local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(52, 52)
open.Position = UDim2.new(0, 18, 0.5, -26)
open.BackgroundColor3 = purple
open.Text = "V"
open.TextSize = 25
open.TextColor3 = Color3.new(1,1,1)
open.Parent = gui

Instance.new("UICorner", open).CornerRadius = UDim.new(0, 12)

-- Main window
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(280, 300)
frame.Position = UDim2.new(0.5, -140, 0.5, -150)
frame.BackgroundColor3 = dark
frame.Visible = false
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

-- Header
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -45, 0, 48)
header.BackgroundTransparency = 1
header.Text = "VOIDMATE SFA"
header.TextColor3 = purple
header.TextSize = 20
header.Parent = frame

-- Close button
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -40, 0, 6)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(65, 35, 85)
close.Parent = frame

Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

open.MouseButton1Click:Connect(function()
    frame.Visible = not frame.Visible
end)

close.MouseButton1Click:Connect(function()
    frame.Visible = false
end)

-- Menu items
local items = {
    "Main",
    "Settings",
    "Information"
}

for i, name in ipairs(items) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -24, 0, 48)
    button.Position = UDim2.fromOffset(12, 60 + (i-1)*58)
    button.BackgroundColor3 = Color3.fromRGB(55, 38, 75)
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 16
    button.Text = name
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 9)
end

print("VoidMate SFA loaded")
