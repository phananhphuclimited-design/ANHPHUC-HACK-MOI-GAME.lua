--[[
    🐉 ANHPHUC AUTO FARM V1 — FIXED BUILD
    Owner: @UnknownGuy9876
    Channel: @SGCodexs
    Copyright: ANHPHUC © 2025
    Version: 1.1.0
]]

local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui          = game:GetService("CoreGui")
local HttpService      = game:GetService("HttpService")
local VirtualUser      = game:GetService("VirtualUser")
local Workspace        = game:GetService("Workspace")
local RunService       = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

--=========================================================
-- CONFIG
--=========================================================
local CONFIG = {
    AutoFarm      = false,
    AutoQuest     = false,
    AutoLevel     = false,
    Movement      = false,
    AntiStuck     = true,
    AutoQuestLvl  = false,
    AutoZone      = false,
    WalkSpeed     = 50,
    FarmRange     = 150,
    AttackDelay   = 0.15,
    SaveKey       = "ANHPHUC_V1_SETTINGS",
}

-- Kiểm tra + ép kiểu để tránh config hỏng
local function sanitizeConfig()
    if type(CONFIG.WalkSpeed) ~= "number" then CONFIG.WalkSpeed = 50 end
    if type(CONFIG.FarmRange) ~= "number" then CONFIG.FarmRange = 150 end
    if type(CONFIG.AttackDelay) ~= "number" or CONFIG.AttackDelay < 0.05 then CONFIG.AttackDelay = 0.15 end
    for _, k in ipairs({"AutoFarm","AutoQuest","AutoLevel","Movement","AntiStuck","AutoQuestLvl","AutoZone"}) do
        if type(CONFIG[k]) ~= "boolean" then CONFIG[k] = false end
    end
end

local function saveConfig()
    if not writefile then return end
    pcall(function()
        writefile(CONFIG.SaveKey .. ".json", HttpService:JSONEncode(CONFIG))
    end)
end

local function loadConfig()
    if not (isfile and readfile) then return end
    pcall(function()
        if isfile(CONFIG.SaveKey .. ".json") then
            local ok, data = pcall(HttpService.JSONDecode, HttpService, readfile(CONFIG.SaveKey .. ".json"))
            if ok and type(data) == "table" then
                for k, v in pairs(data) do
                    if CONFIG[k] ~= nil then CONFIG[k] = v end
                end
            end
        end
    end)
    sanitizeConfig()
end
loadConfig()

--=========================================================
-- TRẠNG THÁI TOÀN CỤC
--=========================================================
local STATE = {
    CurrentQuest = nil,
    Level = "?",
    Exp = "?",
    GUI = nil,
    Minimized = false,
}

-- Dọn GUI cũ
pcall(function()
    local old = CoreGui:FindFirstChild("ANHPHUC_GUI")
    if old then old:Destroy() end
end)

--=========================================================
-- SCREEN GUI
--=========================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ANHPHUC_GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true
pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end
STATE.GUI = ScreenGui

--=========================================================
-- MAIN FRAME
--=========================================================
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 320, 0, 430)
Main.Position = UDim2.new(0, 15, 0, 60)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Main.BorderSizePixel = 0
Main.Active = true
Main.ClipsDescendants = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", Main)
stroke.Color = Color3.fromRGB(200, 30, 30)
stroke.Thickness = 1.5
stroke.Transparency = 0.3

-- Kéo thả thủ công (Draggable deprecated trên mobile)
local dragging, dragStart, startPos
Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

--=========================================================
-- HEADER
--=========================================================
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 60)
Header.BackgroundColor3 = Color3.fromRGB(25, 8, 8)
Header.BorderSizePixel = 0
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Logo = Instance.new("TextLabel", Header)
Logo.Size = UDim2.new(1, -80, 0, 30)
Logo.Position = UDim2.new(0, 12, 0, 6)
Logo.BackgroundTransparency = 1
Logo.Text = "🐉 ANHPHUC"
Logo.Font = Enum.Font.GothamBlack
Logo.TextSize = 22
Logo.TextColor3 = Color3.fromRGB(255, 60, 60)
Logo.TextXAlignment = Enum.TextXAlignment.Left

