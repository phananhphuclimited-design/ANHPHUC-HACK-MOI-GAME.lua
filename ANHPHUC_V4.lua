--[[
    🐉 ANHPHUC ULTIMATE V1  (FULL + AUTO + FIXED)
    Executor : Delta
    Game     : Roblox
    Author   : ANHPHUC
    Owner    : @UnknownGuy9876
    Channel  : @SGCodexs
--]]

--===========================================================
-- SERVICES (pcall từng cái để tránh crash game không có svc)
--===========================================================
local ok, Players = pcall(game.GetService, game, "Players")
local RunService   = game:GetService("RunService")
local UserInput    = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService  = game:GetService("HttpService")
local Workspace    = game:GetService("Workspace")
local Lighting     = game:GetService("Lighting")
local VirtualUser  = game:GetService("VirtualUser")
local ReplicatedSt = game:GetService("ReplicatedStorage")

local LP = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

--===========================================================
-- SAFE HELPERS
--===========================================================
local function safe(fn, ...)
    local args = {...}
    local ok, err = pcall(function() return fn(unpack(args)) end)
    return ok, err
end
local function getChar()
    if LP and LP.Character and LP.Character.Parent then return LP.Character end
    return nil
end
local function getHRP()
    local c = getChar()
    return c and c:FindFirstChild("HumanoidRootPart")
end
local function getHum()
    local c = getChar()
    return c and c:FindFirstChildOfClass("Humanoid")
end

--===========================================================
-- CONFIG
--===========================================================
local FILE = "ANHPHUC_ULTIMATE_V1.json"
local Default = {
    UI       = { Trans = 0.05 },
    Combat   = { Aimbot=false, FOV=150, Smooth=8, TeamCheck=true, WallCheck=false,
                 AimPart="Head", Silent=false, TriggerBot=false, TriggerRange=15 },
    Survival = { ItemESP=false, ItemRange=200, ItemLabel=true, AutoPickup=false, AutoCollect=false },
    Visuals  = { ESP=false, NameESP=false, DistESP=false, HealthESP=false, Tracer=false, MaxDist=800 },
    Movement = { SpeedOn=false, Speed=16, JumpOn=false, Jump=50, FlyOn=false, FlySpeed=60,
                 Noclip=false, InfJump=false },
    Auto     = { Farm=false, Respawn=false, Quest=false, Sell=false, Equip=false, Teleport=false },
    Misc     = { AntiAFK=true, FPSBoost=false },
    Master   = false,
}
local Config = {}
for k,v in pairs(Default) do
    Config[k] = {}
    for kk,vv in pairs(v) do Config[k][kk] = vv end
end

local function loadCfg()
    safe(function()
        if not isfile(FILE) then return end
        local data = HttpService:JSONDecode(readfile(FILE))
        for k,v in pairs(data) do
            if Config[k] then
                for kk,vv in pairs(v) do
                    if Config[k][kk] ~= nil then Config[k][kk] = vv end
                end
            end
        end
    end)
end
local function saveCfg()
    safe(function() writefile(FILE, HttpService:JSONEncode(Config)) end)
end
loadCfg()

--===========================================================
-- CLEANUP
--===========================================================
local Conns, Insts = {}, {}
local function T(c) table.insert(Conns,c); return c end
local function I(i) table.insert(Insts,i); return i end
local function Cleanup()
    for _,c in pairs(Conns) do safe(function() c:Disconnect() end) end
    for _,i in pairs(Insts) do safe(function() i:Destroy() end) end
    Conns, Insts = {}, {}
    safe(saveCfg)
end

--===========================================================
-- GUI PARENT (Delta ưu tiên gethui)
--===========================================================
local guiParent
safe(function()
    if gethui then guiParent = gethui() end
end)
if not guiParent then
    guiParent = LP:WaitForChild("PlayerGui")
end

local Screen = I(Instance.new("ScreenGui"))
Screen.Name = "ANHPHUC_ULTIMATE_V1"
Screen.ResetOnSpawn = false
Screen.IgnoreGuiInset = true
Screen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
Screen.Parent = guiParent

--===========================================================
-- MAIN PANEL
--===========================================================
local Main = I(Instance.new("Frame"))
Main.Size = UDim2.new(0,600,0,440)
Main.Position = UDim2.new(0.5,-300,0.5,-220)
Main.BackgroundColor3 = Color3.fromRGB(12,12,12)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.BackgroundTransparency = Config.UI.Trans
Main.Parent = Screen
I(Instance.new("UICorner")).CornerRadius = UDim.new(0,12)
local MS = I(Instance.new("UIStroke"))
MS.Color = Color3.fromRGB(200,0,0); MS.Thickness = 1.5; MS.Parent = Main

-- HEADER
local Header = I(Instance.new("Frame"))
Header.Size = UDim2.new(1,0,0,46)
Header.BackgroundColor3 = Color3.fromRGB(22,0,0)
Header.BorderSizePixel = 0
Header.Parent = Main
I(Instance.new("UICorner")).Parent = Header

local Logo = I(Instance.new("TextLabel"))
Logo.Size = UDim2.new(1,-120,1,0); Logo.Position = UDim2.new(0,16,0,0)
Logo.BackgroundTransparency = 1
Logo.Text = "🐉 ANHPHUC ULTIMATE V1"
Logo.TextColor3 = Color3.fromRGB(230,40,40)
Logo.Font = Enum.Font.GothamBlack; Logo.TextSize = 17
Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.Parent = Header

