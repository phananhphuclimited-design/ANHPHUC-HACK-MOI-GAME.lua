--[[
    ANHPHUC HACK MOI GAME
    Delta Executor | Owner: @UnknownGuy9876 | Channel: @SGCodexs
]]

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService     = game:GetService("TweenService")
local Workspace        = game:GetService("Workspace")
local Camera           = Workspace.CurrentCamera
local LocalPlayer      = Players.LocalPlayer

local Settings = {
    WalkSpeed = false, WalkSpeedVal = 100,
    JumpPower = false, JumpPowerVal = 150,
    FastCooldown = false,
    Aimbot = false, FOVSize = 150,
    AimbotKey = Enum.KeyCode.E,
    ESP = false,
    FrameQuay = false,
}

local ESPObjects = {}

local function getChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AnhphucHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = (gethui and gethui()) or game:GetService("CoreGui")

--// Big text
local BigText = Instance.new("TextLabel")
BigText.Size = UDim2.new(1, 0, 0, 120)
BigText.Position = UDim2.new(0, 0, 0, 0)
BigText.BackgroundTransparency = 1
BigText.Text = "địt mẹ mày"
BigText.TextColor3 = Color3.fromRGB(255, 0, 0)
BigText.TextStrokeTransparency = 0
BigText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
BigText.Font = Enum.Font.FredokaOne
BigText.TextScaled = true
BigText.ZIndex = 10
BigText.Parent = ScreenGui

--// Logo
local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(0, 240, 0, 50)
Logo.Position = UDim2.new(0, 10, 0, 10)
Logo.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Logo.BackgroundTransparency = 0.15
Logo.BorderSizePixel = 0
Logo.Text = "  ⚡ ANHPHUC HACK MOI GAME ⚡  "
Logo.TextColor3 = Color3.fromRGB(0, 255, 180)
Logo.TextStrokeTransparency = 0
Logo.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
Logo.Font = Enum.Font.GothamBlack
Logo.TextSize = 18
Logo.ZIndex = 20
Logo.Active = true
Logo.Draggable = true
Logo.Parent = ScreenGui
Instance.new("UICorner", Logo).CornerRadius = UDim.new(0, 8)
local LS = Instance.new("UIStroke", Logo)
LS.Color = Color3.fromRGB(0, 255, 180); LS.Thickness = 2

--// Menu
local Menu = Instance.new("Frame")
Menu.Size = UDim2.new(0, 320, 0, 470)
Menu.Position = UDim2.new(0, 10, 0, 70)
Menu.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Menu.BackgroundTransparency = 0.05
Menu.BorderSizePixel = 0
Menu.ZIndex = 15
Menu.Active = true
Menu.Draggable = true
Menu.Parent = ScreenGui
Instance.new("UICorner", Menu).CornerRadius = UDim.new(0, 10)
local MS = Instance.new("UIStroke", Menu)
MS.Color = Color3.fromRGB(0, 255, 180); MS.Thickness = 1.5

local MenuTitle = Instance.new("TextLabel")
MenuTitle.Size = UDim2.new(1, 0, 0, 40)
MenuTitle.BackgroundColor3 = Color3.fromRGB(0, 255, 180)
MenuTitle.BackgroundTransparency = 0.85
MenuTitle.BorderSizePixel = 0
MenuTitle.Text = "ANHPHUC HACK MOI GAME"
MenuTitle.TextColor3 = Color3.fromRGB(0, 255, 180)
MenuTitle.Font = Enum.Font.GothamBlack
MenuTitle.TextSize = 17
MenuTitle.Parent = Menu

local ScrollingFrame = Instance.new("ScrollingFrame")
ScrollingFrame.Size = UDim2.new(1, -10, 1, -50)
ScrollingFrame.Position = UDim2.new(0, 5, 0, 45)
ScrollingFrame.BackgroundTransparency = 1
ScrollingFrame.BorderSizePixel = 0
ScrollingFrame.ScrollBarThickness = 4
ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollingFrame.Parent = Menu
local UIList = Instance.new("UIListLayout", ScrollingFrame)
UIList.Padding = UDim.new(0, 6)
UIList.SortOrder = Enum.SortOrder.LayoutOrder

