
--[[
==================================================
          BLOX FRUITS MENU | NGUYENF4
                  VERSION 1.0
==================================================
          OWNER: NGUYENF4
          CUSTOM ROBLOX GUI
==================================================
]]

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "NGUYENF4_MENU"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- F4 CIRCLE BUTTON
local toggle = Instance.new("TextButton")
toggle.Name = "F4Button"
toggle.Size = UDim2.fromOffset(65, 65)
toggle.Position = UDim2.new(0, 20, 0.5, -32)
toggle.BackgroundColor3 = Color3.fromRGB(20, 25, 40)
toggle.Text = "F4"
toggle.TextColor3 = Color3.fromRGB(0, 255, 200)
toggle.TextSize = 23
toggle.Font = Enum.Font.GothamBold
toggle.Parent = gui

local circle = Instance.new("UICorner")
circle.CornerRadius = UDim.new(1, 0)
circle.Parent = toggle

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(0, 255, 200)
stroke.Thickness = 2.5
stroke.Parent = toggle

-- MAIN MENU
local menu = Instance.new("Frame")
menu.Name = "MainMenu"
menu.Size = UDim2.fromOffset(280, 310)
menu.Position = UDim2.new(0.5, -140, 0.5, -155)
menu.BackgroundColor3 = Color3.fromRGB(20, 25, 40)
menu.Visible = false
menu.Parent = gui

local menuCorner = Instance.new("UICorner")
menuCorner.CornerRadius = UDim.new(0, 12)
menuCorner.Parent = menu

local menuStroke = Instance.new("UIStroke")
menuStroke.Color = Color3.fromRGB(0, 255, 200)
menuStroke.Thickness = 2
menuStroke.Parent = menu

-- TITLE
local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 55)
title.BackgroundTransparency = 1
title.Text = "BLOX FRUITS MENU"
title.TextColor3 = Color3.fromRGB(0, 255, 200)
title.TextSize = 20
title.Font = Enum.Font.GothamBold
title.Parent = menu

-- OWNER
local owner = Instance.new("TextLabel")
owner.Size = UDim2.new(1, 0, 0, 25)
owner.Position = UDim2.fromOffset(0, 45)
owner.BackgroundTransparency = 1
owner.Text = "OWNER: NGUYENF4"
owner.TextColor3 = Color3.fromRGB(180, 180, 180)
owner.TextSize = 12
owner.Font = Enum.Font.Gotham
owner.Parent = menu

-- BUTTON CREATOR
local function createButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(0.85, 0, 0, 40)
    button.Position = UDim2.new(0.075, 0, 0, y)
    button.BackgroundColor3 = Color3.fromRGB(45, 55, 75)
    button.Text = name
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 16
    button.Font = Enum.Font.GothamBold
    button.Parent = menu

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button

    return button
end

-- MENU BUTTONS
local fruit = createButton("FRUIT", 85)
local stats = createButton("STATS", 135)
local shop = createButton("SHOP", 185)
local close = createButton("CLOSE", 245)

-- TOGGLE MENU
toggle.MouseButton1Click:Connect(function()
    menu.Visible = not menu.Visible
end)

-- CLOSE MENU
close.MouseButton1Click:Connect(function()
    menu.Visible = false
end)

-- BUTTON EVENTS
fruit.MouseButton1Click:Connect(function()
    print("NGUYENF4: FRUIT")
end)

stats.MouseButton1Click:Connect(function()
    print("NGUYENF4: STATS")
end)

shop.MouseButton1Click:Connect(function()
    print("NGUYENF4: SHOP")
end)

print("BLOX FRUITS MENU | NGUYENF4 LOADED")
