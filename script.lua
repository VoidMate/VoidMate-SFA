
-- VOIDMATE SFA V4 | DARK PURPLE EDITION
-- LocalScript for your own Roblox experience / authorized test place.
-- Demo ESP only marks objects tagged "VoidMateDemoAnimal".

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local PURPLE = Color3.fromRGB(145, 70, 255)
local DARK = Color3.fromRGB(15, 12, 24)
local PANEL = Color3.fromRGB(25, 19, 39)
local LIGHT = Color3.fromRGB(205, 175, 255)
local WHITE = Color3.fromRGB(245, 240, 255)

local espEnabled = false
local opened = false
local startedAt = os.clock()
local markers = {}

local old = playerGui:FindFirstChild("VoidMateV4")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "VoidMateV4"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local function corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = object
end

local function stroke(object, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Transparency = 0.15
    s.Parent = object
end

local function makeButton(parent, text, position, size)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = position
    b.BackgroundColor3 = PANEL
    b.Text = text
    b.TextColor3 = WHITE
    b.TextSize = 14
    b.Font = Enum.Font.GothamSemibold
    b.AutoButtonColor = false
    b.Parent = parent
    corner(b, 9)
    stroke(b, PURPLE, 1)
    return b
end

-- Floating V button
local floating = makeButton(
    gui,
    "V",
    UDim2.new(1, -62, 0, 18),
    UDim2.fromOffset(46, 46)
)
floating.BackgroundColor3 = PURPLE
floating.TextSize = 22
stroke(floating, LIGHT, 2)

-- Main window
local main = Instance.new("Frame")
main.Name = "MainWindow"
main.Size = UDim2.fromOffset(330, 390)
main.Position = UDim2.new(0.5, -165, 0.5, -195)
main.BackgroundColor3 = DARK
main.Visible = false
main.Parent = gui
corner(main, 14)
stroke(main, PURPLE, 2)

local sizeLimit = Instance.new("UISizeConstraint")
sizeLimit.MinSize = Vector2.new(270, 340)
sizeLimit.MaxSize = Vector2.new(390, 480)
sizeLimit.Parent = main

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 54)
header.BackgroundColor3 = PANEL
header.Parent = main
corner(header, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -65, 1, 0)
title.Position = UDim2.fromOffset(15, 0)
title.BackgroundTransparency = 1
title.Text = "VOIDMATE  /  SFA V4"
title.TextColor3 = LIGHT
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local close = makeButton(
    header,
    "×",
    UDim2.new(1, -43, 0, 9),
    UDim2.fromOffset(32, 32)
)
close.TextSize = 22

-- Tabs
local tabs = Instance.new("Frame")
tabs.Size = UDim2.new(1, -20, 0, 38)
tabs.Position = UDim2.fromOffset(10, 64)
tabs.BackgroundTransparency = 1
tabs.Parent = main

local tabNames = {"Main", "ESP", "Settings", "Info"}
local tabButtons = {}
local pages = {}

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -20, 1, -115)
content.Position = UDim2.fromOffset(10, 108)
content.BackgroundTransparency = 1
content.Parent = main

for i, name in ipairs(tabNames) do
    local button = makeButton(
        tabs,
        name,
        UDim2.new((i - 1) * 0.25, 2, 0, 0),
        UDim2.new(0.25, -4, 1, 0)
    )
    button.TextSize = 11
    tabButtons[name] = button

    local page = Instance.new("Frame")
    page.Name = name
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = content
    pages[name] = page
end

local function label(parent, text, y, height)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -12, 0, height or 34)
    l.Position = UDim2.fromOffset(6, y)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = WHITE
    l.TextSize = 14
    l.Font = Enum.Font.Gotham
    l.TextWrapped = true
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = parent
    return l
end

-- Main page
label(pages.Main, "Welcome to VoidMate.", 12, 30)
label(pages.Main, "Dark Purple Edition", 48, 26)
label(pages.Main, "Interface status: ONLINE", 94, 28)

local fpsLabel = label(pages.Main, "FPS: --", 145, 28)
local timerLabel = label(pages.Main, "Session: 00:00", 180, 28)

-- ESP page
label(pages.ESP, "DEMO ESP", 8, 30)
label(pages.ESP, "Marks only test objects tagged with VoidMateDemoAnimal.", 42, 58)

local espButton = makeButton(
    pages.ESP,
    "Demo Animal Markers: OFF",
    UDim2.fromOffset(5, 115),
    UDim2.new(1, -10, 0, 42)
)

-- Settings page
label(pages.Settings, "INTERFACE SETTINGS", 10, 30)
label(pages.Settings, "Drag the top bar to move the window.", 52, 45)
label(pages.Settings, "Use the V button to open or hide the menu.", 105, 45)

