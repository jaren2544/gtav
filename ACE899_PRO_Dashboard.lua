-- 2K Roblox AI | Army Pets Hub v2 (TH/EN + Anti-AFK Pro + Drum/Money Mult + PET IMMORTAL HARD LOCK)
if getgenv().TwoK then pcall(getgenv().TwoK.Stop) end

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local VU = game:GetService("VirtualUser")
local lp = Players.LocalPlayer

-- Ace899 UI framework (integrated)
local Player = lp
local PlayerGui = lp:WaitForChild("PlayerGui")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local UserInputService = UIS
local Theme = {
    Background = Color3.fromRGB(17, 18, 24),
    Panel = Color3.fromRGB(25, 26, 34),
    Panel2 = Color3.fromRGB(32, 33, 43),
    Purple = Color3.fromRGB(178, 119, 255),
    PurpleDark = Color3.fromRGB(112, 69, 170),
    White = Color3.fromRGB(240, 240, 247),
    Gray = Color3.fromRGB(145, 146, 160),
    Green = Color3.fromRGB(100, 220, 160),
    Border = Color3.fromRGB(54, 55, 68)
}

local ClickSound = Instance.new("Sound")
ClickSound.Name = "Ace899_Click"
ClickSound.SoundId = "rbxassetid://6895079853"
ClickSound.Volume = 0.35
ClickSound.Parent = SoundService

local function PlayClickSound()
    pcall(function()
        local sound = ClickSound:Clone()
        sound.Parent = SoundService
        sound:Play()
        game:GetService("Debris"):AddItem(sound, 2)
    end)
end

local Tween

local function Create(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props or {}) do
        obj[k] = v
    end
    obj.Parent = parent

    if class == "TextButton" then
        obj.Activated:Connect(PlayClickSound)
        local baseColor = obj.BackgroundColor3
        obj.AutoButtonColor = false
        obj.MouseEnter:Connect(function()
            if obj.Parent then
                Tween(obj, {BackgroundColor3 = Theme.PurpleDark}, 0.14)
            end
        end)
        obj.MouseLeave:Connect(function()
            if obj.Parent then
                Tween(obj, {BackgroundColor3 = baseColor}, 0.18)
            end
        end)
    end

    return obj
end

local function Corner(obj, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius or 8)
    }, obj)
end

local function Stroke(obj, color, transparency)
    Create("UIStroke", {
        Color = color or Theme.Border,
        Transparency = transparency or 0,
        Thickness = 1
    }, obj)
end

Tween = function(obj, properties, duration)
    TweenService:Create(
        obj,
        TweenInfo.new(duration or 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
        properties
    ):Play()
end

local Screen = Create("ScreenGui", {
    Name = "ACE899_PRO_Dashboard",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PlayerGui)

-- MAIN WINDOW
local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(850, 545),
    Position = UDim2.new(0.5, -425, 0.5, -272),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0
}, Screen)

Corner(Main, 14)
local MainStroke = Stroke(Main, Theme.PurpleDark)
Create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 22, 38)),
        ColorSequenceKeypoint.new(0.48, Theme.Background),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 15, 22))
    }),
    Rotation = 28
}, Main)

-- SCALE
local Scale = Create("UIScale", {
    Scale = 1
}, Main)

local function UpdateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local size = camera.ViewportSize
    Scale.Scale = math.min(1, size.X / 900, size.Y / 620)
end

UpdateScale()
workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateScale)

-- DRAG
local dragging = false
local dragStart, startPos

Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- HEADER
local Header = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 65),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)

Corner(Header, 14)
Create("UIGradient", {
    Color = ColorSequence.new(Theme.Panel2, Theme.Panel),
    Rotation = 0
}, Header)

