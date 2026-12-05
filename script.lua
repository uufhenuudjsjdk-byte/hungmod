local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

local lp = Players.LocalPlayer
local guiParent = (gethui and gethui()) or CoreGui or lp:WaitForChild("PlayerGui")
if guiParent:FindFirstChild("HungModGUI") then guiParent.HungModGUI:Destroy() end

local cfg = {
    open = true,
    spdOn = false, spd = 36,
    flyOn = false, up = false, dn = false,
    noclip = false,
    esp = false,
    itemEsp = false,
    skelEsp = false,
    aimOn = false,
    fovSize = 200,
    godOn = false,
    auraOn = false,
    auraRange = 50,
    aimMode = "hrp",
    activeTab = "move"
}

local activeSliderApply = nil
local activeSliderEnd = nil
local spdBV = nil
local flyBV = nil
local flyPrev = false
local aimTarget = nil

local function onClick(btn, cb)
    btn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            btn:SetAttribute("clickStart", tick())
        end
    end)
    btn.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            local s = btn:GetAttribute("clickStart")
            if s and tick() - s < 0.8 then cb() end
            btn:SetAttribute("clickStart", nil)
        end
    end)
end

local drag = {inp = nil, tgt = nil, sPos = Vector2.zero, uPos = UDim2.new(), cb = nil}
local function makeDrag(btn, tgt, cb)
    btn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            drag.inp = i
            drag.tgt = tgt
            drag.sPos = Vector2.new(i.Position.X, i.Position.Y)
            drag.uPos = tgt.Position
            drag.cb = cb
        end
    end)
end

RunService.RenderStepped:Connect(function()
    if activeSliderApply then
        pcall(function() activeSliderApply(UserInputService:GetMouseLocation().X) end)
    end
end)

UserInputService.InputChanged:Connect(function(i)
    if (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) and drag.inp and drag.tgt and i == drag.inp then
        local d = Vector2.new(i.Position.X, i.Position.Y) - drag.sPos
        drag.tgt.Position = UDim2.new(drag.uPos.X.Scale, drag.uPos.X.Offset + d.X, drag.uPos.Y.Scale, drag.uPos.Y.Offset + d.Y)
    end
end)

UserInputService.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        if activeSliderEnd then activeSliderEnd() end
        if drag.inp and i == drag.inp then
            local f = drag.cb
            drag.inp, drag.tgt, drag.cb = nil, nil, nil
            if f then f() end
        end
    end
end)

local sg = Instance.new("ScreenGui")
sg.Name = "HungModGUI"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.DisplayOrder = 999999
sg.Parent = guiParent

local win = Instance.new("Frame")
win.Size = UDim2.new(0, 380, 0, 300)
win.Position = UDim2.new(0, 60, 0.18, 0)
win.BackgroundColor3 = Color3.fromRGB(12, 13, 20)
win.BorderSizePixel = 0
win.Visible = true
win.ZIndex = 10
win.Parent = sg
Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)

local pad = Instance.new("Frame")
pad.Size = UDim2.new(0, 62, 0, 118)
pad.Position = UDim2.new(1, -80, 0.5, -59)
pad.BackgroundColor3 = Color3.fromRGB(12, 13, 20)
pad.BorderSizePixel = 0
pad.Visible = false
pad.ZIndex = 10
pad.Parent = sg
Instance.new("UICorner", pad).CornerRadius = UDim.new(0, 10)

local logo = Instance.new("TextButton")
logo.Size = UDim2.new(0, 50, 0, 50)
logo.Position = UDim2.new(0, 10, 0.28, 0)
logo.BackgroundColor3 = Color3.fromRGB(12, 13, 20)
logo.Text = "H"
logo.TextColor3 = Color3.new(1, 1, 1)
logo.Font = Enum.Font.GothamBlack
logo.TextSize = 24
logo.AutoButtonColor = false
logo.ZIndex = 50
logo.Parent = sg
Instance.new("UICorner", logo).CornerRadius = UDim.new(1, 0)
makeDrag(logo, logo, function() cfg.open = not cfg.open; win.Visible = cfg.open end)

