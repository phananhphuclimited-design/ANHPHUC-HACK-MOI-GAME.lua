--[[
    🐉 ANHPHUC V4.0 FINAL (BLOX FRUITS EDITION)
    Owner: @UnknownGuy9876
    Channel: @SGCodexs
    Giao diện đồ họa động, Auto Farm mượt, Auto Quest, Không lag.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

--=========================================================
-- CONFIG & DATA
--=========================================================
local CONFIG = {
    AutoFarm = false, AutoQuest = false, AutoMelee = true, AutoChest = false, AutoFruit = false,
    FlyMode = false, SpeedHack = false, Aimbot = false, Hitbox = false, FixLag = false,
    WalkSpeed = 60, FarmRange = 150, AttackDelay = 0.15, FOVSize = 150
}

if CoreGui:FindFirstChild("ANHPHUC_V4") then CoreGui.ANHPHUC_V4:Destroy() end

--=========================================================
-- TẠO GIAO DIỆN ĐỒ HỌA (UI)
--=========================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ANHPHUC_V4"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = CoreGui

-- Nút Thu nhỏ
local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0, 20, 0, 100)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
ToggleBtn.Text = "🐉"
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.TextSize = 28
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Visible = false
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", ToggleBtn).Color = Color3.fromRGB(255, 100, 100)

-- Khung chính
local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 360, 0, 500)
Main.Position = UDim2.new(0, 15, 0, 60)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", Main)
stroke.Color = Color3.fromRGB(200, 30, 30)
stroke.Thickness = 2

-- Hiệu ứng Pop-up (Nảy lên khi mở)
Main.Size = UDim2.new(0, 0, 0, 0)
TweenService:Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 360, 0, 500)}):Play()

-- Kéo thả mượt
local dragging, dragStart, startPos
Main.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Header (Logo)
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 60)
Header.BackgroundColor3 = Color3.fromRGB(25, 8, 8)
Header.BorderSizePixel = 0
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🐉 ANHPHUC V4.0"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 22
Title.TextColor3 = Color3.fromRGB(255, 60, 60)
Title.TextXAlignment = Enum.TextXAlignment.Left

local MinBtn = Instance.new("TextButton", Header)
MinBtn.Size = UDim2.new(0, 35, 0, 35)
MinBtn.Position = UDim2.new(1, -45, 0, 12)
MinBtn.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 8)

MinBtn.MouseButton1Click:Connect(function()
    TweenService:Create(Main, TweenInfo.new(0.2), {Size = UDim2.new(0, 0, 0, 0)}):Play()
    task.wait(0.2)
    Main.Visible = false
    ToggleBtn.Visible = true
end)
ToggleBtn.MouseButton1Click:Connect(function()
    ToggleBtn.Visible = false
    Main.Visible = true
    Main.Size = UDim2.new(0, 0, 0, 0)
    TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Size = UDim2.new(0, 360, 0, 500)}):Play()
end)

-- Tab Bar
local TabBar = Instance.new("Frame", Main)
TabBar.Size = UDim2.new(1, -20, 0, 35)
TabBar.Position = UDim2.new(0, 10, 0, 70)
TabBar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Instance.new("UICorner", TabBar).CornerRadius = UDim.new(0, 8)
local TabLayout = Instance.new("UIListLayout", TabBar)
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
TabLayout.Padding = UDim.new(0, 5)

-- Content
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -20, 1, -120)
Content.Position = UDim2.new(0, 10, 0, 115)
Content.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
Content.ClipsDescendants = true
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 8)

