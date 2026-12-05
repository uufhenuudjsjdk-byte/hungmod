local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

local lp = Players.LocalPlayer
local guiParent = (gethui and gethui()) or CoreGui or lp:WaitForChild("PlayerGui")

if guiParent:FindFirstChild("HungModGUI") then
    guiParent.HungModGUI:Destroy()
end

local cfg = {
    open = true,
    spdOn = false,
    spd = 36,
    flyOn = false,
    noclip = false,
    esp = false,
    activeTab = "move"
}

local sg = Instance.new("ScreenGui")
sg.Name = "HungModGUI"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.DisplayOrder = 999999
sg.Parent = guiParent

print("GUI Created!")local win = Instance.new("Frame")
win.Size = UDim2.new(0, 300, 0, 250)
win.Position = UDim2.new(0.5, -150, 0.5, -125)
win.BackgroundColor3 = Color3.fromRGB(12, 13, 20)
win.BorderSizePixel = 0
win.Visible = true
win.ZIndex = 10
win.Parent = sg
Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)

local hdr = Instance.new("Frame")
hdr.Size = UDim2.new(1, -16, 0, 34)
hdr.Position = UDim2.new(0, 8, 0, 8)
hdr.BackgroundColor3 = Color3.fromRGB(20, 22, 34)
hdr.BorderSizePixel = 0
hdr.ZIndex = 20
hdr.Parent = win
Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 8)

local hdrTitle = Instance.new("TextLabel")
hdrTitle.Size = UDim2.new(1, 0, 1, 0)
hdrTitle.BackgroundTransparency = 1
hdrTitle.Text = "  Hung Mod"
hdrTitle.TextColor3 = Color3.new(1, 1, 1)
hdrTitle.Font = Enum.Font.GothamBold
hdrTitle.TextSize = 14
hdrTitle.TextXAlignment = Enum.TextXAlignment.Left
hdrTitle.ZIndex = 21
hdrTitle.Parent = hdr

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 22)
closeBtn.Position = UDim2.new(1, -32, 0.5, -11)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 12
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 22
closeBtn.Parent = hdr
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)

closeBtn.MouseButton1Click:Connect(function()
    sg:Destroy()
end)

print("Window Created!")local tabBar = Instance.new("Frame")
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
    
    btn.MouseButton1Click:Connect(function()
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
mkTab(tabBar, 182, "Dinh vi", "esp")

print("Tabs Created!")local function section(parent, y, txt)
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
    track.MouseButton1Click:Connect(function()
        state = not state
        track.BackgroundColor3 = state and Color3.fromRGB(24, 160, 100) or Color3.fromRGB(55, 60, 80)
        knob.Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        cb(state)
    end)
end

section(tabContents["move"], 8, "DI CHUYEN")
mkSwitch(tabContents["move"], 26, "Chay Nhanh", false, function(v) cfg.spdOn = v end)
mkSwitch(tabContents["move"], 60, "Bay (Fly)", false, function(v) cfg.flyOn = v end)

section(tabContents["hack"], 8, "HACK")
mkSwitch(tabContents["hack"], 26, "Xuyen Tuong", false, function(v) cfg.noclip = v end)

section(tabContents["esp"], 8, "HIEN THI")
mkSwitch(tabContents["esp"], 26, "Dinh Vi Nguoi Choi", false, function(v) cfg.esp = v end)

print("Controls Created!")RunService.Heartbeat:Connect(function()
    local c = lp.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    if not h then return end
    
    if cfg.spdOn then
        h.WalkSpeed = cfg.spd
    else
        h.WalkSpeed = 16
    end
    
    if cfg.noclip then
        for _, part in ipairs(c:GetDescendants()) do
            if part:IsA("BasePart") then
                pcall(function() part.CanCollide = false end)
            end
        end
    end
end)

local espFolder = Instance.new("Folder")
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
    espCache[plr] = {box = box}
end

local function removeESP(plr)
    if espCache[plr] then
        espCache[plr].box:Destroy()
        espCache[plr] = nil
    end
end

Players.PlayerAdded:Connect(createESP)
Players.PlayerRemoving:Connect(removeESP)
for _, p in ipairs(Players:GetPlayers()) do createESP(p) end

RunService.RenderStepped:Connect(function()
    local cam = Workspace.CurrentCamera
    if not cam then return end
    
    if not cfg.esp then
        for _, d in pairs(espCache) do d.box.Visible = false end
    else
        for plr, d in pairs(espCache) do
            local ch = plr.Character
            local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
            local hum = ch and ch:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local sp, onScreen = cam:WorldToViewportPoint(hrp.Position)
                if onScreen then
                    d.box.Visible = true
                    d.box.Size = UDim2.new(0, 40, 0, 40)
                    d.box.Position = UDim2.new(0, sp.X - 20, 0, sp.Y - 20)
                else
                    d.box.Visible = false
                end
            else
                d.box.Visible = false
            end
        end
    end
end)

print("✅ Hung Mod Loaded Successfully!")