local hdr = Instance.new("Frame")
hdr.Size = UDim2.new(1, -16, 0, 34)
hdr.Position = UDim2.new(0, 8, 0, 8)
hdr.BackgroundColor3 = Color3.fromRGB(20, 22, 34)
hdr.BorderSizePixel = 0
hdr.ZIndex = 20
hdr.Parent = win
Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 8)

local hdrTitle = Instance.new("TextLabel")
hdrTitle.Size = UDim2.new(1, -70, 1, 0)
hdrTitle.Position = UDim2.new(0, 12, 0, 0)
hdrTitle.BackgroundTransparency = 1
hdrTitle.Text = "  Hung Mod"
hdrTitle.TextColor3 = Color3.new(1, 1, 1)
hdrTitle.Font = Enum.Font.GothamBold
hdrTitle.TextSize = 14
hdrTitle.TextXAlignment = Enum.TextXAlignment.Left
hdrTitle.ZIndex = 21
hdrTitle.Parent = hdr
makeDrag(hdr, win)

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 28, 0, 22)
minBtn.Position = UDim2.new(1, -62, 0.5, -11)
minBtn.BackgroundColor3 = Color3.fromRGB(55, 60, 80)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.AutoButtonColor = false
minBtn.ZIndex = 22
minBtn.Parent = hdr
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)
onClick(minBtn, function() cfg.open = false; win.Visible = false end)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 22)
closeBtn.Position = UDim2.new(1, -30, 0.5, -11)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 22
closeBtn.Parent = hdr
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
onClick(closeBtn, function() sg:Destroy() end)

local tabBar = Instance.new("Frame")
tabBar.Size = UDim2.new(1, -16, 0, 30)
tabBar.Position = UDim2.new(0, 8, 0, 46)
tabBar.BackgroundColor3 = Color3.fromRGB(18, 20, 30)
tabBar.BorderSizePixel = 0
tabBar.ZIndex = 20
tabBar.Parent = win
Instance.new("UICorner", tabBar).CornerRadius = UDim.new(0, 8)

local tabBtns = {}
local tabContents = {}

local function mkTab(parent, x, label, tabId)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 85, 1, -4)
    btn.Position = UDim2.new(0, x, 0, 2)
    btn.BackgroundColor3 = tabId == cfg.activeTab and Color3.fromRGB(30, 34, 50) or Color3.fromRGB(18, 20, 30)
    btn.Text = label
    btn.TextColor3 = tabId == cfg.activeTab and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(140, 150, 170)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.AutoButtonColor = false
    btn.ZIndex = 21
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    tabBtns[tabId] = btn
    
    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -16, 1, -90)
    content.Position = UDim2.new(0, 8, 0, 82)
    content.BackgroundTransparency = 1
    content.Visible = tabId == cfg.activeTab
    content.ZIndex = 20
    content.Parent = win
    tabContents[tabId] = content
    
    onClick(btn, function()
        cfg.activeTab = tabId
        for id, b in pairs(tabBtns) do
            if id == tabId then
                b.BackgroundColor3 = Color3.fromRGB(30, 34, 50)
                b.TextColor3 = Color3.fromRGB(255, 255, 255)
            else
                b.BackgroundColor3 = Color3.fromRGB(18, 20, 30)
                b.TextColor3 = Color3.fromRGB(140, 150, 170)
            end
        end
        for id, c in pairs(tabContents) do
            c.Visible = (id == tabId)
        end
    end)
end

mkTab(tabBar, 4, "Di chuyen", "move")
mkTab(tabBar, 93, "Hack", "hack")
mkTab(tabBar, 182, "Chien dau", "combat")
mkTab(tabBar, 271, "Dinh vi", "esp")

