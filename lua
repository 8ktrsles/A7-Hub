-- A7 Hub | Blox Fruits | Cyber Black GUI
-- Requires executor with CoreGui + getgenv() + UserInputService

local Players           = game:GetService("Players")
local Workspace         = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local TweenService      = game:GetService("TweenService")
local CoreGui           = game:GetService("CoreGui")

local LP = Players.LocalPlayer

-- ═════════════════════════════════─────────────────────────
-- SERVICES / REMOTES
-- ═════════════════════════════════─────────────────────────
local CommF = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_")

-- ═════════════════════════════════─────────────────────────
-- STATE
-- ═════════════════════════════════─────────────────────────
local State = {
    AutoFarm   = false,
    AutoChest  = false,
    AutoBuso   = false,
    AutoGeppo  = false,
    FastTravel = false,
    AuraMob    = false,
    KillAura   = false,
    SelectedMob = "Pirate",
}

-- ═════════════════════════════════─────────────────────────
-- COLOR PALETTE (cyber black)
-- ═════════════════════════════════─────────────────────────
local C = {
    bg      = Color3.fromRGB(8, 8, 12),
    bg2     = Color3.fromRGB(14, 14, 20),
    bg3     = Color3.fromRGB(22, 22, 32),
    accent  = Color3.fromRGB(0, 255, 170),
    accent2 = Color3.fromRGB(255, 0, 110),
    text    = Color3.fromRGB(220, 220, 240),
    dim     = Color3.fromRGB(110, 110, 140),
    stroke  = Color3.fromRGB(0, 255, 170),
}

-- ═════════════════════════════════─────────────────────────
-- GUI CONSTRUCTION
-- ═════════════════════════════─────────────────────────
local old = CoreGui:FindFirstChild("A7Hub")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name           = "A7Hub"
gui.ResetOnSpawn   = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent         = CoreGui

local main = Instance.new("Frame")
main.Name        = "Main"
main.Size        = UDim2.new(0, 380, 0, 480)
main.Position    = UDim2.new(0.5, -190, 0.5, -240)
main.BackgroundColor3 = C.bg
main.BorderSizePixel  = 0
main.Active      = true
main.Parent      = gui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 8)
mainCorner.Parent = main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color        = C.stroke
mainStroke.Thickness    = 1.5
mainStroke.Transparency = 0.2
mainStroke.Parent       = main

-- neon glow under panel
local glow = Instance.new("ImageLabel")
glow.Name          = "Glow"
glow.Size          = UDim2.new(1, 40, 1, 40)
glow.Position      = UDim2.new(0, -20, 0, -20)
glow.BackgroundTransparency = 1
glow.Image         = "rbxassetid://5028857084"
glow.ImageColor3   = C.accent
glow.ImageTransparency = 0.85
glow.ZIndex        = -1
glow.Parent        = main

-- ── TITLE BAR ──
local topBar = Instance.new("Frame")
topBar.Name          = "TopBar"
topBar.Size          = UDim2.new(1, 0, 0, 38)
topBar.BackgroundColor3 = C.bg2
topBar.BorderSizePixel  = 0
topBar.Parent        = main

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 8)
topCorner.Parent = topBar

local title = Instance.new("TextLabel")
title.Name              = "Title"
title.Size              = UDim2.new(1, -80, 1, 0)
title.Position          = UDim2.new(0, 16, 0, 0)
title.BackgroundTransparency = 1
title.Text              = "A7 HUB"
title.Font              = Enum.Font.GothamBlack
title.TextSize          = 18
title.TextColor3        = C.accent
title.TextXAlignment    = Enum.TextXAlignment.Left
title.Parent            = topBar

local subtitle = Instance.new("TextLabel")
subtitle.Size           = UDim2.new(1, -80, 1, 0)
subtitle.Position       = UDim2.new(0, 16, 0, 0)
subtitle.BackgroundTransparency = 1
subtitle.Text           = "  BLOX FRUITS"
subtitle.Font           = Enum.Font.Code
subtitle.TextSize       = 10
subtitle.TextColor3     = C.dim
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Visible        = false
subtitle.Parent         = topBar

-- close button
local closeBtn = Instance.new("TextButton")
closeBtn.Name           = "Close"
closeBtn.Size           = UDim2.new(0, 32, 0, 32)
closeBtn.Position       = UDim2.new(1, -36, 0, 3)
closeBtn.BackgroundColor3 = C.bg3
closeBtn.BorderSizePixel  = 0
closeBtn.Text           = "X"
closeBtn.Font           = Enum.Font.GothamBold
closeBtn.TextSize       = 14
closeBtn.TextColor3     = C.accent2
closeBtn.AutoButtonColor = false
closeBtn.Parent         = topBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = closeBtn

