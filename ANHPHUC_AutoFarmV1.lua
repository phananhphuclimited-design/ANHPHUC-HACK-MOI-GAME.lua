-- 🐉 ANHPHUC AUTO FARM V1 | @UnknownGuy9876 | @SGCodexs
local P=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local CG=game:GetService("CoreGui")
local HS=game:GetService("HttpService")
local VU=game:GetService("VirtualUser")
local WS=game:GetService("Workspace")
local LP=P.LocalPlayer
local C={AutoFarm=false,AutoQuest=false,AutoLevel=false,Movement=false,AntiStuck=true,WalkSpeed=50,FarmRange=150,AttackDelay=0.15,SaveKey="ANHPHUC_V1"}
local function sv() if writefile then pcall(function() writefile(C.SaveKey..".json",HS:JSONEncode(C)) end) end end
local function ld() if isfile and readfile then pcall(function() if isfile(C.SaveKey..".json") then local d=HS:JSONDecode(readfile(C.SaveKey..".json")) for k,v in pairs(d) do if C[k]~=nil then C[k]=v end end end end) end end
ld()
if CG:FindFirstChild("ANHPHUC_GUI") then CG.ANHPHUC_GUI:Destroy() end
local SG=Instance.new("ScreenGui")
SG.Name="ANHPHUC_GUI"
SG.ResetOnSpawn=false
SG.IgnoreGuiInset=true
pcall(function() SG.Parent=CG end)
if not SG.Parent then SG.Parent=LP:WaitForChild("PlayerGui") end
local M=Instance.new("Frame")
M.Size=UDim2.new(0,320,0,430)
M.Position=UDim2.new(0,15,0,60)
M.BackgroundColor3=Color3.fromRGB(15,15,18)
M.BorderSizePixel=0
M.Active=true
M.Draggable=true
M.ClipsDescendants=true
M.Parent=SG
Instance.new("UICorner",M).CornerRadius=UDim.new(0,12)
local MS=Instance.new("UIStroke",M)
MS.Color=Color3.fromRGB(200,30,30)
MS.Thickness=1.5
MS.Transparency=0.3
local H=Instance.new("Frame",M)
H.Size=UDim2.new(1,0,0,60)
H.BackgroundColor3=Color3.fromRGB(25,8,8)
H.BorderSizePixel=0
Instance.new("UICorner",H).CornerRadius=UDim.new(0,12)
local LG=Instance.new("TextLabel",H)
LG.Size=UDim2.new(1,-80,1,0)
LG.Position=UDim2.new(0,12,0,0)
LG.BackgroundTransparency=1
LG.Text="🐉 ANHPHUC"
LG.Font=Enum.Font.GothamBlack
LG.TextSize=22
LG.TextColor3=Color3.fromRGB(255,60,60)
LG.TextXAlignment=Enum.TextXAlignment.Left
local SL=Instance.new("TextLabel",H)
SL.Size=UDim2.new(1,-80,0,16)
SL.Position=UDim2.new(0,14,0,36)
SL.BackgroundTransparency=1
SL.Text="AUTO FARM V1 • @SGCodexs"
SL.Font=Enum.Font.Gotham
SL.TextSize=10
SL.TextColor3=Color3.fromRGB(180,180,180)
SL.TextXAlignment=Enum.TextXAlignment.Left
local MB=Instance.new("TextButton",H)
MB.Size=UDim2.new(0,28,0,28)
MB.Position=UDim2.new(1,-64,0,16)
MB.BackgroundColor3=Color3.fromRGB(60,20,20)
MB.Text="—"
MB.TextColor3=Color3.fromRGB(255,100,100)
MB.Font=Enum.Font.GothamBold
MB.TextSize=16
Instance.new("UICorner",MB).CornerRadius=UDim.new(0,6)
local CB=Instance.new("TextButton",H)
CB.Size=UDim2.new(0,28,0,28)
CB.Position=UDim2.new(1,-32,0,16)
CB.BackgroundColor3=Color3.fromRGB(120,20,20)
CB.Text="✕"
CB.TextColor3=Color3.fromRGB(255,255,255)
CB.Font=Enum.Font.GothamBold
CB.TextSize=14
Instance.new("UICorner",CB).CornerRadius=UDim.new(0,6)
local TB=Instance.new("Frame",M)
TB.Size=UDim2.new(1,-16,0,34)
TB.Position=UDim2.new(0,8,0,66)
TB.BackgroundColor3=Color3.fromRGB(20,20,24)
TB.BorderSizePixel=0
Instance.new("UICorner",TB).CornerRadius=UDim.new(0,8)
local TL=Instance.new("UIListLayout",TB)
TL.FillDirection=Enum.FillDirection.Horizontal
TL.Padding=UDim.new(0,4)
TL.HorizontalAlignment=Enum.HorizontalAlignment.Center
TL.VerticalAlignment=Enum.VerticalAlignment.Center
local CT=Instance.new("Frame",M)
CT.Size=UDim2.new(1,-16,1,-150)
CT.Position=UDim2.new(0,8,0,106)
CT.BackgroundColor3=Color3.fromRGB(12,12,15)
CT.BorderSizePixel=0
CT.ClipsDescendants=true
Instance.new("UICorner",CT).CornerRadius=UDim.new(0,8)
local SB=Instance.new("Frame",M)
SB.Size=UDim2.new(1,-16,0,30)
SB.Position=UDim2.new(0,8,1,-38)
SB.BackgroundColor3=Color3.fromRGB(20,8,8)
SB.BorderSizePixel=0
Instance.new("UICorner",SB).CornerRadius=UDim.new(0,6)
local ST=Instance.new("TextLabel",SB)
ST.Size=UDim2.new(1,-12,1,0)
ST.Position=UDim2.new(0,6,0,0)
ST.BackgroundTransparency=1
ST.Text="● SẴN SÀNG • ANHPHUC V1"
ST.Font=Enum.Font.GothamMedium
ST.TextSize=11
ST.TextColor3=Color3.fromRGB(120,255,120)
ST.TextXAlignment=Enum.TextXAlignment.Left
local function st(msg,err)
    ST.Text="● "..msg
    ST.TextColor3=err and Color3.fromRGB(255,80,80) or Color3.fromRGB(120,255,120)