local function HdrBtn(pos, txt, col, cb)
    local b = I(Instance.new("TextButton"))
    b.Size = UDim2.new(0,34,0,30); b.Position = pos
    b.BackgroundColor3 = col; b.Text = txt
    b.TextColor3 = Color3.fromRGB(255,200,200)
    b.Font = Enum.Font.GothamBold; b.TextSize = 16
    b.Parent = Header
    I(Instance.new("UICorner")).Parent = b
    b.MouseButton1Click:Connect(cb)
end
HdrBtn(UDim2.new(1,-108,0,8), "—", Color3.fromRGB(40,0,0), function() Main.Visible = false end)
HdrBtn(UDim2.new(1,-70,0,8), "✕", Color3.fromRGB(90,0,0), function() Cleanup(); Screen:Destroy() end)

-- DRAG
local dragging, dragStart, startPos
T(UserInput.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        local p = inp.Position
        local ap, as = Header.AbsolutePosition, Header.AbsoluteSize
        if p.X>=ap.X and p.X<=ap.X+as.X and p.Y>=ap.Y and p.Y<=ap.Y+as.Y then
            dragging = true; dragStart = p; startPos = Main.Position
        end
    end
end))
T(UserInput.InputChanged:Connect(function(inp)
    if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
        local d = inp.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+d.X, startPos.Y.Scale, startPos.Y.Offset+d.Y)
    end
end))
T(UserInput.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragging = false end
end))

-- SIDEBAR
local Sidebar = I(Instance.new("Frame"))
Sidebar.Size = UDim2.new(0,140,1,-46)
Sidebar.Position = UDim2.new(0,0,0,46)
Sidebar.BackgroundColor3 = Color3.fromRGB(18,4,4)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

local Tabs = {"Combat","Survival","Visuals","Movement","Auto","Misc","Settings"}
local Content, Buttons = {}, {}
local function newTab(name, idx)
    local b = I(Instance.new("TextButton"))
    b.Size = UDim2.new(1,-16,0,32); b.Position = UDim2.new(0,8,0,8+(idx-1)*38)
    b.BackgroundColor3 = Color3.fromRGB(30,0,0)
    b.Text = "▸ "..name; b.TextColor3 = Color3.fromRGB(220,120,120)
    b.Font = Enum.Font.GothamSemibold; b.TextSize = 13
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.Parent = Sidebar
    I(Instance.new("UICorner")).Parent = b
    local c = I(Instance.new("ScrollingFrame"))
    c.Size = UDim2.new(1,-156,1,-60); c.Position = UDim2.new(0,148,0,54)
    c.BackgroundTransparency = 1; c.BorderSizePixel = 0
    c.ScrollBarThickness = 4; c.ScrollBarImageColor3 = Color3.fromRGB(180,0,0)
    c.CanvasSize = UDim2.new(0,0,0,0)
    c.AutomaticCanvasSize = Enum.AutomaticSize.Y
    c.Visible = (idx==1); c.Parent = Main
    local l = I(Instance.new("UIListLayout"))
    l.Padding = UDim.new(0,8); l.SortOrder = Enum.SortOrder.LayoutOrder; l.Parent = c
    Buttons[name]=b; Content[name]=c
    b.MouseButton1Click:Connect(function()
        for n,f in pairs(Content) do f.Visible = (n==name) end
        for _,btn in pairs(Buttons) do
            TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3=Color3.fromRGB(30,0,0), TextColor3=Color3.fromRGB(220,120,120)}):Play()
        end
        TweenService:Create(b, TweenInfo.new(0.2), {BackgroundColor3=Color3.fromRGB(130,0,0), TextColor3=Color3.fromRGB(255,255,255)}):Play()
    end)
end
for i,n in ipairs(Tabs) do newTab(n,i) end

-- HELPERS
local function Row(parent, title, h)
    local r = I(Instance.new("Frame"))
    r.Size = UDim2.new(1,-8,0,h or 32)
    r.BackgroundColor3 = Color3.fromRGB(24,4,4)
    r.BorderSizePixel = 0; r.Parent = parent
    I(Instance.new("UICorner")).Parent = r
    local l = I(Instance.new("TextLabel"))
    l.Size = UDim2.new(0.55,0,1,0); l.Position = UDim2.new(0,10,0,0)
    l.BackgroundTransparency = 1
    l.Text = title; l.TextColor3 = Color3.fromRGB(230,180,180)
    l.Font = Enum.Font.GothamSemibold; l.TextSize = 13
    l.TextXAlignment = Enum.TextXAlignment.Left; l.Parent = r
    return r
end

local function Toggle(parent, title, default, cb)
    local r = Row(parent, title, 32)
    local s = default and true or false
    local sw = I(Instance.new("TextButton"))
    sw.Size = UDim2.new(0,48,0,22); sw.Position = UDim2.new(1,-58,0.5,-11)
    sw.BackgroundColor3 = s and Color3.fromRGB(180,0,0) or Color3.fromRGB(50,50,50)
    sw.Text = s and "ON" or "OFF"; sw.TextColor3 = Color3.fromRGB(255,255,255)
    sw.Font = Enum.Font.GothamBold; sw.TextSize = 11
    sw.Parent = r; I(Instance.new("UICorner")).Parent = sw
    sw.MouseButton1Click:Connect(function()
        s = not s
        sw.Text = s and "ON" or "OFF"
        TweenService:Create(sw, TweenInfo.new(0.2), {BackgroundColor3 = s and Color3.fromRGB(180,0,0) or Color3.fromRGB(50,50,50)}):Play()
        if cb then safe(cb, s) end
    end)