local fovCircle = Instance.new("TextButton")
fovCircle.Size = UDim2.new(0, cfg.fovSize, 0, cfg.fovSize)
fovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
fovCircle.BackgroundTransparency = 0.85
fovCircle.BorderSizePixel = 2
fovCircle.BorderColor3 = Color3.fromRGB(255, 255, 255)
fovCircle.Text = ""
fovCircle.AutoButtonColor = false
fovCircle.Visible = false
fovCircle.ZIndex = 999
fovCircle.Parent = sg
Instance.new("UICorner", fovCircle).CornerRadius = UDim.new(1, 0)local function section(parent, y, txt)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -16, 0, 18)
    l.Position = UDim2.new(0, 8, 0, y)
    l.BackgroundTransparency = 1
    l.Text = txt
    l.TextColor3 = Color3.fromRGB(120, 140, 180)
    l.Font = Enum.Font.GothamBold
    l.TextSize = 11
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.ZIndex = 20
    l.Parent = parent
end

local function mkSwitch(parent, y, label, val, cb)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -16, 0, 30)
    row.Position = UDim2.new(0, 8, 0, y)
    row.BackgroundTransparency = 1
    row.ZIndex = 20
    row.Parent = parent
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 4, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = Color3.new(1, 1, 1)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 20
    lbl.Parent = row
    
    local track = Instance.new("TextButton")
    track.Size = UDim2.new(0, 44, 0, 22)
    track.Position = UDim2.new(1, -44, 0.5, -11)
    track.BackgroundColor3 = val and Color3.fromRGB(24, 160, 100) or Color3.fromRGB(55, 60, 80)
    track.Text = ""
    track.AutoButtonColor = false
    track.ZIndex = 21
    track.Parent = row
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
    
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = val and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.BorderSizePixel = 0
    knob.ZIndex = 22
    knob.Parent = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    
    local state = val
    onClick(track, function()
        state = not state
        track.BackgroundColor3 = state and Color3.fromRGB(24, 160, 100) or Color3.fromRGB(55, 60, 80)
        knob.Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        cb(state)
    end)
end

local function mkSlider(parent, y, label, mn, mx, val, fn)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -80, 0, 16)
    lbl.Position = UDim2.new(0, 8, 0, y)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = Color3.fromRGB(180, 190, 210)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 20
    lbl.Parent = parent
    
    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(0, 60, 0, 16)
    valLbl.Position = UDim2.new(1, -68, 0, y)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(val)
    valLbl.TextColor3 = Color3.fromRGB(0, 210, 255)
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextSize = 11
    valLbl.TextXAlignment = Enum.TextXAlignment.Right
    valLbl.ZIndex = 20
    valLbl.Parent = parent
    
    local hit = Instance.new("TextButton")
    hit.Size = UDim2.new(1, -16, 0, 22)
    hit.Position = UDim2.new(0, 8, 0, y + 16)
    hit.BackgroundTransparency = 1
    hit.Text = ""
    hit.AutoButtonColor = false
    hit.ZIndex = 21
    hit.Parent = parent
    
    local tr = Instance.new("Frame")
    tr.Size = UDim2.new(1, 0, 0, 8)
    tr.Position = UDim2.new(0, 0, 0.5, -4)
    tr.BackgroundColor3 = Color3.fromRGB(35, 40, 60)
    tr.BorderSizePixel = 0
    tr.ZIndex = 21
    tr.Parent = hit
    Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)
    
    local fl = Instance.new("Frame")
    fl.Size = UDim2.new((val - mn) / (mx - mn), 0, 1, 0)
    fl.BackgroundColor3 = Color3.fromRGB(0, 210, 255)
    fl.BorderSizePixel = 0
    fl.ZIndex = 22
    fl.Parent = tr
    Instance.new("UICorner", fl).CornerRadius = UDim.new(1, 0)
    
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new((val - mn) / (mx - mn), 0, 0.5, 0)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.BorderSizePixel = 0
    knob.ZIndex = 23
    knob.Parent = tr
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    
    local function setX(x)
        local r = math.clamp((x - tr.AbsolutePosition.X) / math.max(tr.AbsoluteSize.X, 1), 0, 1)
        local v = math.floor(mn + (mx - mn) * r + 0.5)
        local norm = (v - mn) / math.max(mx - mn, 1)
        fl.Size = UDim2.new(norm, 0, 1, 0)
        knob.Position = UDim2.new(norm, 0, 0.5, 0)
        valLbl.Text = tostring(v)
        fn(v)
    end
    
    hit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            activeSliderApply = setX
            activeSliderEnd = function() activeSliderApply = nil; activeSliderEnd = nil end
            setX(i.Position.X)
        end
    end)
