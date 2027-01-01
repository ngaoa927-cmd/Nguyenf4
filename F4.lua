--========================================================
-- NGUYENF4 V5.1 | BLACK GLASS + LIVE DASHBOARD
-- UI / READ-ONLY CLIENT DISPLAY
--========================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- CONFIG
local LOGO_ID = "rbxassetid://YOUR_IMAGE_ID"

local C = {
    Background = Color3.fromRGB(12, 12, 15),
    Sidebar = Color3.fromRGB(9, 9, 12),
    Panel = Color3.fromRGB(25, 25, 29),
    Card = Color3.fromRGB(34, 34, 39),
    Gold = Color3.fromRGB(205, 174, 105),
    White = Color3.fromRGB(240, 240, 240),
    Gray = Color3.fromRGB(155, 155, 160),
    Green = Color3.fromRGB(90, 190, 115)
}

local old = PlayerGui:FindFirstChild("NGUYENF4_V5")
if old then old:Destroy() end

local Gui = Instance.new("ScreenGui")
Gui.Name = "NGUYENF4_V5"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 20
Gui.Parent = PlayerGui

-- HELPERS

local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function Stroke(obj, color, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Transparency = transparency or 0.5
    s.Thickness = 1
    s.Parent = obj
end

local function New(class, parent, props)
    local obj = Instance.new(class)
    for k, v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Text(parent, value, size, pos, fontSize, color)
    return New("TextLabel", parent, {
        BackgroundTransparency = 1,
        Size = size,
        Position = pos,
        Text = value,
        TextColor3 = color or C.White,
        TextSize = fontSize or 13,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center
    })
end

local function MakeButton(parent, value, pos, size)
    local b = New("TextButton", parent, {
        Size = size,
        Position = pos,
        BackgroundColor3 = C.Card,
        Text = value,
        TextColor3 = C.White,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        AutoButtonColor = false
    })
    Corner(b, 9)

    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(48, 45, 42)
        }):Play()
    end)

    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), {
            BackgroundColor3 = C.Card
        }):Play()
    end)

    return b
end

-- FLOATING LOGO

local LogoButton = New("ImageButton", Gui, {
    Name = "NGUYENF4_LOGO",
    Size = UDim2.fromOffset(62, 62),
    Position = UDim2.new(0, 18, 0.5, -31),
    BackgroundColor3 = C.Background,
    Image = LOGO_ID,
    ScaleType = Enum.ScaleType.Fit
})
Corner(LogoButton, 100)
Stroke(LogoButton, C.Gold, 0.1)

-- DASHBOARD

local Main = New("Frame", Gui, {
    Name = "Dashboard",
    Size = UDim2.new(0.94, 0, 0.82, 0),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = C.Background,
    BackgroundTransparency = 0.08,
    Visible = false
})
Corner(Main, 17)
Stroke(Main, C.Gold, 0.5)

New("UISizeConstraint", Main, {
    MinSize = Vector2.new(310, 330),
    MaxSize = Vector2.new(1050, 680)
})

-- SIDEBAR

local Sidebar = New("Frame", Main, {
    Size = UDim2.new(0.25, 0, 1, 0),
    BackgroundColor3 = C.Sidebar,
    BackgroundTransparency = 0.05
})
Corner(Sidebar, 16)

New("ImageLabel", Sidebar, {
    Size = UDim2.fromOffset(36, 36),
    Position = UDim2.fromOffset(12, 12),
    BackgroundTransparency = 1,
    Image = LOGO_ID,
    ScaleType = Enum.ScaleType.Fit
})

Text(Sidebar, "NGUYENF4", UDim2.new(1, -60, 0, 22),
    UDim2.fromOffset(55, 12), 14, C.Gold)

Text(Sidebar, "CONTROL CENTER", UDim2.new(1, -60, 0, 18),
    UDim2.fromOffset(55, 32), 8, C.Gray)

New("Frame", Sidebar, {
    Size = UDim2.new(1, -20, 0, 1),
    Position = UDim2.fromOffset(10, 59),
    BackgroundColor3 = C.Gold,
    BackgroundTransparency = 0.7
})

local NavScroll = New("ScrollingFrame", Sidebar, {
    Size = UDim2.new(1, -10, 1, -105),
    Position = UDim2.fromOffset(5, 67),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 2,
    ScrollBarImageColor3 = C.Gold,
    CanvasSize = UDim2.new()
})

local NavLayout = New("UIListLayout", NavScroll, {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder
})

