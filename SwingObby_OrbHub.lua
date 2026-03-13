--[[
    Orb Hub | Swing Obby For Brainrots
    Key: orbhub
    Discord: https://discord.gg/AG9bjcurht
--]]

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local CoreGui          = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local Workspace        = game:GetService("Workspace")
local Lighting         = game:GetService("Lighting")

local lp = Players.LocalPlayer

-- Clean up old instances
pcall(function()
    for _, name in ipairs({"OrbHub_KeyUI", "OrbHub_SwingObby"}) do
        local old = CoreGui:FindFirstChild(name)
        if old then old:Destroy() end
    end
end)

-------------------------------------------------------------------------
-- KEY SYSTEM
-------------------------------------------------------------------------
local VALID_KEY    = "orbhub"
local DISCORD_LINK = "https://discord.gg/AG9bjcurht"

local KeyGui = Instance.new("ScreenGui")
KeyGui.Name           = "OrbHub_KeyUI"
KeyGui.ResetOnSpawn   = false
KeyGui.IgnoreGuiInset = true
KeyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
KeyGui.Parent         = CoreGui

-- Dark overlay
local Overlay = Instance.new("Frame")
Overlay.Size                   = UDim2.new(1, 0, 1, 0)
Overlay.BackgroundColor3       = Color3.fromRGB(4, 6, 10)
Overlay.BackgroundTransparency = 0.25
Overlay.BorderSizePixel        = 0
Overlay.Parent                 = KeyGui

-- Blur
local Blur = Instance.new("BlurEffect")
Blur.Size   = 20
Blur.Parent = Lighting

-- Main card
local Card = Instance.new("Frame")
Card.Size             = UDim2.new(0, 340, 0, 270)
Card.Position         = UDim2.new(0.5, -170, 0.5, -135)
Card.BackgroundColor3 = Color3.fromRGB(10, 13, 20)
Card.BorderSizePixel  = 0
Card.Parent           = KeyGui
Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 16)
local cardStroke = Instance.new("UIStroke", Card)
cardStroke.Color     = Color3.fromRGB(35, 125, 255)
cardStroke.Thickness = 2

-- Glow bar at top of card
local GlowBar = Instance.new("Frame")
GlowBar.Size             = UDim2.new(1, 0, 0, 4)
GlowBar.Position         = UDim2.new(0, 0, 0, 0)
GlowBar.BackgroundColor3 = Color3.fromRGB(35, 125, 255)
GlowBar.BorderSizePixel  = 0
GlowBar.Parent           = Card
local glowCorner = Instance.new("UICorner", GlowBar)
glowCorner.CornerRadius = UDim.new(0, 16)

-- Logo / Title
local Logo = Instance.new("TextLabel")
Logo.Size                   = UDim2.new(1, 0, 0, 42)
Logo.Position               = UDim2.new(0, 0, 0, 16)
Logo.BackgroundTransparency = 1
Logo.Text                   = "⚡  Orb Hub"
Logo.TextColor3             = Color3.fromRGB(35, 125, 255)
Logo.Font                   = Enum.Font.GothamBold
Logo.TextSize               = 24
Logo.Parent                 = Card

-- Game label
local GameLabel = Instance.new("TextLabel")
GameLabel.Size                   = UDim2.new(1, 0, 0, 22)
GameLabel.Position               = UDim2.new(0, 0, 0, 56)
GameLabel.BackgroundTransparency = 1
GameLabel.Text                   = "Swing Obby For Brainrots"
GameLabel.TextColor3             = Color3.fromRGB(100, 120, 160)
GameLabel.Font                   = Enum.Font.Gotham
GameLabel.TextSize               = 12
GameLabel.Parent                 = Card

-- Divider
local Divider = Instance.new("Frame")
Divider.Size             = UDim2.new(0.85, 0, 0, 1)
Divider.Position         = UDim2.new(0.075, 0, 0, 85)
Divider.BackgroundColor3 = Color3.fromRGB(30, 38, 55)
Divider.BorderSizePixel  = 0
Divider.Parent           = Card

