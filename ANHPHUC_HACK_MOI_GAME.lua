--[[
    ANHPHUC HACK MOI GAME - V2 (PREMIUM UI)
    Delta Executor | Owner: @UnknownGuy9876 | Channel: @SGCodexs
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

local Settings = {
    WalkSpeed = false, WalkSpeedVal = 100,
    JumpPower = false, JumpPowerVal = 150,
    FastCooldown = false,
    Aimbot = false, FOVSize = 150, AimbotKey = Enum.KeyCode.E,
    ESP = false,
    KillAura = false, KillAuraRange = 20,
    FarmLever = false,
    FrameQuay = false,
}

local ESPObjects = {}

local function getChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

--// GUI INIT
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AnhphucHubV2"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

--// BIG TEXT (Tự động biến mất)
local BigText = Instance.new("TextLabel")
BigText.Size = UDim2.new(1, 0, 0, 150)
BigText.Position = UDim2.new(0, 0, 0.4, 0)
BigText.BackgroundTransparency = 1
BigText.Text = "địt mẹ mày"
BigText.TextColor3 = Color3.fromRGB(255, 0, 50)
BigText.TextStrokeTransparency = 0
BigText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
BigText.Font = Enum.Font.FredokaOne
BigText.TextScaled = true
BigText.ZIndex = 10
BigText.Parent = ScreenGui

TweenService:Create(BigText, TweenInfo.new(1.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
    Position = UDim2.new(0, 0, -0.5, 0), TextTransparency = 1
}):Play()
task.delay(3, function() BigText:Destroy() end)

--// MAIN UI CONTAINER
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 500, 0, 320)
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -160)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainFrame.BackgroundTransparency = 0.05
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)
local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(0, 255, 180)
MainStroke.Thickness = 1.5

--// SIDEBAR
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 120, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 12)

local LogoText = Instance.new("TextLabel")
LogoText.Size = UDim2.new(1, 0, 0, 50)
LogoText.BackgroundTransparency = 1
LogoText.Text = "ANHPHUC\nHACK"
LogoText.TextColor3 = Color3.fromRGB(0, 255, 180)
LogoText.Font = Enum.Font.GothamBlack
LogoText.TextSize = 18
LogoText.Parent = Sidebar

local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(1, 0, 1, -60)
TabContainer.Position = UDim2.new(0, 0, 0, 50)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = Sidebar
Instance.new("UIListLayout", TabContainer).Padding = UDim.new(0, 5)

local Pages = Instance.new("Frame")
Pages.Size = UDim2.new(1, -120, 1, 0)
Pages.Position = UDim2.new(0, 120, 0, 0)
Pages.BackgroundTransparency = 1
Pages.Parent = MainFrame

--// TOP BAR (Minimize & Close)
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 12)

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 25, 0, 25)
MinimizeBtn.Position = UDim2.new(1, -65, 0, 5)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 180, 0)
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.fromRGB(0,0,0)
MinimizeBtn.Font = Enum.Font.GothamBlack
MinimizeBtn.Parent = TopBar
Instance.new("UICorner", MinimizeBtn).CornerRadius = UDim.new(0, 6)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Position = UDim2.new(1, -35, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255,255,255)
CloseBtn.Font = Enum.Font.GothamBlack
CloseBtn.Parent = TopBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

--// FLOAT LOGO (Khi thu nhỏ)
local FloatLogo = Instance.new("TextButton")
FloatLogo.Size = UDim2.new(0, 100, 0, 35)
FloatLogo.Position = UDim2.new(0, 20, 0, 20)
FloatLogo.BackgroundColor3 = Color3.fromRGB(0, 255, 180)
FloatLogo.Text = "⚡ ANHPHUC"
FloatLogo.TextColor3 = Color3.fromRGB(0, 0, 0)
FloatLogo.Font = Enum.Font.GothamBlack
FloatLogo.TextSize = 14
FloatLogo.Visible = false
FloatLogo.Active = true
FloatLogo.Draggable = true
FloatLogo.Parent = ScreenGui
Instance.new("UICorner", FloatLogo).CornerRadius = UDim.new(0, 8)

CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)
MinimizeBtn.MouseButton1Click:Connect(function() 
    MainFrame.Visible = false 
    FloatLogo.Visible = true 
end)
FloatLogo.MouseButton1Click:Connect(function() 
    MainFrame.Visible = true 
    FloatLogo.Visible = false 
end)

--// UI BUILDERS
local function createTab(name, parent, posY)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 35)
    btn.Position = UDim2.new(0, 5, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    return btn
end

local function createScrollPage()
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, -10, 1, -45)
    page.Position = UDim2.new(0, 5, 0, 40)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.Parent = Pages
    Instance.new("UIListLayout", page).Padding = UDim.new(0, 6)
    return page
end

local function makeToggle(name, parent, default, cb)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1, -10, 0, 32)
    B.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    B.BorderSizePixel = 0
    B.TextXAlignment = Enum.TextXAlignment.Left
    B.TextColor3 = Color3.fromRGB(255, 255, 255)
    B.Font = Enum.Font.GothamBold
    B.TextSize = 13
    B.Parent = parent
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 6)
    local on = default or false
    local function refresh()
        B.BackgroundColor3 = on and Color3.fromRGB(0,200,130) or Color3.fromRGB(30,30,40)
        B.Text = "  " .. name .. ": " .. (on and "ON" or "OFF")
    end
    refresh()
    B.MouseButton1Click:Connect(function()
        on = not on; refresh(); if cb then cb(on) end
    end)
end

local function makeSlider(name, parent, min, max, default, cb)
    local F = Instance.new("Frame")
    F.Size = UDim2.new(1, -10, 0, 45)
    F.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    F.BorderSizePixel = 0
    F.Parent = parent
    Instance.new("UICorner", F).CornerRadius = UDim.new(0, 6)

    local L = Instance.new("TextLabel")
    L.Size = UDim2.new(1, -10, 0, 20)
    L.Position = UDim2.new(0, 5, 0, 2)
    L.BackgroundTransparency = 1
    L.Text = name .. ": " .. tostring(default)
    L.TextColor3 = Color3.fromRGB(0, 255, 180)
    L.TextXAlignment = Enum.TextXAlignment.Left
    L.Font = Enum.Font.GothamBold
    L.TextSize = 12
    L.Parent = F

    local Bar = Instance.new("Frame")
    Bar.Size = UDim2.new(1, -20, 0, 6)
    Bar.Position = UDim2.new(0, 10, 0, 28)
    Bar.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    Bar.Parent = F
    Instance.new("UICorner", Bar).CornerRadius = UDim.new(1, 0)

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(0, 255, 180)
    Fill.Parent = Bar
    Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function update(x)
        local rel = math.clamp((x - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
        local v = math.floor(min + (max - min) * rel + 0.5)
        Fill.Size = UDim2.new(rel, 0, 1, 0)
        L.Text = name .. ": " .. tostring(v)
        if cb then cb(v) end
    end
    Bar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true; update(i.Position.X) end end)
    UserInputService.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then update(i.Position.X) end end)
    UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
end

--// TẠO TABS
local tabMain = createTab("MAIN", TabContainer, 0)
local tabCombat = createTab("COMBAT", TabContainer, 40)
local tabFarm = createTab("FARM", TabContainer, 80)
local tabSettings = createTab("SETTINGS", TabContainer, 120)

local pageMain = createScrollPage()
local pageCombat = createScrollPage()
local pageFarm = createScrollPage()
local pageSettings = createScrollPage()

local function switchTab(page, btn)
    for _, p in pairs(Pages:GetChildren()) do if p:IsA("ScrollingFrame") then p.Visible = false end end
    page.Visible = true
    -- highlight
end
tabMain.MouseButton1Click:Connect(function() switchTab(pageMain, tabMain) end)
tabCombat.MouseButton1Click:Connect(function() switchTab(pageCombat, tabCombat) end)
tabFarm.MouseButton1Click:Connect(function() switchTab(pageFarm, tabFarm) end)
tabSettings.MouseButton1Click:Connect(function() switchTab(pageSettings, tabSettings) end)
switchTab(pageMain, tabMain) -- Mặc định mở MAIN