end

local function mkToggle(parent, y, label, opts, default, cb)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -16, 0, 30)
    row.Position = UDim2.new(0, 8, 0, y)
    row.BackgroundTransparency = 1
    row.ZIndex = 20
    row.Parent = parent
    
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -140, 1, 0)
    lbl.Position = UDim2.new(0, 4, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = Color3.new(1, 1, 1)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 20
    lbl.Parent = row
    
    local state = default
    local btns = {}
    for i, opt in ipairs(opts) do
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(0, 60, 1, -6)
        b.Position = UDim2.new(1, -140 + (i - 1) * 62, 0, 3)
        b.BackgroundColor3 = state == opt and Color3.fromRGB(24, 160, 100) or Color3.fromRGB(55, 60, 80)
        b.Text = opt
        b.TextColor3 = Color3.new(1, 1, 1)
        b.Font = Enum.Font.GothamBold
        b.TextSize = 10
        b.AutoButtonColor = false
        b.ZIndex = 21
        b.Parent = row
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
        btns[opt] = b
        onClick(b, function()
            state = opt
            for k, v in pairs(btns) do
                v.BackgroundColor3 = k == state and Color3.fromRGB(24, 160, 100) or Color3.fromRGB(55, 60, 80)
            end
            cb(state)
        end)
    end
end

section(tabContents["move"], 8, "DI CHUYEN")
mkSwitch(tabContents["move"], 26, "Chay Nhanh", false, function(v) cfg.spdOn = v end)
mkSlider(tabContents["move"], 60, "Toc do", 16, 150, cfg.spd, function(v) cfg.spd = v end)
mkSwitch(tabContents["move"], 102, "Bay (Fly)", false, function(v) cfg.flyOn = v; pad.Visible = v; if not v then cfg.up = false; cfg.dn = false end end)

section(tabContents["hack"], 8, "HACK")
mkSwitch(tabContents["hack"], 26, "Xuyen Tuong", false, function(v) cfg.noclip = v end)
mkSwitch(tabContents["hack"], 60, "God Mode", false, function(v) cfg.godOn = v end)

section(tabContents["combat"], 8, "CHIEN DAU")
mkSwitch(tabContents["combat"], 26, "Aimbot", false, function(v) cfg.aimOn = v; fovCircle.Visible = v end)
mkSlider(tabContents["combat"], 60, "Vong FOV", 100, 500, cfg.fovSize, function(v) cfg.fovSize = v; fovCircle.Size = UDim2.new(0, v, 0, v) end)
mkToggle(tabContents["combat"], 94, "Aim vao", {"Dau", "Nguoi"}, cfg.aimMode == "head" and "Dau" or "Nguoi", function(v) cfg.aimMode = v == "Dau" and "head" or "hrp" end)
mkSwitch(tabContents["combat"], 124, "Kill Aura", false, function(v) cfg.auraOn = v end)
mkSlider(tabContents["combat"], 154, "Khoang cach", 10, 100, cfg.auraRange, function(v) cfg.auraRange = v end)

section(tabContents["esp"], 8, "HIEN THI")
mkSwitch(tabContents["esp"], 26, "Dinh Vi Nguoi Choi", false, function(v) cfg.esp = v end)
mkSwitch(tabContents["esp"], 60, "Dinh Vi Vat Pham", false, function(v) cfg.itemEsp = v end)
mkSwitch(tabContents["esp"], 94, "Khung Xuong ESP", false, function(v) cfg.skelEsp = v end)

local sign = Instance.new("TextLabel")
sign.Size = UDim2.new(0, 80, 0, 16)
sign.Position = UDim2.new(1, -88, 1, -20)
sign.BackgroundTransparency = 1
sign.Text = "Q.Hung"
sign.TextColor3 = Color3.fromRGB(90, 100, 120)
sign.Font = Enum.Font.GothamBold
sign.TextSize = 11
sign.TextXAlignment = Enum.TextXAlignment.Right
sign.ZIndex = 20
sign.Parent = win

local upB = Instance.new("TextButton")
upB.Size = UDim2.new(1, -10, 0, 50)
upB.Position = UDim2.new(0, 5, 0, 5)
upB.BackgroundColor3 = Color3.fromRGB(22, 36, 52)
upB.Text = "LEN"
upB.TextColor3 = Color3.new(1, 1, 1)
upB.Font = Enum.Font.GothamBold
upB.TextSize = 12
upB.AutoButtonColor = false
upB.ZIndex = 20
upB.Parent = pad
Instance.new("UICorner", upB).CornerRadius = UDim.new(0, 8)

local dnB = Instance.new("TextButton")
dnB.Size = UDim2.new(1, -10, 0, 50)
dnB.Position = UDim2.new(0, 5, 1, -55)
dnB.BackgroundColor3 = Color3.fromRGB(44, 22, 36)
dnB.Text = "XUONG"
dnB.TextColor3 = Color3.new(1, 1, 1)
dnB.Font = Enum.Font.GothamBold
dnB.TextSize = 11
dnB.AutoButtonColor = false
dnB.ZIndex = 20
dnB.Parent = pad
Instance.new("UICorner", dnB).CornerRadius = UDim.new(0, 8)

local function hold(b, k)
    b.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then cfg[k] = true end
    end)
    b.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then cfg[k] = false end
    end)