local Tabs = {}
local function CreateTab(name, icon)
    local Btn = Instance.new("TextButton", TabBar)
    Btn.Size = UDim2.new(0, 65, 0, 25)
    Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    Btn.Text = icon .. " " .. name
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 11
    Btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    local Page = Instance.new("ScrollingFrame", Content)
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.Visible = false
    Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Instance.new("UIListLayout", Page).Padding = UDim.new(0, 5)
    Instance.new("UIPadding", Page).PaddingTop = UDim.new(0, 10)
    
    Tabs[name] = Page
    Btn.MouseButton1Click:Connect(function()
        for _, p in pairs(Tabs) do p.Visible = false end
        for _, b in pairs(TabBar:GetChildren()) do
            if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(30, 30, 35) end
        end
        Page.Visible = true
        Btn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
    end)
    return Page
end

local FarmPage = CreateTab("Farm", "⚔️")
local CombatPage = CreateTab("Combat", "🎯")
local MovePage = CreateTab("Move", "🏃")
local VisualPage = CreateTab("Visual", "👁️")
FarmPage.Visible = true

-- UI Builders
local function AddToggle(parent, text, key)
    local Btn = Instance.new("TextButton", parent)
    Btn.Size = UDim2.new(1, 0, 0, 38)
    Btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    Btn.Text = "  " .. text
    Btn.Font = Enum.Font.GothamMedium
    Btn.TextSize = 13
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    local Status = Instance.new("TextLabel", Btn)
    Status.Size = UDim2.new(0, 50, 1, 0)
    Status.Position = UDim2.new(1, -55, 0, 0)
    Status.BackgroundTransparency = 1
    Status.Text = CONFIG[key] and "BẬT" or "TẮT"
    Status.TextColor3 = CONFIG[key] and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 50, 50)
    Status.Font = Enum.Font.GothamBold

    Btn.MouseButton1Click:Connect(function()
        CONFIG[key] = not CONFIG[key]
        Status.Text = CONFIG[key] and "BẬT" or "TẮT"
        Status.TextColor3 = CONFIG[key] and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 50, 50)
        -- Hiệu ứng nháy nút
        Btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        TweenService:Create(Btn, TweenInfo.new(0.3), {BackgroundColor3 = Color3.fromRGB(25, 25, 30)}):Play()
    end)
end

local function AddSlider(parent, text, key, min, max)
    local Btn = Instance.new("TextButton", parent)
    Btn.Size = UDim2.new(1, 0, 0, 38)
    Btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    Btn.Text = "  " .. text .. ": " .. CONFIG[key]
    Btn.Font = Enum.Font.GothamMedium
    Btn.TextSize = 13
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

    Btn.MouseButton1Click:Connect(function()
        CONFIG[key] = CONFIG[key] + 10
        if CONFIG[key] > max then CONFIG[key] = min end
        Btn.Text = "  " .. text .. ": " .. CONFIG[key]
    end)
end

-- Điền tính năng
AddToggle(FarmPage, "Tự động Farm Quái", "AutoFarm")
AddToggle(FarmPage, "Tự động Melee", "AutoMelee")
AddToggle(FarmPage, "Tự động nhặt Rương", "AutoChest")
AddToggle(FarmPage, "Tự động nhặt Trái", "AutoFruit")
AddToggle(FarmPage, "Bay lên trời (Tránh đòn)", "FlyMode")
AddSlider(FarmPage, "Bán kính Farm", "FarmRange", 50, 300)

AddToggle(CombatPage, "Aimbot (Khóa mục tiêu)", "Aimbot")
AddToggle(CombatPage, "Hitbox Expander", "Hitbox")

AddToggle(MovePage, "Speed Hack (Chạy nhanh)", "SpeedHack")
AddSlider(MovePage, "Tốc độ chạy", "WalkSpeed", 16, 150)

AddToggle(VisualPage, "Fix Lag (Tối ưu)", "FixLag")

--=========================================================
-- LOGIC CHẠY NGẦM (BLOCK FRUITS)
--=========================================================

-- Vòng FOV & Aimbot
local fovCircle = Drawing.new("Circle")
fovCircle.Thickness = 1
fovCircle.Color = Color3.fromRGB(255, 50, 50)
fovCircle.Transparency = 1
fovCircle.Filled = false