-- Discord notice label
local DiscordNote = Instance.new("TextLabel")
DiscordNote.Size                   = UDim2.new(0.85, 0, 0, 32)
DiscordNote.Position               = UDim2.new(0.075, 0, 0, 95)
DiscordNote.BackgroundTransparency = 1
DiscordNote.Text                   = "🔗  Get your key by joining our Discord"
DiscordNote.TextColor3             = Color3.fromRGB(140, 160, 200)
DiscordNote.Font                   = Enum.Font.Gotham
DiscordNote.TextSize               = 12
DiscordNote.TextWrapped            = true
DiscordNote.Parent                 = Card

-- Copy Discord button
local CopyBtn = Instance.new("TextButton")
CopyBtn.Size             = UDim2.new(0.85, 0, 0, 36)
CopyBtn.Position         = UDim2.new(0.075, 0, 0, 128)
CopyBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242) -- Discord purple
CopyBtn.TextColor3       = Color3.new(1, 1, 1)
CopyBtn.Text             = "📋  Copy Discord Link"
CopyBtn.Font             = Enum.Font.GothamBold
CopyBtn.TextSize         = 13
CopyBtn.BorderSizePixel  = 0
CopyBtn.Parent           = Card
Instance.new("UICorner", CopyBtn).CornerRadius = UDim.new(0, 8)

-- Copy button click → copies discord link to clipboard
CopyBtn.MouseButton1Click:Connect(function()
    pcall(function()
        setclipboard(DISCORD_LINK)
    end)
    CopyBtn.Text             = "✅  Copied!"
    CopyBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 100)
    task.wait(2)
    CopyBtn.Text             = "📋  Copy Discord Link"
    CopyBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
end)

-- Key input box
local KeyBox = Instance.new("TextBox")
KeyBox.Size                  = UDim2.new(0.85, 0, 0, 38)
KeyBox.Position              = UDim2.new(0.075, 0, 0, 175)
KeyBox.BackgroundColor3      = Color3.fromRGB(16, 20, 30)
KeyBox.TextColor3            = Color3.new(1, 1, 1)
KeyBox.PlaceholderText       = "Enter key..."
KeyBox.PlaceholderColor3     = Color3.fromRGB(65, 80, 110)
KeyBox.Text                  = ""
KeyBox.Font                  = Enum.Font.GothamBold
KeyBox.TextSize              = 14
KeyBox.ClearTextOnFocus      = false
KeyBox.BorderSizePixel       = 0
KeyBox.Parent                = Card
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0, 8)
local kbStroke = Instance.new("UIStroke", KeyBox)
kbStroke.Color       = Color3.fromRGB(35, 125, 255)
kbStroke.Thickness   = 1
kbStroke.Transparency= 0.5

-- Status label
local Status = Instance.new("TextLabel")
Status.Size                   = UDim2.new(0.85, 0, 0, 24)
Status.Position               = UDim2.new(0.075, 0, 0, 218)
Status.BackgroundTransparency = 1
Status.Text                   = ""
Status.TextColor3             = Color3.fromRGB(220, 70, 70)
Status.Font                   = Enum.Font.Gotham
Status.TextSize               = 11
Status.TextWrapped            = true
Status.Parent                 = Card

-- Submit button
local SubmitBtn = Instance.new("TextButton")
SubmitBtn.Size             = UDim2.new(0.85, 0, 0, 38)
SubmitBtn.Position         = UDim2.new(0.075, 0, 0, 222)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(35, 125, 255)
SubmitBtn.TextColor3       = Color3.new(1, 1, 1)
SubmitBtn.Text             = "Unlock"
SubmitBtn.Font             = Enum.Font.GothamBold
SubmitBtn.TextSize         = 14
SubmitBtn.BorderSizePixel  = 0
SubmitBtn.Parent           = Card
Instance.new("UICorner", SubmitBtn).CornerRadius = UDim.new(0, 8)

-- Key check logic
local keyPassed = false

local function shakeCard()
    local orig = Card.Position
    for i = 1, 6 do
        Card.Position = orig + UDim2.new(0, (i % 2 == 0 and 6 or -6), 0, 0)
        task.wait(0.04)
    end
    Card.Position = orig
end

local function checkKey()
    local entered = KeyBox.Text:lower():gsub("%s+", "")
    if entered == VALID_KEY then
        keyPassed = true
        Status.TextColor3 = Color3.fromRGB(50, 200, 100)
        Status.Text       = "✅ Correct! Loading..."
        SubmitBtn.BackgroundColor3 = Color3.fromRGB(50, 180, 100)
        SubmitBtn.Text             = "✅ Verified"
        task.wait(1.2)
        Blur:Destroy()
        KeyGui:Destroy()
    else
        shakeCard()
        Status.TextColor3 = Color3.fromRGB(220, 70, 70)
        Status.Text       = "❌ Wrong key! Join Discord to get it."
    end
