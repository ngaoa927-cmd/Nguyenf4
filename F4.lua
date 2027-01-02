--========================================================
-- NGUYENF4 V5.1 | BLACK GLASS EDITION
-- ROBLOX STUDIO | UI DASHBOARD
--========================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local StatsService = game:GetService("Stats")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

--========================================================
-- CONFIGURATION
--========================================================

local LOGO_ID = "rbxassetid://YOUR_IMAGE_ID"

local C = {
    Background = Color3.fromRGB(12, 12, 15),
    Sidebar = Color3.fromRGB(9, 9, 12),
    Panel = Color3.fromRGB(25, 25, 29),
    Card = Color3.fromRGB(34, 34, 39),
    Gold = Color3.fromRGB(205, 174, 105),
    White = Color3.fromRGB(240, 240, 240),
    Gray = Color3.fromRGB(155, 155, 160),
    Green = Color3.fromRGB(90, 190, 115),
    Red = Color3.fromRGB(200, 55, 55)
}

--========================================================
-- REMOVE OLD GUI
--========================================================

local old = PlayerGui:FindFirstChild("NGUYENF4_V5")

if old then
    old:Destroy()
end

--========================================================
-- SCREEN GUI
--========================================================

local Gui = Instance.new("ScreenGui")
Gui.Name = "NGUYENF4_V5"
Gui.ResetOnSpawn = false
Gui.IgnoreGuiInset = true
Gui.DisplayOrder = 20
Gui.Parent = PlayerGui

--========================================================
-- HELPER FUNCTIONS
--========================================================

local function Corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
    return c
end

local function Stroke(obj, color, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Transparency = transparency or 0.5
    s.Thickness = 1
    s.Parent = obj
    return s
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
        TweenService:Create(
            b,
            TweenInfo.new(0.15),
            {
                BackgroundColor3 =
                    Color3.fromRGB(48, 45, 42)
            }
        ):Play()
    end)

    b.MouseLeave:Connect(function()
        TweenService:Create(
            b,
            TweenInfo.new(0.15),
            {
                BackgroundColor3 = C.Card
            }
        ):Play()
    end)

    return b
end

--========================================================
-- FLOATING F4 LOGO
--========================================================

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

--========================================================
-- MAIN DASHBOARD
--========================================================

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

--========================================================
-- SIDEBAR
--========================================================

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

--========================================================
-- NAVIGATION ITEMS
--========================================================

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

--========================================================
-- CONTENT AREA
--========================================================

local Content = New("Frame", Main, {
    Size = UDim2.new(0.75, -5, 1, -10),
    Position = UDim2.new(0.25, 0, 0, 5),
    BackgroundTransparency = 1
})

-- TOP BAR
local TopBar = New("Frame", Content, {
    Size = UDim2.new(1, -10, 0, 48),
    BackgroundColor3 = C.Panel
})

Corner(TopBar, 12)

-- SEARCH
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

-- HOME BUTTON
local HomeButton = MakeButton(
    TopBar,
    "⌂",
    UDim2.new(0.7, 0, 0, 8),
    UDim2.fromOffset(32, 32)
)

-- MINIMIZE
local MinButton = MakeButton(
    TopBar,
    "—",
    UDim2.new(1, -82, 0, 8),
    UDim2.fromOffset(32, 32)
)

-- CLOSE
local CloseButton = MakeButton(
    TopBar,
    "×",
    UDim2.new(1, -42, 0, 8),
    UDim2.fromOffset(32, 32)
)

CloseButton.TextColor3 = C.Gold

--========================================================
-- PAGE AREA
--========================================================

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

PageLayout:GetPropertyChangedSignal(
    "AbsoluteContentSize"
):Connect(function()
    PageArea.CanvasSize = UDim2.new(
        0,
        0,
        0,
        PageLayout.AbsoluteContentSize.Y + 15
    )
end)

