--[[
    🐉 ANHPHUC MULTI-TOOL V2.0 (UNIVERSAL)
    Owner: @UnknownGuy9876
    Channel: @SGCodexs
    Note: Các tính năng Aimbot/Hitbox cần bật trong game để test.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

--=========================================================
-- CONFIG & SAFETY
--=========================================================
local SAFETY = { MaxWalkSpeed = 150, MaxJumpPower = 150 }
local CONFIG = {
    AutoFarm = false, AutoQuest = false, AutoLevel = false, Movement = false, AntiStuck = true,
    SpeedHack = false, JumpHack = false, FixLag = false, Aura = false, Hitbox = false, Aimbot = false,
    WalkSpeed = 50, JumpPower = 50, FarmRange = 150, AttackDelay = 0.15, AuraRange = 20, FOVSize = 150,
    SaveKey = "ANHPHUC_V2_SETTINGS"
}

local function saveConfig()
    if writefile then pcall(function() writefile(CONFIG.SaveKey..".json", HttpService:JSONEncode(CONFIG)) end) end
end

local function loadConfig()
    if isfile and readfile then
        pcall(function()
            if isfile(CONFIG.SaveKey..".json") then
                local d = HttpService:JSONDecode(readfile(CONFIG.SaveKey..".json"))
                for k,v in pairs(d) do if CONFIG[k]~=nil then CONFIG[k]=v end end
            end
        end)
    end
end
loadConfig()

-- Dọn GUI cũ
if CoreGui:FindFirstChild("ANHPHUC_GUI_V2") then CoreGui.ANHPHUC_GUI_V2:Destroy() end

--=========================================================
-- TẠO GIAO DIỆN CHÍNH (UI)
--=========================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ANHPHUC_GUI_V2"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = CoreGui

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 340, 0, 460)
Main.Position = UDim2.new(0, 15, 0, 60)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Main.BorderSizePixel = 0
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", Main)
stroke.Color = Color3.fromRGB(200, 30, 30)

local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 60)
Header.BackgroundColor3 = Color3.fromRGB(25, 8, 8)
Header.BorderSizePixel = 0
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Logo = Instance.new("TextLabel", Header)
Logo.Size = UDim2.new(1, -80, 1, 0)
Logo.Position = UDim2.new(0, 12, 0, 0)
Logo.BackgroundTransparency = 1
Logo.Text = "🐉 ANHPHUC V2"
Logo.Font = Enum.Font.GothamBlack
Logo.TextSize = 22
Logo.TextColor3 = Color3.fromRGB(255, 60, 60)
Logo.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -32, 0, 16)
CloseBtn.BackgroundColor3 = Color3.fromRGB(120, 20, 20)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

local TabBar = Instance.new("Frame", Main)
TabBar.Size = UDim2.new(1, -16, 0, 34)
TabBar.Position = UDim2.new(0, 8, 0, 66)
TabBar.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
Instance.new("UICorner", TabBar).CornerRadius = UDim.new(0, 8)
local TabLayout = Instance.new("UIListLayout", TabBar)
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabLayout.VerticalAlignment = Enum.VerticalAlignment.Center

local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -16, 1, -150)
Content.Position = UDim2.new(0, 8, 0, 106)
Content.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
Content.ClipsDescendants = true
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 8)

local StatusBar = Instance.new("Frame", Main)
StatusBar.Size = UDim2.new(1, -16, 0, 30)
StatusBar.Position = UDim2.new(0, 8, 1, -38)
StatusBar.BackgroundColor3 = Color3.fromRGB(20, 8, 8)
Instance.new("UICorner", StatusBar).CornerRadius = UDim.new(0, 6)
local StatusText = Instance.new("TextLabel", StatusBar)
StatusText.Size = UDim2.new(1, -12, 1, 0)
StatusText.Position = UDim2.new(0, 6, 0, 0)
StatusText.BackgroundTransparency = 1
StatusText.Text = "● SẴN SÀNG • V2.0"
StatusText.Font = Enum.Font.GothamMedium
StatusText.TextSize = 11
StatusText.TextColor3 = Color3.fromRGB(120, 255, 120)
StatusText.TextXAlignment = Enum.TextXAlignment.Left

local function setStatus(msg, err)
    StatusText.Text = "● " .. msg
    StatusText.TextColor3 = err and Color3.fromRGB(255, 80, 80) or Color3.fromRGB(120, 255, 120)
end

--=========================================================
-- TẠO TABS
--=========================================================
local Tabs, TabButtons = {}, {}
local TabDefs = {
    {name="FARM", icon="⚔️"}, {name="COMBAT", icon="🎯"},
    {name="MOVE", icon="🏃"}, {name="VISUAL", icon="👁️"},
    {name="PLAYER", icon="👤"}, {name="SET", icon="⚙️"},
}