--// MAIN TAB
makeToggle("Chạy Nhanh (Speed)", pageMain, false, function(on)
    Settings.WalkSpeed = on
    local h = getChar():FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = on and Settings.WalkSpeedVal or 16 end
end)
makeSlider("Speed", pageMain, 16, 500, 100, function(v)
    Settings.WalkSpeedVal = v
    if Settings.WalkSpeed then
        local h = getChar():FindFirstChildOfClass("Humanoid")
        if h then h.WalkSpeed = v end
    end
end)
makeToggle("Nhảy Cao (Jump)", pageMain, false, function(on)
    Settings.JumpPower = on
    local h = getChar():FindFirstChildOfClass("Humanoid")
    if h then h.UseJumpPower = true; h.JumpPower = on and Settings.JumpPowerVal or 50 end
end)
makeSlider("Jump Power", pageMain, 50, 500, 150, function(v)
    Settings.JumpPowerVal = v
    if Settings.JumpPower then
        local h = getChar():FindFirstChildOfClass("Humanoid")
        if h then h.JumpPower = v end
    end
end)
makeToggle("Hồi Chiêu Nhanh", pageMain, false, function(on) Settings.FastCooldown = on end)

RunService.Heartbeat:Connect(function()
    if Settings.FastCooldown then
        local ch = LocalPlayer.Character
        if ch then
            for _, t in ipairs(ch:GetChildren()) do
                if t:IsA("Tool") and t:FindFirstChild("Cooldown") then pcall(function() t.Cooldown.Value = 0 end) end
            end
        end
    end
end)

--// COMBAT TAB
makeToggle("Aimbot (BS Súng)", pageCombat, false, function(on) Settings.Aimbot = on; FOVCircle.Visible = on end)
makeSlider("FOV Size", pageCombat, 50, 500, 150, function(v)
    Settings.FOVSize = v
    FOVCircle.Size = UDim2.new(0, v, 0, v)
    FOVCircle.Position = UDim2.new(0.5, -v/2, 0.5, -v/2)
end)
makeToggle("ESP (Hiện Địch)", pageCombat, false, function(on)
    Settings.ESP = on
    if on then for _, p in ipairs(Players:GetPlayers()) do createESP(p) end else clearESP() end
end)

makeToggle("Kill Aura (Đánh Xung Quanh)", pageCombat, false, function(on) Settings.KillAura = on end)
makeSlider("Aura Range (Studs)", pageCombat, 5, 50, 20, function(v) Settings.KillAuraRange = v end)

RunService.Heartbeat:Connect(function()
    if Settings.KillAura then
        local char = LocalPlayer.Character
        if char and char:FindFirstChildOfClass("Humanoid") then
            -- Lấy tool đang cầm hoặc tool trong balo
            local tool = char:FindFirstChildOfClass("Tool") or LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
            if tool then
                if tool.Parent ~= char then tool.Parent = char end
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer and p.Character then
                            local ehrp = p.Character:FindFirstChild("HumanoidRootPart")
                            local ehum = p.Character:FindFirstChildOfClass("Humanoid")
                            if ehrp and ehum and ehum.Health > 0 then
                                if (hrp.Position - ehrp.Position).Magnitude <= Settings.KillAuraRange then
                                    pcall(function() tool:Activate() end)
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end)

--// FARM TAB
makeToggle("Farm Lever (Auto Đánh Quái)", pageFarm, false, function(on) Settings.FarmLever = on end)
makeToggle("Frame Quái Quay", pageFarm, false, function(on) Settings.FrameQuay = on end)