--========================================================
-- PAGE SYSTEM
--========================================================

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
            (n == name)
            and Color3.fromRGB(65, 61, 55)
            or C.Card
    end

    PageArea.CanvasPosition = Vector2.zero
end

--========================================================
-- CARD SYSTEM
--========================================================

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

        switch.TextColor3 =
            enabled and C.Gold or C.Gray

        switch.BackgroundColor3 =
            enabled
            and Color3.fromRGB(65, 55, 38)
            or C.Card
    end)

    return card
end
--========================================================
-- NGUYENF4 V5.1
-- PART 2/3 | PLAYER DASHBOARD
--========================================================

--========================================================
-- HOME PAGE
--========================================================

local Home = CreatePage("Trang chủ")

Home.Size = UDim2.new(1, -5, 0, 720)

-- HOME TITLE
Text(
    Home,
    "WELCOME TO NGUYENF4",
    UDim2.new(1, -15, 0, 38),
    UDim2.fromOffset(5, 5),
    19,
    C.Gold
)

--========================================================
-- PROFILE CARD
--========================================================

local Profile = New("Frame", Home, {
    Size = UDim2.new(1, -10, 0, 115),
    Position = UDim2.fromOffset(5, 50),
    BackgroundColor3 = C.Panel
})

Corner(Profile, 12)
Stroke(Profile, C.Gold, 0.7)

-- AVATAR
local Avatar = New("ImageLabel", Profile, {
    Size = UDim2.fromOffset(75, 75),
    Position = UDim2.fromOffset(15, 20),
    BackgroundColor3 = C.Card,
    Image = "",
    ScaleType = Enum.ScaleType.Crop
})

Corner(Avatar, 100)
Stroke(Avatar, C.Gold, 0.1)

-- LOAD AVATAR
task.spawn(function()
    local success, image = pcall(function()
        return Players:GetUserThumbnailAsync(
            Player.UserId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size150x150
        )
    end)

    if success then
        Avatar.Image = image
    end
end)

-- PLAYER NAME
Text(
    Profile,
    Player.DisplayName,
    UDim2.new(1, -110, 0, 28),
    UDim2.fromOffset(105, 25),
    18,
    C.Gold
)

Text(
    Profile,
    "@" .. Player.Name,
    UDim2.new(1, -110, 0, 22),
    UDim2.fromOffset(105, 53),
    11,
    C.Gray
)

Text(
    Profile,
    "Account age: " .. tostring(Player.AccountAge) .. " days",
    UDim2.new(1, -110, 0, 20),
    UDim2.fromOffset(105, 77),
    9,
    C.Gray
)

--========================================================
-- INFORMATION TITLE
--========================================================

Text(
    Home,
    "PLAYER INFORMATION",
    UDim2.new(1, -15, 0, 30),
    UDim2.fromOffset(5, 175),
    12,
    C.Gold
)

--========================================================
-- DATA FUNCTIONS
--========================================================

local function FindValue(root, names)
    if not root then
        return nil
    end

    for _, name in ipairs(names) do
        local obj = root:FindFirstChild(name, true)

        if obj then
            if obj:IsA("ValueBase") then
                return obj.Value
            end

            return obj.Name
        end
    end

    return nil
end

local function DisplayValue(value)
    if value == nil then
        return "N/A"
    end

    return tostring(value)
end

local function GetData()
    return Player:FindFirstChild("Data")
        or Player:FindFirstChild("leaderstats")
end

--========================================================
-- SEA DETECTION
--========================================================

local function GetSea()
    local placeId = game.PlaceId

    if placeId == 2753915549 then
        return "SEA 1"

    elseif placeId == 4442272183 then
        return "SEA 2"

    elseif placeId == 7449423635 then
        return "SEA 3"
    end

    return "UNKNOWN"
end

--========================================================
-- CHARACTER INFORMATION
--========================================================

local function GetHealth()
    local character = Player.Character

    if not character then
        return "N/A"
    end

    local humanoid =
        character:FindFirstChildOfClass("Humanoid")

    if not humanoid then
        return "N/A"
    end

    return math.floor(humanoid.Health)
        .. " / "
        .. math.floor(humanoid.MaxHealth)
