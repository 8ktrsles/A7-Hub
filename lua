-- A7 Hub | Blox Fruits | black clean GUI
-- Paste into your executor. Single LocalScript.

--[[ CONFIG ]]
local CFG = {
    AutoFarm      = false,
    FarmSpeed     = 0.35,   -- seconds between attack ticks
    AutoQuest     = true,
    BringMobs     = false,
    AutoChest     = false,
    ChestRadius   = 250,
    FastAttack    = true,
    AttackSpeed   = 0.12,
    NoClip        = false,
    WalkSpeed     = 16,
    JumpPower     = 50,
    AutoFish      = false,
    FishDelay     = 2.0,
    ESP           = false,
    ESPRange      = 2000,
    TPToIsland    = false,
    SelectedIsland = "Skypiea",
    AutoStoreFruit = false,
    AutoSell      = false,
    AutoBuso      = false,
    TradeScam     = false, -- placeholder toggle (no-op)
}

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local Workspace        = game:GetService("Workspace")
local TweenService     = game:GetService("TweenService")
local VirtualUser      = game:GetService("VirtualUser")
local Lighting         = game:GetService("Lighting")
local LocalPlayer      = Players.LocalPlayer
local Character        = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")

local function getChar()
    Character = LocalPlayer.Character
    if Character then
        HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    end
    return Character, HumanoidRootPart
end

LocalPlayer.CharacterAdded:Connect(function(ch)
    Character = ch
    HumanoidRootPart = ch:WaitForChild("HumanoidRootPart")
end)

--[[ GUI ]]
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "A7Hub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 420, 0, 340)
Main.Position = UDim2.new(0.5, -210, 0.5, -170)
Main.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 8)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(30, 30, 30)
Stroke.Thickness = 1.5
Stroke.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 36)
Title.BackgroundTransparency = 1
Title.Text = "  A7 HUB"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextColor3 = Color3.fromRGB(230, 230, 230)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Main

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 30, 0, 26)
CloseBtn.Position = UDim2.new(1, -36, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
CloseBtn.TextColor3 = Color3.fromRGB(200, 60, 60)
CloseBtn.Text = "X"
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Main
do
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 6); c.Parent = CloseBtn
end
CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

-- Open button (invisible, small corner button)
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 34, 0, 34)
OpenBtn.Position = UDim2.new(0, 8, 0, 8)
OpenBtn.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
OpenBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
OpenBtn.Text = "A7"
OpenBtn.Font = Enum.Font.GothamBold
OpenBtn.TextSize = 11
OpenBtn.BorderSizePixel = 0
OpenBtn.Parent = ScreenGui
do
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 8); c.Parent = OpenBtn
    local s = Instance.new("UIStroke"); s.Color = Color3.fromRGB(40, 40, 40); s.Thickness = 1; s.Parent = OpenBtn
end
OpenBtn.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- Scrolling tab container
local Tabs = Instance.new("ScrollingFrame")
Tabs.Size = UDim2.new(1, -12, 1, -48)
Tabs.Position = UDim2.new(0, 6, 0, 42)
Tabs.BackgroundTransparency = 1
Tabs.BorderSizePixel = 0
Tabs.ScrollBarThickness = 3
Tabs.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 60)
Tabs.CanvasSize = UDim2.new(0, 0, 0, 0)
Tabs.AutomaticCanvasSize = Enum.AutomaticSize.Y
Tabs.Parent = Main

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 6)
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Parent = Tabs

local function addToggle(name, key)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -12, 0, 34)
    Row.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    Row.BorderSizePixel = 0
    Row.Parent = Tabs
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 6); c.Parent = Row

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, -60, 1, 0)
    Lbl.Position = UDim2.new(0, 10, 0, 0)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = name
    Lbl.Font = Enum.Font.Gotham
    Lbl.TextSize = 13
    Lbl.TextColor3 = Color3.fromRGB(210, 210, 210)
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Row

    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 40, 0, 20)
    Btn.Position = UDim2.new(1, -50, 0.5, -10)
    Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Btn.BorderSizePixel = 0
    Btn.Text = CFG[key] and "ON" or "OFF"
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 11
    Btn.TextColor3 = CFG[key] and Color3.fromRGB(80, 220, 120) or Color3.fromRGB(120, 120, 120)
    Btn.Parent = Row
    local c2 = Instance.new("UICorner"); c2.CornerRadius = UDim.new(0, 5); c2.Parent = Btn

    Btn.MouseButton1Click:Connect(function()
        CFG[key] = not CFG[key]
        Btn.Text = CFG[key] and "ON" or "OFF"
        Btn.TextColor3 = CFG[key] and Color3.fromRGB(80, 220, 120) or Color3.fromRGB(120, 120, 120)
    end)
