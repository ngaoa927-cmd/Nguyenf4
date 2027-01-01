
--==================================================
-- NGUYENF4 V4.0
-- LUXURY BLACK & GOLD DASHBOARD
-- UI REDESIGN
--==================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer

local GOLD = Color3.fromRGB(205, 174, 105)
local GOLD_LIGHT = Color3.fromRGB(235, 211, 155)
local BG = Color3.fromRGB(10, 10, 13)
local PANEL = Color3.fromRGB(19, 19, 23)
local CARD = Color3.fromRGB(27, 27, 32)
local WHITE = Color3.fromRGB(235, 235, 235)
local MUTED = Color3.fromRGB(145, 145, 150)

local LOGO = "rbxassetid://YOUR_IMAGE_ID"

local old = player.PlayerGui:FindFirstChild("NGUYENF4_MENU")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "NGUYENF4_MENU"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = player.PlayerGui

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Transparency = 0.25
    s.Parent = obj
end

local function label(parent, text, size, position, fontSize, color)
    local t = Instance.new("TextLabel")
    t.BackgroundTransparency = 1
    t.Size = size
    t.Position = position
    t.Text = text
    t.TextColor3 = color or WHITE
    t.TextSize = fontSize or 14
    t.Font = Enum.Font.GothamBold
    t.TextXAlignment = Enum.TextXAlignment.Left
    t.Parent = parent
    return t
end

local function button(parent, text, position, size)
    local b = Instance.new("TextButton")
    b.Size = size or UDim2.new(1, -20, 0, 38)
    b.Position = position
    b.BackgroundColor3 = CARD
    b.Text = text
    b.TextColor3 = WHITE
    b.TextSize = 13
    b.Font = Enum.Font.GothamBold
    b.AutoButtonColor = true
    b.Parent = parent
    corner(b, 9)
    return b
end

-- FLOATING LOGO BUTTON

local toggle = Instance.new("ImageButton")
toggle.Name = "NGUYENF4_LOGO"
toggle.Size = UDim2.fromOffset(68, 68)
toggle.Position = UDim2.new(0, 18, 0.5, -34)
toggle.BackgroundColor3 = BG
toggle.Image = LOGO
toggle.ScaleType = Enum.ScaleType.Fit
toggle.Parent = gui
corner(toggle, 100)
stroke(toggle, GOLD, 2)

-- DRAG LOGO

local dragging = false
local dragStart
local startPosition
local moved = false
local dragInput

toggle.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        moved = false
        dragStart = input.Position
        startPosition = toggle.Position
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart

        if math.abs(delta.X) > 5 or math.abs(delta.Y) > 5 then
            moved = true
        end

        toggle.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input == dragInput then
        dragging = false
    end
end)

-- MAIN DASHBOARD

local main = Instance.new("Frame")
main.Name = "Dashboard"
main.Size = UDim2.new(0.9, 0, 0.78, 0)
main.Position = UDim2.new(0.5, 0, 0.5, 0)
main.AnchorPoint = Vector2.new(0.5, 0.5)
main.BackgroundColor3 = BG
main.Visible = false
main.Parent = gui
corner(main, 20)
stroke(main, GOLD, 1.5)

local mainSize = Instance.new("UISizeConstraint")
mainSize.MinSize = Vector2.new(320, 330)
mainSize.MaxSize = Vector2.new(850, 560)
mainSize.Parent = main

-- SIDEBAR

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0.27, 0, 1, 0)
sidebar.BackgroundColor3 = Color3.fromRGB(5, 5, 7)
sidebar.Parent = main
corner(sidebar, 18)

local brand = label(
    sidebar,
    "NGUYENF4",
    UDim2.new(1, -20, 0, 35),
    UDim2.fromOffset(15, 18),
    19,
    GOLD_LIGHT
)

label(
    sidebar,
    "CONTROL CENTER",
    UDim2.new(1, -20, 0, 20),
    UDim2.fromOffset(16, 51),
    9,
    MUTED
)