local navItems = {
    {"鈱�", "Trang ch峄�"},
    {"鈼�", "Discord"},
    {"鈻�", "M谩y ch峄�"},
    {"鈻�", "C峄璦 h脿ng"},
    {"鈫�", "C脿y c岷"},
    {"鈫�", "膼峄昳 m谩y ch峄� c脿y"},
    {"鈼�", "Priority"},
    {"猬�", "T峄� 膽峄檔g c岷 膽峄� 3000"},
    {"鈿�", "Combat Settings"},
    {"鈼�", "Gom qu谩i"},
    {"鈿�", "Settings"},
    {"鈸�", "Gi峄沬 thi峄噓"}
}

local Pages = {}
local NavButtons = {}
local Selected = nil

-- CONTENT AREA

local Content = New("Frame", Main, {
    Size = UDim2.new(0.75, -5, 1, -10),
    Position = UDim2.new(0.25, 0, 0, 5),
    BackgroundTransparency = 1
})

local TopBar = New("Frame", Content, {
    Size = UDim2.new(1, -10, 0, 48),
    BackgroundColor3 = C.Panel
})
Corner(TopBar, 12)

local Search = New("TextBox", TopBar, {
    Size = UDim2.new(0.65, -10, 0, 32),
    Position = UDim2.fromOffset(10, 8),
    BackgroundColor3 = C.Background,
    PlaceholderText = "鈱�  T矛m ki岷縨...",
    PlaceholderColor3 = C.Gray,
    Text = "",
    TextColor3 = C.White,
    TextSize = 12,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
})
Corner(Search, 8)

local HomeButton = MakeButton(TopBar, "鈱�",
    UDim2.new(0.7, 0, 0, 8), UDim2.fromOffset(32, 32))

local MinButton = MakeButton(TopBar, "鈥�",
    UDim2.new(1, -82, 0, 8), UDim2.fromOffset(32, 32))

local CloseButton = MakeButton(TopBar, "脳",
    UDim2.new(1, -42, 0, 8), UDim2.fromOffset(32, 32))
CloseButton.TextColor3 = C.Gold

local PageArea = New("ScrollingFrame", Content, {
    Size = UDim2.new(1, -10, 1, -58),
    Position = UDim2.fromOffset(0, 55),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.Gold,
    CanvasSize = UDim2.new()
})

local PageLayout = New("UIListLayout", PageArea, {
    Padding = UDim.new(0, 10),
    SortOrder = Enum.SortOrder.LayoutOrder
})

-- PAGE SYSTEM

local function CreatePage(name)
    local p = New("Frame", PageArea, {
        Name = name,
        Size = UDim2.new(1, -5, 0, 500),
        BackgroundTransparency = 1,
        Visible = false
    })
    Pages[name] = p
    return p
end

local function ShowPage(name)
    for n, p in pairs(Pages) do
        p.Visible = (n == name)
    end

    Selected = name

    for n, b in pairs(NavButtons) do
        b.BackgroundColor3 =
            (n == name) and Color3.fromRGB(65, 61, 55) or C.Card
    end

    PageArea.CanvasPosition = Vector2.zero
end

local function CreateCard(parent, title, description, y)
    local card = New("Frame", parent, {
        Size = UDim2.new(1, -8, 0, 65),
        Position = UDim2.fromOffset(4, y),
        BackgroundColor3 = C.Panel
    })
    Corner(card, 9)

    Text(card, title, UDim2.new(1, -65, 0, 25),
        UDim2.fromOffset(12, 5), 12, C.White)

    Text(card, description, UDim2.new(1, -65, 0, 22),
        UDim2.fromOffset(12, 30), 9, C.Gray)

    local switch = MakeButton(card, "OFF",
        UDim2.new(1, -53, 0, 17), UDim2.fromOffset(42, 27))
    switch.TextSize = 9
    switch.TextColor3 = C.Gray

    local enabled = false
    switch.Activated:Connect(function()
        enabled = not enabled
        switch.Text = enabled and "ON" or "OFF"
        switch.TextColor3 = enabled and C.Gold or C.Gray
        switch.BackgroundColor3 = enabled
            and Color3.fromRGB(65, 55, 38) or C.Card
    end)

    return card
end

-- HOME PAGE: LIVE CHARACTER DASHBOARD

local Home = CreatePage("Trang ch峄�")
Home.Size = UDim2.new(1, -5, 0, 1050)