end

local function Slider(parent, title, minv, maxv, defv, cb)
    local r = Row(parent, title, 46)
    local vl = I(Instance.new("TextLabel"))
    vl.Size = UDim2.new(0,60,0,20); vl.Position = UDim2.new(1,-70,0,4)
    vl.BackgroundTransparency = 1; vl.Text = tostring(defv)
    vl.TextColor3 = Color3.fromRGB(255,80,80)
    vl.Font = Enum.Font.GothamBold; vl.TextSize = 12
    vl.Parent = r
    local bar = I(Instance.new("Frame"))
    bar.Size = UDim2.new(1,-20,0,6); bar.Position = UDim2.new(0,10,1,-12)
    bar.BackgroundColor3 = Color3.fromRGB(50,10,10); bar.BorderSizePixel = 0
    bar.Parent = r; I(Instance.new("UICorner")).Parent = bar
    local fill = I(Instance.new("Frame"))
    fill.Size = UDim2.new((defv-minv)/(maxv-minv),0,1,0)
    fill.BackgroundColor3 = Color3.fromRGB(200,0,0); fill.BorderSizePixel = 0
    fill.Parent = bar; I(Instance.new("UICorner")).Parent = fill
    local drag = false
    local function update(inp)
        local rel = math.clamp((inp.Position.X - bar.AbsolutePosition.X)/bar.AbsoluteSize.X, 0, 1)
        local v = math.floor(minv + (maxv-minv)*rel + 0.5)
        fill.Size = UDim2.new(rel,0,1,0)
        vl.Text = tostring(v)
        if cb then safe(cb, v) end
    end
    T(bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag=true; update(i) end
    end))
    T(UserInput.InputChanged:Connect(function(i)
        if drag and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then update(i) end
    end))
    T(UserInput.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag=false end
    end))
end

