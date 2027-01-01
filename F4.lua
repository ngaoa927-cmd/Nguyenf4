
--========================================================
-- NGUYENF4 V5.0 | BLACK GLASS EDITION
-- UI ONLY - ROBLOX STUDIO
--========================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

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

local Logo = New("ImageLabel", Sidebar, {
    Size = UDim2.fromOffset(36, 36),
    Position = UDim2.fromOffset(12, 12),
    BackgroundTransparency = 1,
    Image = LOGO_ID,
    ScaleType = Enum.ScaleType.Fit
})

Text(
    Sidebar,
    "NGUYENF4",
    UDim2.new(1, -60, 0, 22),
    UDim2.fromOffset(55, 12),
    14,
    C.Gold
)

Text(
    Sidebar,
    "CONTROL CENTER",
    UDim2.new(1, -60, 0, 18),
    UDim2.fromOffset(55, 32),
    8,
    C.Gray
)

local SideLine = New("Frame", Sidebar, {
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
    {"⌂", "Trang chủ"},
    {"◎", "Discord"},
    {"▣", "Máy chủ"},
    {"▤", "Cửa hàng"},
    {"↗", "Cày cấp"},
    {"↻", "Đổi máy chủ cày"},
    {"◆", "Priority"},
    {"⬆", "Tự động cấp độ 3000"},
    {"⚔", "Combat Settings"},
    {"◉", "Gom quái"},
    {"⚙", "Settings"},
    {"ⓘ", "Giới thiệu"}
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
    PlaceholderText = "⌕  Tìm kiếm...",
    PlaceholderColor3 = C.Gray,
    Text = "",
    TextColor3 = C.White,
    TextSize = 12,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
})
Corner(Search, 8)

local HomeButton = MakeButton(
    TopBar,
    "⌂",
    UDim2.new(0.7, 0, 0, 8),
    UDim2.fromOffset(32, 32)
)

local MinButton = MakeButton(
    TopBar,
    "—",
    UDim2.new(1, -82, 0, 8),
    UDim2.fromOffset(32, 32)
)

local CloseButton = MakeButton(
    TopBar,
    "×",
    UDim2.new(1, -42, 0, 8),
    UDim2.fromOffset(32, 32)
)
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

    Text(
        card,
        title,
        UDim2.new(1, -65, 0, 25),
        UDim2.fromOffset(12, 5),
        12,
        C.White
    )

    Text(
        card,
        description,
        UDim2.new(1, -65, 0, 22),
        UDim2.fromOffset(12, 30),
        9,
        C.Gray
    )

    local switch = MakeButton(
        card,
        "OFF",
        UDim2.new(1, -53, 0, 17),
        UDim2.fromOffset(42, 27)
    )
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

-- HOME PAGE

local Home = CreatePage("Trang chủ")

Text(
    Home,
    "WELCOME TO NGUYENF4",
    UDim2.new(1, -15, 0, 38),
    UDim2.fromOffset(5, 5),
    19,
    C.Gold
)

local Profile = New("Frame", Home, {
    Size = UDim2.new(1, -10, 0, 120),
    Position = UDim2.fromOffset(5, 50),
    BackgroundColor3 = C.Panel
})
Corner(Profile, 12)

local ProfileLogo = New("ImageLabel", Profile, {
    Size = UDim2.fromOffset(75, 75),
    Position = UDim2.fromOffset(15, 22),
    BackgroundColor3 = C.Card,
    Image = LOGO_ID,
    ScaleType = Enum.ScaleType.Fit
})
Corner(ProfileLogo, 100)
Stroke(ProfileLogo, C.Gold, 0.1)

Text(
    Profile,
    "NGUYENF4",
    UDim2.new(1, -110, 0, 30),
    UDim2.fromOffset(105, 30),
    19,
    C.Gold
)

Text(
    Profile,
    "OWNER • CONTROL CENTER",
    UDim2.new(1, -110, 0, 25),
    UDim2.fromOffset(105, 60),
    10,
    C.Gray
)

Text(
    Home,
    "DASHBOARD INFORMATION",
    UDim2.new(1, -15, 0, 30),
    UDim2.fromOffset(5, 185),
    12,
    C.Gold
)

local function InfoCard(title, value, x)
    local card = New("Frame", Home, {
        Size = UDim2.new(0.31, -3, 0, 75),
        Position = UDim2.new(x, 0, 0, 220),
        BackgroundColor3 = C.Panel
    })
    Corner(card, 10)

    Text(
        card,
        title,
        UDim2.new(1, -10, 0, 23),
        UDim2.fromOffset(8, 7),
        9,
        C.Gray
    )

    Text(
        card,
        value,
        UDim2.new(1, -10, 0, 28),
        UDim2.fromOffset(8, 34),
        17,
        C.Gold
    )