end

SubmitBtn.MouseButton1Click:Connect(checkKey)
KeyBox.FocusLost:Connect(function(enter) if enter then checkKey() end end)

repeat task.wait(0.1) until keyPassed

-------------------------------------------------------------------------
-- MAIN HUB
-------------------------------------------------------------------------
local function new(class, props)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        if k ~= "Parent" then pcall(function() obj[k] = v end) end
    end
    if props.Parent then obj.Parent = props.Parent end
    return obj
end

local COLORS = {
    MainBG       = Color3.fromRGB(11, 14, 20),
    TabBG        = Color3.fromRGB(15, 20, 28),
    Border       = Color3.fromRGB(35, 125, 255),
    TextActive   = Color3.fromRGB(35, 125, 255),
    TextInactive = Color3.fromRGB(140, 140, 140),
    RowBG        = Color3.fromRGB(18, 24, 35),
    ToggleOff    = Color3.fromRGB(40, 45, 55),
    Green        = Color3.fromRGB(50, 200, 100),
    Red          = Color3.fromRGB(230, 60, 60),
}

local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging, dragStart, startPos
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
            dragging  = true
            dragStart = i.Position
            startPos  = frame.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (
            i.UserInputType == Enum.UserInputType.MouseMovement or
            i.UserInputType == Enum.UserInputType.Touch
        ) then
            local d = i.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

local ScreenGui = new("ScreenGui", {
    Name           = "OrbHub_SwingObby",
    ResetOnSpawn   = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    Parent         = CoreGui,
})

local ToggleIcon = new("TextButton", {
    Size             = UDim2.new(0, 45, 0, 45),
    Position         = UDim2.new(0.05, 0, 0.2, 0),
    BackgroundColor3 = COLORS.MainBG,
    Text             = "O",
    TextColor3       = COLORS.Border,
    Font             = Enum.Font.GothamBold,
    TextSize         = 20,
    Parent           = ScreenGui,
})
new("UICorner", {CornerRadius = UDim.new(0, 8),   Parent = ToggleIcon})
new("UIStroke", {Color = COLORS.Border, Thickness = 1.5, Parent = ToggleIcon})

local MainFrame = new("Frame", {
    Size                  = UDim2.new(0, 340, 0, 380),
    Position              = UDim2.new(0.5, -170, 0.5, -190),
    BackgroundColor3      = COLORS.MainBG,
    BackgroundTransparency= 0.1,
    ClipsDescendants      = true,
    Visible               = false,
    Parent                = ScreenGui,
})
new("UICorner", {CornerRadius = UDim.new(0, 12), Parent = MainFrame})
new("UIStroke", {Color = COLORS.Border, Thickness = 2, Parent = MainFrame})

local Header = new("Frame", {Size = UDim2.new(1, 0, 0, 45), BackgroundTransparency = 1, Parent = MainFrame})
new("TextLabel", {
    Text = "Orb Hub  |  Swing Obby", TextColor3 = COLORS.Border, Font = Enum.Font.GothamBold, TextSize = 16,
    Size = UDim2.new(0.75, 0, 1, 0), Position = UDim2.new(0.05, 0, 0, 0),
    BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Parent = Header,
})
new("TextLabel", {
    Text = "v1.0", TextColor3 = Color3.fromRGB(70, 80, 100), Font = Enum.Font.Gotham, TextSize = 11,
    Size = UDim2.new(0.2, 0, 1, 0), Position = UDim2.new(0.78, 0, 0, 0),
    BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Right, Parent = Header,
})

