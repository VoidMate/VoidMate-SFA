
-- VOIDMATE SFA V3
-- Mobile UI framework for Roblox Studio

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "VoidMateSFA"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local purple = Color3.fromRGB(145, 75, 255)
local dark = Color3.fromRGB(23, 19, 34)
local panel = Color3.fromRGB(48, 36, 65)

-- Open button
local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(48, 48)
open.Position = UDim2.new(1, -62, 0, 18)
open.BackgroundColor3 = purple
open.Text = "V"
open.TextSize = 24
open.TextColor3 = Color3.new(1, 1, 1)
open.Parent = gui

Instance.new("UICorner", open).CornerRadius = UDim.new(0, 12)

-- Main window
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(290, 320)
frame.Position = UDim2.new(0.5, -145, 0.5, -160)
frame.BackgroundColor3 = dark
frame.Visible = false
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 14)

-- Header
local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -50, 0, 48)
header.Position = UDim2.fromOffset(12, 0)
header.BackgroundTransparency = 1
header.Text = "VOIDMATE SFA"
header.TextColor3 = purple
header.TextSize = 19
header.Font = Enum.Font.GothamBold
header.Parent = frame

-- Close button
local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 34)
close.Position = UDim2.new(1, -42, 0, 7)
close.BackgroundColor3 = panel
close.Text = "X"
close.TextColor3 = Color3.new(1, 1, 1)
close.Parent = frame

Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

-- Tabs
local pages = {}

local function createPage(name)
    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.new(1, -20, 1, -110)
    page.Position = UDim2.fromOffset(10, 100)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = frame
    pages[name] = page
    return page
end

local mainPage = createPage("Main")
local settingsPage = createPage("Settings")
local infoPage = createPage("Information")

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
end

local function makeTab(name, x)
    local button = Instance.new("TextButton")
    button.Size = UDim2.fromOffset(85, 36)
    button.Position = UDim2.fromOffset(x, 54)
    button.BackgroundColor3 = panel
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = name
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    button.MouseButton1Click:Connect(function()
        showPage(name)
    end)
end

makeTab("Main", 10)
makeTab("Settings", 102)
makeTab("Information", 194)

local function makeLabel(parent, text, y)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 35)
    label.Position = UDim2.fromOffset(0, y)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextSize = 15
    label.Parent = parent
end

makeLabel(mainPage, "Welcome to VoidMate SFA", 5)
makeLabel(settingsPage, "Interface settings", 5)
makeLabel(infoPage, "VoidMate SFA | Version 3", 5)

showPage("Main")

-- Open and close
open.MouseButton1Click:Connect(function()
    frame.Visible = true
    frame.BackgroundTransparency = 1

    TweenService:Create(
        frame,
        TweenInfo.new(0.2),
        {BackgroundTransparency = 0}
    ):Play()
end)

close.MouseButton1Click:Connect(function()
    frame.Visible = false
end)

-- Drag window with touch or mouse
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = frame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("VoidMate SFA V3 loaded")