end
hold(upB, "up")
hold(dnB, "dn")local espFolder = Instance.new("Folder")
espFolder.Name = "HungESP"
espFolder.Parent = sg
local espCache = {}

local function createESP(plr)
    if plr == lp or espCache[plr] then return end
    local box = Instance.new("Frame")
    box.BackgroundTransparency = 1
    box.BorderSizePixel = 2
    box.BorderColor3 = Color3.fromRGB(255, 255, 255)
    box.Visible = false
    box.Parent = espFolder
    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(0, 120, 0, 14)
    name.BackgroundTransparency = 1
    name.Text = plr.Name
    name.TextColor3 = Color3.fromRGB(255, 255, 255)
    name.TextStrokeTransparency = 0
    name.Font = Enum.Font.GothamBold
    name.TextSize = 11
    name.Parent = box
    espCache[plr] = {box = box, name = name}
end

local function removeESP(plr)
    if espCache[plr] then espCache[plr].box:Destroy(); espCache[plr] = nil end
end

Players.PlayerAdded:Connect(createESP)
Players.PlayerRemoving:Connect(removeESP)
for _, p in ipairs(Players:GetPlayers()) do createESP(p) end

local itemEspFolder = Instance.new("Folder")
itemEspFolder.Name = "HungItemESP"
itemEspFolder.Parent = sg
local itemEspCache = {}