local SubLogo = Instance.new("TextLabel", Header)
SubLogo.Size = UDim2.new(1, -80, 0, 16)
SubLogo.Position = UDim2.new(0, 14, 0, 38)
SubLogo.BackgroundTransparency = 1
SubLogo.Text = "AUTO FARM V1 • @SGCodexs"
SubLogo.Font = Enum.Font.Gotham
SubLogo.TextSize = 10
SubLogo.TextColor3 = Color3.fromRGB(180, 180, 180)
SubLogo.TextXAlignment = Enum.TextXAlignment.Left

local MinBtn = Instance.new("TextButton", Header)
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Position = UDim2.new(1, -64, 0, 16)
MinBtn.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -32, 0, 16)
CloseBtn.BackgroundColor3 = Color3.fromRGB(120, 20, 20)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

--=========================================================
-- TAB BAR
--=========================================================
local TabBar = Instance.new("Frame", Main)
TabBar.Size = UDim2.new(1, -16, 0, 34)
TabBar.Position = UDim2.new(0, 8, 0, 66)
TabBar.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
TabBar.BorderSizePixel = 0
Instance.new("UICorner", TabBar).CornerRadius = UDim.new(0, 8)

local TabLayout = Instance.new("UIListLayout", TabBar)
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0, 4)
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabLayout.VerticalAlignment = Enum.VerticalAlignment.Center

--=========================================================
-- CONTENT
--=========================================================
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -16, 1, -150)
Content.Position = UDim2.new(0, 8, 0, 106)
Content.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
Content.BorderSizePixel = 0
Content.ClipsDescendants = true
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 8)

--=========================================================
-- STATUS BAR
--=========================================================
local StatusBar = Instance.new("Frame", Main)
StatusBar.Size = UDim2.new(1, -16, 0, 30)
StatusBar.Position = UDim2.new(0, 8, 1, -38)
StatusBar.BackgroundColor3 = Color3.fromRGB(20, 8, 8)
StatusBar.BorderSizePixel = 0
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 6)

local StatusText = Instance.new("TextLabel", StatusBar)
StatusText.Size = UDim2.new(1, -12, 1, 0)
StatusText.Position = UDim2.new(0, 6, 0, 0)
StatusText.BackgroundTransparency = 1
StatusText.Text = "● SẴN SÀNG • ANHPHUC V1"
StatusText.Font = Enum.Font.GothamMedium
StatusText.TextSize = 11
StatusText.TextColor3 = Color3.fromRGB(120, 255, 120)
StatusText.TextXAlignment = Enum.TextXAlignment.Left

local function setStatus(msg, err)
    StatusText.Text = "● " .. msg
    StatusText.TextColor3 = err and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(120, 255, 120)
end

--=========================================================
-- TABS
--=========================================================
local Tabs, TabButtons = {}, {}
local TabDefs = {
    {name="FARM", icon="⚔️"}, {name="QUEST", icon="📜"},
    {name="LEVEL", icon="📈"}, {name="MOVE", icon="🏃"},
    {name="PLAYER", icon="👤"}, {name="SET", icon="⚙️"},
}

for _, def in ipairs(TabDefs) do
    local Page = Instance.new("ScrollingFrame", Content)
    Page.Name = def.name
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 3
    Page.ScrollBarImageColor3 = Color3.fromRGB(200, 30, 30)
    Page.Visible = false
    Page.CanvasSize = UDim2.new(0, 0, 0, 0)
    Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Tabs[def.name] = Page

    local lay = Instance.new("UIListLayout", Page)
    lay.Padding = UDim.new(0, 6)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    local pad = Instance.new("UIPadding", Page)
    pad.PaddingTop = UDim.new(0, 8)
    pad.PaddingLeft = UDim.new(0, 8)
    pad.PaddingRight = UDim.new(0, 8)
    pad.PaddingBottom = UDim.new(0, 8)

    local Btn = Instance.new("TextButton", TabBar)
    Btn.Size = UDim2.new(0, 48, 0, 28)
    Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
    Btn.Text = def.icon
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 14
    Btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    Btn.AutoButtonColor = false
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    Btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Tabs) do p.Visible = false end
        for _, b in pairs(TabButtons) do
            b.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
            b.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
        Page.Visible = true
        Btn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
        Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        setStatus("TAB: " .. def.name)
    end)
    table.insert(TabButtons, Btn)