local function makeToggle(name, default, cb)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1, -10, 0, 36)
    B.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    B.BorderSizePixel = 0
    B.TextXAlignment = Enum.TextXAlignment.Left
    B.TextColor3 = Color3.fromRGB(255, 255, 255)
    B.Font = Enum.Font.GothamBold
    B.TextSize = 14
    B.AutoButtonColor = false
    B.Parent = ScrollingFrame
    Instance.new("UICorner", B).CornerRadius = UDim.new(0, 6)
    local on = default or false
    local function refresh()
        B.BackgroundColor3 = on and Color3.fromRGB(0,180,130) or Color3.fromRGB(30,30,40)
        B.Text = "  " .. name .. ": " .. (on and "ON" or "OFF")
    end
    refresh()
    B.MouseButton1Click:Connect(function()
        on = not on; refresh(); if cb then cb(on) end
    end)
end

local function makeSlider(name, min, max, default, cb)
    local F = Instance.new("Frame")
    F.Size = UDim2.new(1, -10, 0, 55)
    F.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    F.BorderSizePixel = 0
    F.Parent = ScrollingFrame
    Instance.new("UICorner", F).CornerRadius = UDim.new(0, 6)

    local L = Instance.new("TextLabel")
    L.Size = UDim2.new(1, -10, 0, 22)
    L.Position = UDim2.new(0, 5, 0, 3)
    L.BackgroundTransparency = 1
    L.Text = name .. ": " .. tostring(default)
    L.TextColor3 = Color3.fromRGB(0, 255, 180)
    L.TextXAlignment = Enum.TextXAlignment.Left
    L.Font = Enum.Font.GothamBold
    L.TextSize = 13
    L.Parent = F

    local Bar = Instance.new("Frame")
    Bar.Size = UDim2.new(1, -20, 0, 8)
    Bar.Position = UDim2.new(0, 10, 0, 35)
    Bar.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
    Bar.BorderSizePixel = 0
    Bar.Parent = F
    Instance.new("UICorner", Bar).CornerRadius = UDim.new(1, 0)

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(0, 255, 180)
    Fill.BorderSizePixel = 0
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
    Bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true; update(i.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            update(i.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

--// FEATURES
makeToggle("Chạy Nhanh", false, function(on)
    Settings.WalkSpeed = on
    local h = getChar():FindFirstChildOfClass("Humanoid")
    if h then h.WalkSpeed = on and Settings.WalkSpeedVal or 16 end
end)
makeSlider("Speed", 16, 500, 100, function(v)
    Settings.WalkSpeedVal = v
    if Settings.WalkSpeed then
        local h = getChar():FindFirstChildOfClass("Humanoid")
        if h then h.WalkSpeed = v end
    end
end)

makeToggle("Nhảy Cao", false, function(on)
    Settings.JumpPower = on
    local h = getChar():FindFirstChildOfClass("Humanoid")
    if h then h.UseJumpPower = true; h.JumpPower = on and Settings.JumpPowerVal or 50 end
end)
makeSlider("Jump", 50, 500, 150, function(v)
    Settings.JumpPowerVal = v
    if Settings.JumpPower then
        local h = getChar():FindFirstChildOfClass("Humanoid")
        if h then h.JumpPower = v end
    end
end)

makeToggle("Hồi Chiêu Nhanh", false, function(on)
    Settings.FastCooldown = on
end)
RunService.Heartbeat:Connect(function()
    if Settings.FastCooldown then
        local ch = LocalPlayer.Character
        if ch then
            for _, t in ipairs(ch:GetChildren()) do
                if t:IsA("Tool") then
                    pcall(function()
                        if t:FindFirstChild("Cooldown") then t.Cooldown.Value = 0 end
                    end)
                end
            end
        end
    end
end)

--// FOV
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
FS.Color = Color3.fromRGB(255, 0, 80); FS.Thickness = 2

makeSlider("FOV Size", 50, 500, 150, function(v)
    Settings.FOVSize = v
    FOVCircle.Size = UDim2.new(0, v, 0, v)
    FOVCircle.Position = UDim2.new(0.5, -v/2, 0.5, -v/2)
end)

--// Aimbot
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

makeToggle("Aimbot", false, function(on)
    Settings.Aimbot = on
    FOVCircle.Visible = on
end)

local aiming = false
UserInputService.InputBegan:Connect(function(i, gp)
    if gp then return end
    if i.KeyCode == Settings.AimbotKey and Settings.Aimbot then
        aiming = true
        local t = getTarget()
        if t then pcall(function() Camera.CFrame = CFrame.new(Camera.CFrame.Position, t.Position) end) end
    end
end)
UserInputService.InputEnded:Connect(function(i)
    if i.KeyCode == Settings.AimbotKey then aiming = false end
end)
RunService.RenderStepped:Connect(function()
    if Settings.Aimbot and aiming then
        local t = getTarget()
        if t then pcall(function() Camera.CFrame = CFrame.new(Camera.CFrame.Position, t.Position) end) end
    end
end)

--// ESP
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
        box.ZIndex = 5
        box.Size = Vector3.new(4, 6, 2)
        box.Color3 = Color3.fromRGB(255, 0, 80)
        box.Transparency = 0.4
        box.Parent = hrp

        local bb = Instance.new("BillboardGui")
        bb.Name = "AnhphucName"
        bb.Size = UDim2.new(0, 150, 0, 30)
        bb.StudsOffset = Vector3.new(0, 3, 0)
        bb.AlwaysOnTop = true
        bb.Adornee = hrp
        bb.Parent = hrp

        local lb = Instance.new("TextLabel")
        lb.Size = UDim2.new(1, 0, 1, 0)
        lb.BackgroundTransparency = 1
        lb.Text = plr.Name
        lb.TextColor3 = Color3.fromRGB(255, 60, 60)
        lb.TextStrokeTransparency = 0
        lb.Font = Enum.Font.GothamBlack
        lb.TextSize = 14
        lb.Parent = bb

        ESPObjects[plr] = {box = box, billboard = bb}
    end
    onChar(plr.Character)
    plr.CharacterAdded:Connect(onChar)
end

local function clearESP()
    for plr, o in pairs(ESPObjects) do
        pcall(function()
            if o.box then o.box:Destroy() end
            if o.billboard then o.billboard:Destroy() end
        end)
    end
    ESPObjects = {}
end

makeToggle("ESP", false, function(on)
    Settings.ESP = on
    if on then
        for _, p in ipairs(Players:GetPlayers()) do createESP(p) end
        Players.PlayerAdded:Connect(createESP)
    else
        clearESP()
    end
end)

--// Frame Quay
makeToggle("Frame Quái Quay", false, function(on) Settings.FrameQuay = on end)
RunService.RenderStepped:Connect(function()
    if Settings.FrameQuay then
        pcall(function()
            Camera.CFrame = Camera.CFrame * CFrame.Angles(0, math.rad(0.5), 0)
        end)
    end
end)

--// Logo toggle menu
Logo.MouseButton1Click:Connect(function()
    Menu.Visible = not Menu.Visible
end)

--// Respawn apply
LocalPlayer.CharacterAdded:Connect(function(ch)
    task.wait(0.5)
    local h = ch:FindFirstChildOfClass("Humanoid")
    if h then
        if Settings.WalkSpeed then h.WalkSpeed = Settings.WalkSpeedVal end
        if Settings.JumpPower then h.UseJumpPower = true; h.JumpPower = Settings.JumpPowerVal end
    end
end)

--// Notify
local function notify(txt)
    local n = Instance.new("TextLabel")
    n.Size = UDim2.new(0, 320, 0, 40)
    n.Position = UDim2.new(0.5, -160, 0, -50)
    n.BackgroundColor3 = Color3.fromRGB(0, 180, 130)
    n.BackgroundTransparency = 0.1
    n.TextColor3 = Color3.fromRGB(255, 255, 255)
    n.Font = Enum.Font.GothamBlack
    n.TextSize = 14
    n.Text = txt
    n.Parent = ScreenGui
    Instance.new("UICorner", n).CornerRadius = UDim.new(0, 8)
    TweenService:Create(n, TweenInfo.new(0.4), {Position = UDim2.new(0.5, -160, 0, 20)}):Play()
    task.delay(3, function()
        TweenService:Create(n, TweenInfo.new(0.4), {Position = UDim2.new(0.5, -160, 0, -60)}):Play()
        task.delay(0.5, function() n:Destroy() end)
    end)
end
notify("⚡ ANHPHUC HACK MOI GAME LOADED ⚡")