end

local function addSlider(name, key, min, max)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -12, 0, 44)
    Row.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    Row.BorderSizePixel = 0
    Row.Parent = Tabs
    local c = Instance.new("UICorner"); c.CornerRadius = UDim.new(0, 6); c.Parent = Row

    local Lbl = Instance.new("TextLabel")
    Lbl.Size = UDim2.new(1, -70, 0, 18)
    Lbl.Position = UDim2.new(0, 10, 0, 2)
    Lbl.BackgroundTransparency = 1
    Lbl.Text = name
    Lbl.Font = Enum.Font.Gotham
    Lbl.TextSize = 12
    Lbl.TextColor3 = Color3.fromRGB(210, 210, 210)
    Lbl.TextXAlignment = Enum.TextXAlignment.Left
    Lbl.Parent = Row

    local Val = Instance.new("TextLabel")
    Val.Size = UDim2.new(0, 50, 0, 18)
    Val.Position = UDim2.new(1, -56, 0, 2)
    Val.BackgroundTransparency = 1
    Val.Text = tostring(CFG[key])
    Val.Font = Enum.Font.GothamBold
    Val.TextSize = 12
    Val.TextColor3 = Color3.fromRGB(200, 200, 200)
    Val.TextXAlignment = Enum.TextXAlignment.Right
    Val.Parent = Row

    local Bar = Instance.new("Frame")
    Bar.Size = UDim2.new(1, -20, 0, 6)
    Bar.Position = UDim2.new(0, 10, 0, 28)
    Bar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Bar.BorderSizePixel = 0
    Bar.Parent = Row
    local c2 = Instance.new("UICorner"); c2.CornerRadius = UDim.new(0, 3); c2.Parent = Bar

    local Fill = Instance.new("Frame")
    Fill.BackgroundColor3 = Color3.fromRGB(80, 220, 120)
    Fill.BorderSizePixel = 0
    Fill.Size = UDim2.new(1, 0, 1, 0)
    Fill.Parent = Bar
    local c3 = Instance.new("UICorner"); c3.CornerRadius = UDim.new(0, 3); c3.Parent = Fill

    local Drag = Instance.new("TextButton")
    Drag.Size = UDim2.new(1, 0, 1, 0)
    Drag.BackgroundTransparency = 1
    Drag.Text = ""
    Drag.Parent = Bar

    local function updateX(x)
        local absX = math.clamp((x - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
        local v = math.floor(min + (max - min) * absX)
        CFG[key] = v
        Val.Text = tostring(v)
        Fill.Size = UDim2.new(absX, 0, 1, 0)
    end

    Drag.MouseButton1Down:Connect(function()
        updateX(game:GetService("UserInputService"):GetMouseLocation().X)
        local conn
        conn = game:GetService("UserInputService").InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement then
                updateX(input.Position.X)
            end
        end)
        game:GetService("UserInputService").InputEnded:Connect(function()
            if conn then conn:Disconnect() end
        end)
    end)
    -- init fill
    local init = (CFG[key] - min) / (max - min)
    Fill.Size = UDim2.new(math.clamp(init, 0, 1), 0, 1, 0)
end

addToggle("Auto Farm Mobs", "AutoFarm")
addToggle("Auto Quest", "AutoQuest")
addToggle("Bring Mobs", "BringMobs")
addToggle("Auto Chest", "AutoChest")
addToggle("Fast Attack", "FastAttack")
addToggle("No Clip", "NoClip")
addToggle("Auto Fish", "AutoFish")
addToggle("ESP", "ESP")
addToggle("Auto Store Fruit", "AutoStoreFruit")
addToggle("Auto Sell", "AutoSell")
addToggle("Auto Buso", "AutoBuso")
addSlider("WalkSpeed", "WalkSpeed", 16, 200)
addSlider("JumpPower", "JumpPower", 50, 300)
addSlider("Farm Speed (ms)", "FarmSpeed", 100, 1000)
addSlider("Attack Speed", "AttackSpeed", 50, 500)
addSlider("Chest Radius", "ChestRadius", 50, 800)
addSlider("ESP Range", "ESPRange", 500, 5000)

--[[ HELPERS ]]
local function safeYield(t)
    task.wait(t or 0.1)
end

local function findTool(class)
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local char = LocalPlayer.Character
    local container = char or backpack
    for _, item in ipairs(container:GetChildren()) do
        if item:IsA("Tool") and item:FindFirstChild("Tooltip") then
            local tip = item.Tooltip.Value
            if class and tip:lower():find(class:lower()) then
                return item
            end
        end
    end
    if backpack then
        for _, item in ipairs(backpack:GetChildren()) do
            if item:IsA("Tool") and item:FindFirstChild("Tooltip") then
                local tip = item.Tooltip.Value
                if class and tip:lower():find(class:lower()) then
                    return item
                end
            end
        end
    end
    return nil
end

local function getWeapon()
    local char = LocalPlayer.Character
    if not char then return nil end
    for _, item in ipairs(char:GetChildren()) do
        if item:IsA("Tool") then
            local tip = item:FindFirstChild("Tooltip")
            if tip and (tip.Value:lower():find("sword") or tip.Value:lower():find("fruit") or tip.Value:lower():find("gun")) then
                return item
            end
        end
    end
    return nil
end

local function attack()
    local char, hrp = getChar()
    if not char or not hrp then return end
    local weapon = getWeapon()
    if weapon then
        pcall(function()
            weapon:Activate()
        end)
    end
end

local function getMobs()
    local mobs = {}
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return mobs end
    for _, mob in ipairs(enemies:GetChildren()) do
        if mob:IsA("Model") and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
            mobs[#mobs + 1] = mob
        end
    end
    return mobs
end

local function getNearestMob(origin)
    local best, bestDist = nil, math.huge
    for _, mob in ipairs(getMobs()) do
        local hrp = mob:FindFirstChild("HumanoidRootPart")
        if hrp then
            local d = (hrp.Position - origin).Magnitude
            if d < bestDist then
                best, bestDist = mob, d
            end
        end
    end
    return best, bestDist
end

--[[ LOOPS ]]
local running = true

RunService.Heartbeat:Connect(function()
    if not running then return end
    local char, hrp = getChar()
    if not char or not hrp then return end

    -- WalkSpeed / JumpPower
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.WalkSpeed = CFG.WalkSpeed
        hum.JumpPower = CFG.JumpPower
    end

    -- NoClip
    if CFG.NoClip then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- Auto Farm mobs
task.spawn(function()
    while running do
        if CFG.AutoFarm then
            local char, hrp = getChar()
            if hrp then
                local mob = getNearestMob(hrp.Position)
                if mob then
                    local mhrp = mob:FindFirstChild("HumanoidRootPart")
                    if mhrp then
                        if CFG.BringMobs then
                            pcall(function()
                                mhrp.CFrame = hrp.CFrame * CFrame.new(0, 0, -3)
                            end)
                        end
                        -- face and attack
                        local look = CFrame.new(hrp.Position, mhrp.Position)
                        hrp.CFrame = CFrame.new(hrp.Position, mhrp.Position)
                        attack()
                        safeYield(CFG.FarmSpeed / 1000)
                    else
                        safeYield(0.1)
                    end
                else
                    safeYield(0.2)
                end
            else
                safeYield(0.1)
            end
        else
            safeYield(0.2)
        end
    end
end)

-- Auto Quest
task.spawn(function()
    while running do
        if CFG.AutoQuest then
            -- Find nearest NPC with "Quest" dialog
            local npcs = Workspace:FindFirstChild("NPCs")
            if npcs then
                local char, hrp = getChar()
                if hrp then
                    for _, npc in ipairs(npcs:GetChildren()) do
                        local nhrp = npc:FindFirstChild("HumanoidRootPart")
                        if nhrp and (nhrp.Position - hrp.Position).Magnitude < 15 then
                            local prompt = npc:FindFirstChildOfClass("ProximityPrompt")
                            if prompt then
                                pcall(function() prompt:InputHoldBegin() task.wait(0.1) prompt:InputHoldEnd() end)
                            end
                        end
                    end
                end
            end
            safeYield(1)
        else
            safeYield(0.5)
        end
    end
end)

-- Auto Chest
task.spawn(function()
    while running do
        if CFG.AutoChest then
            local char, hrp = getChar()
            if hrp then
                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if obj:IsA("ProximityPrompt") and obj.ActionText:lower():find("chest") then
                        local parent = obj.Parent
                        if parent and parent:IsA("BasePart") then
                            if (parent.Position - hrp.Position).Magnitude <= CFG.ChestRadius then
                                pcall(function()
                                    hrp.CFrame = parent.CFrame * CFrame.new(0, 0, -4)
                                    obj:InputHoldBegin()
                                    task.wait(0.2)
                                    obj:InputHoldEnd()
                                end)
                            end
                        end
                    end
                end
            end
            safeYield(0.5)
        else
            safeYield(0.5)
        end
    end
end)

-- Fast Attack (global attack cooldown reset)
task.spawn(function()
    while running do
        if CFG.FastAttack then
            attack()
            safeYield(CFG.AttackSpeed / 1000)
        else
            safeYield(0.2)
        end
    end
end)

-- Auto Fish
task.spawn(function()
    while running do
        if CFG.AutoFish then
            local char, hrp = getChar()
            if hrp and Workspace:FindFirstChild("Sea") then
                -- Simulate fishing minigame (common): find a fishing prompt
                pcall(function()
                    for _, obj in ipairs(Workspace:GetDescendants()) do
                        if obj:IsA("ProximityPrompt") and obj.ActionText:lower():find("fish") then
                            if obj.Parent:IsA("BasePart") then
                                hrp.CFrame = obj.Parent.CFrame * CFrame.new(0, 0, -4)
                                obj:InputHoldBegin()
                                task.wait(0.1)
                                obj:InputHoldEnd()
                                break
                            end
                        end
                    end
                end)
            end
            safeYield(CFG.FishDelay)
        else
            safeYield(0.5)
        end
    end
end)

-- Auto Store Fruit / Auto Sell
task.spawn(function()
    while running do
        if CFG.AutoStoreFruit then
            pcall(function()
                -- Look for fruits in workspace and store them
                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if obj.Name:lower():find("fruit") and obj:IsA("BasePart") then
                        local char, hrp = getChar()
                        if hrp and (obj.Position - hrp.Position).Magnitude < 10 then
                            hrp.CFrame = obj.CFrame
                        end
                    end
                end
            end)
            safeYield(0.5)
        else
            safeYield(0.5)
        end
    end
end)

-- Auto Buso
task.spawn(function()
    while running do
        if CFG.AutoBuso then
            pcall(function()
                local buso = findTool("Busoshoku")
                if buso and buso:FindFirstChild("Fruit") then
                    buso:Activate()
                end
            end)
            safeYield(0.2)
        else
            safeYield(0.5)
        end
    end
end)

--[[ ESP ]]
local espActive = false
local espList = {}

local function createESP(mob)
    if mob.Name:find("ESP") then return end
    local billb = Instance.new("BillboardGui")
    billb.Name = "ESP"
    billb.Size = UDim2.new(0, 100, 0, 40)
    billb.AlwaysOnTop = true
    billb.Adornee = mob:FindFirstChild("Head")
    billb.Parent = mob

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 20)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = mob.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
    nameLabel.TextStrokeTransparency = 0
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 12
    nameLabel.Parent = billb

    local healthLabel = Instance.new("TextLabel")
    healthLabel.Size = UDim2.new(1, 0, 0, 20)
    healthLabel.Position = UDim2.new(0, 0, 0, 20)
    healthLabel.BackgroundTransparency = 1
    healthLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    healthLabel.TextStrokeTransparency = 0
    healthLabel.Font = Enum.Font.Gotham
    healthLabel.TextSize = 10
    healthLabel.Parent = billb
    healthLabel.Name = "HP"

    table.insert(espList, billb)
end

task.spawn(function()
    while running do
        if CFG.ESP then
            local char, hrp = getChar()
            if hrp then
                for _, mob in ipairs(getMobs()) do
                    local dist = 9999
                    local mhrp = mob:FindFirstChild("HumanoidRootPart")
                    if mhrp then
                        dist = (mhrp.Position - hrp.Position).Magnitude
                    end
                    if dist <= CFG.ESPRange then
                        createESP(mob)
                    end
                end
            end
        else
            -- remove ESPs
            for _, bill in ipairs(espList) do
                if bill.Parent then bill.Parent = nil end
            end
            espList = {}
        end
        safeYield(0.5)
    end
end)

-- Update ESP health
task.spawn(function()
    while running do
        if CFG.ESP then
            for _, mob in ipairs(getMobs()) do
                local bill = mob:FindFirstChild("ESP")
                if bill then
                    local hp = bill:FindFirstChild("HP")
                    if hp and mob:FindFirstChild("Humanoid") then
                        hp.Text = string.format("%.0f HP", mob.Humanoid.Health)
                    end
                end
            end
        end
        safeYield(0.5)
    end
end)

--[[ Misc: cleanup on unload ]]
game:BindToClose(function()
    running = false
end)

-- status
print("[A7 Hub] loaded, GUI opened")