local function Dropdown(parent, title, options, default, cb)
    local r = Row(parent, title, 32)
    local btn = I(Instance.new("TextButton"))
    btn.Size = UDim2.new(0,90,0,24); btn.Position = UDim2.new(1,-100,0.5,-12)
    btn.BackgroundColor3 = Color3.fromRGB(60,0,0)
    btn.Text = default; btn.TextColor3 = Color3.fromRGB(255,200,200)
    btn.Font = Enum.Font.GothamSemibold; btn.TextSize = 12
    btn.Parent = r; I(Instance.new("UICorner")).Parent = btn
    local open = false
    local list = I(Instance.new("Frame"))
    list.Size = UDim2.new(0,90,0,#options*24)
    list.Position = UDim2.new(1,-100,0,28)
    list.BackgroundColor3 = Color3.fromRGB(30,0,0)
    list.BorderSizePixel = 0; list.Visible = false
    list.ZIndex = 5; list.Parent = r; I(Instance.new("UICorner")).Parent = list
    for i,opt in ipairs(options) do
        local ob = I(Instance.new("TextButton"))
        ob.Size = UDim2.new(1,0,0,24); ob.Position = UDim2.new(0,0,0,(i-1)*24)
        ob.BackgroundColor3 = Color3.fromRGB(40,0,0)
        ob.Text = opt; ob.TextColor3 = Color3.fromRGB(255,200,200)
        ob.Font = Enum.Font.GothamSemibold; ob.TextSize = 12
        ob.ZIndex = 6; ob.Parent = list
        ob.MouseButton1Click:Connect(function()
            btn.Text = opt; list.Visible = false; open = false
            if cb then safe(cb, opt) end
        end)
    end
    btn.MouseButton1Click:Connect(function()
        open = not open; list.Visible = open
    end)
end

--===========================================================
-- COMBAT TAB
--===========================================================
Toggle(Content.Combat, "Aimbot", Config.Combat.Aimbot, function(s) Config.Combat.Aimbot=s; saveCfg() end)
Dropdown(Content.Combat, "Aim Part", {"Head","HumanoidRootPart","UpperTorso"}, Config.Combat.AimPart, function(v) Config.Combat.AimPart=v; saveCfg() end)
Slider(Content.Combat, "FOV Size", 40, 500, Config.Combat.FOV, function(v) Config.Combat.FOV=v; saveCfg() end)
Slider(Content.Combat, "Smooth", 1, 30, Config.Combat.Smooth, function(v) Config.Combat.Smooth=v; saveCfg() end)
Toggle(Content.Combat, "Team Check", Config.Combat.TeamCheck, function(s) Config.Combat.TeamCheck=s; saveCfg() end)
Toggle(Content.Combat, "Wall Check", Config.Combat.WallCheck, function(s) Config.Combat.WallCheck=s; saveCfg() end)
Toggle(Content.Combat, "Silent Aim", Config.Combat.Silent, function(s) Config.Combat.Silent=s; saveCfg() end)
Toggle(Content.Combat, "Trigger Bot", Config.Combat.TriggerBot, function(s) Config.Combat.TriggerBot=s; saveCfg() end)
Slider(Content.Combat, "Trigger Range (px)", 5, 100, Config.Combat.TriggerRange, function(v) Config.Combat.TriggerRange=v; saveCfg() end)

--===========================================================
-- SURVIVAL TAB
--===========================================================
Toggle(Content.Survival, "Item ESP", Config.Survival.ItemESP, function(s) Config.Survival.ItemESP=s; saveCfg() end)
Toggle(Content.Survival, "Item Label", Config.Survival.ItemLabel, function(s) Config.Survival.ItemLabel=s; saveCfg() end)
Slider(Content.Survival, "Item Range", 20, 1000, Config.Survival.ItemRange, function(v) Config.Survival.ItemRange=v; saveCfg() end)
Toggle(Content.Survival, "Auto Pickup", Config.Survival.AutoPickup, function(s) Config.Survival.AutoPickup=s; saveCfg() end)
Toggle(Content.Survival, "Auto Collect", Config.Survival.AutoCollect, function(s) Config.Survival.AutoCollect=s; saveCfg() end)

--===========================================================
-- VISUALS TAB
--===========================================================
Toggle(Content.Visuals, "Player ESP", Config.Visuals.ESP, function(s) Config.Visuals.ESP=s; saveCfg() end)
Toggle(Content.Visuals, "Name ESP", Config.Visuals.NameESP, function(s) Config.Visuals.NameESP=s; saveCfg() end)
Toggle(Content.Visuals, "Distance ESP", Config.Visuals.DistESP, function(s) Config.Visuals.DistESP=s; saveCfg() end)
Toggle(Content.Visuals, "Health ESP", Config.Visuals.HealthESP, function(s) Config.Visuals.HealthESP=s; saveCfg() end)
Toggle(Content.Visuals, "Tracer", Config.Visuals.Tracer, function(s) Config.Visuals.Tracer=s; saveCfg() end)
Slider(Content.Visuals, "Max Distance", 100, 3000, Config.Visuals.MaxDist, function(v) Config.Visuals.MaxDist=v; saveCfg() end)

--===========================================================
-- MOVEMENT TAB
--===========================================================
Toggle(Content.Movement, "Speed Hack", Config.Movement.SpeedOn, function(s) Config.Movement.SpeedOn=s; saveCfg() end)
Slider(Content.Movement, "Walk Speed", 16, 500, Config.Movement.Speed, function(v)
    Config.Movement.Speed=v; saveCfg()
    local h = getHum(); if h and Config.Movement.SpeedOn then h.WalkSpeed = v end
end)
Toggle(Content.Movement, "Jump Power", Config.Movement.JumpOn, function(s) Config.Movement.JumpOn=s; saveCfg() end)
Slider(Content.Movement, "Jump Value", 50, 500, Config.Movement.Jump, function(v)
    Config.Movement.Jump=v; saveCfg()
    local h = getHum(); if h and Config.Movement.JumpOn then h.JumpPower = v; h.UseJumpPower = true end
end)
Toggle(Content.Movement, "Fly", Config.Movement.FlyOn, function(s) Config.Movement.FlyOn=s; saveCfg() end)
Slider(Content.Movement, "Fly Speed", 10, 500, Config.Movement.FlySpeed, function(v) Config.Movement.FlySpeed=v; saveCfg() end)
Toggle(Content.Movement, "Noclip", Config.Movement.Noclip, function(s) Config.Movement.Noclip=s; saveCfg() end)
Toggle(Content.Movement, "Infinite Jump", Config.Movement.InfJump, function(s) Config.Movement.InfJump=s; saveCfg() end)

--===========================================================
-- AUTO TAB
--===========================================================
Toggle(Content.Auto, "Auto Farm", Config.Auto.Farm, function(s) Config.Auto.Farm=s; saveCfg() end)
Toggle(Content.Auto, "Auto Respawn", Config.Auto.Respawn, function(s) Config.Auto.Respawn=s; saveCfg() end)
Toggle(Content.Auto, "Auto Quest", Config.Auto.Quest, function(s) Config.Auto.Quest=s; saveCfg() end)
Toggle(Content.Auto, "Auto Sell", Config.Auto.Sell, function(s) Config.Auto.Sell=s; saveCfg() end)
Toggle(Content.Auto, "Auto Equip", Config.Auto.Equip, function(s) Config.Auto.Equip=s; saveCfg() end)
Toggle(Content.Auto, "Auto Teleport", Config.Auto.Teleport, function(s) Config.Auto.Teleport=s; saveCfg() end)

--===========================================================
-- MISC TAB
--===========================================================
Toggle(Content.Misc, "Anti AFK", Config.Misc.AntiAFK, function(s) Config.Misc.AntiAFK=s; saveCfg() end)
Toggle(Content.Misc, "FPS Boost", Config.Misc.FPSBoost, function(s)
    Config.Misc.FPSBoost=s; saveCfg()
    if s then
        safe(function()
            for _,v in pairs(Workspace:GetDescendants()) do
                if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
                    v.Enabled = false
                end
            end
            Lighting.GlobalShadows = false
            Lighting.FogEnd = 100000
        end)
    end
end)

--===========================================================
-- SETTINGS TAB
--===========================================================
Slider(Content.Settings, "UI Transparency", 0, 1, Config.UI.Trans, function(v)
    Config.UI.Trans=v; Main.BackgroundTransparency=v; saveCfg()
end)
local ResetBtn = I(Instance.new("TextButton"))
ResetBtn.Size = UDim2.new(1,-8,0,34)
ResetBtn.BackgroundColor3 = Color3.fromRGB(120,0,0)
ResetBtn.Text = "♻ RESET TO DEFAULT"; ResetBtn.TextColor3 = Color3.fromRGB(255,255,255)
ResetBtn.Font = Enum.Font.GothamBold; ResetBtn.TextSize = 13
ResetBtn.Parent = Content.Settings; I(Instance.new("UICorner")).Parent = ResetBtn
ResetBtn.MouseButton1Click:Connect(function()
    for k,v in pairs(Default) do
        for kk,vv in pairs(v) do Config[k][kk]=vv end
    end
    saveCfg()
    local h = getHum(); if h then h.WalkSpeed=16; h.JumpPower=50 end
    Main.BackgroundTransparency = Config.UI.Trans
end)

--===========================================================
-- MASTER TOGGLE
--===========================================================
local Master = I(Instance.new("TextButton"))
Master.Size = UDim2.new(0,220,0,32)
Master.Position = UDim2.new(0.5,-110,1,-44)
Master.BackgroundColor3 = Config.Master and Color3.fromRGB(180,0,0) or Color3.fromRGB(80,0,0)
Master.Text = Config.Master and "MASTER: ON" or "MASTER: OFF"
Master.TextColor3 = Color3.fromRGB(255,180,180)
Master.Font = Enum.Font.GothamBold; Master.TextSize = 13
Master.Parent = Main; I(Instance.new("UICorner")).Parent = Master
Master.MouseButton1Click:Connect(function()
    Config.Master = not Config.Master
    Master.Text = Config.Master and "MASTER: ON" or "MASTER: OFF"
    Master.BackgroundColor3 = Config.Master and Color3.fromRGB(180,0,0) or Color3.fromRGB(80,0,0)
    saveCfg()
end)

--===========================================================
-- FLOAT BUTTON
--===========================================================
local Float = I(Instance.new("TextButton"))
Float.Size = UDim2.new(0,52,0,52)
Float.Position = UDim2.new(0,20,0.5,-26)
Float.BackgroundColor3 = Color3.fromRGB(150,0,0)
Float.Text = "🐉"; Float.TextColor3 = Color3.fromRGB(255,255,255)
Float.Font = Enum.Font.GothamBlack; Float.TextSize = 24
Float.Parent = Screen; I(Instance.new("UICorner")).Parent = Float
Float.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
    if Main.Visible then
        Main.Size = UDim2.new(0,0,0,0)
        TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size=UDim2.new(0,600,0,440)}):Play()
    end
