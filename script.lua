
--[[
    VOIDMATE SFA V5
    NEON DASHBOARD
    LocalScript for your own Roblox experience.

    Demo ESP only displays objects explicitly tagged:
    "VoidMateDemoAnimal"
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local C = {
    Background = Color3.fromRGB(13, 10, 21),
    Panel = Color3.fromRGB(25, 19, 39),
    PanelLight = Color3.fromRGB(37, 27, 55),
    Purple = Color3.fromRGB(145, 75, 255),
    Neon = Color3.fromRGB(190, 130, 255),
    White = Color3.fromRGB(245, 240, 255),
    Muted = Color3.fromRGB(160, 145, 180),
    Green = Color3.fromRGB(100, 230, 160)
}

local sessionStart = os.clock()
local espEnabled = false
local menuOpen = false
local markers = {}

local oldGui = PlayerGui:FindFirstChild("VoidMateV5")
if oldGui then
    oldGui:Destroy()
end

local function create(class, properties, parent)
    local object = Instance.new(class)

    for key, value in pairs(properties) do
        object[key] = value
    end

    object.Parent = parent
    return object
end

local function round(object, radius)
    create("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, object)
end

local function outline(object, color, thickness)
    create("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = 0.2
    }, object)
end

local function tween(object, duration, properties)
    TweenService:Create(
        object,
        TweenInfo.new(duration, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        properties
    ):Play()
end

local gui = create("ScreenGui", {
    Name = "VoidMateV5",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PlayerGui)

-- Floating icon

local floating = create("TextButton", {
    Name = "FloatingButton",
    Size = UDim2.fromOffset(48, 48),
    Position = UDim2.new(1, -64, 0, 18),
    BackgroundColor3 = C.Purple,
    Text = "V",
    TextColor3 = C.White,
    TextSize = 23,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = false
}, gui)

round(floating, 13)
outline(floating, C.Neon, 2)

-- Main window

local main = create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(340, 420),
    Position = UDim2.new(0.5, -170, 0.5, -210),
    BackgroundColor3 = C.Background,
    Visible = false
}, gui)

round(main, 16)
outline(main, C.Purple, 2)

create("UISizeConstraint", {
    MinSize = Vector2.new(270, 350),
    MaxSize = Vector2.new(400, 500)
}, main)

-- Header

local header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 58),
    BackgroundColor3 = C.Panel
}, main)

round(header, 16)