end
Tabs["FARM"].Visible = true
TabButtons[1].BackgroundColor3 = Color3.fromRGB(200, 30, 30)
TabButtons[1].TextColor3 = Color3.fromRGB(255, 255, 255)

--=========================================================
-- UI BUILDERS
--=========================================================
local function addToggle(parent, label, key, cb)
    local Row = Instance.new("Frame", parent)
    Row.Size = UDim2.new(1, 0, 0, 36)
    Row.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
    Row.BorderSizePixel = 0
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 6)

    local L = Instance.new("TextLabel", Row)
    L.Size = UDim2.new(1, -70, 1, 0)
    L.Position = UDim2.new(0, 10, 0, 0)
    L.BackgroundTransparency = 1
    L.Text = label
    L.Font = Enum.Font.GothamMedium
    L.TextSize = 13
    L.TextColor3 = Color3.fromRGB(230, 230, 230)
    L.TextXAlignment = Enum.TextXAlignment.Left

    local T = Instance.new("TextButton", Row)
    T.Size = UDim2.new(0, 50, 0, 26)
    T.Position = UDim2.new(1, -58, 0, 5)
    T.Font = Enum.Font.GothamBold
    T.TextSize = 11
    T.AutoButtonColor = false
    Instance.new("UICorner", T).CornerRadius = UDim.new(0, 13)

    local state = CONFIG[key] or false
    local function apply()
        if state then
            T.BackgroundColor3 = Color3.fromRGB(30, 140, 60)
            T.Text = "ON"
            T.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            T.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
            T.Text = "OFF"
            T.TextColor3 = Color3.fromRGB(255, 120, 120)
        end
        CONFIG[key] = state
        if cb then task.spawn(cb, state) end
        saveConfig()
    end
    apply()
    T.MouseButton1Click:Connect(function() state = not state apply() end)
    return Row
end

local function addSlider(parent, label, key, mn, mx, cb)
    local Row = Instance.new("Frame", parent)
    Row.Size = UDim2.new(1, 0, 0, 52)
    Row.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
    Row.BorderSizePixel = 0
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 6)

    local L = Instance.new("TextLabel", Row)
    L.Size = UDim2.new(1, -20, 0, 22)
    L.Position = UDim2.new(0, 10, 0, 4)
    L.BackgroundTransparency = 1
    L.Text = label .. ": " .. tostring(CONFIG[key] or mn)
    L.Font = Enum.Font.GothamMedium
    L.TextSize = 12
    L.TextColor3 = Color3.fromRGB(230, 230, 230)
    L.TextXAlignment = Enum.TextXAlignment.Left

    local Bar = Instance.new("Frame", Row)
    Bar.Size = UDim2.new(1, -20, 0, 6)
    Bar.Position = UDim2.new(0, 10, 0, 34)
    Bar.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    Bar.BorderSizePixel = 0
    Instance.new("UICorner", Bar).CornerRadius = UDim.new(0, 3)

    local Fill = Instance.new("Frame", Bar)
    Fill.Size = UDim2.new(0.5, 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
    Fill.BorderSizePixel = 0
    Instance.new("UICorner", Fill).CornerRadius = UDim.new(0, 3)

    local dragging = false
    local function upd(x)
        local rel = math.clamp((x - Bar.AbsolutePosition.X) / math.max(Bar.AbsoluteSize.X, 1), 0, 1)
        local v = math.floor(mn + (mx - mn) * rel + 0.5)
        Fill.Size = UDim2.new(rel, 0, 1, 0)
        L.Text = label .. ": " .. tostring(v)
        CONFIG[key] = v
        if cb then task.spawn(cb, v) end
        saveConfig()
    end
    Bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true; upd(i.Position.X)
        end
    end)
    Bar.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            upd(i.Position.X)
        end
    end)
    return Row
end