local sideLine = Instance.new("Frame")
sideLine.Size = UDim2.new(1, -25, 0, 1)
sideLine.Position = UDim2.fromOffset(12, 83)
sideLine.BackgroundColor3 = GOLD
sideLine.BackgroundTransparency = 0.65
sideLine.Parent = sidebar

local pages = {}

local function sideButton(name, y)
    local b = button(
        sidebar,
        name,
        UDim2.fromOffset(10, y),
        UDim2.new(1, -20, 0, 38)
    )
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextColor3 = GOLD_LIGHT
    b.TextSize = 12
    return b
end

local homeBtn = sideButton("⌂   TRANG CHỦ", 100)
local fruitBtn = sideButton("✦   FRUIT", 147)
local statsBtn = sideButton("◈   CHỈ SỐ", 194)
local shopBtn = sideButton("▣   CỬA HÀNG", 241)
local settingsBtn = sideButton("⚙   SETTINGS", 288)

local owner = label(
    sidebar,
    "OWNER: NGUYENF4",
    UDim2.new(1, -20, 0, 25),
    UDim2.new(0, 14, 1, -38),
    9,
    GOLD
)

-- CONTENT AREA

local content = Instance.new("Frame")
content.Size = UDim2.new(0.73, -10, 1, -15)
content.Position = UDim2.new(0.27, 5, 0, 8)
content.BackgroundTransparency = 1
content.Parent = main

local top = Instance.new("Frame")
top.Size = UDim2.new(1, -10, 0, 55)
top.BackgroundColor3 = PANEL
top.Parent = content
corner(top, 12)

label(
    top,
    "NGUYENF4 DASHBOARD",
    UDim2.new(0.7, 0, 1, 0),
    UDim2.fromOffset(15, 0),
    16,
    GOLD_LIGHT
)

local close = button(
    top,
    "✕",
    UDim2.new(1, -45, 0, 9),
    UDim2.fromOffset(35, 35)
)
close.TextColor3 = GOLD

-- PAGE CONTAINER

local pageArea = Instance.new("Frame")
pageArea.Size = UDim2.new(1, -10, 1, -65)
pageArea.Position = UDim2.fromOffset(0, 65)
pageArea.BackgroundTransparency = 1
pageArea.Parent = content

local function newPage(name)
    local p = Instance.new("Frame")
    p.Name = name
    p.Size = UDim2.fromScale(1, 1)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.Parent = pageArea
    pages[name] = p
    return p
end

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
end

-- HOME PAGE

local home = newPage("Home")

local profile = Instance.new("Frame")
profile.Size = UDim2.new(0.37, -5, 0, 235)
profile.BackgroundColor3 = PANEL
profile.Parent = home
corner(profile, 14)
stroke(profile, GOLD, 1)

local avatar = Instance.new("ImageLabel")
avatar.Size = UDim2.fromOffset(85, 85)
avatar.Position = UDim2.new(0.5, -42, 0, 20)
avatar.BackgroundColor3 = CARD
avatar.Image = LOGO
avatar.Parent = profile
corner(avatar, 100)
stroke(avatar, GOLD, 2)

local username = label(
    profile,
    "NGUYENF4",
    UDim2.new(1, -10, 0, 30),
    UDim2.fromOffset(8, 118),
    16,
    GOLD_LIGHT
)
username.TextXAlignment = Enum.TextXAlignment.Center

local status = label(
    profile,
    "●  ONLINE",
    UDim2.new(1, -10, 0, 25),
    UDim2.fromOffset(8, 150),
    11,
    Color3.fromRGB(110, 200, 130)
)
status.TextXAlignment = Enum.TextXAlignment.Center

local profileInfo = label(
    profile,
    "OWNER  •  NGUYENF4",
    UDim2.new(1, -10, 0, 25),
    UDim2.fromOffset(8, 185),
    9,
    MUTED
)
profileInfo.TextXAlignment = Enum.TextXAlignment.Center

-- WELCOME CARD

local welcome = Instance.new("Frame")
welcome.Size = UDim2.new(0.63, -5, 0, 145)
welcome.Position = UDim2.new(0.37, 10, 0, 0)
welcome.BackgroundColor3 = CARD
welcome.Parent = home
corner(welcome, 14)
stroke(welcome, GOLD, 1)