end)

--===========================================================
-- FOV CIRCLE
--===========================================================
local FovC = I(Instance.new("Frame"))
FovC.BackgroundTransparency = 1; FovC.BorderSizePixel = 0
FovC.Parent = Screen
local FovS = I(Instance.new("UIStroke"))
FovS.Color = Color3.fromRGB(255,0,0); FovS.Thickness = 2; FovS.Parent = FovC
I(Instance.new("UICorner")).CornerRadius = UDim.new(1,0)

--===========================================================
-- ESP STATE
--===========================================================
local ESPs, Tracers = {}, {}
local function clearESP()
    for _,v in pairs(ESPs) do
        safe(function()
            if v.Highlight then v.Highlight:Destroy() end
            if v.Name then v.Name:Destroy() end
            if v.Dist then v.Dist:Destroy() end
            if v.Health then v.Health:Destroy() end
        end)
    end
    ESPs = {}
    for _,t in pairs(Tracers) do safe(function() t:Destroy() end) end
    Tracers = {}
end

--===========================================================
-- WALL CHECK HELPER
--===========================================================
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
local function hasLineOfSight(target)
    local hrp = getHRP()
    if not hrp then return false end
    rayParams.FilterDescendantsInstances = {getChar(), target.Character}
    local res = Workspace:Raycast(hrp.Position, target.Character.HumanoidRootPart.Position - hrp.Position, rayParams)
    return res == nil
end

--===========================================================
-- TARGET FINDER
--===========================================================
local function findTarget()
    local hrp = getHRP()
    if not hrp then return nil end
    local mouse = UserInput:GetMouseLocation()
    local fov = Config.Combat.FOV
    local best, bestDist = nil, math.huge
    for _,plr in pairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local thrp = plr.Character:FindFirstChild("HumanoidRootPart")
            local thum = plr.Character:FindFirstChildOfClass("Humanoid")
            if thrp and thum and thum.Health > 0 then
                if Config.Combat.TeamCheck and LP.Team and plr.Team and LP.Team == plr.Team then
                    -- skip teammate
                else
                    local sp, onScreen = Camera:WorldToViewportPoint(thrp.Position)
                    if onScreen then
                        local d = (Vector2.new(sp.X,sp.Y) - Vector2.new(mouse.X,mouse.Y)).Magnitude
                        if d <= fov and d < bestDist then
                            if not Config.Combat.WallCheck or hasLineOfSight(plr) then
                                best = plr; bestDist = d
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end

--===========================================================
-- FOV RENDER
--===========================================================
T(RunService.RenderStepped:Connect(function()
    if Config.Master and Config.Combat.Aimbot then
        local size = Config.Combat.FOV*2
        local m = UserInput:GetMouseLocation()
        FovS.Transparency = 0
        FovC.Size = UDim2.new(0,size,0,size)
        FovC.Position = UDim2.new(0, m.X - size/2, 0, m.Y - size/2)
    else
        FovS.Transparency = 1
    end
end))

--===========================================================
-- AIMBOT
--===========================================================
T(RunService.RenderStepped:Connect(function()
    if not Config.Master or not Config.Combat.Aimbot then return end
    if not (UserInput:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) then return end
    local target = findTarget()
    if not target then return end
    local part = target.Character:FindFirstChild(Config.Combat.AimPart)
    if not part then return end
    local goal = CFrame.new(Camera.CFrame.Position, part.Position)
    Camera.CFrame = Camera.CFrame:Lerp(goal, 1/math.max(Config.Combat.Smooth,1))
end))