RunService.Heartbeat:Connect(function()
    if Settings.FarmLever then
        local char = LocalPlayer.Character
        if char and char:FindFirstChildOfClass("Humanoid") then
            local tool = char:FindFirstChildOfClass("Tool") or LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
            if tool then
                if tool.Parent ~= char then tool.Parent = char end
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local closest, dist = nil, 30 -- Bán kính farm
                    for _, v in ipairs(Workspace:GetChildren()) do
                        if v ~= char and v:FindFirstChildOfClass("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
                            local ehum = v:FindFirstChildOfClass("Humanoid")
                            if ehum.Health > 0 and not Players:GetPlayerFromCharacter(v) then
                                local d = (hrp.Position - v.HumanoidRootPart.Position).Magnitude
                                if d < dist then closest, dist = v, d end
                            end
                        end
                    end
                    if closest then
                        hrp.CFrame = CFrame.new(hrp.Position, closest.HumanoidRootPart.Position)
                        pcall(function() tool:Activate() end)
                    end
                end
            end
        end
    end
end)

--// SETTINGS TAB
makeToggle("Frame Quay (Camera)", pageSettings, false, function(on) Settings.FrameQuay = on end)

--// FOV UI (Tâm ngắm)
local FOVCircle = Instance.new("Frame")
FOVCircle.Size = UDim2.new(0, Settings.FOVSize, 0, Settings.FOVSize)
FOVCircle.Position = UDim2.new(0.5, -Settings.FOVSize/2, 0.5, -Settings.FOVSize/2)
FOVCircle.BackgroundTransparency = 1
FOVCircle.BorderSizePixel = 0
FOVCircle.Visible = false
FOVCircle.ZIndex = 5
FOVCircle.Parent = ScreenGui
Instance.new("UICorner", FOVCircle).CornerRadius = UDim.new(1, 0)
local FS = Instance.new("UIStroke", FOVCircle)
FS.Color = Color3.fromRGB(255, 0, 80); FS.Thickness = 1.5

--// LOGIC AIMBOT & ESP
local function getTarget()
    local closest, dist = nil, Settings.FOVSize / 2
    local center = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local head = p.Character:FindFirstChild("Head")
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if head and hum and hum.Health > 0 then
                local pos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local d = (Vector2.new(pos.X, pos.Y) - center).Magnitude
                    if d < dist then closest, dist = head, d end
                end
            end
        end
    end
    return closest
end

local aiming = false
UserInputService.InputBegan:Connect(function(i, gp)
    if gp then return end
    if i.KeyCode == Settings.AimbotKey and Settings.Aimbot then
        aiming = true
        local t = getTarget()
        if t then pcall(function() Camera.CFrame = CFrame.new(Camera.CFrame.Position, t.Position) end) end
    end
end)
UserInputService.InputEnded:Connect(function(i) if i.KeyCode == Settings.AimbotKey then aiming = false end end)
RunService.RenderStepped:Connect(function()
    if Settings.Aimbot and aiming then
        local t = getTarget()
        if t then pcall(function() Camera.CFrame = CFrame.new(Camera.CFrame.Position, t.Position) end) end
    end
    if Settings.FrameQuay then
        pcall(function() Camera.CFrame = Camera.CFrame * CFrame.Angles(0, math.rad(0.5), 0) end)
    end
end)

local function createESP(plr)
    if plr == LocalPlayer then return end
    local function onChar(ch)
        if not ch then return end
        local hrp = ch:WaitForChild("HumanoidRootPart", 5)
        if not hrp then return end
        local box = Instance.new("BoxHandleAdornment")
        box.Name = "AnhphucESP"
        box.Adornee = hrp
        box.AlwaysOnTop = true
        box.Size = Vector3.new(4, 6, 2)
        box.Color3 = Color3.fromRGB(255, 0, 80)
        box.Transparency = 0.4
        box.Parent = hrp
        ESPObjects[plr] = {box = box}
    end
    onChar(plr.Character)
    plr.CharacterAdded:Connect(onChar)
end

local function clearESP()
    for plr, o in pairs(ESPObjects) do
        if o.box then o.box:Destroy() end
    end
    ESPObjects = {}
end

LocalPlayer.CharacterAdded:Connect(function(ch)
    task.wait(0.5)
    local h = ch:FindFirstChildOfClass("Humanoid")
    if h then
        if Settings.WalkSpeed then h.WalkSpeed = Settings.WalkSpeedVal end
        if Settings.JumpPower then h.UseJumpPower = true; h.JumpPower = Settings.JumpPowerVal end
    end
end)