end
local T={}
local TBs={}
local TD={{name="FARM",icon="⚔️"},{name="QUEST",icon="📜"},{name="LEVEL",icon="📈"},{name="MOVE",icon="🏃"},{name="PLAYER",icon="👤"},{name="SET",icon="⚙️"}}
for _,d in ipairs(TD) do
    local pg=Instance.new("ScrollingFrame",CT)
    pg.Size=UDim2.new(1,0,1,0)
    pg.BackgroundTransparency=1
    pg.BorderSizePixel=0
    pg.ScrollBarThickness=3
    pg.ScrollBarImageColor3=Color3.fromRGB(200,30,30)
    pg.Visible=false
    pg.AutomaticCanvasSize=Enum.AutomaticSize.Y
    local ly=Instance.new("UIListLayout",pg)
    ly.Padding=UDim.new(0,6)
    local pd=Instance.new("UIPadding",pg)
    pd.PaddingTop=UDim.new(0,8)
    pd.PaddingLeft=UDim.new(0,8)
    pd.PaddingRight=UDim.new(0,8)
    pd.PaddingBottom=UDim.new(0,8)
    T[d.name]=pg
    local b=Instance.new("TextButton",TB)
    b.Size=UDim2.new(0,48,0,28)
    b.BackgroundColor3=Color3.fromRGB(30,30,34)
    b.Text=d.icon
    b.Font=Enum.Font.GothamBold
    b.TextSize=14
    b.TextColor3=Color3.fromRGB(200,200,200)
    b.AutoButtonColor=false
    Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
    b.MouseButton1Click:Connect(function()
        for _,p in pairs(T) do p.Visible=false end
        for _,x in pairs(TBs) do x.BackgroundColor3=Color3.fromRGB(30,30,34) x.TextColor3=Color3.fromRGB(200,200,200) end
        pg.Visible=true
        b.BackgroundColor3=Color3.fromRGB(200,30,30)
        b.TextColor3=Color3.fromRGB(255,255,255)
        st("TAB: "..d.name)
    end)
    table.insert(TBs,b)