for _, def in ipairs(TabDefs) do
    local Page = Instance.new("ScrollingFrame", Content)
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.Visible = false
    Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Tabs[def.name] = Page
    local lay = Instance.new("UIListLayout", Page)
    lay.Padding = UDim.new(0, 6)

    local Btn = Instance.new("TextButton", TabBar)
    Btn.Size = UDim2.new(0, 48, 0, 28)
    Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
    Btn.Text = def.icon
    Btn.Font = Enum.Font.GothamBold
    Btn.AutoButtonColor = false
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    Btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Tabs) do p.Visible = false end
        for _, b in pairs(TabButtons) do b.BackgroundColor3 = Color3.fromRGB(30, 30, 34) end
        Page.Visible = true
        Btn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
    end)
    table.insert(TabButtons, Btn)
end
Tabs["FARM"].Visible = true
TabButtons[1].BackgroundColor3 = Color3.fromRGB(200, 30, 30)

--=========================================================
-- UI BUILDERS
--=========================================================
local function addToggle(parent, label, key, cb)
    local Row = Instance.new("Frame", parent)
    Row.Size = UDim2.new(1, 0, 0, 36)
    Row.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 6)
    local L = Instance.new("TextLabel", Row)
    L.Size = UDim2.new(1, -70, 1, 0)
    L.Position = UDim2.new(0, 10, 0, 0)
    L.BackgroundTransparency = 1
    L.Text = label
    L.Font = Enum.Font.GothamMedium
    L.TextColor3 = Color3.fromRGB(230, 230, 230)
    L.TextXAlignment = Enum.TextXAlignment.Left
    local T = Instance.new("TextButton", Row)
    T.Size = UDim2.new(0, 50, 0, 26)
    T.Position = UDim2.new(1, -58, 0, 5)
    T.Font = Enum.Font.GothamBold
    T.AutoButtonColor = false
    Instance.new("UICorner", T).CornerRadius = UDim.new(0, 13)
    
    local state = CONFIG[key] or false
    local function apply()
        T.BackgroundColor3 = state and Color3.fromRGB(30, 140, 60) or Color3.fromRGB(60, 20, 20)
        T.Text = state and "ON" or "OFF"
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
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 6)
    local L = Instance.new("TextLabel", Row)
    L.Size = UDim2.new(1, -20, 0, 22)
    L.Position = UDim2.new(0, 10, 0, 4)
    L.BackgroundTransparency = 1
    L.Text = label .. ": " .. tostring(CONFIG[key] or mn)
    L.Font = Enum.Font.GothamMedium
    L.TextColor3 = Color3.fromRGB(230, 230, 230)
    L.TextXAlignment = Enum.TextXAlignment.Left
    local Bar = Instance.new("Frame", Row)
    Bar.Size = UDim2.new(1, -20, 0, 6)
    Bar.Position = UDim2.new(0, 10, 0, 34)
    Bar.BackgroundColor3 = Color3.fromRGB(50, 50, 55)
    Instance.new("UICorner", Bar).CornerRadius = UDim.new(0, 3)
    local Fill = Instance.new("Frame", Bar)
    Fill.Size = UDim2.new(0.5, 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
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
    Bar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true; upd(i.Position.X) end end)
    Bar.InputEnded:Connect(function() dragging = false end)
    UserInputService.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then upd(i.Position.X) end end)
    return Row
end

--=========================================================
-- ĐIỀN CHỨC NĂNG VÀO CÁC TAB
--=========================================================

-- Tab FARM
addToggle(Tabs["FARM"], "Auto Farm (Đa năng)", "AutoFarm", function(v) setStatus(v and "Farm: BẬT" or "Farm: TẮT") end)
addToggle(Tabs["FARM"], "Chống kẹt", "AntiStuck")
addToggle(Tabs["FARM"], "Aura (Đánh xung quanh)", "Aura", function(v) setStatus(v and "Aura: BẬT" or "Aura: TẮT") end)
addSlider(Tabs["FARM"], "Bán kính Farm/Aura", "FarmRange", 30, 300)

-- Tab COMBAT (Bắn súng / Aim)
addToggle(Tabs["COMBAT"], "Aimbot (Khóa mục tiêu)", "Aimbot", function(v) setStatus(v and "Aimbot: BẬT" or "Aimbot: TẮT") end)
addToggle(Tabs["COMBAT"], "Hitbox Expander (To Hitbox)", "Hitbox", function(v) setStatus(v and "Hitbox: BẬT" or "Hitbox: TẮT") end)
addSlider(Tabs["COMBAT"], "Kích thước vòng FOV", "FOVSize", 50, 400)

-- Tab MOVE
addToggle(Tabs["MOVE"], "Speed Hack (Chạy nhanh)", "SpeedHack", function(v) setStatus(v and "Speed: BẬT" or "Speed: TẮT") end)
addSlider(Tabs["MOVE"], "Tốc độ chạy", "WalkSpeed", 16, 150)
addToggle(Tabs["MOVE"], "Jump Hack (Nhảy cao)", "JumpHack", function(v) setStatus(v and "Jump: BẬT" or "Jump: TẮT") end)
addSlider(Tabs["MOVE"], "Lực nhảy", "JumpPower", 50, 200)