Text(Home, "WELCOME TO NGUYENF4",
    UDim2.new(1, -15, 0, 35), UDim2.fromOffset(5, 5), 19, C.Gold)

local Profile = New("Frame", Home, {
    Size = UDim2.new(1, -10, 0, 115),
    Position = UDim2.fromOffset(5, 45),
    BackgroundColor3 = C.Panel
})
Corner(Profile, 12)
Stroke(Profile, C.Gold, 0.75)

local Avatar = New("ImageLabel", Profile, {
    Size = UDim2.fromOffset(75, 75),
    Position = UDim2.fromOffset(15, 20),
    BackgroundColor3 = C.Card,
    Image = "",
    ScaleType = Enum.ScaleType.Crop
})
Corner(Avatar, 100)

task.spawn(function()
    local ok, image = pcall(function()
        return Players:GetUserThumbnailAsync(
            Player.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size150x150
        )
    end)
    if ok then Avatar.Image = image end
end)

local PlayerName = Text(Profile, Player.DisplayName,
    UDim2.new(1, -110, 0, 28), UDim2.fromOffset(105, 20), 17, C.Gold)

local Username = Text(Profile, "@" .. Player.Name,
    UDim2.new(1, -110, 0, 20), UDim2.fromOffset(105, 48), 10, C.Gray)

Text(Profile, "鈼� ONLINE",
    UDim2.new(1, -110, 0, 20), UDim2.fromOffset(105, 75), 10, C.Green)

local SeaIds = {
    [2753915549] = "SEA 1",
    [4442272183] = "SEA 2",
    [7449423635] = "SEA 3"
}
local SeaName = SeaIds[game.PlaceId] or "UNKNOWN PLACE"

local function FindValue(path)
    local current = Player
    for _, name in ipairs(path) do
        if not current then return nil end
        current = current:FindFirstChild(name)
    end
    if current and current:IsA("ValueBase") then
        return current.Value
    end
    return nil
end

local function GetData(paths, fallback)
    for _, path in ipairs(paths) do
        local value = FindValue(path)
        if value ~= nil then return tostring(value) end
    end
    return fallback or "N/A"
end

local function GetNumber(paths)
    return tonumber(GetData(paths, "0")) or 0
end

local function FormatNumber(number)
    local formatted = tostring(math.floor(tonumber(number) or 0))
    local result = formatted
    while true do
        local replaced
        result, replaced = string.gsub(result, "^(-?%d+)(%d%d%d)", "%1,%2")
        if replaced == 0 then break end
    end
    return result
end

local function SectionTitle(title, y)
    Text(Home, title, UDim2.new(1, -15, 0, 27),
        UDim2.fromOffset(5, y), 12, C.Gold)
end

local function DashboardCard(title, default, x, y, width)
    local card = New("Frame", Home, {
        Size = UDim2.new(width or 0.31, -3, 0, 65),
        Position = UDim2.new(x, 0, 0, y),
        BackgroundColor3 = C.Panel
    })
    Corner(card, 10)
    Stroke(card, C.Gold, 0.9)

    Text(card, title, UDim2.new(1, -12, 0, 20),
        UDim2.fromOffset(8, 5), 9, C.Gray)

    return Text(card, default or "N/A",
        UDim2.new(1, -12, 0, 28), UDim2.fromOffset(8, 29), 15, C.Gold)
end

-- PLAYER INFORMATION

SectionTitle("PLAYER INFORMATION", 170)
local Level = DashboardCard("LEVEL", "N/A", 0, 205)
local Beli = DashboardCard("BELI", "N/A", 0.345, 205)
local Fragments = DashboardCard("FRAGMENTS", "N/A", 0.69, 205)
local Bounty = DashboardCard("BOUNTY / HONOR", "N/A", 0, 280)
local Race = DashboardCard("RACE", "N/A", 0.345, 280)
local AccountAge = DashboardCard("ACCOUNT AGE", "N/A", 0.69, 280)

-- CHARACTER STATUS

SectionTitle("CHARACTER STATUS", 355)
local HP = DashboardCard("HEALTH", "N/A", 0, 390)
local Energy = DashboardCard("ENERGY", "N/A", 0.345, 390)
local Sea = DashboardCard("CURRENT SEA", SeaName, 0.69, 390)

-- PLAYER STATS