closeBtn.MouseEnter:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.accent2}):Play()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {TextColor3 = C.bg}):Play()
end)
closeBtn.MouseLeave:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.bg3}):Play()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {TextColor3 = C.accent2}):Play()
end)
closeBtn.MouseButton1Click:Connect(function()
    TweenService:Create(main, TweenInfo.new(0.18), {Size = UDim2.new(0, 380, 0, 38)}):Play()
end)

-- ── NAV / CONTENT AREA ──
local body = Instance.new("Frame")
body.Name          = "Body"
body.Size          = UDim2.new(1, -24, 1, -54)
body.Position      = UDim2.new(0, 12, 0, 46)
body.BackgroundTransparency = 1
body.Parent        = main

local scroll = Instance.new("ScrollingFrame")
scroll.Name          = "Scroll"
scroll.Size          = UDim2.new(1, 0, 1, 0)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel   = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = C.accent
scroll.CanvasSize        = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.Parent            = body

local list = Instance.new("UIListLayout")
list.Padding      = UDim.new(0, 8)
list.SortOrder    = Enum.SortOrder.LayoutOrder
list.Parent       = scroll

-- ── TOGGLE BUILDER ──
local function makeToggle(name, key, callback)
    local row = Instance.new("Frame")
    row.Name             = "Row_" .. name
    row.Size             = UDim2.new(1, -6, 0, 44)
    row.BackgroundColor3 = C.bg2
    row.BorderSizePixel  = 0
    row.Parent           = scroll

    local rcorner = Instance.new("UICorner")
    rcorner.CornerRadius = UDim.new(0, 6)
    rcorner.Parent = row

    local rstroke = Instance.new("UIStroke")
    rstroke.Color       = C.stroke
    rstroke.Thickness   = 1
    rstroke.Transparency = 0.6
    rstroke.Parent      = row

    local label = Instance.new("TextLabel")
    label.Size              = UDim2.new(1, -80, 1, 0)
    label.Position          = UDim2.new(0, 14, 0, 0)
    label.BackgroundTransparency = 1
    label.Text              = name
    label.Font              = Enum.Font.GothamMedium
    label.TextSize          = 14
    label.TextColor3        = C.text
    label.TextXAlignment    = Enum.TextXAlignment.Left
    label.Parent            = row

    local toggle = Instance.new("Frame")
    toggle.Name             = "Toggle"
    toggle.Size             = UDim2.new(0, 42, 0, 22)
    toggle.Position         = UDim2.new(1, -54, 0.5, -11)
    toggle.BackgroundColor3 = C.bg3
    toggle.BorderSizePixel  = 0
    toggle.Parent           = row

    local tcorner = Instance.new("UICorner")
    tcorner.CornerRadius = UDim.new(0, 11)
    tcorner.Parent = toggle

    local thumb = Instance.new("Frame")
    thumb.Name             = "Thumb"
    thumb.Size             = UDim2.new(0, 16, 0, 16)
    thumb.Position         = UDim2.new(0, 3, 0.5, -8)
    thumb.BackgroundColor3 = C.dim
    thumb.BorderSizePixel  = 0
    thumb.Parent           = toggle

    local thumbCorner = Instance.new("UICorner")
    thumbCorner.CornerRadius = UDim.new(0, 8)
    thumbCorner.Parent = thumb

    local btn = Instance.new("TextButton")
    btn.Size              = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text              = ""
    btn.Parent            = row

    btn.MouseButton1Click:Connect(function()
        State[key] = not State[key]
        local on = State[key]
        TweenService:Create(toggle, TweenInfo.new(0.18),
            {BackgroundColor3 = on and C.accent or C.bg3}):Play()
        TweenService:Create(thumb, TweenInfo.new(0.18),
            {Position = on and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
             BackgroundColor3 = on and C.bg or C.dim}):Play()
        TweenService:Create(rstroke, TweenInfo.new(0.18),
            {Transparency = on and 0.15 or 0.6,
             Color = on and C.accent or C.stroke}):Play()
        if callback then callback(on) end
    end)

    return row
end

-- ── BUTTON BUILDER ──
local function makeButton(text, callback)
    local b = Instance.new("TextButton")
    b.Size              = UDim2.new(1, -6, 0, 40)
    b.BackgroundColor3  = C.bg2
    b.BorderSizePixel   = 0
    b.Text              = text
    b.Font              = Enum.Font.GothamBold
    b.TextSize          = 14
    b.TextColor3        = C.accent
    b.AutoButtonColor   = false
    b.Parent            = scroll

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 6)
    bc.Parent = b

    local bs = Instance.new("UIStroke")
    bs.Color        = C.accent
    bs.Thickness    = 1
    bs.Transparency = 0.4
    bs.Parent       = b

    b.MouseEnter:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = C.bg3}):Play()
    end)
    b.MouseLeave:Connect(function()
        TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = C.bg2}):Play()
    end)
    b.MouseButton1Click:Connect(callback)
    return b