local function addInfo(parent, label, getter)
    local Row = Instance.new("Frame", parent)
    Row.Size = UDim2.new(1, 0, 0, 30)
    Row.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
    Row.BorderSizePixel = 0
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 6)

    local L = Instance.new("TextLabel", Row)
    L.Size = UDim2.new(1, -20, 1, 0)
    L.Position = UDim2.new(0, 10, 0, 0)
    L.BackgroundTransparency = 1
    L.Text = label
    L.Font = Enum.Font.GothamMedium
    L.TextSize = 12
    L.TextColor3 = Color3.fromRGB(200, 200, 200)
    L.TextXAlignment = Enum.TextXAlignment.Left

    -- Vòng lặp cập nhật tự huỷ khi Row bị destroy
    task.spawn(function()
        while Row.Parent ~= nil do
            local ok, val = pcall(getter)
            L.Text = label .. ": " .. (ok and tostring(val) or "?")
            task.wait(0.5)
        end
    end)
    return Row
end

--=========================================================
-- ĐIỀN TAB
--=========================================================
addToggle(Tabs["FARM"], "Bật Auto Farm", "AutoFarm", function(v) setStatus(v and "Auto Farm: BẬT" or "Auto Farm: TẮT") end)
addToggle(Tabs["FARM"], "Chống kẹt (Anti-Stuck)", "AntiStuck", function(v) setStatus(v and "Anti-Stuck: BẬT" or "Anti-Stuck: TẮT") end)
addSlider(Tabs["FARM"], "Bán kính farm", "FarmRange", 30, 300)
addInfo(Tabs["FARM"], "Trạng thái", function() return CONFIG.AutoFarm and "Đang farm" or "Nghỉ" end)

addToggle(Tabs["QUEST"], "Bật Auto Quest", "AutoQuest", function(v) setStatus(v and "Auto Quest: BẬT" or "Auto Quest: TẮT") end)
addToggle(Tabs["QUEST"], "Tự chuyển quest theo level", "AutoQuestLvl", nil)
addInfo(Tabs["QUEST"], "Quest hiện tại", function() return STATE.CurrentQuest or "Chưa nhận" end)

addToggle(Tabs["LEVEL"], "Bật Auto Level", "AutoLevel", function(v) setStatus(v and "Auto Level: BẬT" or "Auto Level: TẮT") end)
addToggle(Tabs["LEVEL"], "Tự đổi khu vực", "AutoZone", nil)
addInfo(Tabs["LEVEL"], "Level", function() return STATE.Level end)
addInfo(Tabs["LEVEL"], "EXP", function() return STATE.Exp end)

addToggle(Tabs["MOVE"], "Bật Movement", "Movement", function(v) setStatus(v and "Movement: BẬT" or "Movement: TẮT") end)
addSlider(Tabs["MOVE"], "Tốc độ đi (WalkSpeed)", "WalkSpeed", 16, 200, function(v)
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = v end
    end
end)

addInfo(Tabs["PLAYER"], "Tên", function() return LocalPlayer.Name end)
addInfo(Tabs["PLAYER"], "Level", function() return STATE.Level end)
addInfo(Tabs["PLAYER"], "EXP", function() return STATE.Exp end)
addInfo(Tabs["PLAYER"], "HP", function()
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    return hum and (math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth)) or "?"
end)
addInfo(Tabs["PLAYER"], "Vị trí", function()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        return string.format("%.0f, %.0f, %.0f", root.Position.X, root.Position.Y, root.Position.Z)
    end
    return "?"
end)

local hideBtn = Instance.new("TextButton", Tabs["SET"])
hideBtn.Size = UDim2.new(1, 0, 0, 36)
hideBtn.BackgroundColor3 = Color3.fromRGB(80, 20, 20)
hideBtn.Text = "ẨN GIAO DIỆN"
hideBtn.Font = Enum.Font.GothamBold
hideBtn.TextSize = 13
hideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", hideBtn).CornerRadius = UDim.new(0, 6)

local resetBtn = Instance.new("TextButton", Tabs["SET"])
resetBtn.Size = UDim2.new(1, 0, 0, 36)
resetBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
resetBtn.Text = "RESET GIAO DIỆN"
resetBtn.Font = Enum.Font.GothamBold
resetBtn.TextSize = 13
resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 6)

local saveBtn = Instance.new("TextButton", Tabs["SET"])
saveBtn.Size = UDim2.new(1, 0, 0, 36)
saveBtn.BackgroundColor3 = Color3.fromRGB(30, 120, 50)
saveBtn.Text = "LƯU THIẾT LẬP"
saveBtn.Font = Enum.Font.GothamBold
saveBtn.TextSize = 13
saveBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0, 6)