local heading = create("TextLabel", {
    Size = UDim2.new(1, -65, 1, 0),
    Position = UDim2.fromOffset(16, 0),
    BackgroundTransparency = 1,
    Text = "VOIDMATE  V5",
    TextColor3 = C.Neon,
    TextSize = 17,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

local close = create("TextButton", {
    Size = UDim2.fromOffset(34, 34),
    Position = UDim2.new(1, -44, 0, 12),
    BackgroundColor3 = C.PanelLight,
    Text = "×",
    TextColor3 = C.White,
    TextSize = 23,
    Font = Enum.Font.GothamBold,
    AutoButtonColor = false
}, header)

round(close, 9)

-- Navigation

local nav = create("Frame", {
    Size = UDim2.new(1, -20, 0, 38),
    Position = UDim2.fromOffset(10, 68),
    BackgroundTransparency = 1
}, main)

local pageNames = {"Dashboard", "ESP", "Settings", "Info"}
local pages = {}
local navButtons = {}

local content = create("Frame", {
    Size = UDim2.new(1, -20, 1, -120),
    Position = UDim2.fromOffset(10, 112),
    BackgroundTransparency = 1
}, main)

for i, name in ipairs(pageNames) do
    local button = create("TextButton", {
        Size = UDim2.new(0.25, -4, 1, 0),
        Position = UDim2.new((i - 1) * 0.25, 2, 0, 0),
        BackgroundColor3 = C.Panel,
        Text = name,
        TextColor3 = C.White,
        TextSize = 10,
        Font = Enum.Font.GothamSemibold,
        AutoButtonColor = false
    }, nav)

    round(button, 8)
    navButtons[name] = button

    local page = create("Frame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false
    }, content)

    pages[name] = page
end

local function makeLabel(parent, text, y, height, color, textSize)
    return create("TextLabel", {
        Size = UDim2.new(1, -12, 0, height),
        Position = UDim2.fromOffset(6, y),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or C.White,
        TextSize = textSize or 14,
        Font = Enum.Font.Gotham,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

local function makeCard(parent, y, height)
    local card = create("Frame", {
        Size = UDim2.new(1, -8, 0, height),
        Position = UDim2.fromOffset(4, y),
        BackgroundColor3 = C.Panel
    }, parent)

    round(card, 11)
    outline(card, C.PanelLight, 1)

    return card
end

-- Dashboard

makeLabel(
    pages.Dashboard,
    "CONTROL CENTER",
    8,
    27,
    C.Neon,
    16
)

local fpsCard = makeCard(pages.Dashboard, 48, 72)

makeLabel(fpsCard, "PERFORMANCE", 8, 20, C.Muted, 10)

local fpsValue = makeLabel(
    fpsCard,
    "-- FPS",
    29,
    30,
    C.White,
    20
)

local timeCard = makeCard(pages.Dashboard, 132, 72)

makeLabel(timeCard, "SESSION TIME", 8, 20, C.Muted, 10)

local timeValue = makeLabel(
    timeCard,
    "00:00",
    29,
    30,
    C.White,
    20
)

local statusCard = makeCard(pages.Dashboard, 216, 55)

makeLabel(
    statusCard,
    "●  INTERFACE ONLINE",
    12,
    30,
    C.Green,
    13
)

makeLabel(
    pages.Dashboard,
    "NEON PURPLE EDITION",
    286,
    25,
    C.Muted,
    10
)

-- Animated toggle component

local function makeToggle(parent, text, y, callback)
    local card = makeCard(parent, y, 55)

    makeLabel(card, text, 12, 30, C.White, 13)

    local switch = create("TextButton", {
        Size = UDim2.fromOffset(48, 26),
        Position = UDim2.new(1, -59, 0.5, -13),
        BackgroundColor3 = C.PanelLight,
        Text = "",
        AutoButtonColor = false
    }, card)

    round(switch, 20)

    local knob = create("Frame", {
        Size = UDim2.fromOffset(20, 20),
        Position = UDim2.fromOffset(3, 3),
        BackgroundColor3 = C.White
    }, switch)

    round(knob, 20)

    local enabled = false

    local function update(value)
        enabled = value

        tween(switch, 0.18, {
            BackgroundColor3 = enabled and C.Purple or C.PanelLight
        })

        tween(knob, 0.18, {
            Position = enabled
                and UDim2.fromOffset(25, 3)
                or UDim2.fromOffset(3, 3)
        })

        callback(enabled)
    end

    switch.MouseButton1Click:Connect(function()
        update(not enabled)
    end)

    return {
        Set = update,
        Get = function()
            return enabled
        end
    }
end

-- ESP page

makeLabel(
    pages.ESP,
    "DEMO ESP",
    8,
    28,
    C.Neon,
    16
)

makeLabel(
    pages.ESP,
    "Test objects only. Use the tag VoidMateDemoAnimal.",
    42,
    48,
    C.Muted,
    11
)

-- Settings page

makeLabel(
    pages.Settings,
    "INTERFACE SETTINGS",
    8,
    28,
    C.Neon,
    15
)

makeLabel(
    pages.Settings,
    "Move the menu by dragging the top bar.",
    48,
    42,
    C.White,
    12
)

makeLabel(
    pages.Settings,
    "Tap the V icon to open or close the interface.",
    98,
    45,
    C.White,
    12
)

-- Info page

makeLabel(
    pages.Info,
    "VOIDMATE SFA V5",
    8,
    30,
    C.Neon,
    16
)

makeLabel(
    pages.Info,
    "NEON DASHBOARD EDITION",
    44,
    28,
    C.White,
    12
)

makeLabel(
    pages.Info,
    "Designed for authorized Roblox projects and test environments.",
    85,
    65,
    C.Muted,
    12
)

makeLabel(
    pages.Info,
    "Demo ESP does not detect hidden objects in public games.",
    158,
    65,
    C.Muted,
    12
)

local function selectPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name

        tween(navButtons[pageName], 0.15, {
            BackgroundColor3 = pageName == name
                and C.Purple
                or C.Panel
        })
    end
end

for name, button in pairs(navButtons) do
    button.MouseButton1Click:Connect(function()
        selectPage(name)
    end)
end

selectPage("Dashboard")

-- Demo ESP

local function getPart(object)
    if object:IsA("BasePart") then
        return object
    end

    if object:IsA("Model") then
        return object.PrimaryPart
            or object:FindFirstChildWhichIsA("BasePart", true)
    end

    return nil
end

local function removeMarker(object)
    if markers[object] then
        markers[object]:Destroy()
        markers[object] = nil
    end
end

local function addMarker(object)
    if markers[object] then return end

    local part = getPart(object)
    if not part then return end

    local billboard = create("BillboardGui", {
        Name = "VoidMateDemoMarker",
        Adornee = part,
        Size = UDim2.fromOffset(155, 34),
        StudsOffset = Vector3.new(0, 3, 0),
        AlwaysOnTop = true,
        MaxDistance = 250
    }, PlayerGui)

    local text = create("TextLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = C.Background,
        BackgroundTransparency = 0.1,
        TextColor3 = C.Neon,
        TextSize = 12,
        Font = Enum.Font.GothamBold,
        Text = object.Name
    }, billboard)

    round(text, 8)
    outline(text, C.Purple, 1)

    markers[object] = billboard
end

local function refreshMarkers()
    if not espEnabled then
        for object in pairs(markers) do
            removeMarker(object)
        end
        return
    end

    for _, object in ipairs(
        CollectionService:GetTagged("VoidMateDemoAnimal")
    ) do
        if object:IsDescendantOf(workspace) then
            addMarker(object)
        end
    end

    for object in pairs(markers) do
        if not object:IsDescendantOf(workspace)
            or not CollectionService:HasTag(
                object,
                "VoidMateDemoAnimal"
            ) then
            removeMarker(object)
        end
    end
end

local espToggle = makeToggle(
    pages.ESP,
    "Demo Animal Markers",
    105,
    function(enabled)
        espEnabled = enabled
        refreshMarkers()
    end
)

-- Menu animations

local function setMenu(value)
    menuOpen = value

    if value then
        main.Visible = true
        main.Size = UDim2.fromOffset(310, 390)

        tween(main, 0.22, {
            Size = UDim2.fromOffset(340, 420)
        })
    else
        tween(main, 0.16, {
            Size = UDim2.fromOffset(310, 390)
        })

        task.delay(0.17, function()
            if not menuOpen then
                main.Visible = false
            end
        end)
    end
end

floating.MouseButton1Click:Connect(function()
    setMenu(not menuOpen)
end)

close.MouseButton1Click:Connect(function()
    setMenu(false)
end)

-- Mobile and mouse dragging

local dragging = false
local dragStart
local startPosition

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

UserInputService.InputChanged:Connect(function(input)
    if not dragging then return end

    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

        local delta = input.Position - dragStart

        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

-- Performance and session timer

local frameCount = 0
local elapsed = 0
local refreshElapsed = 0

RunService.RenderStepped:Connect(function(dt)
    frameCount += 1
    elapsed += dt
    refreshElapsed += dt

    if elapsed >= 1 then
        fpsValue.Text = tostring(
            math.floor(frameCount / elapsed)
        ) .. " FPS"

        frameCount = 0
        elapsed = 0
    end

    local seconds = math.floor(os.clock() - sessionStart)
    local minutes = math.floor(seconds / 60)
    local remaining = seconds % 60

    timeValue.Text = string.format(
        "%02d:%02d",
        minutes,
        remaining
    )

    if refreshElapsed >= 0.5 then
        refreshElapsed = 0

        if espEnabled then
            refreshMarkers()
        end
    end

    if espEnabled then
        local character = Player.Character
        local root = character
            and character:FindFirstChild("HumanoidRootPart")

        if root then
            for object, marker in pairs(markers) do
                local part = getPart(object)
                local text = marker:FindFirstChildWhichIsA("TextLabel")

                if part and text then
                    local distance = (
                        root.Position - part.Position
                    ).Magnitude

                    text.Text = object.Name .. " [" ..
                        math.floor(distance) .. "m]"
                end
            end
        end
    end
end)

print("VOIDMATE SFA V5 - NEON DASHBOARD loaded.")