end

-- ═════════════════════════════─────────────────────────
-- LOGIC: AUTO FARM / CHEST / KILL AURA
-- ═════════════════════════════─────────────────────────
local farmThread, auraConn, chestConn

local function getNearestMob()
    local best, dist = nil, math.huge
    for _, mob in pairs(Workspace:GetChildren()) do
        if mob:FindFirstChild("Humanoid") and mob:FindFirstChild("HumanoidRootPart") then
            local hum = mob:FindFirstChild("Humanoid")
            if hum.Health > 0 and mob.Name:find(State.SelectedMob) then
                local d = (LP.Character.HumanoidRootPart.Position - mob.HumanoidRootPart.Position).Magnitude
                if d < dist and d < 200 then
                    best, dist = mob, d
                end
            end
        end
    end
    return best
end

local function attackMob(mob)
    if not mob or not mob:FindFirstChild("HumanoidRootPart") then return end
    LP.Character.HumanoidRootPart.CFrame =
        mob.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
    if State.AutoBuso then
        pcall(function() CommF:InvokeServer("Buso", "Haki") end)
    end
    for _, tool in pairs(LP.Backpack:GetChildren()) do
        if tool:IsA("Tool") and tool:FindFirstChild("Handle") then
            tool.Parent = LP.Character
            tool:Activate()
        end
    end
end

local function startFarm()
    if farmThread then task.cancel(farmThread) end
    farmThread = task.spawn(function()
        while State.AutoFarm do
            local mob = getNearestMob()
            if mob then attackMob(mob) end
            task.wait(0.15)
        end
    end)
end

local function stopFarm()
    if farmThread then task.cancel(farmThread); farmThread = nil end
    if LP.Character and LP.Character:FindFirstChildOfClass("HumanoidRootPart") then
        LP.Character.HumanoidRootPart.Anchored = false
    end
end

-- auto chest: tries CommF("Chest", ...) on nearby chest
local function startChest()
    if chestConn then chestConn:Disconnect() end
    chestConn = RunService.Heartbeat:Connect(function()
        if not State.AutoChest then return end
        for _, obj in pairs(Workspace:GetChildren()) do
            if obj.Name:lower():find("chest") and obj:FindFirstChild("HumanoidRootPart") then
                pcall(function()
                    CommF:InvokeServer("Chest", "SpawnChest")
                end)
                break
            end
        end
    end)
end

local function stopChest()
    if chestConn then chestConn:Disconnect(); chestConn = nil end
end

-- kill aura (separate loop)
local function startAura()
    if auraConn then auraConn:Disconnect() end
    auraConn = RunService.Heartbeat:Connect(function()
        if not State.KillAura then return end
        for _, mob in pairs(Workspace:GetChildren()) do
            if mob:FindFirstChild("Humanoid") and mob:FindFirstChild("HumanoidRootPart") then
                if mob ~= LP.Character then
                    local d = (LP.Character.HumanoidRootPart.Position - mob.HumanoidRootPart.Position).Magnitude
                    if d < 30 then
                        mob.Humanoid.Health = 0
                    end
                end
            end
        end
    end)
end

local function stopAura()
    if auraConn then auraConn:Disconnect(); auraConn = nil end
end

-- ═════════════════════════════─────────────────────────
-- GUI WIRING
-- ═════════════════════════════─────────────────────────
makeToggle("Auto Farm",   "AutoFarm",   function(on) if on then startFarm() else stopFarm() end end)
makeToggle("Auto Chest",  "AutoChest",  function(on) if on then startChest() else stopChest() end end)
makeToggle("Kill Aura",   "KillAura",   function(on) if on then startAura() else stopAura() end end)
makeToggle("Auto Buso",   "AutoBuso")
makeToggle("Auto Geppo",  "AutoGeppo")
makeToggle("Fast Travel", "FastTravel")

makeButton("SPAWN PIRATE", function()
    pcall(function() CommF:InvokeServer("FastTravel", "Pirate") end)
end)

makeButton("SPAWN BOSS", function()
    pcall(function() CommF:InvokeServer("FastTravel", "Boss") end)
end)

-- ═════════════════════════════─────────────────────────
-- DRAG TO MOVE
-- ═════════════════════════════─────────────────────────
local dragging, dragInput, dragStart, startPos
topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
topBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or
       input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
                                   startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ═════════════════════════════─────────────────────────
-- HOTKEY: RIGHT SHIFT TO TOGGLE GUI
-- ═════════════════════════════─────────────────────────
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        gui.Enabled = not gui.Enabled
    end
end)