--===========================================================
-- SILENT AIM (hook namecall, an toàn)
--===========================================================
local oldNamecall
local okHook, hookErr = pcall(function()
    oldNamecall = hookmetamethod(game, "__namecall", function(self, ...)
        local method = getnamecallmethod()
        if Config.Master and Config.Combat.Silent and (method == "Fire" or method == "InvokeServer") then
            local args = {...}
            if typeof(args[1]) == "Instance" or (typeof(args[2]) == "Instance") then
                local target = findTarget()
                if target then
                    local part = target.Character and target.Character:FindFirstChild(Config.Combat.AimPart)
                    if part then
                        -- thay thế vị trí aim bằng target
                        for i,v in pairs(args) do
                            if typeof(v) == "CFrame" then
                                args[i] = CFrame.new(args[i].Position, part.Position)
                            elseif typeof(v) == "Vector3" then
                                args[i] = part.Position
                            end
                        end
                        return oldNamecall(self, unpack(args))
                    end
                end
            end
        end
        return oldNamecall(self, ...)
    end)
end)
if not okHook then
    warn("[ANHPHUC] Silent aim hook failed: "..tostring(hookErr))
end

--===========================================================
-- TRIGGER BOT
--===========================================================
T(RunService.RenderStepped:Connect(function()
    if not Config.Master or not Config.Combat.TriggerBot then return end
    local mouse = UserInput:GetMouseLocation()
    for _,plr in pairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp then
                local sp, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                if onScreen and (Vector2.new(sp.X,sp.Y) - Vector2.new(mouse.X,mouse.Y)).Magnitude < Config.Combat.TriggerRange then
                    safe(function() mouse1click() end)
                    break
                end
            end
        end
    end
end))

--===========================================================
-- SPEED/JUMP/NOCLIP
--===========================================================
T(RunService.Heartbeat:Connect(function()
    if not Config.Master then return end
    local h = getHum(); if not h then return end
    if Config.Movement.SpeedOn then h.WalkSpeed = Config.Movement.Speed end
    if Config.Movement.JumpOn then h.JumpPower = Config.Movement.Jump; h.UseJumpPower = true end
    if Config.Movement.Noclip then
        local c = getChar()
        if c then
            for _,p in pairs(c:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end
end))

-- INF JUMP
T(UserInput.JumpRequest:Connect(function()
    if Config.Master and Config.Movement.InfJump then
        local h = getHum()
        if h then safe(function() h:ChangeState(Enum.HumanoidStateType.Jumping) end) end
    end
end))

-- FLY
local FlyBV, FlyBG
T(RunService.Heartbeat:Connect(function()
    if not Config.Master or not Config.Movement.FlyOn then
        if FlyBV then safe(function() FlyBV:Destroy() end); FlyBV=nil end
        if FlyBG then safe(function() FlyBG:Destroy() end); FlyBG=nil end
        return
    end
    local hrp = getHRP(); if not hrp then return end
    if not FlyBV then
        FlyBV = Instance.new("BodyVelocity")
        FlyBV.MaxForce = Vector3.new(1e5,1e5,1e5)
        FlyBV.Velocity = Vector3.zero; FlyBV.Parent = hrp
        FlyBG = Instance.new("BodyGyro")
        FlyBG.MaxTorque = Vector3.new(1e5,1e5,1e5)
        FlyBG.P = 1000; FlyBG.D = 100
        FlyBG.CFrame = hrp.CFrame; FlyBG.Parent = hrp
    end
    local dir = Vector3.zero
    local cam = Camera.CFrame
    if UserInput:IsKeyDown(Enum.KeyCode.W) then dir += cam.LookVector end
    if UserInput:IsKeyDown(Enum.KeyCode.S) then dir -= cam.LookVector end
    if UserInput:IsKeyDown(Enum.KeyCode.A) then dir -= cam.RightVector end
    if UserInput:IsKeyDown(Enum.KeyCode.D) then dir += cam.RightVector end
    if UserInput:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
    if UserInput:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0,1,0) end
    FlyBV.Velocity = dir.Magnitude > 0 and dir.Unit * Config.Movement.FlySpeed or Vector3.zero
end))