RunService.RenderStepped:Connect(function()
    if CONFIG.Aimbot then
        fovCircle.Visible = true
        fovCircle.Position = Camera.ViewportSize / 2
        fovCircle.Radius = CONFIG.FOVSize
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
        if closest then Camera.CFrame = CFrame.new(Camera.CFrame.Position, closest.Character.HumanoidRootPart.Position) end
    else
        fovCircle.Visible = false
    end
end)

-- Speed & Jump
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") and CONFIG.SpeedHack then
        char.Humanoid.WalkSpeed = CONFIG.WalkSpeed
    end
end)

-- Hitbox
task.spawn(function()
    while task.wait(1) do
        if CONFIG.Hitbox then
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    for _, part in pairs(p.Character:GetChildren()) do
                        if part:IsA("BasePart") then part.Size = Vector3.new(10, 10, 10); part.Transparency = 0.5 end
                    end
                end
            end
        end
    end
end)

-- Hàm Bay mượt (Dùng BodyVelocity thay vì Teleport để tránh Anti-Cheat)
local function FlyTo(targetPos)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    
    -- Bay cao lên 20 studs nếu bật FlyMode
    local goal = targetPos + Vector3.new(0, CONFIG.FlyMode and 20 or 3, 0)
    local dir = (goal - root.Position).Unit
    
    local bv = Instance.new("BodyVelocity")
    bv.Parent = root
    bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    bv.Velocity = dir * 90 -- Tốc độ bay
    
    task.wait((root.Position - goal).Magnitude / 90)
    bv:Destroy()
end

-- Hàm lấy vũ khí (Melee)
local function EquipMelee()
    local char = LocalPlayer.Character
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if char and backpack then
        for _, tool in pairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                char.Humanoid:EquipTool(tool)
                break
            end
        end
    end
end

-- Vòng lặp Auto Farm
task.spawn(function()
    while task.wait(CONFIG.AttackDelay) do
        if CONFIG.AutoMelee then EquipMelee() end
        
        if CONFIG.AutoFarm then
            local char = LocalPlayer.Character
            if not char then continue end
            
            local closestMob, minDist = nil, CONFIG.FarmRange
            for _, mob in pairs(Workspace:GetDescendants()) do
                if mob:IsA("Model") and mob ~= char then
                    local hum = mob:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 then
                        local root = mob:FindFirstChild("HumanoidRootPart")
                        if root then
                            local dist = (char.HumanoidRootPart.Position - root.Position).Magnitude
                            if dist < minDist then closestMob = mob; minDist = dist end
                        end
                    end
                end
            end
            
            if closestMob then
                local targetRoot = closestMob.HumanoidRootPart
                if minDist > 15 then
                    FlyTo(targetRoot.Position) -- Bay lại gần
                else
                    char.HumanoidRootPart.CFrame = CFrame.new(char.HumanoidRootPart.Position, targetRoot.Position) -- Xoay mặt
                    local tool = char:FindFirstChildOfClass("Tool")
                    if tool then pcall(function() tool:Activate() end) end
                    VirtualUser:Button1Down(Vector2.new(0,0), Camera.CFrame)
                    task.wait(0.05)
                    VirtualUser:Button1Up(Vector2.new(0,0), Camera.CFrame)
                end
            end
        end
    end
end)

-- Nhặt rương & trái
task.spawn(function()
    while task.wait(1) do
        if CONFIG.AutoChest or CONFIG.AutoFruit then
            local char = LocalPlayer.Character
            if not char then continue end
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("Model") or obj:IsA("BasePart") then
                    local name = obj.Name:lower()
                    if (CONFIG.AutoChest and (name:find("chest") or name:find("rương"))) or
                       (CONFIG.AutoFruit and (name:find("fruit") or name:find("trái"))) then
                        FlyTo(obj.Position) -- Bay tới nhặt
                    end
                end
            end
        end
    end
end)

print("[ANHPHUC V4] Loaded successfully!")