local TabContainer = new("Frame", {
    Size = UDim2.new(0.92, 0, 0, 30), Position = UDim2.new(0.04, 0, 0.12, 0),
    BackgroundColor3 = COLORS.TabBG, Parent = MainFrame,
})
new("UICorner", {CornerRadius = UDim.new(0, 6), Parent = TabContainer})
new("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, Parent = TabContainer})

local PageContainer = new("Frame", {
    Size = UDim2.new(1, 0, 0.82, 0), Position = UDim2.new(0, 0, 0.18, 0),
    BackgroundTransparency = 1, Parent = MainFrame,
})

makeDraggable(MainFrame, Header)
makeDraggable(ToggleIcon)
ToggleIcon.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

-- Tab system
local Pages, TabButtons, activeTab = {}, {}, nil

local function createPage(name)
    local Page = new("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false,
        ScrollBarThickness = 3, ScrollBarImageColor3 = COLORS.Border,
        AutomaticCanvasSize = Enum.AutomaticSize.Y, Parent = PageContainer,
    })
    new("UIListLayout", {HorizontalAlignment = Enum.HorizontalAlignment.Center, Padding = UDim.new(0, 6), Parent = Page})
    new("UIPadding", {PaddingTop = UDim.new(0, 6), Parent = Page})
    Pages[name] = Page

    local TabBtn = new("TextButton", {
        Size = UDim2.new(0.32, 0, 1, 0), BackgroundTransparency = 1,
        Text = name, TextColor3 = COLORS.TextInactive, Font = Enum.Font.GothamBold, TextSize = 10,
        Parent = TabContainer,
    })
    TabBtn.MouseButton1Click:Connect(function()
        if activeTab == name then return end
        activeTab = name
        for n, p in pairs(Pages)      do p.Visible    = (n == name) end
        for n, b in pairs(TabButtons) do b.TextColor3 = (n == name) and COLORS.TextActive or COLORS.TextInactive end
    end)
    TabButtons[name] = TabBtn
end

for _, t in ipairs({"Player", "Visual", "Misc"}) do createPage(t) end
activeTab = "Player"
Pages["Player"].Visible         = true
TabButtons["Player"].TextColor3 = COLORS.TextActive

-- Toggle widget
local function addToggle(pageName, label, default, callback)
    local active = default
    local Row = new("Frame", {
        Size = UDim2.new(0.92, 0, 0, 48), BackgroundColor3 = COLORS.RowBG,
        BackgroundTransparency = 0.4, Parent = Pages[pageName],
    })
    new("UICorner", {CornerRadius = UDim.new(0, 8), Parent = Row})
    new("UIStroke", {Color = COLORS.Border, Thickness = 1, Transparency = 0.8, Parent = Row})
    new("TextLabel", {
        Text = label, Size = UDim2.new(0.65, 0, 1, 0), Position = UDim2.new(0.05, 0, 0, 0),
        TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 12,
        BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Parent = Row,
    })
    local TglBg = new("Frame", {
        Size = UDim2.new(0, 42, 0, 20), Position = UDim2.new(1, -52, 0.5, -10),
        BackgroundColor3 = active and COLORS.Border or COLORS.ToggleOff, Parent = Row,
    })
    new("UICorner", {CornerRadius = UDim.new(1, 0), Parent = TglBg})
    local Circle = new("Frame", {
        Size = UDim2.new(0, 16, 0, 16),
        Position = active and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8),
        BackgroundColor3 = Color3.new(1, 1, 1), Parent = TglBg,
    })
    new("UICorner", {CornerRadius = UDim.new(1, 0), Parent = Circle})
    local Btn = new("TextButton", {Size = UDim2.new(1,0,1,0), BackgroundTransparency = 1, Text = "", Parent = Row})

    local function setState(state)
        active = state
        local ti = TweenInfo.new(0.18, Enum.EasingStyle.Quad)
        TweenService:Create(TglBg,  ti, {BackgroundColor3 = active and COLORS.Border or COLORS.ToggleOff}):Play()
        TweenService:Create(Circle, ti, {Position = active and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)}):Play()
        pcall(callback, active)
    end
    if default then pcall(callback, true) end
    Btn.MouseButton1Click:Connect(function() setState(not active) end)
    return setState
end

local function addLabel(pageName, text)
    new("TextLabel", {
        Size = UDim2.new(0.92, 0, 0, 20), BackgroundTransparency = 1,
        Text = text, TextColor3 = Color3.fromRGB(80, 90, 110),
        Font = Enum.Font.GothamBold, TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = Pages[pageName],
    })
end

-------------------------------------------------------------------------
-- MODULES
-------------------------------------------------------------------------

-- Speed
local SpeedConn, SpeedCharConn, JumpConn = nil, nil, nil
local speedChar, speedHRP, speedHum

local function setupSpeedChar(char)
    speedChar = char
    speedHRP  = char:WaitForChild("HumanoidRootPart")
    speedHum  = char:WaitForChild("Humanoid")