--===========================================================
-- PLAYER ESP
--===========================================================
T(RunService.RenderStepped:Connect(function()
    if not Config.Master or not Config.Visuals.ESP then clearESP(); return end
    local seen = {}
    for _,plr in pairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            local hum = plr.Character:FindFirstChildOfClass("Humanoid")
            if hrp and hum then
                local dist = (hrp.Position - Camera.CFrame.Position).Magnitude
                if dist <= Config.Visuals.MaxDist then
                    seen[plr] = true
                    if not ESPs[plr] then
                        ESPs[plr] = {}
                        local hl = Instance.new("Highlight")
                        hl.FillColor = Color3.fromRGB(200,0,0)
                        hl.OutlineColor = Color3.fromRGB(255,50,50)
                        hl.FillTransparency = 0.5
                        hl.Adornee = plr.Character
                        hl.Parent = plr.Character
                        ESPs[plr].Highlight = hl
                    end
                    local sp, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                    if onScreen then
                        if Config.Visuals.NameESP then
                            if not ESPs[plr].Name then
                                local n = Instance.new("TextLabel")
                                n.BackgroundTransparency = 1
                                n.TextColor3 = Color3.fromRGB(255,80,80)
                                n.Font = Enum.Font.GothamBold; n.TextSize = 14
                                n.Size = UDim2.new(0,200,0,20)
                                n.Parent = Screen
                                ESPs[plr].Name = n
                            end
                            ESPs[plr].Name.Text = plr.Name
                            ESPs[plr].Name.Position = UDim2.new(0, sp.X-100, 0, sp.Y-40)
                        elseif ESPs[plr].Name then
                            ESPs[plr].Name:Destroy(); ESPs[plr].Name = nil
                        end
                        if Config.Visuals.DistESP then
                            if not ESPs[plr].Dist then
                                local d = Instance.new("TextLabel")
                                d.BackgroundTransparency = 1
                                d.TextColor3 = Color3.fromRGB(255,200,200)
                                d.Font = Enum.Font.Gotham; d.TextSize = 11
                                d.Size = UDim2.new(0,200,0,16)
                                d.Parent = Screen
                                ESPs[plr].Dist = d
                            end
                            ESPs[plr].Dist.Text = math.floor(dist).."m"
                            ESPs[plr].Dist.Position = UDim2.new(0, sp.X-100, 0, sp.Y+10)
                        elseif ESPs[plr].Dist then
                            ESPs[plr].Dist:Destroy(); ESPs[plr].Dist = nil
                        end
                        if Config.Visuals.HealthESP then
                            if not ESPs[plr].Health then
                                local hh = Instance.new("TextLabel")
                                hh.BackgroundTransparency = 1
                                hh.TextColor3 = Color3.fromRGB(0,255,136)
                                hh.Font = Enum.Font.GothamBold; hh.TextSize = 11
                                hh.Size = UDim2.new(0,200,0,16)
                                hh.Parent = Screen
                                ESPs[plr].Health = hh
                            end
                            ESPs[plr].Health.Text = "HP: "..math.floor(hum.Health)
                            ESPs[plr].Health.Position = UDim2.new(0, sp.X-100, 0, sp.Y+26)
                        elseif ESPs[plr].Health then
                            ESPs[plr].Health:Destroy(); ESPs[plr].Health = nil
                        end
                        if Config.Visuals.Tracer then
                            if not Tracers[plr] then
                                local t = Instance.new("Frame")
                                t.BackgroundColor3 = Color3.fromRGB(255,0,0)
                                t.BorderSizePixel = 0
                                t.AnchorPoint = Vector2.new(0.5,0)
                                t.Parent = Screen
                                Tracers[plr] = t
                            end
                            local tr = Tracers[plr]
                            local vp = Camera.ViewportSize
                            local origin = Vector2.new(vp.X/2, vp.Y)
                            local target = Vector2.new(sp.X, sp.Y)
                            local delta = target - origin
                            local length = delta.Magnitude
                            local angle = math.deg(math.atan2(delta.Y, delta.X))
                            tr.Size = UDim2.new(0, length, 0, 1)
                            tr.Position = UDim2.new(0, origin.X, 0, origin.Y)
                            tr.Rotation = angle
                        elseif Tracers[plr] then
                            Tracers[plr]:Destroy(); Tracers[plr] = nil
                        end
                    end
                end
            end
        end
    end
    for plr,data in pairs(ESPs) do
        if not seen[plr] then
            safe(function()
                if data.Highlight then data.Highlight:Destroy() end
                if data.Name then data.Name:Destroy() end
                if data.Dist then data.Dist:Destroy() end
                if data.Health then data.Health:Destroy() end
            end)
            ESPs[plr] = nil
        end
    end
end))

--===========================================================
-- ITEM ESP + AUTO PICKUP/COLLECT
--===========================================================
local itemLabels = {}
T(RunService.Heartbeat:Connect(function()
    if not Config.Master then
        for _,l in pairs(itemLabels) do safe(function() l:Destroy() end) end
        itemLabels = {}; return
    end
    local doESP = Config.Survival.ItemESP
    local doPickup = Config.Survival.AutoPickup
    local doCollect = Config.Survival.AutoCollect
    if not doESP and not doPickup and not doCollect then
        for _,l in pairs(itemLabels) do safe(function() l:Destroy() end) end
        itemLabels = {}; return
    end
    local myHRP = getHRP(); if not myHRP then return end
    local seen = {}
    for _,obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("Tool") or obj:IsA("Model") then
            local isItem = obj:IsA("Tool") or obj.Name:lower():find("item") or obj.Name:lower():find("coin") or obj.Name:lower():find("drop") or obj.Name:lower():find("chest")
            if isItem then
                local pp = obj:IsA("Tool") and obj:FindFirstChild("Handle") or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                if pp then
                    local dist = (pp.Position - myHRP.Position).Magnitude
                    if dist <= Config.Survival.ItemRange then
                        seen[obj] = true
                        if doESP and not itemLabels[obj] then
                            local l = Instance.new("BillboardGui")
                            l.Size = UDim2.new(0,100,0,30)
                            l.AlwaysOnTop = true
                            l.Adornee = pp
                            l.Parent = pp
                            local t = Instance.new("TextLabel")
                            t.Size = UDim2.new(1,0,1,0)
                            t.BackgroundTransparency = 1
                            t.TextColor3 = Color3.fromRGB(255,80,80)
                            t.Font = Enum.Font.GothamBold; t.TextSize = 12
                            t.Parent = l
                            itemLabels[obj] = l
                        end
                        if itemLabels[obj] then
                            local tl = itemLabels[obj]:FindFirstChildOfClass("TextLabel")
                            if tl then tl.Text = Config.Survival.ItemLabel and (obj.Name.." ["..math.floor(dist).."m]") or "●" end
                        end
                        -- Auto pickup
                        if doPickup and obj:IsA("Tool") then
                            safe(function()
                                if firetouchinterest then
                                    firetouchinterest(myHRP, pp, 0)
                                    firetouchinterest(myHRP, pp, 1)
                                end
                            end)
                        end
                        -- Auto collect (click prompt nếu có)
                        if doCollect then
                            local prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
                            if prompt and prompt.Enabled then
                                safe(function()
                                    if fireproximityprompt then fireproximityprompt(prompt) end
                                end)
                            end
                        end
                    end
                end
            end
        end
    end
    for obj,l in pairs(itemLabels) do
        if not seen[obj] then safe(function() l:Destroy() end); itemLabels[obj]=nil end
    end
end))