Create("Frame", {
    Size = UDim2.new(1, 0, 0, 14),
    Position = UDim2.new(0, 0, 1, -14),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Header)

local Logo = Create("TextLabel", {
    Size = UDim2.fromOffset(48, 48),
    Position = UDim2.fromOffset(15, 8),
    BackgroundColor3 = Theme.PurpleDark,
    Text = "A",
    TextColor3 = Theme.White,
    TextSize = 27,
    Font = Enum.Font.GothamBold
}, Header)
Corner(Logo, 12)

local Brand = Create("TextLabel", {
    Position = UDim2.fromOffset(70, 8),
    Size = UDim2.fromOffset(145, 29),
    BackgroundTransparency = 1,
    Text = "ACE899 PRO",
    TextColor3 = Theme.White,
    TextSize = 18,
    Font = Enum.Font.GothamBold,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

Create("TextLabel", {
    Position = UDim2.fromOffset(71, 36),
    Size = UDim2.fromOffset(175, 16),
    BackgroundTransparency = 1,
    Text = "PREMIUM GAMING DASHBOARD",
    TextColor3 = Theme.Gray,
    TextSize = 11,
    Font = Enum.Font.Gotham
}, Header)

local Version = Create("TextLabel", {
    Position = UDim2.fromOffset(180, 17),
    Size = UDim2.fromOffset(52, 27),
    BackgroundColor3 = Theme.Panel2,
    Text = "PRO",
    TextColor3 = Theme.Gray,
    TextSize = 11,
    Font = Enum.Font.GothamMedium
}, Header)
Corner(Version, 20)

local Search = Create("TextBox", {
    Position = UDim2.new(1, -235, 0, 14),
    Size = UDim2.fromOffset(185, 36),
    BackgroundColor3 = Theme.Panel2,
    PlaceholderText = "⌕  ค้นหา...",
    Text = "",
    TextColor3 = Theme.White,
    PlaceholderColor3 = Theme.Gray,
    TextSize = 12,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
}, Header)
Corner(Search, 9)

local Close = Create("TextButton", {
    Position = UDim2.new(1, -42, 0, 14),
    Size = UDim2.fromOffset(32, 36),
    BackgroundColor3 = Color3.fromRGB(65, 35, 52),
    Text = "×",
    TextColor3 = Theme.White,
    TextSize = 20,
    Font = Enum.Font.GothamBold
}, Header)
Corner(Close, 8)

-- Floating reopen button stays available while the menu is hidden.
local OpenChip = Create("TextButton", {
    Name = "Ace899_OpenMenu",
    AnchorPoint = Vector2.new(0, 0.5),
    Position = UDim2.new(0, 18, 0.5, 0),
    Size = UDim2.fromOffset(138, 42),
    BackgroundColor3 = Theme.PurpleDark,
    Text = "◈  ACE899 PRO",
    TextColor3 = Theme.White,
    TextSize = 14,
    Font = Enum.Font.GothamBold,
    Visible = false,
    ZIndex = 20
}, Screen)
Corner(OpenChip, 12)
Stroke(OpenChip, Theme.Purple)

local menuOpen = true
local function OpenMenu()
    if menuOpen then return end
    menuOpen = true
    OpenChip.Visible = false
    Main.Visible = true
    Main.Size = UDim2.fromOffset(810, 510)
    Main.BackgroundTransparency = 0.12
    Tween(Main, {Size = UDim2.fromOffset(850, 545), BackgroundTransparency = 0}, 0.24)
end

local function CloseMenu()
    if not menuOpen then return end
    menuOpen = false
    Tween(Main, {Size = UDim2.fromOffset(810, 510), BackgroundTransparency = 0.12}, 0.18)
    task.delay(0.19, function()
        if not menuOpen then
            Main.Visible = false
            Main.Size = UDim2.fromOffset(850, 545)
            Main.BackgroundTransparency = 0
            OpenChip.Visible = true
        end
    end)
end

Close.Activated:Connect(CloseMenu)
OpenChip.Activated:Connect(OpenMenu)

-- RightControl toggles the menu at any time.
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightControl then
        if menuOpen then CloseMenu() else OpenMenu() end
    end
end)

-- PREMIUM THEME ENGINE
local ThemePresets = {
    ["Obsidian Purple"] = {
        Background=Color3.fromRGB(12,13,20), Panel=Color3.fromRGB(20,21,31),
        Panel2=Color3.fromRGB(31,32,46), Purple=Color3.fromRGB(183,120,255),
        PurpleDark=Color3.fromRGB(104,63,165), White=Color3.fromRGB(246,244,255),
        Gray=Color3.fromRGB(145,145,165), Green=Color3.fromRGB(100,230,170),
        Border=Color3.fromRGB(67,53,91)
    },
    ["Cyber Blue"] = {
        Background=Color3.fromRGB(8,15,24), Panel=Color3.fromRGB(14,27,42),
        Panel2=Color3.fromRGB(22,42,62), Purple=Color3.fromRGB(65,205,255),
        PurpleDark=Color3.fromRGB(24,105,155), White=Color3.fromRGB(235,249,255),
        Gray=Color3.fromRGB(133,165,184), Green=Color3.fromRGB(80,235,190),
        Border=Color3.fromRGB(35,91,120)
    },
    ["Crimson Luxe"] = {
        Background=Color3.fromRGB(19,10,14), Panel=Color3.fromRGB(32,17,23),
        Panel2=Color3.fromRGB(48,25,33), Purple=Color3.fromRGB(255,105,130),
        PurpleDark=Color3.fromRGB(145,43,65), White=Color3.fromRGB(255,241,244),
        Gray=Color3.fromRGB(177,143,151), Green=Color3.fromRGB(120,230,170),
        Border=Color3.fromRGB(105,48,64)
    },
    ["Emerald"] = {
        Background=Color3.fromRGB(8,18,16), Panel=Color3.fromRGB(14,31,27),
        Panel2=Color3.fromRGB(23,47,40), Purple=Color3.fromRGB(82,232,174),
        PurpleDark=Color3.fromRGB(28,126,91), White=Color3.fromRGB(235,255,247),
        Gray=Color3.fromRGB(139,171,157), Green=Color3.fromRGB(100,245,180),
        Border=Color3.fromRGB(42,100,78)
    },
    ["Gold Royal"] = {
        Background=Color3.fromRGB(19,16,10), Panel=Color3.fromRGB(34,28,17),
        Panel2=Color3.fromRGB(51,42,25), Purple=Color3.fromRGB(244,196,92),
        PurpleDark=Color3.fromRGB(142,102,37), White=Color3.fromRGB(255,249,231),
        Gray=Color3.fromRGB(176,161,130), Green=Color3.fromRGB(150,225,150),
        Border=Color3.fromRGB(105,82,42)
    }
}
local CurrentTheme = "Obsidian Purple"
local AnimatedTheme = true
local KeyboardAuraEnabled = true
local ThemeAnimationConnection
local function ApplyTheme(themeName)
    local preset = ThemePresets[themeName]
    if not preset then return end
    local old = {}
    for key, value in pairs(Theme) do old[key] = value end
    for key, value in pairs(preset) do Theme[key] = value end
    CurrentTheme = themeName

    local function remap(c)
        for key, previous in pairs(old) do
            if typeof(previous) == "Color3" and c == previous then
                return Theme[key] or c
            end
        end
        return c
    end
    for _, obj in ipairs(Screen:GetDescendants()) do
        pcall(function()
            for _, prop in ipairs({"BackgroundColor3","TextColor3","ImageColor3","ScrollBarImageColor3","Color"}) do
                local value = obj[prop]
                if typeof(value) == "Color3" then obj[prop] = remap(value) end
            end
            if obj:IsA("UIGradient") then
                local points = {}
                for _, point in ipairs(obj.Color.Keypoints) do
                    points[#points+1] = ColorSequenceKeypoint.new(point.Time, remap(point.Value))
                end
                obj.Color = ColorSequence.new(points)
            end
        end)
    end
    MainStroke.Color = Theme.Purple
    ClickSound.Volume = 0.38
end

-- Keyboard aura HUD: flashes keycaps as the user types.
local Aura = Create("Frame", {
    Name="KeyboardAura", AnchorPoint=Vector2.new(0.5,1),
    Position=UDim2.new(0.5,0,1,-24), Size=UDim2.fromOffset(390,58),
    BackgroundColor3=Theme.Panel, BackgroundTransparency=0.12,
    BorderSizePixel=0, Visible=true, ZIndex=40
}, Screen)
Corner(Aura,14)
Stroke(Aura,Theme.Purple,0.18)
local AuraKeys = {}
local auraX = 8
for i, keyName in ipairs({"W","A","S","D","SPACE","SHIFT","CTRL"}) do
    local width = keyName == "SPACE" and 74 or (keyName == "SHIFT" and 58 or (keyName == "CTRL" and 52 or 38))
    local key = Create("TextLabel", {
        Name="Key_"..keyName, Size=UDim2.fromOffset(width,34),
        Position=UDim2.fromOffset(auraX,12),
        BackgroundColor3=Theme.Panel2, Text=keyName,
        TextColor3=Theme.Gray, TextSize=11, Font=Enum.Font.GothamBold,
        BorderSizePixel=0, ZIndex=41
    }, Aura)
    Corner(key,8)
    Stroke(key,Theme.Border,0.25)
    AuraKeys[keyName] = key
    auraX = auraX + width + 5
end
Aura.Visible = KeyboardAuraEnabled
local KeySound = ClickSound:Clone()
KeySound.Name = "Ace899_Keyboard"
KeySound.Volume = 0.12
KeySound.Parent = SoundService
local KeyMap = {
    [Enum.KeyCode.W]="W",[Enum.KeyCode.A]="A",[Enum.KeyCode.S]="S",
    [Enum.KeyCode.D]="D",[Enum.KeyCode.Space]="SPACE",
    [Enum.KeyCode.LeftShift]="SHIFT",[Enum.KeyCode.RightShift]="SHIFT",
    [Enum.KeyCode.LeftControl]="CTRL",[Enum.KeyCode.RightControl]="CTRL"
}
UserInputService.InputBegan:Connect(function(input, processed)
    if not KeyboardAuraEnabled then return end
    local keyName = KeyMap[input.KeyCode]
    local key = keyName and AuraKeys[keyName]
    if key then
        Tween(key,{BackgroundColor3=Theme.PurpleDark,TextColor3=Theme.White},0.08)
        Tween(key,{Size=UDim2.fromOffset(key.Size.X.Offset,key.Size.Y.Offset+3)},0.07)
        pcall(function() KeySound:Play() end)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    local keyName = KeyMap[input.KeyCode]
    local key = keyName and AuraKeys[keyName]
    if key then
        Tween(key,{BackgroundColor3=Theme.Panel2,TextColor3=Theme.Gray,Size=UDim2.fromOffset(key.Size.X.Offset,34)},0.16)
    end
end)

task.spawn(function()
    local hue = 0
    while Screen and Screen.Parent do
        if AnimatedTheme then
            hue = (hue + 0.004) % 1
            local glow = Color3.fromHSV(hue,0.58,1)
            pcall(function()
                MainStroke.Color = glow
                Aura.UIStroke.Color = glow
                Logo.BackgroundColor3 = Theme.PurpleDark
            end)
        end
        task.wait(0.035)
    end
end)

-- SIDEBAR
local Sidebar = Create("Frame", {
    Position = UDim2.fromOffset(0, 65),
    Size = UDim2.new(0, 145, 1, -65),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)

local SideLayout = Create("UIListLayout", {
    Padding = UDim.new(0, 7),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Sidebar)

Create("UIPadding", {
    PaddingTop = UDim.new(0, 12),
    PaddingLeft = UDim.new(0, 9),
    PaddingRight = UDim.new(0, 9)
}, Sidebar)

local Content = Create("Frame", {
    Position = UDim2.fromOffset(145, 65),
    Size = UDim2.new(1, -145, 1, -65),
    BackgroundTransparency = 1
}, Main)

local Pages = {}
local CurrentPage

local function CreatePage(name)
    local page = Create("ScrollingFrame", {
        Name = name,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Theme.Purple,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Visible = false
    }, Content)

    local layout = Create("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    Create("UIPadding", {
        PaddingTop = UDim.new(0, 15),
        PaddingLeft = UDim.new(0, 17),
        PaddingRight = UDim.new(0, 17),
        PaddingBottom = UDim.new(0, 15)
    }, page)

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 35)
    end)

    Pages[name] = page
    return page
end

local function SwitchPage(name)
    for n, page in pairs(Pages) do
        page.Visible = (n == name)
    end
    CurrentPage = name
end

local function CreateNav(name, icon, order)
    local btn = Create("TextButton", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = Theme.Panel,
        Text = "  " .. icon .. "    " .. name,
        TextColor3 = Theme.Gray,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
        LayoutOrder = order
    }, Sidebar)

    Corner(btn, 9)

    btn.MouseButton1Click:Connect(function()
        SwitchPage(name)

        for _, item in ipairs(Sidebar:GetChildren()) do
            if item:IsA("TextButton") then
                Tween(item, {
                    BackgroundColor3 = Theme.Panel,
                    TextColor3 = Theme.Gray
                })
            end
        end

        Tween(btn, {
            BackgroundColor3 = Theme.PurpleDark,
            TextColor3 = Theme.White
        })
    end)

    return btn
end

-- COMPONENTS
local function Section(parent, title)
    return Create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 27),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.White,
        TextSize = 17,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

local function Label(parent, title, desc)
    local frame = Create("Frame", {
        Size = UDim2.new(1, 0, 0, desc and 55 or 42),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0
    }, parent)
    Corner(frame, 9)

    Create("TextLabel", {
        Position = UDim2.fromOffset(12, 4),
        Size = UDim2.new(1, -24, 0, 23),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.White,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left
    }, frame)

    if desc then
        Create("TextLabel", {
            Position = UDim2.fromOffset(12, 27),
            Size = UDim2.new(1, -24, 0, 18),
            BackgroundTransparency = 1,
            Text = desc,
            TextColor3 = Theme.Gray,
            TextSize = 10,
            Font = Enum.Font.Gotham,
            TextXAlignment = Enum.TextXAlignment.Left
        }, frame)
    end

    return frame
end

local function Toggle(parent, title, default, callback)
    local frame = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 43),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0
    }, parent)
    Corner(frame, 9)

    Create("TextLabel", {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(1, -75, 1, 0),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.White,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left
    }, frame)

    local state = default or false

    local button = Create("TextButton", {
        Position = UDim2.new(1, -55, 0.5, -11),
        Size = UDim2.fromOffset(43, 22),
        BackgroundColor3 = state and Theme.Purple or Theme.Panel2,
        Text = "",
        AutoButtonColor = false
    }, frame)
    Corner(button, 20)

    local dot = Create("Frame", {
        Size = UDim2.fromOffset(16, 16),
        Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.fromOffset(3, 3),
        BackgroundColor3 = Theme.White,
        BorderSizePixel = 0
    }, button)
    Corner(dot, 20)

    button.MouseButton1Click:Connect(function()
        state = not state
        Tween(button, {
            BackgroundColor3 = state and Theme.Purple or Theme.Panel2
        })
        Tween(dot, {
            Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.fromOffset(3, 3)
        })
        if callback then callback(state) end
    end)

    return frame
end