local function isItem(part)
    if not part:IsA("BasePart") and not part:IsA("Model") then return false end
    local n = part.Name:lower()
    local itemKeywords = {"item", "pickup", "collect", "loot", "fruit", "berry", "apple", "banana", "cherry", "grape", "lemon", "melon", "pineapple", "strawberry", "bomb", "chest", "treasure", "coin", "gem", "crystal", "potion", "food", "weapon", "sword", "gun", "ammo"}
    for _, keyword in ipairs(itemKeywords) do if n:find(keyword) then return true end end
    if part:GetAttribute("Item") or part:GetAttribute("Pickup") or part:GetAttribute("Collectible") or part:GetAttribute("Fruit") then return true end
    local p = part.Parent
    if p then
        local pn = p.Name:lower()
        for _, keyword in ipairs(itemKeywords) do if pn:find(keyword) then return true end end
    end
    if part:FindFirstChildOfClass("ProximityPrompt") or part:FindFirstChildOfClass("ClickDetector") then return true end
    return false
end

local function createItemESP(item)
    if itemEspCache[item] then return end
    local box = Instance.new("Frame")
    box.BackgroundTransparency = 1
    box.BorderSizePixel = 2
    box.BorderColor3 = Color3.fromRGB(255, 255, 255)
    box.Visible = false
    box.Parent = itemEspFolder
    local name = Instance.new("TextLabel")
    name.Size = UDim2.new(0, 100, 0, 14)
    name.BackgroundTransparency = 1
    name.Text = item.Name
    name.TextColor3 = Color3.fromRGB(255, 255, 255)
    name.TextStrokeTransparency = 0
    name.Font = Enum.Font.GothamBold
    name.TextSize = 10
    name.Parent = box
    itemEspCache[item] = {box = box, name = name}
end

local function removeItemESP(item)
    if itemEspCache[item] then itemEspCache[item].box:Destroy(); itemEspCache[item] = nil end
end

local function scanItems()
    for _, item in ipairs(Workspace:GetDescendants()) do
        if isItem(item) then createItemESP(item) end
    end
end

Workspace.DescendantAdded:Connect(function(desc)
    if isItem(desc) then task.wait(0.1); createItemESP(desc) end
end)
Workspace.DescendantRemoving:Connect(function(desc)
    if itemEspCache[desc] then removeItemESP(desc) end
end)
scanItems()

local skelFolder = Instance.new("Folder")
skelFolder.Name = "HungSkel"
skelFolder.Parent = sg
local skelCache = {}

local function createSkel(plr)
    if plr == lp or skelCache[plr] then return end
    local skel = {}
    local pairs_ = {{"head", "torso"}, {"torso", "lArm"}, {"torso", "rArm"}, {"torso", "lLeg"}, {"torso", "rLeg"}}
    for _, pr in ipairs(pairs_) do
        local line = Instance.new("Frame")
        line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        line.BorderSizePixel = 0
        line.Visible = false
        line.ZIndex = 100
        line.Parent = skelFolder
        skel[pr[1] .. "_" .. pr[2]] = line
    end
    skelCache[plr] = skel
end

local function removeSkel(plr)
    if skelCache[plr] then
        for _, ln in pairs(skelCache[plr]) do ln:Destroy() end
        skelCache[plr] = nil
    end
end

Players.PlayerAdded:Connect(createSkel)
Players.PlayerRemoving:Connect(removeSkel)
for _, p in ipairs(Players:GetPlayers()) do createSkel(p) end

local function getPart(ch, names)
    for _, n in ipairs(names) do
        local p = ch:FindFirstChild(n)
        if p then return p end
    end
    return nil
end

local function drawLine(line, p1, p2, cam)
    local s1, v1 = cam:WorldToViewportPoint(p1)
    local s2, v2 = cam:WorldToViewportPoint(p2)
    if not (v1 and v2) then line.Visible = false; return end
    local dx, dy = s2.X - s1.X, s2.Y - s1.Y
    local dist = math.sqrt(dx * dx + dy * dy)
    if dist < 1 then line.Visible = false; return end
    line.Visible = true
    line.Size = UDim2.new(0, dist, 0, 2)
    line.Position = UDim2.new(0, (s1.X + s2.X) / 2 - dist / 2, 0, (s1.Y + s2.Y) / 2 - 1)
    line.Rotation = math.deg(math.atan2(dy, dx))