end

-- Infinite Jump
local InfJump = {Enabled = false, lastJump = 0, Conn = nil}

local function enableInfJump()
    if InfJump.Conn then return end
    InfJump.Enabled = true
    InfJump.Conn = UserInputService.JumpRequest:Connect(function()
        local char = lp.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        local hum  = char and char:FindFirstChildOfClass("Humanoid")
        if hrp and hum and hum.FloorMaterial == Enum.Material.Air then
            local now = tick()
            if now - InfJump.lastJump >= 0.15 then
                InfJump.lastJump = now
                hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, 50, hrp.AssemblyLinearVelocity.Z)
            end
        end
    end)
end

local function disableInfJump()
    InfJump.Enabled = false
    if InfJump.Conn then InfJump.Conn:Disconnect() InfJump.Conn = nil end
end

-- Speed hack
local function enableSpeed(spd)
    spd = spd or 40
    if SpeedCharConn then SpeedCharConn:Disconnect() end
    if lp.Character then setupSpeedChar(lp.Character) end
    SpeedCharConn = lp.CharacterAdded:Connect(setupSpeedChar)
    if SpeedConn then SpeedConn:Disconnect() end
    SpeedConn = RunService.Heartbeat:Connect(function()
        if not speedHRP or not speedHum then return end
        local dir = speedHum.MoveDirection
        if dir.Magnitude > 0.1 then
            speedHRP.AssemblyLinearVelocity = Vector3.new(dir.X * spd, speedHRP.AssemblyLinearVelocity.Y, dir.Z * spd)
        end
    end)
end

local function disableSpeed()
    if SpeedConn     then SpeedConn:Disconnect()     SpeedConn     = nil end
    if SpeedCharConn then SpeedCharConn:Disconnect() SpeedCharConn = nil end
end

-- Noclip
local NoclipConn = nil

local function enableNoclip()
    if NoclipConn then return end
    NoclipConn = RunService.Stepped:Connect(function()
        local char = lp.Character
        if not char then return end
        for _, p in pairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end)
end