end
T["FARM"].Visible=true
TBs[1].BackgroundColor3=Color3.fromRGB(200,30,30)
TBs[1].TextColor3=Color3.fromRGB(255,255,255)
local function tg(p,l,k,cb)
    local r=Instance.new("Frame",p)
    r.Size=UDim2.new(1,0,0,36)
    r.BackgroundColor3=Color3.fromRGB(22,22,26)
    r.BorderSizePixel=0
    Instance.new("UICorner",r).CornerRadius=UDim.new(0,6)
    local lb=Instance.new("TextLabel",r)
    lb.Size=UDim2.new(1,-70,1,0)
    lb.Position=UDim2.new(0,10,0,0)
    lb.BackgroundTransparency=1
    lb.Text=l
    lb.Font=Enum.Font.GothamMedium
    lb.TextSize=13
    lb.TextColor3=Color3.fromRGB(230,230,230)
    lb.TextXAlignment=Enum.TextXAlignment.Left
    local t=Instance.new("TextButton",r)
    t.Size=UDim2.new(0,50,0,26)
    t.Position=UDim2.new(1,-58,0,5)
    t.Font=Enum.Font.GothamBold
    t.TextSize=11
    t.AutoButtonColor=false
    Instance.new("UICorner",t).CornerRadius=UDim.new(0,13)
    local s=C[k] or false
    local function ap()
        if s then t.BackgroundColor3=Color3.fromRGB(30,140,60) t.Text="ON" t.TextColor3=Color3.fromRGB(255,255,255)
        else t.BackgroundColor3=Color3.fromRGB(60,20,20) t.Text="OFF" t.TextColor3=Color3.fromRGB(255,120,120) end
        C[k]=s
        if cb then cb(s) end
        sv()
    end
    ap()
    t.MouseButton1Click:Connect(function() s=not s ap() end)
    return r
end
local function sd(p,l,k,mn,mx,cb)
    local r=Instance.new("Frame",p)
    r.Size=UDim2.new(1,0,0,52)
    r.BackgroundColor3=Color3.fromRGB(22,22,26)
    r.BorderSizePixel=0
    Instance.new("UICorner",r).CornerRadius=UDim.new(0,6)
    local lb=Instance.new("TextLabel",r)
    lb.Size=UDim2.new(1,-20,0,22)
    lb.Position=UDim2.new(0,10,0,4)
    lb.BackgroundTransparency=1
    lb.Text=l..": "..tostring(C[k] or mn)
    lb.Font=Enum.Font.GothamMedium
    lb.TextSize=12
    lb.TextColor3=Color3.fromRGB(230,230,230)
    lb.TextXAlignment=Enum.TextXAlignment.Left
    local br=Instance.new("Frame",r)
    br.Size=UDim2.new(1,-20,0,6)
    br.Position=UDim2.new(0,10,0,34)
    br.BackgroundColor3=Color3.fromRGB(50,50,55)
    br.BorderSizePixel=0
    Instance.new("UICorner",br).CornerRadius=UDim.new(0,3)
    local fl=Instance.new("Frame",br)
    fl.Size=UDim2.new(0.5,0,1,0)
    fl.BackgroundColor3=Color3.fromRGB(220,40,40)
    fl.BorderSizePixel=0
    Instance.new("UICorner",fl).CornerRadius=UDim.new(0,3)
    local dg=false
    local function up(x)
        local rl=math.clamp((x-br.AbsolutePosition.X)/br.AbsoluteSize.X,0,1)
        local v=math.floor(mn+(mx-mn)*rl+0.5)
        fl.Size=UDim2.new(rl,0,1,0)
        lb.Text=l..": "..tostring(v)
        C[k]=v
        if cb then cb(v) end
        sv()
    end
    br.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg=true up(i.Position.X) end end)
    br.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dg=false end end)
    UIS.InputChanged:Connect(function(i) if dg and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then up(i.Position.X) end end)
    return r
end
local function inf(p,l,g)
    local r=Instance.new("Frame",p)
    r.Size=UDim2.new(1,0,0,30)
    r.BackgroundColor3=Color3.fromRGB(22,22,26)
    r.BorderSizePixel=0
    Instance.new("UICorner",r).CornerRadius=UDim.new(0,6)
    local lb=Instance.new("TextLabel",r)
    lb.Size=UDim2.new(1,-20,1,0)
    lb.Position=UDim2.new(0,10,0,0)
    lb.BackgroundTransparency=1
    lb.Text=l
    lb.Font=Enum.Font.GothamMedium
    lb.TextSize=12
    lb.TextColor3=Color3.fromRGB(200,200,200)
    lb.TextXAlignment=Enum.TextXAlignment.Left
    task.spawn(function()
        while r.Parent do
            pcall(function() lb.Text=l..": "..tostring(g()) end)
            task.wait(0.5)
        end
    end)
    return r