end

local function enableFly(r)
    if flyBV then flyBV:Destroy() end
    flyBV = Instance.new("BodyVelocity")
    flyBV.Name = "HungFlyBV"
    flyBV.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    flyBV.Velocity = Vector3.zero
    flyBV.P = 10000
    flyBV.Parent = r
end

local function disableFly()
    if flyBV then flyBV:Destroy(); flyBV = nil end
endRunService.Heartbeat:Connect(function(dt)
    local c = lp.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    local r = c and (c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart)
    if not h or not r then return end
    
    if cfg.flyOn and not flyPrev then enableFly(r) elseif not cfg.flyOn and flyPrev then disableFly() end
    flyPrev = cfg.flyOn
    
    local vSpd = cfg.spdOn and cfg.spd or 16
    h.WalkSpeed = vSpd
    
    if cfg.godOn then
        pcall(function()
            if not c:FindFirstChild("ForceField") then
                Instance.new("ForceField").Parent = c
            end
            h.Health = h.MaxHealth
        end)
    end
    
    if cfg.spdOn and not cfg.flyOn then
        if not spdBV or not spdBV.Parent then
            spdBV = Instance.new("BodyVelocity")
            spdBV.MaxForce = Vector3.new(math.huge, 0, math.huge)
            spdBV.P = 10000
            spdBV.Parent = r
        end
        local md = h.MoveDirection
        spdBV.Velocity = md.Magnitude > 0.001 and (md.Unit * vSpd) or Vector3.zero
    elseif spdBV then
        spdBV:Destroy(); spdBV = nil
    end
    
    if cfg.flyOn and flyBV and flyBV.Parent then
        local md = h.MoveDirection
        local flat = Vector3.new(md.X, 0, md.Z)
        local hv = flat.Magnitude > 0.001 and (flat.Unit * vSpd) or Vector3.zero
        local vv = (cfg.up and vSpd or 0) - (cfg.dn and vSpd or 0)
        flyBV.Velocity = Vector3.new(hv.X, vv, hv.Z)
    end
    
    if cfg.auraOn then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= lp and p.Character then
                local eh = p.Character:FindFirstChildOfClass("Humanoid")
                local er = p.Character:FindFirstChild("HumanoidRootPart")
                if eh and er and eh.Health > 0 and (er.Position - r.Position).Magnitude <= cfg.auraRange then
                    pcall(function() eh.Health = 0 end)
                end
            end
        end
    end
    
    if cfg.noclip then
        for _, part in ipairs(c:GetDescendants()) do
            if part:IsA("BasePart") then
                pcall(function() part.CanCollide = false end)
            end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    local cam = Workspace.CurrentCamera
    if not cam then return end
    
    if cfg.aimOn and fovCircle.Visible then
        local c = lp.Character
        local r = c and c:FindFirstChild("HumanoidRootPart")
        if r then
            local cc = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
            local rad = cfg.fovSize / 2
            if aimTarget and aimTarget.Parent then
                local eh = aimTarget.Parent:FindFirstChildOfClass("Humanoid")
                local er = aimTarget
                if eh and er and eh.Health > 0 then
                    local sp, vis = cam:WorldToViewportPoint(er.Position)
                    local d = (Vector2.new(sp.X, sp.Y) - cc).Magnitude
                    if vis and d <= rad then
                        pcall(function() cam.CFrame = CFrame.new(cam.CFrame.Position, er.Position) end)
                    else
                        aimTarget = nil
                    end
                else
                    aimTarget = nil
                end
            else
                aimTarget = nil
                local best, bestD = nil, rad
                for _, p in ipairs(Players:GetPlayers()) do
                    if p ~= lp and p.Character then
                        local ch = p.Character
                        local eh = ch:FindFirstChildOfClass("Humanoid")
                        local targetPart = cfg.aimMode == "head" and getPart(ch, {"Head"}) or ch:FindFirstChild("HumanoidRootPart")
                        if eh and targetPart and eh.Health > 0 then
                            local sp, vis = cam:WorldToViewportPoint(targetPart.Position)
                            if vis then
                                local d = (Vector2.new(sp.X, sp.Y) - cc).Magnitude
                                if d < bestD then bestD = d; best = targetPart end
                            end
                        end
                    end
                end
                aimTarget = best
                if best then pcall(function() cam.CFrame = CFrame.new(cam.CFrame.Position, best.Position) end) end
            end
        end
    else
        aimTarget = nil
    end
    
    if not cfg.esp then
        for _, d in pairs(espCache) do d.box.Visible = false end
    else
        for plr, d in pairs(espCache) do
            local ch = plr.Character
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local sp, onScreen = cam:WorldToViewportPoint(hrp.Position + Vector3.new(0, 3, 0))
                if onScreen then
                    d.box.Visible = true
                    d.box.Size = UDim2.new(0, 40, 0, 40)
                    d.box.Position = UDim2.new(0, sp.X - 20, 0, sp.Y - 20)
                    d.name.Position = UDim2.new(0, -40, 0, -16)
                else
                    d.box.Visible = false
                end
            else
                d.box.Visible = false
            end
        end
    end
    
    if not cfg.itemEsp then
        for _, d in pairs(itemEspCache) do d.box.Visible = false end
    else
        for item, d in pairs(itemEspCache) do
            local pos = item:IsA("BasePart") and item.Position or (item:IsA("Model") and item.PrimaryPart and item.PrimaryPart.Position)
            if pos then
                local sp, onScreen = cam:WorldToViewportPoint(pos)
                if onScreen then
                    d.box.Visible = true
                    d.box.Size = UDim2.new(0, 30, 0, 30)
                    d.box.Position = UDim2.new(0, sp.X - 15, 0, sp.Y - 15)
                    d.name.Position = UDim2.new(0, -35, 0, -14)
                else
                    d.box.Visible = false
                end
            else
                d.box.Visible = false
            end
        end
    end
    
    if not cfg.skelEsp then
        for _, sk in pairs(skelCache) do
            for _, ln in pairs(sk) do ln.Visible = false end
        end
    else
        for plr, sk in pairs(skelCache) do
            local ch = plr.Character
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if ch and hum and hum.Health > 0 then
                local head = getPart(ch, {"Head"})
                local torso = getPart(ch, {"UpperTorso", "Torso", "HumanoidRootPart"})
                local lArm = getPart(ch, {"LeftUpperArm", "Left Arm"})
                local rArm = getPart(ch, {"RightUpperArm", "Right Arm"})
                local lLeg = getPart(ch, {"LeftUpperLeg", "Left Leg"})
                local rLeg = getPart(ch, {"RightUpperLeg", "Right Leg"})
                if head and torso then drawLine(sk.head_torso, head.Position, torso.Position, cam) else if sk.head_torso then sk.head_torso.Visible = false end end
                if torso and lArm then drawLine(sk.torso_lArm, torso.Position, lArm.Position, cam) else if sk.torso_lArm then sk.torso_lArm.Visible = false end end
                if torso and rArm then drawLine(sk.torso_rArm, torso.Position, rArm.Position, cam) else if sk.torso_rArm then sk.torso_rArm.Visible = false end end
                if torso and lLeg then drawLine(sk.torso_lLeg, torso.Position, lLeg.Position, cam) else if sk.torso_lLeg then sk.torso_lLeg.Visible = false end end
                if torso and rLeg then drawLine(sk.torso_rLeg, torso.Position, rLeg.Position, cam) else if sk.torso_rLeg then sk.torso_rLeg.Visible = false end end
            else
                for _, ln in pairs(sk) do ln.Visible = false end
            end
        end
    end
end)

print("Hung Mod Loaded!")
