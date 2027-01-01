
--==================================================
-- BLOX FRUITS MENU | NGUYENF4
-- VERSION 3.0 RED EDITION
--==================================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

local RED = Color3.fromRGB(155, 35, 35)
local DARK = Color3.fromRGB(24, 20, 22)
local BUTTON = Color3.fromRGB(55, 35, 38)
local WHITE = Color3.fromRGB(235, 225, 225)

local gui = Instance.new("ScreenGui")
gui.Name = "NGUYENF4_MENU"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function createButton(parent, name, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.85, 0, 0, 42)
    b.Position = UDim2.new(0.075, 0, 0, y)
    b.BackgroundColor3 = BUTTON
    b.Text = name
    b.TextColor3 = WHITE
    b.TextSize = 15
    b.Font = Enum.Font.GothamBold
    b.Parent = parent
    corner(b, 9)
    return b
end

local function createPanel(name, size, position)
    local f = Instance.new("Frame")
    f.Name = name
    f.Size = size
    f.Position = position
    f.BackgroundColor3 = DARK
    f.Visible = false
    f.Parent = gui
    corner(f, 14)

    local stroke = Instance.new("UIStroke")
    stroke.Color = RED
    stroke.Thickness = 2
    stroke.Parent = f

    return f
end

-- F4 CIRCLE BUTTON

local toggle = Instance.new("TextButton")
toggle.Name = "F4Button"
toggle.Size = UDim2.fromOffset(48, 48)
toggle.Position = UDim2.new(0, 20, 0.5, -24)
toggle.BackgroundColor3 = DARK
toggle.Text = "F4"
toggle.TextColor3 = Color3.fromRGB(210, 105, 105)
toggle.TextSize = 15
toggle.Font = Enum.Font.GothamBold
toggle.Parent = gui
corner(toggle, 100)

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Color = RED
toggleStroke.Thickness = 1.5
toggleStroke.Parent = toggle

-- DRAG F4 BUTTON (MOUSE + TOUCH)

local dragging = false
local dragInput
local dragStart
local startPosition
local moved = false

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

UserInputService.InputChanged:Connect(function(input)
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

UserInputService.InputEnded:Connect(function(input)
    if input == dragInput then
        dragging = false
    end
end)

-- MAIN MENU

local menu = createPanel(
    "MainMenu",
    UDim2.fromOffset(280, 350),
    UDim2.new(0.5, -140, 0.5, -175)
)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "BLOX FRUITS MENU"
title.TextColor3 = Color3.fromRGB(205, 75, 75)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = menu

local owner = Instance.new("TextLabel")
owner.Size = UDim2.new(1, 0, 0, 25)
owner.Position = UDim2.fromOffset(0, 45)
owner.BackgroundTransparency = 1
owner.Text = "OWNER: NGUYENF4"
owner.TextColor3 = WHITE
owner.TextSize = 12
owner.Parent = menu

local fruit = createButton(menu, "FRUIT", 85)
local stats = createButton(menu, "CHỈ SỐ", 135)
local shop = createButton(menu, "CỬA HÀNG", 185)
local setting = createButton(menu, "⚙ SETTINGS", 235)
local close = createButton(menu, "CLOSE", 290)

-- SETTINGS

local settings = createPanel(
    "Settings",
    UDim2.fromOffset(280, 300),
    UDim2.new(0.5, -140, 0.5, -150)
)

local stitle = Instance.new("TextLabel")
stitle.Size = UDim2.new(1, 0, 0, 50)
stitle.BackgroundTransparency = 1
stitle.Text = "SETTINGS"
stitle.TextColor3 = Color3.fromRGB(205, 75, 75)
stitle.TextSize = 22
stitle.Font = Enum.Font.GothamBold
stitle.Parent = settings

local fps = createButton(settings, "FPS BOOST", 65)
local marine = createButton(settings, "HAI QUAN", 120)
local pirate = createButton(settings, "HAI TAC", 175)
local back = createButton(settings, "BACK", 235)

-- OPEN / CLOSE

toggle.Activated:Connect(function()
    if moved then
        moved = false
        return
    end

    menu.Visible = not menu.Visible
    settings.Visible = false
end)

setting.Activated:Connect(function()
    menu.Visible = false
    settings.Visible = true
end)

close.Activated:Connect(function()
    menu.Visible = false
    settings.Visible = false
end)

back.Activated:Connect(function()
    settings.Visible = false
    menu.Visible = true
end)

-- FEATURE PLACEHOLDERS

fps.Activated:Connect(function()
    print("NGUYENF4: FPS BOOST")
end)

marine.Activated:Connect(function()
    print("NGUYENF4: MARINE")
end)

pirate.Activated:Connect(function()
    print("NGUYENF4: PIRATE")
end)

fruit.Activated:Connect(function()
    print("NGUYENF4: FRUIT")
end)

stats.Activated:Connect(function()
    print("NGUYENF4: STATS")
end)

shop.Activated:Connect(function()
    print("NGUYENF4: SHOP")
end)

print("NGUYENF4 V3.0 RED EDITION LOADED")