-- Tab VISUAL
addToggle(Tabs["VISUAL"], "Fix Lag (Tối ưu game)", "FixLag", function(v)
    if v then
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:IsA("ParticleEmitter") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") then
                obj.Enabled = false
            elseif obj:IsA("BasePart") and obj.Material == Enum.Material.Grass then
                obj.Material = Enum.Material.SmoothPlastic
            end
        end
        setStatus("Đã tối ưu đồ họa")
    end
end)

-- Tab PLAYER (Thông tin)
local function addInfo(parent, label, getter)
    local Row = Instance.new("Frame", parent)
    Row.Size = UDim2.new(1, 0, 0, 30)
    Row.BackgroundColor3 = Color3.fromRGB(22, 22, 26)
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 6)
    local L = Instance.new("TextLabel", Row)
    L.Size = UDim2.new(1, -20, 1, 0)
    L.Position = UDim2.new(0, 10, 0, 0)
    L.BackgroundTransparency = 1
    L.Font = Enum.Font.GothamMedium
    L.TextColor3 = Color3.fromRGB(200, 200, 200)
    L.TextXAlignment = Enum.TextXAlignment.Left
    task.spawn(function()
        while Row.Parent do
            local ok, val = pcall(getter)
            L.Text = label .. ": " .. (ok and tostring(val) or "?")
            task.wait(0.5)
        end
    end)
end
addInfo(Tabs["PLAYER"], "Tên", function() return LocalPlayer.Name end)
addInfo(Tabs["PLAYER"], "HP", function() local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); return h and (math.floor(h.Health).."/"..math.floor(h.MaxHealth)) or "?" end)

--=========================================================
-- LOGIC CHẠY NGẦM (LOOPS)
--=========================================================

-- 1. Vòng FOV & Aimbot
local fovCircle = Drawing.new("Circle")
fovCircle.Thickness = 1
fovCircle.Color = Color3.fromRGB(255, 50, 50)
fovCircle.Transparency = 1
fovCircle.Filled = false

local function getClosestTarget()
    local closest, dist = nil, CONFIG.FOVSize
    local center = Camera.ViewportSize / 2
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") and p.Character:FindFirstChildOfClass("Humanoid").Health > 0 then
            local pos, onScreen = Camera:WorldToViewportPoint(p.Character.HumanoidRootPart.Position)
            if onScreen then
                local mag = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                if mag < dist then closest, dist = p, mag end
            end
        end
    end
    return closest
end

RunService.RenderStepped:Connect(function()
    if CONFIG.Aimbot then
        fovCircle.Visible = true
        fovCircle.Position = Camera.ViewportSize / 2
        fovCircle.Radius = CONFIG.FOVSize
        local target = getClosestTarget()
        if target then
            local root = target.Character.HumanoidRootPart
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, root.Position)
        end
    else
        fovCircle.Visible = false
    end
end)

-- 2. Hitbox Expander
task.spawn(function()
    while task.wait(1) do
        if CONFIG.Hitbox then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    for _, part in pairs(p.Character:GetChildren()) do
                        if part:IsA("BasePart") then
                            part.Size = Vector3.new(10, 10, 10)
                            part.Transparency = 0.5
                        end
                    end
                end
            end
        end
    end
end)

-- 3. Speed & Jump
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            if CONFIG.SpeedHack then hum.WalkSpeed = math.min(CONFIG.WalkSpeed, SAFETY.MaxWalkSpeed) end
            if CONFIG.JumpHack then hum.JumpPower = math.min(CONFIG.JumpPower, SAFETY.MaxJumpPower) end
        end
    end
end)

-- 4. Auto Farm & Aura
task.spawn(function()
    while task.wait(CONFIG.AttackDelay) do
        if CONFIG.AutoFarm or CONFIG.Aura then
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                for _, obj in pairs(Workspace:GetDescendants()) do
                    if obj:IsA("Model") and obj ~= char then
                        local hum = obj:FindFirstChildOfClass("Humanoid")
                        if hum and hum.Health > 0 then
                            local mRoot = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Head")
                            if mRoot then
                                local dist = (root.Position - mRoot.Position).Magnitude
                                if dist <= (CONFIG.Aura and CONFIG.AuraRange or CONFIG.FarmRange) then
                                    if CONFIG.AutoFarm and dist > 5 then
                                        root.CFrame = root.CFrame + (mRoot.Position - root.Position).Unit * 3
                                    end
                                    local tool = char:FindFirstChildOfClass("Tool")
                                    if tool then tool:Activate() end
                                    pcall(function() VirtualUser:Button1Down(Vector2.new(0,0), Camera.CFrame); task.wait(0.05); VirtualUser:Button1Up(Vector2.new(0,0), Camera.CFrame) end)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end)

-- Kéo thả, nút ẩn, logic load/save đã được viết tương tự V1.2 (lược bớt để code không quá dài).
-- Nếu bhai cần phần UI nút ẩn/minimize y hệt V1.2, báo tao chèn vào.

setStatus("ANHPHUC V2.0 Đã Load ✅")