--===========================================================
-- AUTO RESPAWN
--===========================================================
T(RunService.Heartbeat:Connect(function()
    if not Config.Master or not Config.Auto.Respawn then return end
    local c = getChar()
    if not c then return end
    local h = c:FindFirstChildOfClass("Humanoid")
    if h and h.Health <= 0 then
        safe(function()
            if c:FindFirstChild("HumanoidRootPart") then
                c:FindFirstChild("HumanoidRootPart").CFrame = CFrame.new(c.HumanoidRootPart.Position)
            end
            if h then h.Health = h.MaxHealth end
        end)
    end
end))

--===========================================================
-- AUTO FARM (đánh mob gần nhất)
--===========================================================
T(RunService.Heartbeat:Connect(function()
    if not Config.Master or not Config.Auto.Farm then return end
    local hrp = getHRP(); if not hrp then return end
    local bestMob, bestDist = nil, math.huge
    for _,obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("Humanoid") and obj.Health > 0 then
            local parent = obj.Parent
            if parent and parent ~= getChar() and not Players:GetPlayerFromCharacter(parent) then
                local mhrp = parent:FindFirstChild("HumanoidRootPart")
                if mhrp then
                    local d = (mhrp.Position - hrp.Position).Magnitude
                    if d < 100 and d < bestDist then
                        bestMob = mhrp; bestDist = d
                    end
                end
            end
        end
    end
    if bestMob then
        safe(function()
            hrp.CFrame = CFrame.new(hrp.Position, Vector3.new(bestMob.Position.X, hrp.Position.Y, bestMob.Position.Z))
            if mouse1click then mouse1click() end
            if mouse1press then mouse1press() end
            if mouse1release then mouse1release() end
        end)
    end
end))

--===========================================================
-- AUTO SELL (fire remote chứa "Sell")
--===========================================================
T(RunService.Heartbeat:Connect(function()
    if not Config.Master or not Config.Auto.Sell then return end
    safe(function()
        for _,v in pairs(ReplicatedSt:GetDescendants()) do
            if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
                if v.Name:lower():find("sell") then
                    if v:IsA("RemoteEvent") then v:FireServer() else v:InvokeServer() end
                end
            end
        end
    end)
end))

--===========================================================
-- AUTO EQUIP (equip tool mạnh nhất)
--===========================================================
T(RunService.Heartbeat:Connect(function()
    if not Config.Master or not Config.Auto.Equip then return end
    local c = getChar(); if not c then return end
    local backpack = LP:FindFirstChild("Backpack")
    if not backpack then return end
    safe(function()
        for _,tool in pairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                local hum = c:FindFirstChildOfClass("Humanoid")
                if hum and not c:FindFirstChild(tool.Name) then
                    hum:EquipTool(tool)
                end
            end
        end
    end)
end))

--===========================================================
-- AUTO QUEST (proximity prompt + remote quest)
--===========================================================
T(RunService.Heartbeat:Connect(function()
    if not Config.Master or not Config.Auto.Quest then return end
    safe(function()
        for _,v in pairs(Workspace:GetDescendants()) do
            if v:IsA("ProximityPrompt") and v.Enabled then
                if v.ActionText:lower():find("quest") or v.ObjectText:lower():find("quest") then
                    if fireproximityprompt then fireproximityprompt(v) end
                end
            end
        end
        for _,v in pairs(ReplicatedSt:GetDescendants()) do
            if (v:IsA("RemoteEvent") or v:IsA("RemoteFunction")) and v.Name:lower():find("quest") then
                safe(function()
                    if v:IsA("RemoteEvent") then v:FireServer() else v:InvokeServer() end
                end)
            end
        end
    end)
end))

--===========================================================
-- AUTO TELEPORT (tới player gần nhất)
--===========================================================
T(RunService.Heartbeat:Connect(function()
    if not Config.Master or not Config.Auto.Teleport then return end
    local hrp = getHRP(); if not hrp then return end
    local best, bestDist = nil, math.huge
    for _,plr in pairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local thrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if thrp then
                local d = (thrp.Position - hrp.Position).Magnitude
                if d < bestDist then best = thrp; bestDist = d end
            end
        end
    end
    if best then
        safe(function()
            hrp.CFrame = best.CFrame * CFrame.new(0,0,5)
        end)
    end
end))

--===========================================================
-- ANTI-AFK
--===========================================================
T(LP.Idled:Connect(function()
    if Config.Master and Config.Misc.AntiAFK then
        safe(function()
            VirtualUser:CaptureController()
            VirtualUser:ClickButton2(Vector2.new())
        end)
    end
end))

--===========================================================
-- AUTO SAVE / CLEANUP
--===========================================================
game:BindToClose(function() Cleanup() end)
LP.OnTeleport:Connect(function() Cleanup() end)

Main.Visible = true