label(
    welcome,
    "WELCOME TO",
    UDim2.new(1, -20, 0, 25),
    UDim2.fromOffset(15, 18),
    11,
    MUTED
)

label(
    welcome,
    "NGUYENF4",
    UDim2.new(1, -20, 0, 40),
    UDim2.fromOffset(15, 43),
    25,
    GOLD_LIGHT
)

label(
    welcome,
    "LUXURY CONTROL PANEL",
    UDim2.new(1, -20, 0, 25),
    UDim2.fromOffset(15, 88),
    10,
    WHITE
)

-- INFORMATION CARDS

local function infoCard(name, value, x)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(0.31, -5, 0, 82)
    card.Position = UDim2.new(x, 0, 0, 155)
    card.BackgroundColor3 = PANEL
    card.Parent = home
    corner(card, 12)
    stroke(card, GOLD, 1)

    label(
        card,
        name,
        UDim2.new(1, -12, 0, 22),
        UDim2.fromOffset(10, 8),
        10,
        MUTED
    )

    label(
        card,
        value,
        UDim2.new(1, -12, 0, 30),
        UDim2.fromOffset(10, 35),
        18,
        GOLD_LIGHT
    )
end

infoCard("PLAYER", tostring(#Players:GetPlayers()), 0)
infoCard("PING", "--", 0.345)
infoCard("FPS", "--", 0.69)

-- SETTINGS PAGE

local settings = newPage("Settings")

label(
    settings,
    "SETTINGS",
    UDim2.new(1, -20, 0, 40),
    UDim2.fromOffset(5, 5),
    23,
    GOLD_LIGHT
)

local fps = button(
    settings,
    "FPS BOOST",
    UDim2.fromOffset(5, 60),
    UDim2.new(1, -15, 0, 45)
)

local marine = button(
    settings,
    "HAI QUAN",
    UDim2.fromOffset(5, 115),
    UDim2.new(1, -15, 0, 45)
)

local pirate = button(
    settings,
    "HAI TAC",
    UDim2.fromOffset(5, 170),
    UDim2.new(1, -15, 0, 45)
)

-- OTHER PAGES

local fruit = newPage("Fruit")
label(fruit, "FRUIT", UDim2.new(1, -20, 0, 40),
    UDim2.fromOffset(5, 5), 22, GOLD_LIGHT)

local stats = newPage("Stats")
label(stats, "CHI SO", UDim2.new(1, -20, 0, 40),
    UDim2.fromOffset(5, 5), 22, GOLD_LIGHT)

local shop = newPage("Shop")
label(shop, "CUA HANG", UDim2.new(1, -20, 0, 40),
    UDim2.fromOffset(5, 5), 22, GOLD_LIGHT)

-- NAVIGATION

homeBtn.Activated:Connect(function()
    showPage("Home")
end)

fruitBtn.Activated:Connect(function()
    showPage("Fruit")
    print("NGUYENF4: FRUIT")
end)

statsBtn.Activated:Connect(function()
    showPage("Stats")
    print("NGUYENF4: STATS")
end)

shopBtn.Activated:Connect(function()
    showPage("Shop")
    print("NGUYENF4: SHOP")
end)

settingsBtn.Activated:Connect(function()
    showPage("Settings")
end)

-- BUTTON EVENTS

fps.Activated:Connect(function()
    print("NGUYENF4: FPS BOOST")
end)

marine.Activated:Connect(function()
    print("NGUYENF4: MARINE")
end)

pirate.Activated:Connect(function()
    print("NGUYENF4: PIRATE")
end)

-- OPEN / CLOSE

toggle.Activated:Connect(function()
    if moved then
        moved = false
        return
    end

    main.Visible = not main.Visible
    if main.Visible then
        showPage("Home")
    end
end)

close.Activated:Connect(function()
    main.Visible = false
end)

showPage("Home")

print("NGUYENF4 V4.0 LOADED")
