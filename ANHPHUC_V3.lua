--[[
    🐉 ANHPHUC BLOX FRUITS V3.0 (PREMIUM)
    Owner: @UnknownGuy9876
    Channel: @SGCodexs
    Note: Tối ưu cho Blox Fruits, bay mượt, auto melee, auto quest, nhặt rương.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

--=========================================================
-- CONFIG
--=========================================================
local CONFIG = {
    AutoFarm = false,
    AutoQuest = false,
    AutoMelee = true,
    AutoChest = false,
    AutoFruit = false,
    FlyMode = false, -- Bay lên trời khi farm
    Speed = 100,
    FarmRange = 150,
    Delay = 0.1
}

-- Dọn GUI cũ
if CoreGui:FindFirstChild("ANHPHUC_V3") then CoreGui.ANHPHUC_V3:Destroy() end

--=========================================================
-- HIỆU ỨNG MỞ GUI & THIẾT KẾ
--=========================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ANHPHUC_V3"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = CoreGui

-- Nút bật/tắt GUI (Floating Button)
local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0, 20, 0, 100)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
ToggleBtn.Text = "🐉"
ToggleBtn.Font = Enum.Font.GothamBlack
ToggleBtn.TextSize = 24
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Visible = false
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 25)
Instance.new("UIStroke", ToggleBtn).Color = Color3.fromRGB(255, 100, 100)

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 350, 0, 500)
Main.Position = UDim2.new(0, 15, 0, 50)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke", Main)
stroke.Color = Color3.fromRGB(200, 30, 30)

-- Hiệu ứng động khi mở (Tween)
Main.Size = UDim2.new(0, 0, 0, 0)
TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 350, 0, 500)}):Play()

-- Kéo thả thủ công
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

-- Header
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(25, 8, 8)
Header.BorderSizePixel = 0
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🐉 ANHPHUC V3.0"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 20
Title.TextColor3 = Color3.fromRGB(255, 60, 60)
Title.TextXAlignment = Enum.TextXAlignment.Left

local MinBtn = Instance.new("TextButton", Header)
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -40, 0, 10)
MinBtn.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

MinBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    ToggleBtn.Visible = true
end)
ToggleBtn.MouseButton1Click:Connect(function()
    Main.Visible = true
    ToggleBtn.Visible = false
end)

-- Tab Bar
local TabBar = Instance.new("Frame", Main)
TabBar.Size = UDim2.new(1, -20, 0, 35)
TabBar.Position = UDim2.new(0, 10, 0, 60)
TabBar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Instance.new("UICorner", TabBar).CornerRadius = UDim.new(0, 8)
local TabLayout = Instance.new("UIListLayout", TabBar)
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
TabLayout.Padding = UDim.new(0, 10)

-- Content
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -20, 1, -110)
Content.Position = UDim2.new(0, 10, 0, 105)
Content.BackgroundColor3 = Color3.fromRGB(10, 10, 12)
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 8)

-- Tạo Tab
local Tabs = {}
local function CreateTab(name, icon)
    local Btn = Instance.new("TextButton", TabBar)
    Btn.Size = UDim2.new(0, 60, 0, 25)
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
        Page.Visible = true
    end)
    return Page
end

local FarmPage = CreateTab("Farm", "⚔️")
local ItemPage = CreateTab("Item", "📦")
local PlayerPage = CreateTab("Player", "👤")
FarmPage.Visible = true

-- Nút Toggle UI
local function AddToggle(parent, text, key, callback)
    local Btn = Instance.new("TextButton", parent)
    Btn.Size = UDim2.new(1, 0, 0, 35)
    Btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    Btn.Text = "  " .. text
    Btn.Font = Enum.Font.GothamMedium
    Btn.TextSize = 12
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
        if callback then callback(CONFIG[key]) end
    end)
end

-- Điền nút
AddToggle(FarmPage, "Tự động Farm Quái", "AutoFarm")
AddToggle(FarmPage, "Tự động làm Quest", "AutoQuest")
AddToggle(FarmPage, "Tự động chọn Melee/Vũ khí", "AutoMelee")
AddToggle(FarmPage, "Bay lên trời (Tránh đòn)", "FlyMode")
AddToggle(ItemPage, "Tự động nhặt Rương (Chest)", "AutoChest")
AddToggle(ItemPage, "Tự động nhặt Trái (Fruit)", "AutoFruit")

--=========================================================
-- LOGIC CHÍNH (BLOX FRUITS)
--=========================================================

-- Hàm lấy vũ khí mạnh nhất (Melee)
local function EquipBestMelee()
    local char = LocalPlayer.Character
    if not char then return end
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if not backpack then return end
    
    local bestMelee = nil
    for _, tool in pairs(backpack:GetChildren()) do
        if tool:IsA("Tool") and (tool.ToolTip:find("Melee") or tool.Name:find("Melee") or tool.Name:find("Kiếm") or tool.Name:find("Kiếm")) then
            bestMelee = tool
            break
        end
    end
    if bestMelee and char:FindFirstChild(bestMelee.Name) == nil then
        LocalPlayer.Character.Humanoid:EquipTool(bestMelee)
    end
end

-- Hàm Bay (Tween)
local function TweenTo(pos)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        local targetPos = pos + Vector3.new(0, CONFIG.FlyMode and 30 or 0, 0) -- Bay lên 30 studs nếu bật
        local tween = TweenService:Create(root, TweenInfo.new((root.Position - targetPos).Magnitude / CONFIG.Speed, Enum.EasingStyle.Linear), {CFrame = CFrame.new(targetPos)})
        tween:Play()
        tween.Completed:Wait()
    end
end

-- Vòng lặp Auto Farm
task.spawn(function()
    while task.wait(CONFIG.Delay) do
        if CONFIG.AutoMelee then EquipBestMelee() end
        
        if CONFIG.AutoFarm then
            local char = LocalPlayer.Character
            if not char then continue end
            
            -- Tìm quái gần nhất
            local closestMob, minDist = nil, CONFIG.FarmRange
            for _, mob in pairs(Workspace:GetDescendants()) do
                if mob:IsA("Model") and mob ~= char then
                    local hum = mob:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 then
                        local root = mob:FindFirstChild("HumanoidRootPart")
                        if root then
                            local dist = (char.HumanoidRootPart.Position - root.Position).Magnitude
                            if dist < minDist then
                                closestMob = mob
                                minDist = dist
                            end
                        end
                    end
                end
            end
            
            -- Xử lý đánh
            if closestMob then
                local targetRoot = closestMob.HumanoidRootPart
                if minDist > 10 then
                    -- Bay tới quái
                    TweenTo(targetRoot.Position)
                else
                    -- Đánh
                    local tool = char:FindFirstChildOfClass("Tool")
                    if tool then
                        pcall(function() tool:Activate() end)
                    end
                    -- Bắn Remote click
                    game:GetService("VirtualUser"):Button1Down(Vector2.new(0,0), Camera.CFrame)
                    task.wait(0.05)
                    game:GetService("VirtualUser"):Button1Up(Vector2.new(0,0), Camera.CFrame)
                end
            end
        end
    end
end)

-- Logic nhặt rương/trái (Cơ bản tìm theo tên)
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
                        TweenTo(obj.Position)
                    end
                end
            end
        end
    end
end)

-- Speed
RunService.Heartbeat:Connect(function()
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        char.Humanoid.WalkSpeed = CONFIG.Speed
    end
end)

print("[ANHPHUC V3] Đã load thành công!")