SectionTitle("PLAYER STATS", 465)
local Melee = DashboardCard("MELEE", "N/A", 0, 500)
local Defense = DashboardCard("DEFENSE", "N/A", 0.345, 500)
local SwordStat = DashboardCard("SWORD", "N/A", 0.69, 500)
local GunStat = DashboardCard("GUN", "N/A", 0, 575)
local FruitStat = DashboardCard("BLOX FRUIT", "N/A", 0.345, 575)
local Points = DashboardCard("UNSPENT POINTS", "N/A", 0.69, 575)

-- EQUIPMENT

SectionTitle("EQUIPMENT INFORMATION", 650)

local Equipment = New("Frame", Home, {
    Size = UDim2.new(1, -10, 0, 150),
    Position = UDim2.fromOffset(5, 685),
    BackgroundColor3 = C.Panel
})
Corner(Equipment, 10)

local EquipmentRows = {}
local EquipmentNames = {
    "FRUIT", "FIGHTING STYLE", "SWORD", "GUN", "ACCESSORY"
}

for index, name in ipairs(EquipmentNames) do
    EquipmentRows[name] = Text(
        Equipment,
        name .. ": N/A",
        UDim2.new(1, -20, 0, 24),
        UDim2.fromOffset(12, 5 + (index - 1) * 28),
        10,
        C.White
    )
end

local function GetTools()
    local tools = {}
    local backpack = Player:FindFirstChildOfClass("Backpack")

    if backpack then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") then
                table.insert(tools, item.Name)
            end
        end
    end

    if Player.Character then
        for _, item in ipairs(Player.Character:GetChildren()) do
            if item:IsA("Tool") then
                table.insert(tools, item.Name)
            end
        end
    end
    return tools
end

local function GetEquipment()
    local result = {
        ["FRUIT"] = "N/A",
        ["FIGHTING STYLE"] = "N/A",
        ["SWORD"] = "N/A",
        ["GUN"] = "N/A",
        ["ACCESSORY"] = "N/A"
    }

    for _, tool in ipairs(GetTools()) do
        local lower = string.lower(tool)

        if string.find(lower, "fruit") then
            result["FRUIT"] = tool
        elseif string.find(lower, "style")
            or string.find(lower, "karate")
            or string.find(lower, "claw")
            or string.find(lower, "kung fu") then
            result["FIGHTING STYLE"] = tool
        elseif string.find(lower, "sword")
            or string.find(lower, "blade")
            or string.find(lower, "katana") then
            result["SWORD"] = tool
        elseif string.find(lower, "gun")
            or string.find(lower, "rifle")
            or string.find(lower, "musket") then
            result["GUN"] = tool
        end
    end

    local character = Player.Character
    if character then
        local accessory = character:FindFirstChildOfClass("Accessory")
        if accessory then
            result["ACCESSORY"] = accessory.Name
        end
    end

    return result
end

-- PERFORMANCE

SectionTitle("PERFORMANCE MONITOR", 850)
local Ping = DashboardCard("PING", "-- ms", 0, 885)
local FPS = DashboardCard("FPS", "--", 0.345, 885)
local Status = DashboardCard("STATUS", "RUNNING", 0.69, 885)

local frameCount = 0
local lastUpdate = os.clock()
local currentFPS = 0

RunService.RenderStepped:Connect(function()
    frameCount = frameCount + 1
    local now = os.clock()

    if now - lastUpdate >= 1 then
        currentFPS = frameCount
        frameCount = 0
        lastUpdate = now
    end
end)

local function GetPing()
    local ok, result = pcall(function()
        return Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()
    end)
    if ok and result then return tostring(result) end
    return "N/A"
end

local function UpdateDashboard()
    PlayerName.Text = Player.DisplayName
    Username.Text = "@" .. Player.Name
    AccountAge.Text = tostring(Player.AccountAge) .. " DAYS"

    Level.Text = GetData({
        {"Data", "Level"},
        {"leaderstats", "Level"}
    })

    Beli.Text = FormatNumber(GetNumber({
        {"Data", "Beli"},
        {"leaderstats", "Beli"}
    }))

    Fragments.Text = FormatNumber(GetNumber({
        {"Data", "Fragments"},
        {"leaderstats", "Fragments"}
    }))

    Bounty.Text = FormatNumber(GetNumber({
        {"leaderstats", "Bounty"},
        {"leaderstats", "Honor"},
        {"Data", "Bounty"}
    }))

    Race.Text = GetData({{"Data", "Race"}})

    local character = Player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        HP.Text = string.format(
            "%d / %d",
            math.floor(humanoid.Health),
            math.floor(humanoid.MaxHealth)
        )
    else
        HP.Text = "N/A"
    end

    Energy.Text = GetData({{"Data", "Energy"}})
    Sea.Text = SeaName

    Melee.Text = GetData({{"Data", "Melee"}})
    Defense.Text = GetData({{"Data", "Defense"}})
    SwordStat.Text = GetData({{"Data", "Sword"}})
    GunStat.Text = GetData({{"Data", "Gun"}})
    FruitStat.Text = GetData({
        {"Data", "Demon Fruit"},
        {"Data", "Blox Fruit"}
    })
    Points.Text = GetData({{"Data", "Points"}})

    local equipment = GetEquipment()
    for name, value in pairs(equipment) do
        EquipmentRows[name].Text = name .. ": " .. value
    end

    Ping.Text = GetPing()
    FPS.Text = tostring(currentFPS)
    Status.Text = "RUNNING"