-- Info page
label(pages.Info, "VOIDMATE SFA V4", 10, 30)
label(pages.Info, "A custom interface for authorized Roblox projects.", 50, 55)
label(pages.Info, "Demo ESP does not reveal hidden game objects.", 112, 55)

local function showTab(name)
    for tabName, page in pairs(pages) do
        page.Visible = tabName == name
        tabButtons[tabName].BackgroundColor3 =
            tabName == name and PURPLE or PANEL
    end
end

for name, button in pairs(tabButtons) do
    button.MouseButton1Click:Connect(function()
        showTab(name)
    end)
end

showTab("Main")

-- Open / close animation
local function setOpen(value)
    opened = value

    if value then
        main.Visible = true
        main.Size = UDim2.fromOffset(300, 350)
        TweenService:Create(
            main,
            TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {Size = UDim2.fromOffset(330, 390)}
        ):Play()
    else
        local tween = TweenService:Create(
            main,
            TweenInfo.new(0.15),
            {Size = UDim2.fromOffset(300, 350)}
        )
        tween:Play()
        tween.Completed:Once(function()
            if not opened then
                main.Visible = false
            end
        end)
    end
end

floating.MouseButton1Click:Connect(function()
    setOpen(not opened)
end)

close.MouseButton1Click:Connect(function()
    setOpen(false)
end)

-- Drag window: mouse and touch
local dragging = false
local dragStart
local startPosition
local dragInput

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input == dragInput
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

-- Demo ESP: explicitly tagged test models only
local function removeMarker(model)
    local marker = markers[model]
    if marker then
        marker:Destroy()
        markers[model] = nil
    end
end

local function getTargetPart(model)
    if model:IsA("BasePart") then
        return model
    end

    if model:IsA("Model") then
        return model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
    end

    return nil
end

local function addMarker(model)
    if markers[model] then return end

    local part = getTargetPart(model)
    if not part then return end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "VoidMateDemoMarker"
    billboard.Adornee = part
    billboard.Size = UDim2.fromOffset(150, 36)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.MaxDistance = 250
    billboard.Enabled = true
    billboard.Parent = playerGui

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.fromScale(1, 1)
    textLabel.BackgroundColor3 = DARK
    textLabel.BackgroundTransparency = 0.15
    textLabel.TextColor3 = LIGHT
    textLabel.TextSize = 13
    textLabel.Font = Enum.Font.GothamBold
    textLabel.Text = model.Name
    textLabel.Parent = billboard
    corner(textLabel, 7)
    stroke(textLabel, PURPLE, 1)

    markers[model] = billboard
end

local function refreshMarkers()
    if not espEnabled then
        for model in pairs(markers) do
            removeMarker(model)
        end
        return
    end

    for _, model in ipairs(CollectionService:GetTagged("VoidMateDemoAnimal")) do
        if model:IsDescendantOf(workspace) then
            addMarker(model)
        end
    end

    for model in pairs(markers) do
        if not model:IsDescendantOf(workspace)
            or not CollectionService:HasTag(model, "VoidMateDemoAnimal") then
            removeMarker(model)
        end
    end
end

espButton.MouseButton1Click:Connect(function()
    espEnabled = not espEnabled
    espButton.Text = "Demo Animal Markers: " ..
        (espEnabled and "ON" or "OFF")
    espButton.BackgroundColor3 = espEnabled and PURPLE or PANEL
    refreshMarkers()
end)

-- FPS, session timer and marker refresh
local elapsed = 0
local frames = 0
local lastRefresh = 0

RunService.RenderStepped:Connect(function(dt)
    elapsed += dt
    frames += 1

    if elapsed >= 1 then
        fpsLabel.Text = "FPS: " .. tostring(math.floor(frames / elapsed))
        elapsed = 0
        frames = 0
    end

    local seconds = math.floor(os.clock() - startedAt)
    local minutes = math.floor(seconds / 60)
    local remaining = seconds % 60
    timerLabel.Text = string.format(
        "Session: %02d:%02d",
        minutes,
        remaining
    )

    lastRefresh += dt
    if lastRefresh >= 0.5 then
        lastRefresh = 0
        if espEnabled then
            refreshMarkers()
        end
    end

    if espEnabled then
        local character = player.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")

        if root then
            for model, marker in pairs(markers) do
                local part = getTargetPart(model)
                local textObject = marker:FindFirstChildWhichIsA("TextLabel")

                if part and textObject then
                    local distance = (root.Position - part.Position).Magnitude
                    textObject.Text = model.Name .. "  [" ..
                        tostring(math.floor(distance)) .. "m]"
                end
            end
        end
    end
end)

print("VOIDMATE SFA V4 loaded successfully.")