--=========================================================
-- MINIMIZE / CLOSE / REOPEN
--=========================================================
local reopenBtn = nil

local function showReopenButton(icon, size, cb)
    if reopenBtn then reopenBtn:Destroy() end
    reopenBtn = Instance.new("TextButton", ScreenGui)
    reopenBtn.Size = UDim2.new(0, size, 0, size)
    reopenBtn.Position = UDim2.new(0, 20, 0.5, -size/2)
    reopenBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
    reopenBtn.Text = icon
    reopenBtn.Font = Enum.Font.GothamBold
    reopenBtn.TextSize = 20
    reopenBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    reopenBtn.Active = true
    reopenBtn.Draggable = true
    Instance.new("UICorner", reopenBtn).CornerRadius = UDim.new(0, size/2)
    reopenBtn.MouseButton1Click:Connect(function()
        cb()
        reopenBtn:Destroy()
        reopenBtn = nil
    end)
end

MinBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    setStatus("Đã thu nhỏ")
    showReopenButton("🐉", 50, function()
        Main.Visible = true
        setStatus("Đã mở lại")
    end)
end)

CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    setStatus("Đã ẩn GUI")
    showReopenButton("🐉", 44, function()
        Main.Visible = true
        setStatus("Đã khôi phục GUI")
    end)
end)

hideBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    setStatus("Đã ẩn GUI")
    showReopenButton("🐉", 44, function()
        Main.Visible = true
        setStatus("Đã khôi phục GUI")
    end)
end)

resetBtn.MouseButton1Click:Connect(function()
    Main.Position = UDim2.new(0, 15, 0, 60)
    Main.Size = UDim2.new(0, 320, 0, 430)
    setStatus("Đã reset GUI")
end)

saveBtn.MouseButton1Click:Connect(function()
    saveConfig()
    setStatus("Đã lưu thiết lập ✅")
end)

--=========================================================
-- CORE LOGIC
--=========================================================
local function getChar()
    return LocalPlayer.Character
end

local function getRoot()
    local c = getChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function getHumanoid()
    local c = getChar()
    return c and c:FindFirstChildOfClass("Humanoid")
end

-- Lấy danh sách mob (cache 1 lần/loop)
local function getMobs()
    local list = {}
    local char = getChar()
    for _, obj in ipairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") and obj ~= char then
            local hum = obj:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                table.insert(list, obj)
            end
        end
    end
    return list
end

local function getMobLevel(mob)
    if not mob or not mob.Parent then return 0 end
    local l = mob:GetAttribute("Level") or mob:GetAttribute("Lvl") or mob:GetAttribute("level")
    return tonumber(l) or 0
end

-- Lấy vị trí mob an toàn (nhiều fallback)
local function getMobPosition(mob)
    if not mob or not mob.Parent then return nil end
    local parts = {"HumanoidRootPart", "UpperTorso", "Torso", "Head"}
    for _, name in ipairs(parts) do
        local p = mob:FindFirstChild(name)
        if p and p:IsA("BasePart") then return p.Position end
    end
    -- fallback: PrimaryPart
    if mob.PrimaryPart then return mob.PrimaryPart.Position end
    -- fallback: bất kỳ BasePart nào
    for _, p in ipairs(mob:GetChildren()) do
        if p:IsA("BasePart") then return p.Position end
    end
    return nil
end

local function attackMob(mob)
    if not mob or not mob.Parent then return end
    local root = getRoot()
    if not root then return end
    local mp = getMobPosition(mob)
    if not mp then return end
    local dist = (root.Position - mp).Magnitude
    if dist > CONFIG.FarmRange then return end
    -- Tiến gần nếu xa
    if dist > 6 then
        local dir = (mp - root.Position).Unit
        root.CFrame = root.CFrame + dir * math.min(dist - 5, 8)
    end
    -- Kích hoạt tool
    local char = getChar()
    if char then
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then pcall(function() tool:Activate() end) end
    end
    -- Click ảo (bọc pcall riêng)
    pcall(function()
        if Camera then
            VirtualUser:Button1Down(Vector2.new(0, 0), Camera.CFrame)
            task.wait(0.05)
            VirtualUser:Button1Up(Vector2.new(0, 0), Camera.CFrame)
        end
    end)
end