local function Dropdown(parent, title, options, callback)
    local frame = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 43),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0,
        ClipsDescendants = true
    }, parent)
    Corner(frame, 9)

    Create("TextLabel", {
        Position = UDim2.fromOffset(12, 0),
        Size = UDim2.new(0.45, 0, 0, 43),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.White,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left
    }, frame)

    local selected = options[1]

    local btn = Create("TextButton", {
        Position = UDim2.new(0.48, 0, 0, 5),
        Size = UDim2.new(0.5, -8, 0, 32),
        BackgroundColor3 = Theme.Panel2,
        Text = selected .. "   ▾",
        TextColor3 = Theme.White,
        TextSize = 11,
        Font = Enum.Font.GothamMedium
    }, frame)
    Corner(btn, 8)

    local open = false
    btn.MouseButton1Click:Connect(function()
        open = not open
        Tween(frame, {
            Size = UDim2.new(1, 0, 0, open and (43 + #options * 32) or 43)
        })
        btn.Text = selected .. (open and "   ▴" or "   ▾")
    end)

    for i, option in ipairs(options) do
        local item = Create("TextButton", {
            Position = UDim2.new(0, 8, 0, 43 + (i-1)*32),
            Size = UDim2.new(1, -16, 0, 29),
            BackgroundColor3 = Theme.Panel2,
            Text = option,
            TextColor3 = Theme.Gray,
            TextSize = 11,
            Font = Enum.Font.Gotham,
            Visible = true
        }, frame)
        Corner(item, 6)

        item.MouseButton1Click:Connect(function()
            selected = option
            btn.Text = selected .. "   ▾"
            open = false
            Tween(frame, {
                Size = UDim2.new(1, 0, 0, 43)
            })
            if callback then callback(option) end
        end)
    end

    return frame
end

local function Slider(parent, title, min, max, default, callback)
    local frame = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 65),
        BackgroundColor3 = Theme.Panel,
        BorderSizePixel = 0
    }, parent)
    Corner(frame, 9)

    Create("TextLabel", {
        Position = UDim2.fromOffset(12, 5),
        Size = UDim2.new(1, -24, 0, 20),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.White,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left
    }, frame)

    local value = Create("TextLabel", {
        Position = UDim2.new(1, -65, 0, 5),
        Size = UDim2.fromOffset(52, 20),
        BackgroundTransparency = 1,
        Text = tostring(default),
        TextColor3 = Theme.Purple,
        TextSize = 11,
        Font = Enum.Font.GothamBold,
        TextXAlignment = Enum.TextXAlignment.Right
    }, frame)

    local bar = Create("Frame", {
        Position = UDim2.fromOffset(12, 38),
        Size = UDim2.new(1, -24, 0, 5),
        BackgroundColor3 = Theme.Panel2,
        BorderSizePixel = 0
    }, frame)
    Corner(bar, 10)

    local ratio = math.clamp((default-min)/(max-min), 0, 1)

    local fill = Create("Frame", {
        Size = UDim2.new(ratio, 0, 1, 0),
        BackgroundColor3 = Theme.Purple,
        BorderSizePixel = 0
    }, bar)
    Corner(fill, 10)

    local knob = Create("Frame", {
        Size = UDim2.fromOffset(16, 16),
        Position = UDim2.new(ratio, -8, 0.5, -8),
        BackgroundColor3 = Theme.White,
        BorderSizePixel = 0
    }, bar)
    Corner(knob, 20)

    local hit = Create("TextButton", {
        Size = UDim2.new(1, 0, 0, 25),
        Position = UDim2.fromOffset(0, 28),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 5
    }, frame)

    local function SetValue(x)
        ratio = math.clamp(
            (x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X,
            0, 1
        )
        local result = math.floor((min + (max-min)*ratio) * 100 + 0.5) / 100
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        knob.Position = UDim2.new(ratio, -8, 0.5, -8)
        value.Text = tostring(result)
        if callback then callback(result) end
    end

    hit.MouseButton1Down:Connect(function()
        SetValue(UserInputService:GetMouseLocation().X)
    end)

    hit.MouseButton1Up:Connect(function() end)

    UserInputService.InputChanged:Connect(function(input)
        if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
        and input.UserInputType == Enum.UserInputType.MouseMovement
        and hit.Parent then
            local mouse = UserInputService:GetMouseLocation()
            if mouse.Y >= bar.AbsolutePosition.Y - 10
            and mouse.Y <= bar.AbsolutePosition.Y + 25 then
                SetValue(mouse.X)
            end
        end
    end)

    return frame
end
local NavButtons = {}

local Remotes = RS:WaitForChild("Remotes")
local Punch = Remotes:WaitForChild("Punch")
local PadStep = Remotes:WaitForChild("PadStep")
local ArmyAction = Remotes:WaitForChild("ArmyAction")
local UpgradeAction = Remotes:FindFirstChild("UpgradeAction")
local AdminDrum = Remotes:FindFirstChild("AdminDrum")
local AdminRF = Remotes:FindFirstChild("Admin")
local Announce = Remotes:FindFirstChild("Announce")

local ZONE_COUNT = 14
-- Ace899 UI is embedded below; no external UI framework required.

local Hub = {
	Running = true, Lang = "th", Gen = 0, Building = false,
	Conns = {}, Sync = {}, ESPObjects = {},
	PetBase = setmetatable({}, { __mode = "k" }),
	AFKCount = 0, LastAFK = 0,
	Patch = { Cmd = { base = nil, written = nil }, Income = { base = nil, written = nil } },
	Flags = {
		AutoFarm = false, FarmZone = 0, FarmTime = 20,
		AutoPunch = true, PunchDelay = 0.95, PunchRange = 11, Approach = true,
		AutoWarpRare = true,
		AutoEquipBest = false, EquipDelay = 8,
		SpeedOn = false, Speed = 74, JumpOn = false, Jump = 80,
		God = false, Fly = false, FlySpeed = 120,
		-- PET IMMORTAL
		PetGod = true, PetHP = 1, PetPinMax = true, PetLockDelay = 0.03,
		ESP = false,
		AntiAFK = true, AFKInterval = 45, AFKWalk = true, AFKJump = true, KickGuard = true,
		AutoDrum = false, DrumMult = 1, MoneyMult = 1,
		PassCmd = false, PassCoins = false,
		AdminDrumRide = false, AdminDrumArg = "none",
	},
}
getgenv().TwoK = Hub

-- ================= i18n =================
local STR = {
	title = { th = "2K | อัญเชิญกองทัพสัตว์เลี้ยง", en = "2K | Army Pets" },
	tab_lang = { th = "ภาษา", en = "LANGUAGE" },
	tab_farm = { th = "ฟาร์ม", en = "FARM" },
	tab_drum = { th = "กลอง/เงิน", en = "DRUM/MONEY" },
	tab_player = { th = "ผู้เล่น", en = "PLAYER" },
	tab_pet = { th = "สัตว์เลี้ยง", en = "PETS" },
	tab_afk = { th = "กันเด้ง AFK", en = "ANTI-AFK" },
	tab_esp = { th = "ESP", en = "ESP" },
	tab_admin = { th = "แอดมิน", en = "ADMIN" },
	sec_lang = { th = "เปลี่ยนภาษา", en = "LANGUAGE" },
	dd_lang = { th = "ภาษาเมนู", en = "Menu language" },
	dd_lang_desc = { th = "สลับไทย/อังกฤษ เมนูรีบิลด์ ค่าที่ตั้งไว้ยังอยู่", en = "Switch TH/EN, menu rebuilds, settings kept" },
	sec_autofarm = { th = "ฟาร์มอัตโนมัติ", en = "AUTO FARM" },
	tg_farm = { th = "Auto Farm (วาปทุกโซน)", en = "Auto Farm (all zones)" },
	tg_farm_desc = { th = "วาปไปแต่ละด่านแล้วตีมอนอัตโนมัติ", en = "Warps each zone and punches mobs" },
	dd_zone = { th = "เลือกโซน", en = "Zone" },
	opt_all = { th = "ทุกโซน (1-14)", en = "All zones (1-14)" },
	sl_farmtime = { th = "เวลาต่อโซน", en = "Time per zone" },
	tg_punch = { th = "Auto Punch", en = "Auto Punch" },
	tg_punch_desc = { th = "ตีมอนใกล้สุดด้วย Remotes.Punch", en = "Punch nearest mob via Remotes.Punch" },
	sl_punchdelay = { th = "ดีเลย์การตี", en = "Punch delay" },
	sl_punchrange = { th = "ระยะยืนตี", en = "Punch range" },
	tg_approach = { th = "เดินเข้าหามอนอัตโนมัติ", en = "Auto approach mob" },
	tg_warprare = { th = "วาปตามประกาศ Rare/Legend", en = "Warp on rare announce" },
	sec_drum = { th = "ตีกลอง (Command)", en = "DRUM (Command)" },
	tg_autodrum = { th = "ตีกลองอัตโนมัติ", en = "Auto Drum" },
	tg_autodrum_desc = { th = "ปักตัวบน PlaySpot ของกลองเรา + กระโดดเป็นจังหวะ (Drumming=true)", en = "Pins you on your WarDrum PlaySpot + timed jump (Drumming=true)" },
	sl_drummult = { th = "คูณตีกลอง CmdRate x", en = "Drum multiplier (CmdRate x)" },
	tg_passcmd = { th = "เปิด Pass Command x2 (client)", en = "Force Pass Command x2 (client)" },
	lbl_rate = { th = "CmdRate / Income", en = "CmdRate / Income" },
	sec_money = { th = "เงิน (Coins)", en = "MONEY (Coins)" },
	sl_moneymult = { th = "คูณเงิน Income x", en = "Money multiplier (Income x)" },
	tg_passcoins = { th = "เปิด Pass Coins x2 + EarnAnywhere (client)", en = "Force Pass Coins x2 + EarnAnywhere (client)" },
	sec_upg = { th = "อัปเกรด Drum", en = "DRUM UPGRADE" },
	btn_buydrum = { th = "วาปไปศาล + ซื้ออัปเกรด Drum", en = "Warp to shrine + buy Drum upgrade" },
	sec_admdrum = { th = "ตีกลองแอดมิน", en = "ADMIN DRUM" },
	lbl_admdrum_note = { th = "AdminDrum เป็น remote ฝั่งแอดมิน เซิร์ฟจะเช็คสิทธิ์ก่อน", en = "AdminDrum is admin-gated server side" },
	dd_admarg = { th = "อากิวเมนต์ที่ยิง", en = "Arg to fire" },
	btn_adm_drum = { th = "ยิง AdminDrum", en = "Fire AdminDrum" },
	tg_adm_ride = { th = "วาปขึ้นกลองแอดมิน + ตี", en = "Warp to admin drum + drum it" },
	lbl_admdrums = { th = "AdminDrums ในCamp: ", en = "AdminDrums in Camp: " },
	sec_equip = { th = "กองทัพ", en = "ARMY" },
	tg_equip = { th = "Auto Equip Best (วนซ้ำ)", en = "Auto Equip Best (loop)" },
	sl_equipdelay = { th = "หน่วง EquipBest", en = "EquipBest interval" },
	btn_equipnow = { th = "Equip Best เดี๋ยวนี้", en = "Equip Best now" },
	sec_move = { th = "การเคลื่อนที่", en = "MOVEMENT" },
	tg_speed = { th = "เปิด WalkSpeed", en = "Enable WalkSpeed" },
	sl_speed = { th = "WalkSpeed", en = "WalkSpeed" },
	tg_jump = { th = "เปิด JumpPower", en = "Enable JumpPower" },
	sl_jump = { th = "JumpPower", en = "JumpPower" },
	tg_god = { th = "God Mode (เลือดไม่ลด)", en = "God Mode (no damage)" },
	tg_fly = { th = "Fly (WASD + Space/Ctrl)", en = "Fly (WASD + Space/Ctrl)" },
	sl_flyspeed = { th = "ความเร็วบิน", en = "Fly speed" },
	btn_home = { th = "กลับแคมป์", en = "Back to camp" },
	sec_pet = { th = "เลือดสัตว์เลี้ยง", en = "PET HEALTH" },
	tg_petgod = { th = "Pet God (ล็อคเลือดสัตว์)", en = "Pet God (lock pet HP)" },
	tg_petgod_desc = { th = "เติม HP สัตว์ทุกตัวทุก 0.05 วิ", en = "Refills pet HP every 0.05s" },
	sl_pethp = { th = "ตัวคูณเลือดสัตว์", en = "Pet HP multiplier" },
	btn_petfull = { th = "เติมเลือดสัตว์ทันที", en = "Refill pets now" },
	lbl_petcount = { th = "สัตว์ในกอง: ", en = "Pets following: " },
	-- NEW: immortal
	sec_immortal = { th = "อมตะ (กันศัตรูตีสัตว์)", en = "PET IMMORTAL" },
	tg_immortal = { th = "สัตว์เลี้ยงไม่โดนดาเมจ (HARD LOCK)", en = "Pets Take No Damage (HARD LOCK)" },
	tg_immortal_desc = { th = "ดัก Attribute HP ทุกตัว คืนค่าในเฟรมเดียวกัน ไม่มีหลุด/กระพริบ ผูก signal ต่อสัตว์แต่ละตัว", en = "Hooks each pet's HP attribute, restores same frame, per-pet signals, no flicker/drop" },
	tg_pinmax = { th = "ตรึง MaxHP กันเซิร์ฟลดเพดาน", en = "Pin MaxHP (client)" },
	sl_lockdelay = { th = "ความถี่ลำเลียงเลือด", en = "Re-lock tick rate" },
	btn_petrelock = { th = "รีล็อคสัตว์ทั้งหมด (แก้ค้าง)", en = "Re-lock all pets (fix stuck)" },
	btn_petunlock = { th = "ปลดล็อค/เคลียร์ hook", en = "Unlock / clear hooks" },
	lbl_petlock = { th = "ล็อคอยู่ / คืนเลือด: ", en = "Locked / Restores: " },
	sec_afk = { th = "กันเด้งออกจากเซิร์ฟ (AFK Kick)", en = "ANTI-AFK KICK" },
	tg_afk = { th = "Anti-AFK หลัก (อัตโนมัติ)", en = "Main Anti-AFK (on)" },
	tg_afk_desc = { th = "กดปุ่ม/ขยับเมาส์อัตโนมัติ กันระบบเตะ AFK", en = "Auto input to beat AFK detection" },
	sl_afkint = { th = "ช่วงเวลาปลุก", en = "Wake interval" },
	tg_afkwalk = { th = "ขยับตัวเล็กน้อย (กัน AFK เช็คตำแหน่ง)", en = "Micro walk (beats position check)" },
	tg_afkjump = { th = "กระโดดเป็นระยะ", en = "Periodic jump" },
	tg_kickguard = { th = "Kick Guard (กันหลุด/รีต่อ)", en = "Kick Guard (rejoin)" },
	tg_kickguard_desc = { th = "ดักข้อความหลุด + เก็บคิวรีจอยเมื่อเทเลพอร์ต", en = "Watches disconnect prompt + queues rejoin" },
	btn_afktest = { th = "ทดสอบปลุก 1 ครั้ง", en = "Test wake now" },
	lbl_afk = { th = "ปลุกแล้ว: ", en = "Wakes: " },
	sec_esp = { th = "ESP ผู้เล่น", en = "PLAYER ESP" },
	tg_esp = { th = "Player ESP (DisplayName + @Username)", en = "Player ESP (DisplayName + @Username)" },
	tg_esp_desc = { th = "แสดงชื่อ ระยะ และไฮไลท์ตัว", en = "Shows name, distance, highlight" },
	sec_admin = { th = "เมนูแอดมิน", en = "ADMIN PANEL" },
	lbl_admin_note = { th = "ต้องมีสิทธิ์แอดมินในเซิร์ฟ (IsAdmin) ถ้าไม่มีเซิร์ฟจะปฏิเสธ", en = "Needs in-game admin (IsAdmin), server refuses otherwise" },
	btn_admin_check = { th = "ตรวจสิทธิ์แอดมิน", en = "Check admin rights" },
	btn_admin_info = { th = "เรียก Admin: info", en = "Call Admin: info" },
	btn_admin_abuse = { th = "ลอง AdminAbuse / AdminDrum", en = "Try AdminAbuse / AdminDrum" },
	btn_admin_unlock = { th = "ปลดล็อคทุกโซน (client)", en = "Unlock all zones (client)" },
	status_farm = { th = "ฟาร์มโซน: ", en = "Farming zone: " },
}
local function T(k)
	local e = STR[k]
	if not e then return k end
	return e[Hub.Lang] or e.th
end

-- ================= helpers =================
local function fmt(n)
	if type(n) ~= "number" then return tostring(n) end
	local a = math.abs(n)
	if a >= 1e12 then return string.format("%.2fT", n / 1e12) end
	if a >= 1e9 then return string.format("%.2fB", n / 1e9) end
	if a >= 1e6 then return string.format("%.2fM", n / 1e6) end
	if a >= 1e3 then return string.format("%.1fK", n / 1e3) end
	return tostring(math.floor(n))
end
local function char()
	local c = lp.Character
	return (c and c.Parent) and c or nil
end
local function hrp()
	local c = char()
	return c and c:FindFirstChild("HumanoidRootPart")
end
local function hmd()
	local c = char()
	return c and c:FindFirstChildOfClass("Humanoid")
end
local function mobPos(m)
	local ok, cf = pcall(function() return m:GetPivot() end)
	if ok and cf then return cf.Position end
	local p = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChildWhichIsA("BasePart")
	return p and p.Position
end
local function mobAlive(m)
	local hp = m:GetAttribute("HP")
	if hp ~= nil then return hp > 0 end
	local h = m:FindFirstChildOfClass("Humanoid")
	if h then return h.Health > 0 end
	return false
end
local function nearestMob(maxDist)
	local h = hrp()
	local wc = workspace:FindFirstChild("WildCreatures")
	if not (h and wc) then return nil end
	local best, bd = nil, maxDist
	for _, m in ipairs(wc:GetChildren()) do
		if mobAlive(m) then
			local p = mobPos(m)
			if p then
				local d = (p - h.Position).Magnitude
				if d < bd then bd, best = d, m end
			end
		end
	end
	return best, bd
end
local function moveNear(m)
	local c, h = char(), hrp()
	local p = mobPos(m)
	if not (c and h and p) then return end
	local hm = hmd()
	if hm then pcall(function() hm.Sit = false end) end
	pcall(function() c:PivotTo(CFrame.new(p + Vector3.new(0, 3, 6))) end)
end
local lastPunch = 0
local function punchOnce()
	if os.clock() - lastPunch < Hub.Flags.PunchDelay * 0.85 then return end
	local m = nearestMob(Hub.Flags.PunchRange + 90)
	if not m then return end
	local h, p = hrp(), mobPos(m)
	if not (h and p) then return end
	if (p - h.Position).Magnitude > Hub.Flags.PunchRange then
		if not Hub.Flags.Approach then return end
		moveNear(m)
		task.wait(0.04)
		local h2, p2 = hrp(), mobPos(m)
		if not (h2 and p2) then return end
		if (p2 - h2.Position).Magnitude > Hub.Flags.PunchRange then return end
	end
	lastPunch = os.clock()
	pcall(function() Punch:FireServer(m) end)
end
local function warpToZone(n)
	local camp = workspace:FindFirstChild("Camp")
	local pads = camp and camp:FindFirstChild("Pads")
	local pad = pads and pads:FindFirstChild("Pad_Zone" .. n)
	if not pad then return false end
	local touch = pad:FindFirstChild("Touch") or pad:FindFirstChild("Base")
	local c, h = char(), hrp()
	if not (c and h and touch) then return false end
	pcall(function() c:PivotTo(CFrame.new(touch.Position + Vector3.new(0, 3, 0))) end)
	task.wait(0.3)
	pcall(function() PadStep:FireServer(n) end)
	task.wait(0.2)
	return true
end
local function setStatus(txt)
	if Hub.UI and Hub.UI.SetStatus then pcall(function() Hub.UI:SetStatus(txt) end) end
end

-- ================= DRUM / MONEY =================
local function myPlot()
	local camp = workspace:FindFirstChild("Camp")
	local plots = camp and camp:FindFirstChild("Plots")
	local plotNum = lp:GetAttribute("Plot")
	if not plots then return nil end
	if plotNum then
		local p = plots:FindFirstChild("Plot" .. tostring(plotNum))
		if p then return p end
	end
	return nil
end
local function drumSpot()
	local plot = myPlot()
	local wd = plot and plot:FindFirstChild("WarDrum")
	return wd and wd:FindFirstChild("PlaySpot"), wd
end
local function adminDrumsFolder()
	local camp = workspace:FindFirstChild("Camp")
	return camp and camp:FindFirstChild("AdminDrums")
end
local function adminDrumTarget()
	local ad = adminDrumsFolder()
	if not ad then return nil end
	for _, d in ipairs(ad:GetChildren()) do
		if d:IsA("Model") then
			local ps = d:FindFirstChild("PlaySpot", true) or d:FindFirstChild("Skin", true)
			if ps and ps:IsA("BasePart") then return ps end
		elseif d:IsA("BasePart") then
			return d
		end
	end
	return nil
end
local function drumTarget()
	if Hub.Flags.AdminDrumRide then
		local a = adminDrumTarget()
		if a then return a end
	end
	local s = drumSpot()
	return s
end
local function patchNumber(name, state, mult)
	local cur = lp:GetAttribute(name)
	if type(cur) ~= "number" then return end
	if state.written == nil or cur ~= state.written then
		state.base = cur
	end
	if not state.base or state.base <= 0 then return end
	if type(mult) ~= "number" or mult < 1 then mult = 1 end
	local target = state.base * mult
	if cur ~= target then pcall(function() lp:SetAttribute(name, target) end) end
	state.written = target
end
local function goUpgradeShrine()
	local camp = workspace:FindFirstChild("Camp")
	local m = camp and camp:FindFirstChild("UpgradeTable")
	local shrine = m and m:FindFirstChild("UpgradeShrine")
	local c = char()
	if not (shrine and c) then return false end
	local pos
	if shrine:IsA("Model") then
		local p = shrine:FindFirstChild("Base") or shrine:FindFirstChildWhichIsA("BasePart")
		pos = p and p.Position or (shrine:GetPivot().Position)
	else
		pos = shrine.Position
	end
	if not pos then return false end
	pcall(function() c:PivotTo(CFrame.new(pos + Vector3.new(0, 4, 0))) end)
	return true
end
Hub.GoUpgradeShrine = goUpgradeShrine

-- ================= ANTI-AFK =================
local function afkTick(reason)
	Hub.AFKCount = Hub.AFKCount + 1
	Hub.LastAFK = os.time()
	pcall(function() VU:CaptureController() end)
	pcall(function() VU:ClickButton2(Vector2.new(0, 0)) end)
	pcall(function() VU:ClickButton1(Vector2.new(0.5, 0.5)) end)
	pcall(function() VU:MoveMouseInCircle(math.random(5, 40), 8, 0.1) end)
	pcall(function() if mousemoverel then mousemoverel(math.random(-40, 40), math.random(-40, 40)) end end)
	pcall(function() if mousemoveabs then mousemoveabs(math.random(200, 600), math.random(200, 500)) end end)
	local cam = workspace.CurrentCamera
	if cam then pcall(function() cam.CFrame = cam.CFrame * CFrame.Angles(0, math.rad(math.random(-2, 2)), 0) end) end
	if not Hub.Flags.AutoFarm and not Hub.Flags.AutoDrum then
		local hm = hmd()
		if hm then
			if Hub.Flags.AFKWalk then
				pcall(function()
					hm:Move(Vector3.new(0, 0, 0.4)); task.wait(0.08)
					hm:Move(Vector3.new(0, 0, -0.4)); task.wait(0.08)
					hm:Move(Vector3.zero, false)
				end)
			end
			if Hub.Flags.AFKJump then pcall(function() hm.Jump = true end) end
		end
	end
	if Hub.AFKLabel then pcall(function() Hub.AFKLabel:Set(T("lbl_afk") .. tostring(Hub.AFKCount)) end) end
end
Hub.AFK = afkTick

-- ================= fly =================
local flyBV, flyBG
local flyConns = {}
function Hub.StartFly()
	if flyBV then return end
	local h, hm = hrp(), hmd()
	if not (h and hm) then return end
	pcall(function() hm.PlatformStand = true end)
	flyBV = Instance.new("BodyVelocity")
	flyBV.Name = "2KFlyVel"
	flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
	flyBV.Velocity = Vector3.zero
	flyBV.Parent = h
	flyBG = Instance.new("BodyGyro")
	flyBG.Name = "2KFlyGyro"
	flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
	flyBG.P = 12000
	flyBG.D = 400
	flyBG.CFrame = h.CFrame
	flyBG.Parent = h
	flyConns[#flyConns + 1] = RunService.RenderStepped:Connect(function()
		if not Hub.Flags.Fly then return end
		if not (flyBV and flyBV.Parent) then return end
		local cam = workspace.CurrentCamera
		if not cam then return end
		local dir = Vector3.zero
		if UIS:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.yAxis end
		if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.yAxis end
		if dir.Magnitude > 0 then dir = dir.Unit end
		flyBV.Velocity = dir * Hub.Flags.FlySpeed
		flyBG.CFrame = CFrame.new(h.Position) * cam.CFrame.Rotation
	end)
end
function Hub.StopFly()
	for _, c in ipairs(flyConns) do pcall(function() c:Disconnect() end) end
	flyConns = {}
	if flyBV then pcall(function() flyBV:Destroy() end); flyBV = nil end
	if flyBG then pcall(function() flyBG:Destroy() end); flyBG = nil end
	local hm = hmd()
	if hm then pcall(function() hm.PlatformStand = false end) end
end

-- ================= ESP =================
local function removeObj(o)
	pcall(function() if o and o.Destroy then o:Destroy() end end)
end
function Hub.ClearESP()
	for _, o in ipairs(Hub.ESPObjects) do removeObj(o) end
	Hub.ESPObjects = {}
	for _, plr in ipairs(Players:GetPlayers()) do
		local c = plr.Character
		if c then
			removeObj(c:FindFirstChild("2KESpHL"))
			local head = c:FindFirstChild("Head")
			if head then removeObj(head:FindFirstChild("2KESp")) end
		end
	end
end
local function buildESP(plr)
	if plr == lp then return end
	local c = plr.Character
	if not c then return end
	local head = c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart")
	if not head then return end
	if head:FindFirstChild("2KESp") then return end
	local bb = Instance.new("BillboardGui")
	bb.Name = "2KESp"
	bb.Adornee = head
	bb.Size = UDim2.new(0, 220, 0, 40)
	bb.StudsOffset = Vector3.new(0, 2.6, 0)
	bb.AlwaysOnTop = true
	bb.Parent = head
	local tl = Instance.new("TextLabel")
	tl.Name = "Txt"
	tl.BackgroundTransparency = 1
	tl.Size = UDim2.new(1, 0, 1, 0)
	tl.Font = Enum.Font.GothamBold
	tl.TextSize = 14
	tl.TextWrapped = true
	tl.TextColor3 = Color3.fromRGB(140, 225, 255)
	tl.TextStrokeTransparency = 0.2
	tl.TextStrokeColor3 = Color3.new(0, 0, 0)
	tl.Text = plr.DisplayName .. "\n@" .. plr.Name
	tl.Parent = bb
	local hl = Instance.new("Highlight")
	hl.Name = "2KESpHL"
	hl.Adornee = c
	hl.FillColor = Color3.fromRGB(90, 200, 255)
	hl.OutlineColor = Color3.fromRGB(255, 255, 255)
	hl.FillTransparency = 0.72
	hl.OutlineTransparency = 0.1
	hl.Parent = c
	Hub.ESPObjects[#Hub.ESPObjects + 1] = bb
	Hub.ESPObjects[#Hub.ESPObjects + 1] = hl
end

-- ================= PETS: list =================
local function myPets()
	local out = {}
	local fol = workspace:FindFirstChild("Followers")
	if not fol then return out end
	local pre = lp.Name .. "_"
	for _, p in ipairs(fol:GetChildren()) do
		if p:IsA("Model") and p.Name:sub(1, #pre) == pre then
			out[#out + 1] = p
		end
	end
	return out
end
local function isMyPet(p)
	if not (p and p:IsA("Model")) then return false end
	return p.Name:sub(1, #lp.Name + 1) == (lp.Name .. "_")
end

-- ================= PET IMMORTAL HARD LOCK =================
--[[ ออกแบบให้ "ไม่บัค":
     1) ผูก signal ต่อสัตว์แต่ละตัว (GetAttributeChangedSignal("HP"/"MaxHP") + Humanoid.HealthChanged)
        → คืนค่าในเฟรมเดียวกันที่เซิร์ฟเขียนทับ ไม่ต้องรอ loop
     2) เก็บ base HP ต่อตัวแบบ weak table → ไม่มี memory leak, ค่าไม่ค้าง
     3) ผูก AncestryChanged เพื่อ disconnect + ลบ state เมื่อสัตว์หาย/เปลี่ยนตัว
     4) กันลูปไม่จบ: เขียนเฉพาะเมื่อค่าต่างจากเป้าเกิน 0.5 เท่านั้น
     5) มี sweep loop สำรอง + rescan หาสัตว์ใหม่ทุก 0.35 วิ
]]
local PetLock = {
	State = setmetatable({}, { __mode = "k" }), -- [pet] = { base = n, conns = {}, uid = n }
	Restores = 0,
	Locked = 0,
	UID = 0,
	Ready = false,
}
Hub.PetLock = PetLock
local detachPet -- forward

local function lockTarget(st)
	local mult = tonumber(Hub.Flags.PetHP) or 1
	if mult < 1 then mult = 1 end
	if mult > 1000 then mult = 1000 end
	local base = tonumber(st.base) or 0
	if base <= 0 then base = 1 end
	return base * mult
end

local function applyLock(p, st)
	if not (p and p.Parent and st) then return end
	if not Hub.Running or not Hub.Flags.PetGod then return end
	local target = lockTarget(st)
	local wrote = false
	pcall(function()
		local maxHP = p:GetAttribute("MaxHP")
		if type(maxHP) == "number" and maxHP > st.base then st.base = maxHP end
		local hp = p:GetAttribute("HP")
		if type(hp) == "number" then
			if hp < target - 0.5 then
				p:SetAttribute("HP", target)
				wrote = true
			end
		else
			p:SetAttribute("HP", target)
			wrote = true
		end
		if Hub.Flags.PetPinMax then
			if type(maxHP) ~= "number" or maxHP < target - 0.5 then
				p:SetAttribute("MaxHP", target)
			end
		end
		local hm = p:FindFirstChildOfClass("Humanoid")
		if hm and hm.Health < hm.MaxHealth then hm.Health = hm.MaxHealth end
	end)
	if wrote then
		PetLock.Restores = PetLock.Restores + 1
		st.last = os.clock()
	end
end

detachPet = function(p)
	local st = PetLock.State[p]
	if st then
		for _, c in ipairs(st.conns) do pcall(function() c:Disconnect() end) end
		st.conns = {}
		PetLock.State[p] = nil
		PetLock.Locked = math.max(0, PetLock.Locked - 1)
	end
	Hub.PetBase[p] = nil
end

local function attachPet(p)
	if not isMyPet(p) then return end
	if PetLock.State[p] then return end
	local st = { base = 0, conns = {}, last = 0, uid = 0 }
	PetLock.UID = PetLock.UID + 1
	st.uid = PetLock.UID
	local hp = tonumber(p:GetAttribute("HP")) or 0
	local maxHP = tonumber(p:GetAttribute("MaxHP")) or 0
	st.base = math.max(maxHP, hp, 1)
	Hub.PetBase[p] = st.base
	PetLock.State[p] = st
	PetLock.Locked = PetLock.Locked + 1

	-- 1) attribute hooks (ไม่ yield ใน signal)
	local okA = pcall(function()
		st.conns[#st.conns + 1] = p:GetAttributeChangedSignal("HP"):Connect(function()
			if not (Hub.Running and Hub.Flags.PetGod) then return end
			task.defer(applyLock, p, st)
		end)
		st.conns[#st.conns + 1] = p:GetAttributeChangedSignal("MaxHP"):Connect(function()
			local m = tonumber(p:GetAttribute("MaxHP")) or 0
			if m > st.base then st.base = m; Hub.PetBase[p] = m end
			if not (Hub.Running and Hub.Flags.PetGod) then return end
			task.defer(applyLock, p, st)
		end)
	end)
	if not okA then Hub.PetLock.Err = "attr hook fail" end

	-- 2) humanoid visual lock
	pcall(function()
		local hm = p:FindFirstChildOfClass("Humanoid")
		if hm then
			st.conns[#st.conns + 1] = hm.HealthChanged:Connect(function(h)
				if Hub.Running and Hub.Flags.PetGod and h < hm.MaxHealth then
					hm.Health = hm.MaxHealth
				end
			end)
		end
	end)

	-- 3) children added later (humanoid/parts สร้างช้า)
	pcall(function()
		st.conns[#st.conns + 1] = p.ChildAdded:Connect(function(ch)
			if ch:IsA("Humanoid") and Hub.Running and Hub.Flags.PetGod and Hub.Flags.PetPinMax then
				task.defer(applyLock, p, st)
			end
		end)
	end)

	-- 4) cleanup
	pcall(function()
		st.conns[#st.conns + 1] = p.AncestryChanged:Connect(function(_, parent)
			if not parent then detachPet(p) end
		end)
		st.conns[#st.conns + 1] = p.Destroying:Connect(function() detachPet(p) end)
	end)

	if Hub.Flags.PetGod then applyLock(p, st) end
end

local function scanPets()
	local pets = myPets()
	local alive = {}
	for _, p in ipairs(pets) do
		alive[p] = true
		if not PetLock.State[p] then attachPet(p) end
	end
	-- เคลียร์ state ของสัตว์ที่ไม่อยู่ในลิสต์แล้ว (กันค้าง/บั๊กนับผิด)
	for p in pairs(PetLock.State) do
		if not alive[p] or not p.Parent then detachPet(p) end
	end
	return #pets
end

local function lockPass()
	local n = 0
	for p, st in pairs(PetLock.State) do
		if p.Parent then
			applyLock(p, st)
			n = n + 1
		else
			detachPet(p)
		end
	end
	return n
end

function Hub.RefillPets()
	scanPets()
	return lockPass()
end
function Hub.RelockPets()
	for p in pairs(PetLock.State) do detachPet(p) end
	scanPets()
	return lockPass()
end
function Hub.ClearPetLock()
	for p in pairs(PetLock.State) do detachPet(p) end
	PetLock.Locked = 0
end

-- Followers watch (ผูกใหม่ทันทีเมื่อมีสัตว์เกิด)
do
	local function hookFollowers(fol)
		if not fol then return end
		if Hub.PetFolConn then pcall(function() Hub.PetFolConn:Disconnect() end) end
		Hub.PetFolConn = fol.ChildAdded:Connect(function(ch)
			if isMyPet(ch) then
				task.defer(function()
					attachPet(ch)
					task.wait(0.15)
					local st = PetLock.State[ch]
					if st and Hub.Flags.PetGod then applyLock(ch, st) end
				end)
			end
		end)
	end
	hookFollowers(workspace:FindFirstChild("Followers"))
	workspace.ChildAdded:Connect(function(ch)
		if ch.Name == "Followers" then
			task.wait(0.2)
			hookFollowers(ch)
			task.defer(scanPets)
		end
	end)
end

-- ================= admin =================
local function tryAdmin(label, ...)
	local args = table.pack(...)
	if not AdminRF then
		if Hub.UI then pcall(function() Hub.UI:Notify({ Title = "Admin", Text = "Admin remote not found", Duration = 5 }) end) end
		return
	end
	local ok, r = pcall(function() return AdminRF:InvokeServer(table.unpack(args, 1, args.n)) end)
	local txt
	if not ok then
		txt = "error: " .. tostring(r)
	elseif type(r) == "table" then
		local parts = {}
		for k, v in pairs(r) do parts[#parts + 1] = tostring(k) .. "=" .. tostring(v) end
		txt = (#parts > 0) and table.concat(parts, ", ") or "{}"
	else
		txt = tostring(r)
	end
	print("[2K Admin]", label, "->", txt)
	if Hub.UI then pcall(function() Hub.UI:Notify({ Title = "Admin: " .. label, Text = txt, Duration = 6 }) end) end
end
local function fireAdminDrum(arg)
	if not AdminDrum then
		if Hub.UI then pcall(function() Hub.UI:Notify({ Title = "AdminDrum", Text = "remote not found", Duration = 5 }) end) end
		return
	end
	if arg == "none" or arg == nil then
		pcall(function() AdminDrum:FireServer() end)
	elseif arg == "1" then
		pcall(function() AdminDrum:FireServer(1) end)
	else
		pcall(function() AdminDrum:FireServer(arg) end)
	end
	task.wait(0.4)
	local ad = adminDrumsFolder()
	local txt = ad and ("AdminDrums children = " .. tostring(#ad:GetChildren())) or "AdminDrums = nil (เซิร์ฟไม่สร้างให้)"
	print("[2K AdminDrum] arg=" .. tostring(arg) .. " -> " .. txt)
	if Hub.UI then pcall(function() Hub.UI:Notify({ Title = "AdminDrum", Text = txt, Duration = 6 }) end) end
end
Hub.FireAdminDrum = fireAdminDrum

-- ================= UI =================
function Hub.BuildUI()
    Hub.Gen = Hub.Gen + 1
    Hub.Building = true
    Hub.Sync = {}

    local names = {
        {"บ้าน", "⌂"}, {"ฟาร์ม", "⚔"}, {"กลอง/เงิน", "◈"},
        {"ผู้เล่น", "♙"}, {"สัตว์เลี้ยง", "◇"}, {"กัน AFK", "◷"},
        {"ESP", "◎"}, {"แอดมิน", "⚙"}, {"ธีม & เอฟเฟกต์", "✧"}
    }
    local pageMap = {}
    local function SelectNav(name)
        SwitchPage(name)
        for n, btn in pairs(NavButtons) do
            local active = n == name
            Tween(btn, {BackgroundColor3 = active and Theme.PurpleDark or Theme.Panel, TextColor3 = active and Theme.White or Theme.Gray})
        end
    end
    for i, item in ipairs(names) do
        pageMap[item[1]] = CreatePage(item[1])
        NavButtons[item[1]] = CreateNav(item[1], item[2], i)
    end
    local function go(name) SelectNav(name) end
    local function section(page, title) Section(page, title) end
    local function toggle(page, title, key, callback)
        Toggle(page, title, Hub.Flags[key], function(v)
            Hub.Flags[key] = v
            if callback then callback(v) end
        end)
    end
    local function slider(page, title, key, mn, mx, callback)
        Slider(page, title, mn, mx, Hub.Flags[key], function(v)
            Hub.Flags[key] = v
            if callback then callback(v) end
        end)
    end
    local function liveLabel(parent, title, initial)
        local frame = Label(parent, title, initial or "")
        local labels = {}
        for _, child in ipairs(frame:GetChildren()) do
            if child:IsA("TextLabel") then labels[#labels + 1] = child end
        end
        return { Set = function(_, value)
            if labels[2] then labels[2].Text = tostring(value)
            elseif labels[1] then labels[1].Text = tostring(value) end
        end }
    end
    local function button(page, title, callback)
        local b = Create("TextButton", {
            Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = Theme.PurpleDark,
            Text = title, TextColor3 = Theme.White, TextSize = 12,
            Font = Enum.Font.GothamBold, AutoButtonColor = true
        }, page)
        Corner(b, 9)
        b.MouseButton1Click:Connect(function() pcall(callback) end)
    end
    local function dropdown(page, title, options, initial, callback)
        Dropdown(page, title, options, function(v) if callback then callback(v) end end)
    end

    -- Home
    local home = pageMap["บ้าน"]
    section(home, "ACE899 PRO  /  COMMAND CENTER")
    Label(home, "ยินดีต้อนรับ", lp.DisplayName)
    Label(home, "สถานะระบบ", "ACE899 PRO Dashboard • Army Pets Hub v2")
    Label(home, "ผู้เล่น", "@" .. lp.Name)
    Label(home, "จำนวนสัตว์เลี้ยง", tostring(#myPets()))
    Label(home, "คีย์เปิด/ปิดเมนู", "RightControl")
    Label(home, "UI MODE", "Premium • Animated Theme • Click Audio")
    button(home, "กลับไปหน้า Farm", function() go("ฟาร์ม") end)

    -- Themes & visual effects
    local visual = pageMap["ธีม & เอฟเฟกต์"]
    section(visual, "ACE899 PRO  /  VISUAL STUDIO")
    Label(visual, "ปรับแต่งหน้าตา UI", "เลือกสีหลักและเอฟเฟกต์ที่ต้องการได้ทันที")
    Label(visual, "ธีมปัจจุบัน", CurrentTheme)
    for _, themeName in ipairs({"Obsidian Purple","Cyber Blue","Crimson Luxe","Emerald","Gold Royal"}) do
        button(visual, "◈  "..themeName, function()
            ApplyTheme(themeName)
            setStatus("Theme: "..themeName)
        end)
    end
    section(visual, "LIVE EFFECTS")
    Toggle(visual, "ธีมเคลื่อนไหว / RGB Aura", AnimatedTheme, function(v)
        AnimatedTheme = v
        if not v then
            MainStroke.Color = Theme.Purple
            Aura.UIStroke.Color = Theme.Purple
        end
    end)
    Toggle(visual, "Keyboard Aura (W A S D)", KeyboardAuraEnabled, function(v)
        KeyboardAuraEnabled = v
        Aura.Visible = v
    end)
    Label(visual, "คีย์ลัด", "RightControl = เปิด/ปิดเมนู • W A S D = Keyboard Aura")
    Label(visual, "เสียง UI", "เสียงคลิกปุ่มและเสียงกดคีย์บอร์ดเปิดใช้งานอยู่")

    -- Farm
    local farm = pageMap["ฟาร์ม"]
    section(farm, "AUTO FARM")
    toggle(farm, "เปิดฟาร์มอัตโนมัติ", "AutoFarm")
    local zones = {"ทุกโซน (1-14)"}
    for i=1, ZONE_COUNT do zones[#zones+1] = "Zone "..i end
    dropdown(farm, "เลือกโซน", zones, nil, function(v)
        Hub.Flags.FarmZone = v == "ทุกโซน (1-14)" and 0 or (tonumber(string.match(v, "%d+")) or 0)
    end)
    slider(farm, "เวลาต่อโซน (วินาที)", "FarmTime", 5, 90)
    toggle(farm, "Auto Punch", "AutoPunch")
    slider(farm, "ดีเลย์การตี", "PunchDelay", 0.3, 3)
    slider(farm, "ระยะตี", "PunchRange", 5, 40)
    toggle(farm, "เดินเข้าหามอนอัตโนมัติ", "Approach")
    toggle(farm, "วาร์ปตามประกาศ Rare/Legend", "AutoWarpRare")
    section(farm, "ARMY")
    toggle(farm, "Auto Equip Best", "AutoEquipBest")
    slider(farm, "หน่วงเวลา Equip", "EquipDelay", 2, 60)
    button(farm, "Equip Best ตอนนี้", function()
        pcall(function() ArmyAction:InvokeServer("equipBest") end)
        setStatus("EquipBest")
    end)

    -- Drum / Money
    local drum = pageMap["กลอง/เงิน"]
    section(drum, "DRUM")
    toggle(drum, "ตีกลองอัตโนมัติ", "AutoDrum", function(v)
        if v and not drumSpot() then setStatus("ไม่พบ WarDrum.PlaySpot") end
    end)
    slider(drum, "ตัวคูณ CmdRate", "DrumMult", 1, 50)
    toggle(drum, "Pass Command x2 (Client)", "PassCmd", function(v)
        pcall(function() lp:SetAttribute("Pass_Command2x", v and true or nil) end)
    end)
    Hub.RateLabel = liveLabel(drum, "CmdRate / Income", "กำลังอ่านค่า...")
    section(drum, "MONEY")
    slider(drum, "ตัวคูณ Income", "MoneyMult", 1, 50)
    toggle(drum, "Pass Coins x2 (Client)", "PassCoins", function(v)
        pcall(function()
            lp:SetAttribute("Pass_Coins2x", v and true or nil)
            lp:SetAttribute("Pass_EarnAnywhere", v and true or nil)
        end)
    end)
    section(drum, "UPGRADE / ADMIN DRUM")
    button(drum, "ซื้อ Drum Upgrade", function()
        if not UpgradeAction then setStatus("UpgradeAction remote not found") return end
        goUpgradeShrine(); task.wait(0.6)
        local ok, r = pcall(function() return UpgradeAction:InvokeServer("buy", "Drum") end)
        setStatus("Drum buy: " .. (ok and tostring(r) or tostring(r)))
    end)
    dropdown(drum, "Admin Drum Argument", {"none", "on", "start", "1"}, nil, function(v)
        Hub.Flags.AdminDrumArg = v
    end)
    button(drum, "Fire Admin Drum", function() fireAdminDrum(Hub.Flags.AdminDrumArg) end)
    toggle(drum, "Admin Drum Ride", "AdminDrumRide", function(v)
        if v then
            if not adminDrumsFolder() then setStatus("ยังไม่มี AdminDrums") else Hub.Flags.AutoDrum = true end
        end
    end)
    Hub.AdminDrumLabel = liveLabel(drum, "AdminDrums ใน Camp", "กำลังตรวจสอบ...")

    -- Player
    local player = pageMap["ผู้เล่น"]
    section(player, "MOVEMENT")
    toggle(player, "เปิด WalkSpeed", "SpeedOn")
    slider(player, "WalkSpeed", "Speed", 16, 400)
    toggle(player, "เปิด JumpPower", "JumpOn")
    slider(player, "JumpPower", "Jump", 50, 500)
    toggle(player, "God Mode", "God", function(v)
        if v then local h = hmd(); if h then h.Health = h.MaxHealth end end
    end)
    toggle(player, "Fly (WASD + Space/Ctrl)", "Fly", function(v)
        if v then Hub.StartFly() else Hub.StopFly() end
    end)
    slider(player, "Fly Speed", "FlySpeed", 20, 600)
    button(player, "กลับแคมป์", function()
        local camp = workspace:FindFirstChild("Camp")
        local spawn = camp and camp:FindFirstChild("CampSpawn")
        local c = char()
        if c and spawn then c:PivotTo(CFrame.new(spawn.Position + Vector3.new(0,5,0))) end
    end)

    -- Pets
    local pets = pageMap["สัตว์เลี้ยง"]
    section(pets, "PET IMMORTAL")
    toggle(pets, "Pet God / ล็อคเลือดสัตว์", "PetGod", function(v)
        if v then task.defer(function() Hub.RelockPets() end) else Hub.ClearPetLock() end
    end)
    toggle(pets, "ตรึง MaxHP", "PetPinMax")
    slider(pets, "ตัวคูณเลือดสัตว์", "PetHP", 1, 100)
    slider(pets, "ความถี่ล็อคเลือด", "PetLockDelay", 0.02, 0.3)
    button(pets, "เติมเลือดสัตว์ทันที", function() setStatus("Pets refilled: "..tostring(Hub.RefillPets())) end)
    button(pets, "Relock สัตว์ทั้งหมด", function() setStatus("Relocked: "..tostring(Hub.RelockPets())) end)
    button(pets, "ปลดล็อค / Clear Hooks", function()
        Hub.Flags.PetGod = false; Hub.ClearPetLock(); setStatus("Pet hooks cleared")
    end)
    Hub.PetLockLabel = liveLabel(pets, "Pet Lock", "0 / 0")
    Hub.PetCountLabel = liveLabel(pets, "Pets Following", tostring(#myPets()))

    -- Anti AFK
    local afk = pageMap["กัน AFK"]
    section(afk, "ANTI-AFK")
    toggle(afk, "Anti-AFK หลัก", "AntiAFK")
    slider(afk, "ช่วงเวลาปลุก (วินาที)", "AFKInterval", 15, 300)
    toggle(afk, "ขยับตัวเล็กน้อย", "AFKWalk")
    toggle(afk, "กระโดดเป็นระยะ", "AFKJump")
    toggle(afk, "Kick Guard", "KickGuard")
    button(afk, "ทดสอบปลุก 1 ครั้ง", function()
        pcall(afkTick, "test"); setStatus("ปลุกแล้ว: "..tostring(Hub.AFKCount))
    end)
    Hub.AFKLabel = liveLabel(afk, "AFK Wakes", tostring(Hub.AFKCount))

    -- ESP
    local esp = pageMap["ESP"]
    section(esp, "PLAYER ESP")
    toggle(esp, "Player ESP", "ESP", function(v)
        if v then for _, p in ipairs(Players:GetPlayers()) do pcall(buildESP, p) end
        else Hub.ClearESP() end
    end)
    Label(esp, "ข้อมูล", "แสดงชื่อ ระยะ และไฮไลท์ผู้เล่น")

    -- Admin / diagnostics
    local admin = pageMap["แอดมิน"]
    section(admin, "ADMIN / DIAGNOSTICS")
    Label(admin, "หมายเหตุ", "คำสั่งบางอย่างขึ้นอยู่กับสิทธิ์และ Remote ของเกม")
    button(admin, "ตรวจสอบ IsAdmin", function()
        setStatus("IsAdmin="..tostring(lp:GetAttribute("IsAdmin")))
    end)
    button(admin, "ขอข้อมูล Admin", function() tryAdmin("info", "info") end)
    button(admin, "ตรวจสอบ AdminDrum", function()
        local f = adminDrumsFolder(); setStatus("AdminDrums="..tostring(f and #f:GetChildren() or 0))
    end)

    -- Status and compatibility layer used by the original hub loops.
    Hub.StatusLabel = Label(home, "STATUS", "Ready")
    Hub.UI = {
        Destroy = function() if Screen and Screen.Parent then Screen:Destroy() end end,
        SetStatus = function(_, msg)
            if Hub.StatusLabel then
                local label = Hub.StatusLabel:FindFirstChildWhichIsA("TextLabel")
                if label then label.Text = tostring(msg) end
            end
        end,
        Notify = function(_, data)
            if data then warn("[ACE899 PRO] "..tostring(data.Title)..": "..tostring(data.Text)) end
        end
    }
    Hub.Building = false
    SelectNav("บ้าน")
    print("[ACE899 PRO] Army Pets Hub connected | generation", Hub.Gen)
end


function Hub.Stop()
	Hub.Running = false
	pcall(function() Hub.ClearPetLock() end)
	if Hub.PetFolConn then pcall(function() Hub.PetFolConn:Disconnect() end); Hub.PetFolConn = nil end
	for _, c in ipairs(Hub.Conns) do pcall(function() c:Disconnect() end) end
	Hub.Conns = {}
	pcall(function() Hub.StopFly() end)
	pcall(function() Hub.ClearESP() end)
	if Hub.UI then pcall(function() Hub.UI:Destroy() end) end
	Hub.UI = nil
end

-- ================= character / player events =================
Hub.Conns[#Hub.Conns + 1] = lp.CharacterAdded:Connect(function()
	task.wait(1)
	Hub.PetBase = setmetatable({}, { __mode = "k" })
	if Hub.Flags.Fly then
		pcall(function() Hub.StopFly() end)
		task.wait(0.4)
		pcall(function() Hub.StartFly() end)
	end
	if Hub.Flags.ESP then
		for _, plr in ipairs(Players:GetPlayers()) do pcall(buildESP, plr) end
	end
	task.defer(scanPets)
end)

local function hookPlayer(plr)
	plr.CharacterAdded:Connect(function()
		task.wait(0.8)
		if Hub.Flags.ESP then pcall(buildESP, plr) end
	end)
end
for _, plr in ipairs(Players:GetPlayers()) do hookPlayer(plr) end
Players.PlayerAdded:Connect(hookPlayer)

-- ================= ANTI-AFK hooks =================
Hub.Conns[#Hub.Conns + 1] = lp.Idled:Connect(function()
	if not Hub.Flags.AntiAFK then return end
	pcall(afkTick, "idled")
end)

task.spawn(function()
	while Hub.Running do
		if Hub.Flags.AntiAFK then
			pcall(afkTick, "timer")
			task.wait(math.max(Hub.Flags.AFKInterval, 10))
		else
			task.wait(1)
		end
	end
end)

-- Kick guard
task.spawn(function()
	while Hub.Running do
		if Hub.Flags.KickGuard then
			pcall(function()
				if queue_on_teleport then
					queue_on_teleport([[
local TS = game:GetService("TeleportService")
local P = game:GetService("Players")
task.wait(8)
pcall(function() TS:TeleportToPlaceInstance(game.PlaceId, game.JobId, P.LocalPlayer) end)
]])
				end
			end)
			pcall(function()
				local cg = (gethui and gethui()) or game:GetService("CoreGui")
				local pg = cg:FindFirstChild("RobloxPromptGui")
				local po = pg and pg:FindFirstChild("promptOverlay")
				if po then
					for _, d in ipairs(po:GetDescendants()) do
						if d:IsA("TextButton") then
							local t = string.lower(d.Text or "")
							if string.find(t, "reconnect") or string.find(t, "rejoin") or string.find(t, "leave") then
								pcall(function() firesignal(d.MouseButton1Click) end)
								break
							end
						end
					end
				end
			end)
		end
		task.wait(5)
	end
end)

-- ================= announce =================
if Announce then
	Announce.OnClientEvent:Connect(function(payload)
		if type(payload) ~= "table" then return end
		Hub.LastAnnounce = payload
		if Hub.Flags.AutoWarpRare and payload.zoneNum then
			task.spawn(function() pcall(warpToZone, tonumber(payload.zoneNum) or 1) end)
		end
	end)
end

-- ================= loops =================
RunService.Heartbeat:Connect(function()
	local hm = hmd()
	if not hm then return end
	if Hub.Flags.SpeedOn and hm.WalkSpeed ~= Hub.Flags.Speed then hm.WalkSpeed = Hub.Flags.Speed end
	if Hub.Flags.JumpOn then
		pcall(function()
			hm.UseJumpPower = true
			if hm.JumpPower ~= Hub.Flags.Jump then hm.JumpPower = Hub.Flags.Jump end
		end)
	end
	if Hub.Flags.God and hm.Health < hm.MaxHealth then hm.Health = hm.MaxHealth end
end)

-- PET IMMORTAL: sweep + rescan loop
task.spawn(function()
	local lastScan = 0
	while Hub.Running do
		if Hub.Flags.PetGod then
			local now = os.clock()
			if now - lastScan > 0.35 then
				lastScan = now
				pcall(scanPets)
			end
			pcall(lockPass)
			task.wait(math.clamp(Hub.Flags.PetLockDelay, 0.02, 0.3))
		else
			task.wait(0.2)
		end
	end
end)

-- pet/lock label refresh
task.spawn(function()
	while Hub.Running do
		if Hub.PetLockLabel then
			local c = #myPets()
			pcall(function()
				Hub.PetLockLabel:Set(T("lbl_petlock") .. tostring(PetLock.Locked) .. " / " .. tostring(PetLock.Restores))
			end)
			if Hub.PetCountLabel then pcall(function() Hub.PetCountLabel:Set(T("lbl_petcount") .. tostring(c)) end) end
		end
		task.wait(0.5)
	end
end)

task.spawn(function() -- auto punch
	while Hub.Running do
		if Hub.Flags.AutoPunch and not Hub.Flags.AutoFarm then pcall(punchOnce) end
		task.wait(math.max(Hub.Flags.PunchDelay * 0.9, 0.15))
	end
end)

task.spawn(function() -- auto equip best
	while Hub.Running do
		if Hub.Flags.AutoEquipBest then pcall(function() ArmyAction:InvokeServer("equipBest") end) end
		task.wait(math.max(Hub.Flags.EquipDelay, 2))
	end
end)

task.spawn(function() -- AUTO DRUM (pin + jump)
	local lastJump = 0
	while Hub.Running do
		if Hub.Flags.AutoDrum and not Hub.Flags.AutoFarm then
			local target = drumTarget()
			local c, h = char(), hrp()
			if target and c and h then
				pcall(function()
					local hm = hmd()
					if hm then hm.Sit = false end
					h.CFrame = CFrame.new(target.Position + Vector3.new(0, 3.2, 0))
					h.AssemblyLinearVelocity = Vector3.zero
					local now = os.clock()
					if hm and (now - lastJump) > 0.45 then
						lastJump = now
						hm.Jump = true
					end
				end)
			end
			task.wait(0.03)
		else
			task.wait(0.25)
		end
	end
end)

task.spawn(function() -- DRUM + MONEY multiplier patch
	while Hub.Running do
		pcall(patchNumber, "CmdRate", Hub.Patch.Cmd, Hub.Flags.DrumMult)
		pcall(patchNumber, "Income", Hub.Patch.Income, Hub.Flags.MoneyMult)
		if Hub.Flags.PassCmd then pcall(function() lp:SetAttribute("Pass_Command2x", true) end) end
		if Hub.Flags.PassCoins then
			pcall(function()
				lp:SetAttribute("Pass_Coins2x", true)
				lp:SetAttribute("Pass_EarnAnywhere", true)
			end)
		end
		if Hub.RateLabel then
			local cmdRate = lp:GetAttribute("CmdRate") or 0
			local inc = lp:GetAttribute("Income") or 0
			pcall(function()
				Hub.RateLabel:Set(T("lbl_rate") .. ": " .. fmt(cmdRate) .. " / " .. fmt(inc) .. "  | Drumming=" .. tostring(lp:GetAttribute("Drumming")))
			end)
		end
		if Hub.AdminDrumLabel then
			local ad = adminDrumsFolder()
			pcall(function()
				Hub.AdminDrumLabel:Set(T("lbl_admdrums") .. (ad and tostring(#ad:GetChildren()) or "nil"))
			end)
		end
		task.wait(0.15)
	end
end)

task.spawn(function() -- auto farm
	while Hub.Running do
		if Hub.Flags.AutoFarm then
			local order = {}
			if Hub.Flags.FarmZone == 0 then
				for i = 1, ZONE_COUNT do order[#order + 1] = i end
			else
				order[1] = Hub.Flags.FarmZone
			end
			for _, z in ipairs(order) do
				if not (Hub.Running and Hub.Flags.AutoFarm) then break end
				pcall(warpToZone, z)
				setStatus(T("status_farm") .. z)
				local t0 = os.clock()
				while Hub.Running and Hub.Flags.AutoFarm and (os.clock() - t0) < Hub.Flags.FarmTime do
					if Hub.Flags.AutoPunch then pcall(punchOnce) end
					task.wait(0.08)
				end
			end
		end
		task.wait(0.2)
	end
end)

Hub.BuildUI()
ApplyTheme(CurrentTheme)
pcall(scanPets)
pcall(lockPass)
print("ACE899 PRO loaded | gen", Hub.Gen, "| pets", #myPets(), "| PetGod", tostring(Hub.Flags.PetGod), "| locked", PetLock.Locked)