end

local function GetEnergy()
    local data = GetData()

    return DisplayValue(
        FindValue(data, {"Energy", "Stamina"})
    )
end

local function GetWeapon()
    local character = Player.Character

    if not character then
        return "None"
    end

    for _, item in ipairs(character:GetChildren()) do
        if item:IsA("Tool") then
            return item.Name
        end
    end

    return "None"
end

local function GetAccessory()
    local character = Player.Character

    if not character then
        return "None"
    end

    for _, item in ipairs(character:GetChildren()) do
        if item:IsA("Accessory") then
            return item.Name
        end
    end

    return "None"
end

--========================================================
-- STAT INFORMATION
--========================================================

local function GetStat(statName)
    local data = GetData()

    local stats = data and data:FindFirstChild("Stats")

    if stats then
        local stat = stats:FindFirstChild(statName)

        if stat and stat:IsA("ValueBase") then
            return stat.Value
        end
    end

    return FindValue(data, {statName})
end

--========================================================
-- INFORMATION CARD SYSTEM
--========================================================

local InfoLabels = {}

local function InfoCard(title, key, x, y)
    local card = New("Frame", Home, {
        Size = UDim2.new(0.48, -3, 0, 65),
        Position = UDim2.new(x, 0, 0, y),
        BackgroundColor3 = C.Panel
    })

    Corner(card, 9)
    Stroke(card, C.Gold, 0.85)

    Text(
        card,
        title,
        UDim2.new(1, -12, 0, 22),
        UDim2.fromOffset(8, 5),
        9,
        C.Gray
    )

    local valueLabel = Text(
        card,
        "--",
        UDim2.new(1, -12, 0, 27),
        UDim2.fromOffset(8, 29),
        14,
        C.Gold
    )

    valueLabel.TextTruncate = Enum.TextTruncate.AtEnd

    InfoLabels[key] = valueLabel

    return valueLabel
end

--========================================================
-- PLAYER CARDS
--========================================================

InfoCard("LEVEL", "Level", 0, 215)
InfoCard("SEA", "Sea", 0.51, 215)

InfoCard("BELI", "Beli", 0, 287)
InfoCard("FRAGMENTS", "Fragments", 0.51, 287)

InfoCard("BOUNTY / HONOR", "Bounty", 0, 359)
InfoCard("RACE", "Race", 0.51, 359)

InfoCard("HEALTH", "HP", 0, 431)
InfoCard("ENERGY", "Energy", 0.51, 431)

InfoCard("PING", "Ping", 0, 503)
InfoCard("FPS", "FPS", 0.51, 503)

InfoCard("EQUIPPED WEAPON", "Weapon", 0, 575)
InfoCard("ACCESSORY", "Accessory", 0.51, 575)

--========================================================
-- CHARACTER STAT SECTION
--========================================================

Text(
    Home,
    "CHARACTER STATS",
    UDim2.new(1, -15, 0, 30),
    UDim2.fromOffset(5, 655),
    12,
    C.Gold
)

InfoCard("MELEE", "Melee", 0, 690)
InfoCard("DEFENSE", "Defense", 0.51, 690)

InfoCard("SWORD", "Sword", 0, 762)
InfoCard("GUN", "Gun", 0.51, 762)

InfoCard("FRUIT", "Fruit", 0, 834)

Home.Size = UDim2.new(1, -5, 0, 920)

--========================================================
-- PING
--========================================================

local function GetPing()
    local success, result = pcall(function()
        return StatsService.Network
            .ServerStatsItem["Data Ping"]
            :GetValueString()
    end)

    if success then
        return result
    end

    return "N/A"
end

--========================================================
-- FPS COUNTER
--========================================================

local frames = 0
local lastUpdate = os.clock()
local currentFPS = 0

local FPSConnection