local function disableNoclip()
    if NoclipConn then NoclipConn:Disconnect() NoclipConn = nil end
    local char = lp.Character
    if char then
        for _, p in pairs(char:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = true end
        end
    end
end

-- Fullbright
local FBOrig = {}
local function enableFullbright()
    FBOrig = {Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, Brightness = Lighting.Brightness, GlobalShadows = Lighting.GlobalShadows}
    Lighting.Ambient        = Color3.new(1,1,1)
    Lighting.OutdoorAmbient = Color3.new(1,1,1)
    Lighting.Brightness     = 2
    Lighting.GlobalShadows  = false
end
local function disableFullbright()
    for k, v in pairs(FBOrig) do pcall(function() Lighting[k] = v end) end
end

-- Player ESP
local ESPHighlights, ESPBillboards, ESPConns = {}, {}, {}

local function makeHL(char)
    local h = Instance.new("Highlight")
    h.Adornee = char; h.FillColor = Color3.fromRGB(85,170,255); h.FillTransparency = 0.3
    h.OutlineColor = Color3.fromRGB(85,170,255); h.OutlineTransparency = 0
    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; h.Parent = CoreGui
    return h
end

local function makeBB(char, player)
    local hrp = char:WaitForChild("HumanoidRootPart", 5)
    if not hrp then return end
    local bb = Instance.new("BillboardGui")
    bb.Adornee = hrp; bb.AlwaysOnTop = true; bb.Size = UDim2.new(0,100,0,22)
    bb.StudsOffsetWorldSpace = Vector3.new(0,3.2,0); bb.MaxDistance = 600; bb.Parent = CoreGui
    local bg = new("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.fromRGB(0,0,0),BackgroundTransparency=0.5,Parent=bb})
    new("UICorner",{CornerRadius=UDim.new(0,6),Parent=bg})
    new("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Font=Enum.Font.GothamSemibold,TextSize=12,TextColor3=Color3.new(1,1,1),Text=player.DisplayName,Parent=bg})
    return bb
end

local function attachESP(player)
    if player == lp then return end
    local function apply(char)
        if ESPHighlights[player] then pcall(function() ESPHighlights[player]:Destroy() end) end
        if ESPBillboards[player] then pcall(function() ESPBillboards[player]:Destroy() end) end
        ESPHighlights[player] = makeHL(char)
        ESPBillboards[player] = makeBB(char, player)
    end
    if player.Character then apply(player.Character) end
    table.insert(ESPConns, player.CharacterAdded:Connect(apply))
end

local function enableESP()
    for _, p in ipairs(Players:GetPlayers()) do attachESP(p) end
    table.insert(ESPConns, Players.PlayerAdded:Connect(attachESP))
    table.insert(ESPConns, Players.PlayerRemoving:Connect(function(p)
        if ESPHighlights[p] then pcall(function() ESPHighlights[p]:Destroy() end) ESPHighlights[p] = nil end
        if ESPBillboards[p] then pcall(function() ESPBillboards[p]:Destroy() end) ESPBillboards[p] = nil end
    end))
end

local function disableESP()
    for _, h in pairs(ESPHighlights) do pcall(function() h:Destroy() end) end
    for _, b in pairs(ESPBillboards) do pcall(function() b:Destroy() end) end
    for _, c in ipairs(ESPConns)     do pcall(function() c:Disconnect() end) end
    ESPHighlights, ESPBillboards, ESPConns = {}, {}, {}
end

-- No Animations
local NoAnimConns = {}
local function stopAnims(char)
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    for _, t in pairs(hum:GetPlayingAnimationTracks()) do t:Stop(0) end
    if NoAnimConns[char] then NoAnimConns[char]:Disconnect() end
    NoAnimConns[char] = hum.AnimationPlayed:Connect(function(t) t:Stop(0) end)
end
local NoAnimCharConn = nil
local function enableNoAnim()
    if lp.Character then stopAnims(lp.Character) end
    NoAnimCharConn = lp.CharacterAdded:Connect(stopAnims)
end
local function disableNoAnim()
    if NoAnimCharConn then NoAnimCharConn:Disconnect() NoAnimCharConn = nil end
    for char, conn in pairs(NoAnimConns) do conn:Disconnect() NoAnimConns[char] = nil end
end

-------------------------------------------------------------------------
-- UI TOGGLES
-------------------------------------------------------------------------

addLabel("Player", "  MOVEMENT")
addToggle("Player", "Speed Hack",    false, function(v) if v then enableSpeed(50)  else disableSpeed()   end end)
addToggle("Player", "Inf Jump",      false, function(v) if v then enableInfJump()  else disableInfJump() end end)
addToggle("Player", "Noclip",        false, function(v) if v then enableNoclip()   else disableNoclip()  end end)

addLabel("Visual", "  WORLD")
addToggle("Visual", "Fullbright",    false, function(v) if v then enableFullbright() else disableFullbright() end end)

addLabel("Visual", "  PLAYERS")
addToggle("Visual", "Player ESP",    false, function(v) if v then enableESP()    else disableESP()    end end)
addToggle("Visual", "No Animations", false, function(v) if v then enableNoAnim() else disableNoAnim() end end)

addLabel("Misc", "  TOOLS")
addToggle("Misc", "Optimizer", false, function(v)
    if v then
        Workspace.Terrain.WaterWaveSize = 0
        Lighting.GlobalShadows = false
        for _, obj in pairs(game:GetDescendants()) do
            pcall(function()
                if obj:IsA("BasePart") then obj.Material = Enum.Material.Plastic
                elseif obj:IsA("Decal") then obj.Transparency = 1 end
            end)
        end
    end
end)

-- Discord button in Misc tab
local DiscordRow = new("Frame", {
    Size = UDim2.new(0.92, 0, 0, 48), BackgroundColor3 = Color3.fromRGB(88, 101, 242),
    BackgroundTransparency = 0.3, Parent = Pages["Misc"],
})
new("UICorner", {CornerRadius = UDim.new(0, 8), Parent = DiscordRow})
new("UIStroke", {Color = Color3.fromRGB(88, 101, 242), Thickness = 1, Transparency = 0.5, Parent = DiscordRow})
local DiscordRowBtn = new("TextButton", {
    Size = UDim2.new(1,0,1,0), BackgroundTransparency = 1,
    Text = "📋  Copy Discord Link", TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold, TextSize = 13, Parent = DiscordRow,
})
DiscordRowBtn.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    DiscordRowBtn.Text = "✅  Copied!"
    task.wait(2)
    DiscordRowBtn.Text = "📋  Copy Discord Link"
end)