end
tg(T["FARM"],"Bật Auto Farm","AutoFarm",function(v) st(v and "Auto Farm: BẬT" or "Auto Farm: TẮT") end)
tg(T["FARM"],"Chống kẹt","AntiStuck",nil)
sd(T["FARM"],"Bán kính farm","FarmRange",30,300)
inf(T["FARM"],"Trạng thái",function() return C.AutoFarm and "Đang farm" or "Nghỉ" end)
tg(T["QUEST"],"Bật Auto Quest","AutoQuest",nil)
tg(T["QUEST"],"Tự chuyển quest theo level","AutoQuestLevel",nil)
inf(T["QUEST"],"Quest hiện tại",function() return _G.ANHPHUC_CurrentQuest or "Chưa nhận" end)
tg(T["LEVEL"],"Bật Auto Level","AutoLevel",nil)
tg(T["LEVEL"],"Tự đổi khu vực","AutoZone",nil)
inf(T["LEVEL"],"Level",function() return _G.ANHPHUC_Level or "?" end)
inf(T["LEVEL"],"EXP",function() return _G.ANHPHUC_Exp or "?" end)
tg(T["MOVE"],"Bật Movement","Movement",nil)
sd(T["MOVE"],"WalkSpeed","WalkSpeed",16,200,function(v) if LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") then LP.Character.Humanoid.WalkSpeed=v end end)
inf(T["PLAYER"],"Tên",function() return LP.Name end)
inf(T["PLAYER"],"Level",function() return _G.ANHPHUC_Level or "?" end)
inf(T["PLAYER"],"EXP",function() return _G.ANHPHUC_Exp or "?" end)
inf(T["PLAYER"],"HP",function() local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid") return h and (math.floor(h.Health).."/"..math.floor(h.MaxHealth)) or "?" end)
inf(T["PLAYER"],"Vị trí",function() local r=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if r then return string.format("%.0f, %.0f, %.0f",r.Position.X,r.Position.Y,r.Position.Z) end return "?" end)
local hb=Instance.new("TextButton",T["SET"])
hb.Size=UDim2.new(1,0,0,36)
hb.BackgroundColor3=Color3.fromRGB(80,20,20)
hb.Text="ẨN GIAO DIỆN"
hb.Font=Enum.Font.GothamBold
hb.TextSize=13
hb.TextColor3=Color3.fromRGB(255,255,255)
Instance.new("UICorner",hb).CornerRadius=UDim.new(0,6)
local rb=Instance.new("TextButton",T["SET"])
rb.Size=UDim2.new(1,0,0,36)
rb.BackgroundColor3=Color3.fromRGB(40,40,45)
rb.Text="RESET GIAO DIỆN"
rb.Font=Enum.Font.GothamBold
rb.TextSize=13
rb.TextColor3=Color3.fromRGB(255,255,255)
Instance.new("UICorner",rb).CornerRadius=UDim.new(0,6)
local sb=Instance.new("TextButton",T["SET"])
sb.Size=UDim2.new(1,0,0,36)
sb.BackgroundColor3=Color3.fromRGB(30,120,50)
sb.Text="LƯU THIẾT LẬP"
sb.Font=Enum.Font.GothamBold
sb.TextSize=13
sb.TextColor3=Color3.fromRGB(255,255,255)
Instance.new("UICorner",sb).CornerRadius=UDim.new(0,6)
local mn=false
MB.MouseButton1Click:Connect(function()
    mn=not mn
    M.Visible=not mn
    if mn then
        if not SG:FindFirstChild("ReopenBtn") then
            local re=Instance.new("TextButton",SG)
            re.Name="ReopenBtn"
            re.Size=UDim2.new(0,50,0,50)
            re.Position=UDim2.new(0,20,0.5,-25)
            re.BackgroundColor3=Color3.fromRGB(200,30,30)
            re.Text="🐉"
            re.Font=Enum.Font.GothamBold
            re.TextSize=20
            re.TextColor3=Color3.fromRGB(255,255,255)
            Instance.new("UICorner",re).CornerRadius=UDim.new(0,25)
            re.MouseButton1Click:Connect(function() M.Visible=true mn=false re:Destroy() end)
        end
    elseif SG:FindFirstChild("ReopenBtn") then SG.ReopenBtn:Destroy() end
end)
CB.MouseButton1Click:Connect(function()
    M.Visible=false
    if not SG:FindFirstChild("RestoreBtn") then
        local re=Instance.new("TextButton",SG)
        re.Name="RestoreBtn"
        re.Size=UDim2.new(0,44,0,44)
        re.Position=UDim2.new(0,10,0.5,-22)
        re.BackgroundColor3=Color3.fromRGB(30,30,34)
        re.Text="🐉"
        re.TextSize=20
        re.Font=Enum.Font.GothamBold
        Instance.new("UICorner",re).CornerRadius=UDim.new(0,22)
        re.MouseButton1Click:Connect(function() M.Visible=true re:Destroy() end)
    end
end)
hb.MouseButton1Click:Connect(function() M.Visible=false st("Đã ẩn GUI") end)
rb.MouseButton1Click:Connect(function() M.Position=UDim2.new(0,15,0,60) M.Size=UDim2.new(0,320,0,430) st("Đã reset GUI") end)
sb.MouseButton1Click:Connect(function() sv() st("Đã lưu ✅") end)
local function gM()
    local t={}
    for _,o in ipairs(WS:GetDescendants()) do
        if o:IsA("Model") and o~=LP.Character then
            local h=o:FindFirstChildOfClass("Humanoid")
            if h and h.Health>0 then table.insert(t,o) end
        end
    end
    return t
end
local function gML(m)
    local l=m:GetAttribute("Level") or m:GetAttribute("Lvl") or m:GetAttribute("level")
    return tonumber(l) or 0
end
local function aM(m)
    local r=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    local t=m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Torso") or m:FindFirstChild("UpperTorso")
    if not r or not t then return end
    local d=(r.Position-t.Position).Magnitude
    if d>C.FarmRange then return end
    if d>6 then r.CFrame=r.CFrame+((t.Position-r.Position).Unit*math.min(d-5,8)) end
    pcall(function() local tl=LP.Character:FindFirstChildOfClass("Tool") if tl then tl:Activate() end end)
    pcall(function() VU:Button1Down(Vector2.new(0,0),WS.CurrentCamera.CFrame) task.wait(0.05) VU:Button1Up(Vector2.new(0,0),WS.CurrentCamera.CFrame) end)
end
local function gPL() local l=LP:GetAttribute("Level") or LP:GetAttribute("Lvl") return tonumber(l) or 1 end
local function gPE() local e=LP:GetAttribute("Exp") or LP:GetAttribute("EXP") return tonumber(e) or 0 end
local function gQ()
    for _,g in ipairs(LP.PlayerGui:GetDescendants()) do
        if g:IsA("TextLabel") and (g.Text:lower():find("quest") or g.Text:lower():find("nhiệm vụ")) then return g.Text end
    end
    return nil
end
local function cQ()
    for _,b in ipairs(LP.PlayerGui:GetDescendants()) do
        if b:IsA("TextButton") and (b.Text:lower():find("claim") or b.Text:lower():find("nhận") or b.Text:lower():find("complete")) then
            pcall(function() b:Activate() end)
            break
        end
    end
end
task.spawn(function()
    while task.wait(C.AttackDelay) do
        if C.AutoFarm then
            pcall(function()
                local ms=gM()
                local ml=gPL()
                local b,bd
                for _,m in ipairs(ms) do
                    local l=gML(m)
                    local df=math.abs(l-ml)
                    if df<=15 and (not b or df<bd) then b,bd=m,df end
                end
                if b then aM(b) end
            end)
        end
    end
end)
local lP,sT=nil,0
task.spawn(function()
    while task.wait(1) do
        if C.AntiStuck and LP.Character then
            local r=LP.Character:FindFirstChild("HumanoidRootPart")
            if r then
                if lP and (r.Position-lP).Magnitude<2 then
                    sT=sT+1
                    if sT>=3 then
                        r.CFrame=r.CFrame+Vector3.new(math.random(-8,8),0,math.random(-8,8))
                        sT=0
                        st("Anti-Stuck: di chuyển")
                    end
                else sT=0 end
                lP=r.Position
            end
        end
    end
end)
task.spawn(function()
    while task.wait(1) do
        if C.AutoQuest then
            pcall(function()
                local q=gQ()
                if q then _G.ANHPHUC_CurrentQuest=tostring(q) cQ() end
            end)
        end
    end
end)
task.spawn(function()
    while task.wait(1) do
        if C.AutoLevel then
            pcall(function()
                _G.ANHPHUC_Level=tostring(gPL())
                _G.ANHPHUC_Exp=tostring(gPE())
            end)
        end
        if C.Movement and LP.Character then
            local h=LP.Character:FindFirstChildOfClass("Humanoid")
            if h then h.WalkSpeed=C.WalkSpeed end
        end
    end
end)
st("ANHPHUC V1 đã khởi động ✅")