FPSConnection = RunService.RenderStepped:Connect(function()
    frames = frames + 1

    local now = os.clock()
    local elapsed = now - lastUpdate

    if elapsed >= 1 then
        currentFPS = math.floor(frames / elapsed)

        frames = 0
        lastUpdate = now
    end
end)

--========================================================
-- UPDATE PLAYER INFORMATION
--========================================================

local function UpdatePlayerInfo()
    local data = GetData()

    InfoLabels.Level.Text = DisplayValue(
        FindValue(data, {"Level"})
    )

    InfoLabels.Sea.Text = GetSea()

    InfoLabels.Beli.Text = DisplayValue(
        FindValue(data, {"Beli"})
    )

    InfoLabels.Fragments.Text = DisplayValue(
        FindValue(data, {"Fragments"})
    )

    InfoLabels.Bounty.Text = DisplayValue(
        FindValue(data, {"Bounty", "Honor"})
    )

    InfoLabels.Race.Text = DisplayValue(
        FindValue(data, {"Race"})
    )

    InfoLabels.HP.Text = GetHealth()

    InfoLabels.Energy.Text = GetEnergy()

    InfoLabels.Weapon.Text = GetWeapon()

    InfoLabels.Accessory.Text = GetAccessory()

    InfoLabels.Melee.Text = DisplayValue(
        GetStat("Melee")
    )

    InfoLabels.Defense.Text = DisplayValue(
        GetStat("Defense")
    )

    InfoLabels.Sword.Text = DisplayValue(
        GetStat("Sword")
    )

    InfoLabels.Gun.Text = DisplayValue(
        GetStat("Gun")
    )

    InfoLabels.Fruit.Text = DisplayValue(
        GetStat("Demon Fruit")
    )

    InfoLabels.Ping.Text = GetPing()

    InfoLabels.FPS.Text = tostring(currentFPS)
end

--========================================================
-- AUTO UPDATE
--========================================================

task.spawn(function()
    while Gui.Parent do
        UpdatePlayerInfo()
        task.wait(1)
    end
end)

--========================================================
-- CHARACTER RESPAWN UPDATE
--========================================================

Player.CharacterAdded:Connect(function()
    task.wait(1)
    UpdatePlayerInfo()
end)

--========================================================
-- HOME PAGE COMPLETE
--========================================================
--========================================================
-- END OF PART 1
-- PART 2 WILL ADD PLAYER DASHBOARD
--========================================================
--========================================================
-- NGUYENF4 V5.1 | BLACK GLASS EDITION
-- PART 3/3 - NAVIGATION & FINAL
--========================================================

-- PAGE DESCRIPTIONS
local descriptions = {
    ["Discord"] = {
        "Discord",
        "Khu vực thông tin cộng đồng.",
        "Bạn có thể thêm liên kết Discord chính thức tại đây."
    },

    ["Máy chủ"] = {
        "Máy chủ",
        "Thông tin máy chủ hiện tại.",
        "Các thông tin chưa khả dụng sẽ hiển thị N/A."
    },

    ["Cửa hàng"] = {
        "Cửa hàng",
        "Khu vực giới thiệu vật phẩm.",
        "Chỉ hiển thị thông tin, không tự động giao dịch."
    },

    ["Cày cấp"] = {
        "Cày cấp",
        "Khu vực thiết lập mục tiêu luyện cấp.",
        "Các nút hiện tại chỉ là giao diện minh họa."
    },

    ["Đổi máy chủ cày"] = {
        "Đổi máy chủ",
        "Thông tin lựa chọn máy chủ.",
        "Bạn có thể tự đổi máy chủ bằng chức năng Roblox."
    },

    ["Priority"] = {
        "Priority",
        "Thiết lập thứ tự ưu tiên.",
        "Các tùy chọn hiện tại chỉ là giao diện."
    },

    ["Tự động cấp độ 3000"] = {
        "Auto Level 3000",
        "Khu vực tùy chọn luyện cấp.",
        "Chưa tích hợp chức năng tự động."
    },

    ["Combat Settings"] = {
        "Combat Settings",
        "Khu vực cài đặt giao diện chiến đấu.",
        "Các nút chỉ dùng để minh họa giao diện."
    },

    ["Gom quái"] = {
        "Gom quái",
        "Khu vực tùy chọn hiển thị.",
        "Chưa tích hợp thao tác tự động trong trò chơi."
    },

    ["Settings"] = {
        "Settings",
        "Cài đặt NGUYENF4.",
        "Tùy chỉnh giao diện và trải nghiệm sử dụng."
    },

    ["Giới thiệu"] = {
        "About NGUYENF4",
        "NGUYENF4 V5.1 BLACK GLASS EDITION",
        "Created for a clean and modern UI experience."
    }
}