end

InfoCard("PLAYER", tostring(#Players:GetPlayers()), 0)
InfoCard("PING", "--", 0.345)
InfoCard("FPS", "--", 0.69)

Text(
    Home,
    "NGUYENF4 • VERSION 5.0",
    UDim2.new(1, -15, 0, 25),
    UDim2.fromOffset(5, 310),
    10,
    C.Gray
)

-- OTHER PAGES

local descriptions = {
    ["Discord"] = {
        {"Community", "NGUYENF4 community information"},
        {"Discord Invite", "Community link placeholder"}
    },

    ["Máy chủ"] = {
        {"Server Information", "Server overview"},
        {"Server Status", "Status display placeholder"},
        {"Server Priority", "Server preference"}
    },

    ["Cửa hàng"] = {
        {"Fighting Style", "Fighting style section"},
        {"Kiếm", "Sword section"},
        {"Súng", "Gun section"},
        {"Vật phẩm", "Items section"}
    },

    ["Cày cấp"] = {
        {"Level Settings", "Level configuration"},
        {"Quest Settings", "Quest configuration"},
        {"Farm Settings", "Farm configuration"}
    },

    ["Đổi máy chủ cày"] = {
        {"Server Selection", "Server selection settings"},
        {"Server Preference", "Preferred server"}
    },

    ["Priority"] = {
        {"Priority Mode", "Priority configuration"},
        {"Task Priority", "Task preference"}
    },

    ["Tự động cấp độ 3000"] = {
        {"Level 3000", "Level configuration"},
        {"Progress Display", "Progress placeholder"}
    },

    ["Combat Settings"] = {
        {"Combat Interface", "Combat settings display"},
        {"Skill Settings", "Skill configuration"},
        {"Weapon Settings", "Weapon preferences"}
    },

    ["Gom quái"] = {
        {"Grouping Settings", "Grouping configuration"},
        {"Position Settings", "Position display"}
    },

    ["Settings"] = {
        {"FPS BOOST", "Graphics preference display"},
        {"Interface Effects", "UI effects"},
        {"Dark Theme", "Dashboard theme"},
        {"Show Notifications", "Notification preference"}
    },

    ["Giới thiệu"] = {
        {"NGUYENF4", "Created by Nguyen"},
        {"Version", "V5.0 Black Glass Edition"},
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
    b.LayoutOrder = #NavButtons + 1

    NavButtons[name] = b

    local page = CreatePage(name)

    Text(
        page,
        string.upper(name),
        UDim2.new(1, -15, 0, 35),
        UDim2.fromOffset(5, 5),
        18,
        C.Gold
    )

    local entries = descriptions[name] or {}
    local y = 48

    for _, entry in ipairs(entries) do
        CreateCard(page, entry[1], entry[2], y)
        y = y + 75
    end

    page.Size = UDim2.new(1, -5, 0, math.max(500, y + 20))

    b.Activated:Connect(function()
        ShowPage(name)
    end)
end

NavScroll.CanvasSize = UDim2.new(
    0, 0, 0, NavLayout.AbsoluteContentSize.Y + 10
)

-- SEARCH

Search:GetPropertyChangedSignal("Text"):Connect(function()
    local query = string.lower(Search.Text)

    for name, b in pairs(NavButtons) do
        b.Visible = query == "" or string.find(
            string.lower(name), query, 1, true
        ) ~= nil
    end

    NavScroll.CanvasPosition = Vector2.zero
end)

-- NAVIGATION

HomeButton.Activated:Connect(function()
    ShowPage("Trang chủ")
end)

CloseButton.Activated:Connect(function()
    Main.Visible = false
end)

MinButton.Activated:Connect(function()
    Main.Visible = false
end)

-- LOGO DRAG AND CLICK

local dragging = false
local dragStart
local startPos
local dragInput
local moved = false

LogoButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        moved = false
        dragStart = input.Position
        startPos = LogoButton.Position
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

        LogoButton.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input == dragInput then
        dragging = false
    end
end)

LogoButton.Activated:Connect(function()
    if moved then
        moved = false
        return
    end

    Main.Visible = not Main.Visible

    if Main.Visible then
        ShowPage("Trang chủ")
    end
end)

ShowPage("Trang chủ")

print("NGUYENF4 V5.0 BLACK GLASS EDITION LOADED")