end

task.spawn(function()
    while Gui.Parent do
        pcall(UpdateDashboard)
        task.wait(1)
    end
end)

-- OTHER PAGES

local descriptions = {
    ["Discord"] = {
        {"Community", "NGUYENF4 community information"},
        {"Discord Invite", "Community link placeholder"}
    },
    ["M谩y ch峄�"] = {
        {"Server Information", "Server overview"},
        {"Server Status", "Status display placeholder"},
        {"Server Priority", "Server preference"}
    },
    ["C峄璦 h脿ng"] = {
        {"Fighting Style", "Fighting style section"},
        {"Ki岷縨", "Sword section"},
        {"S煤ng", "Gun section"},
        {"V岷璽 ph岷﹎", "Items section"}
    },
    ["C脿y c岷"] = {
        {"Level Settings", "Level configuration"},
        {"Quest Settings", "Quest configuration"},
        {"Farm Settings", "Farm configuration"}
    },
    ["膼峄昳 m谩y ch峄� c脿y"] = {
        {"Server Selection", "Server selection settings"},
        {"Server Preference", "Preferred server"}
    },
    ["Priority"] = {
        {"Priority Mode", "Priority configuration"},
        {"Task Priority", "Task preference"}
    },
    ["T峄� 膽峄檔g c岷 膽峄� 3000"] = {
        {"Level 3000", "Level configuration"},
        {"Progress Display", "Progress placeholder"}
    },
    ["Combat Settings"] = {
        {"Combat Interface", "Combat settings display"},
        {"Skill Settings", "Skill configuration"},
        {"Weapon Settings", "Weapon preferences"}
    },
    ["Gom qu谩i"] = {
        {"Grouping Settings", "Grouping configuration"},
        {"Position Settings", "Position display"}
    },
    ["Settings"] = {
        {"FPS BOOST", "Graphics preference display"},
        {"Interface Effects", "UI effects"},
        {"Dark Theme", "Dashboard theme"},
        {"Show Notifications", "Notification preference"}
    },
    ["Gi峄沬 thi峄噓"] = {
        {"NGUYENF4", "Created by Nguyen"},
        {"Version", "V5.1 Black Glass Dashboard"},
        {"Design", "Black and Gold"}
    }
}

for _, item in ipairs(navItems) do
    local icon = item[1]
    local name = item[2]
    local b = MakeButton(
        NavScroll,
        icon .. "   " .. name,
        UDim2.new(),
        UDim2.new(1, -8, 0, 35)
    )

    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextSize = 10
    b.TextColor3 = C.White
    b.LayoutOrder = #navItems
    NavButtons[name] = b

    -- Trang ch峄� 膽茫 膽瓢峄 t岷 峄� tr锚n, kh么ng t岷 tr霉ng l岷 n峄痑.
    if name ~= "Trang ch峄�" then
        local page = CreatePage(name)

        Text(page, string.upper(name),
            UDim2.new(1, -15, 0, 35),
            UDim2.fromOffset(5, 5), 18, C.Gold)

        local entries = descriptions[name] or {}
        local y = 48

        for _, entry in ipairs(entries) do
            CreateCard(page, entry[1], entry[2], y)
            y = y + 75
        end

        page.Size = UDim2.new(1, -5, 0, math.max(500, y + 20))
    end

    b.Activated:Connect(function()
        ShowPage(name)
    end)
end

NavScroll.CanvasSize = UDim2.new(
    0, 0, 0, NavLayout.AbsoluteContentSize.Y + 10
)

PageArea.CanvasSize = UDim2.new(
    0, 0, 0, PageLayout.AbsoluteContentSize.Y + 10
)

PageLayout:GetPropertyChangedSignal("Absolut