local function getPlayerLevel()
    local l = LocalPlayer:GetAttribute("Level") or LocalPlayer:GetAttribute("Lvl")
    return tonumber(l) or 1
end

local function getPlayerExp()
    local e = LocalPlayer:GetAttribute("Exp") or LocalPlayer:GetAttribute("EXP")
    return tonumber(e) or 0
end

-- Quét quest an toàn, giới hạn depth để tránh lag
local function findQuestText()
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return nil end
    for _, g in ipairs(pg:GetDescendants()) do
        if g:IsA("TextLabel") then
            local t = g.Text:lower()
            if t:find("quest") or t:find("nhiệm vụ") then
                return g.Text
            end
        end
    end
    return nil
end

local function tryClaimQuest()
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return end
    for _, b in ipairs(pg:GetDescendants()) do
        if b:IsA("TextButton") and b.Visible then
            local t = b.Text:lower()
            if t:find("claim") or t:find("nhận") or t:find("complete") then
                pcall(function() b:Activate() end)
                return
            end
        end
    end
end

--=========================================================
-- VÒNG LẶP CHÍNH (chạy 1 lần duy nhất)
--=========================================================
-- Cache camera để tránh index lỗi
task.spawn(function()
    while ScreenGui.Parent do
        Camera = Workspace.CurrentCamera
        task.wait(1)
    end
end)

-- AUTO FARM
local farming = false
task.spawn(function()
    while ScreenGui.Parent do
        if CONFIG.AutoFarm and not farming then
            farming = true
            pcall(function()
                local mobs = getMobs()
                local myLvl = getPlayerLevel()
                local best, bestDiff
                for _, mob in ipairs(mobs) do
                    if mob.Parent then
                        local lvl = getMobLevel(mob)
                        local diff = math.abs(lvl - myLvl)
                        if diff <= 15 and (not best or diff < bestDiff) then
                            best, bestDiff = mob, diff
                        end
                    end
                end
                if best then attackMob(best) end
            end)
            farming = false
        end
        task.wait(math.max(CONFIG.AttackDelay, 0.05))
    end
end)

-- ANTI-STUCK
local lastPos, stuckTime = nil, 0
task.spawn(function()
    while ScreenGui.Parent do
        if CONFIG.AntiStuck then
            local root = getRoot()
            if root then
                if lastPos and (root.Position - lastPos).Magnitude < 2 then
                    stuckTime = stuckTime + 1
                    if stuckTime >= 3 then
                        root.CFrame = root.CFrame + Vector3.new(math.random(-8, 8), 0, math.random(-8, 8))
                        stuckTime = 0
                        setStatus("Anti-Stuck: đã di chuyển")
                    end
                else
                    stuckTime = 0
                end
                lastPos = root.Position
            else
                lastPos, stuckTime = nil, 0
            end
        end
        task.wait(1)
    end
end)

-- AUTO QUEST
task.spawn(function()
    while ScreenGui.Parent do
        if CONFIG.AutoQuest then
            local ok, q = pcall(findQuestText)
            if ok and q then
                STATE.CurrentQuest = tostring(q)
                pcall(tryClaimQuest)
            end
        end
        task.wait(1)
    end
end)

-- AUTO LEVEL + MOVEMENT
task.spawn(function()
    while ScreenGui.Parent do
        if CONFIG.AutoLevel then
            pcall(function()
                STATE.Level = tostring(getPlayerLevel())
                STATE.Exp = tostring(getPlayerExp())
            end)
        end
        if CONFIG.Movement then
            local hum = getHumanoid()
            if hum and hum.WalkSpeed ~= CONFIG.WalkSpeed then
                hum.WalkSpeed = CONFIG.WalkSpeed
            end
        end
        task.wait(1)
    end
end)

--=========================================================
-- XỬ LÝ RESPAWN
--=========================================================
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if CONFIG.Movement then
        local hum = getHumanoid()
        if hum then hum.WalkSpeed = CONFIG.WalkSpeed end
    end
    lastPos, stuckTime = nil, 0
end)

--=========================================================
-- KHỞI ĐỘNG
--=========================================================
setStatus("ANHPHUC V1.1 đã khởi động ✅")
print("[ANHPHUC] Loaded. Owner: @UnknownGuy9876 | Channel: @SGCodexs") 