-- NAVIGATION BUTTONS
local NavButtons = {}

for _, name in ipairs(navItems) do

    local Button = MakeButton(
        NavScroll,
        name,
        UDim2.new(1, -10, 0, 38)
    )

    table.insert(NavButtons, {
        Name = name,
        Button = Button
    })

    Button.Activated:Connect(function()
        if name == "Trang chủ" then
            ShowPage("Trang chủ")
            return
        end

        if not Pages[name] then
            local Page = CreatePage(name)
            local info = descriptions[name]

            local title = info and info[1] or name
            local desc1 = info and info[2] or "Thông tin chức năng."
            local desc2 = info and info[3] or "Đang chờ cập nhật."

            CreateCard(
                Page,
                title,
                desc1,
                1
            )

            CreateCard(
                Page,
                "Thông tin",
                desc2,
                2
            )

            Page.CanvasSize = UDim2.new(0, 0, 0, 300)
        end

        ShowPage(name)
    end)
end

-- NAVIGATION SCROLL SIZE
task.defer(function()
    NavScroll.CanvasSize = UDim2.new(
        0,
        0,
        0,
        NavLayout.AbsoluteContentSize.Y + 15
    )
end)

-- SEARCH NAVIGATION
Search:GetPropertyChangedSignal("Text"):Connect(function()

    local query = string.lower(Search.Text)

    for _, item in ipairs(NavButtons) do

        local buttonName = string.lower(item.Name)

        item.Button.Visible =
            query == ""
            or string.find(buttonName, query, 1, true) ~= nil
    end

    task.defer(function()
        NavScroll.CanvasSize = UDim2.new(
            0,
            0,
            0,
            NavLayout.AbsoluteContentSize.Y + 15
        )
    end)
end)

-- HOME BUTTON
HomeButton.Activated:Connect(function()
    ShowPage("Trang chủ")
end)

-- MINIMIZE BUTTON
MinButton.Activated:Connect(function()
    Main.Visible = false
end)

-- CLOSE BUTTON
CloseButton.Activated:Connect(function()
    Main.Visible = false
end)

-- FLOATING LOGO DRAG
local dragging = false
local dragStart
local startPosition
local wasDragged = false

LogoButton.InputBegan:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true
        wasDragged = false

        dragStart = input.Position
        startPosition = LogoButton.Position
    end
end)

UIS.InputChanged:Connect(function(input)

    if not dragging then return end

    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then

        local delta = input.Position - dragStart

        if delta.Magnitude > 5 then
            wasDragged = true
        end

        LogoButton.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = false
    end
end)

-- LOGO CLICK
LogoButton.Activated:Connect(function()

    if wasDragged then
        wasDragged = false
        return
    end

    Main.Visible = not Main.Visible

    if Main.Visible then
        ShowPage("Trang chủ")
    end
end)

-- CLEANUP
Gui.Destroying:Connect(function()

    if FPSConnection then
        FPSConnection:Disconnect()
    end
end)

-- OPEN HOME PAGE
ShowPage("Trang chủ")

print("================================")
print("NGUYENF4 V5.1 LOADED")
print("BLACK GLASS EDITION")
print("================================")

--========================================================
-- END OF NGUYENF4 V5.1
--========================================================
