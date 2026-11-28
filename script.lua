local Players, RunService, UserInputService, CoreGui, Workspace = game:GetService("Players"), game:GetService("RunService"), game:GetService("UserInputService"), game:GetService("CoreGui"), game:GetService("Workspace")
local lp = Players.LocalPlayer
local guiParent = (gethui and gethui()) or CoreGui or lp:WaitForChild("PlayerGui")
if guiParent:FindFirstChild("HungModGUI") then guiParent.HungModGUI:Destroy() end
local cfg = {open=true, spdOn=false, spd=36, flyOn=false, up=false, dn=false, noclip=false, esp=false, itemEsp=false}
local activeSliderApply, activeSliderEnd = nil, nil
local RAINBOW_COLORS = {Color3.fromRGB(255,40,40),Color3.fromRGB(255,140,0),Color3.fromRGB(255,235,0),Color3.fromRGB(60,255,120),Color3.fromRGB(0,190,255),Color3.fromRGB(90,60,255),Color3.fromRGB(200,40,255),Color3.fromRGB(255,40,140)}
local rainbowWrappers = {}
local function makeRainbowBorder(obj, thickness, cornerRadius)
    thickness = thickness or 2
    local wrap = Instance.new("Frame"); wrap.Name = "RB_"..obj.Name; wrap.BackgroundTransparency = 1; wrap.BorderSizePixel = 0
    wrap.Size = UDim2.new(obj.Size.X.Scale, obj.Size.X.Offset + thickness*2, obj.Size.Y.Scale, obj.Size.Y.Offset + thickness*2)
    wrap.Position = UDim2.new(obj.Position.X.Scale, obj.Position.X.Offset - thickness, obj.Position.Y.Scale, obj.Position.Y.Offset - thickness)
    wrap.ZIndex = math.max(0, obj.ZIndex - 1)
    Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, (cornerRadius or 10) + thickness)
    local function createSide(size, pos, rot, c1, c2)
        local f = Instance.new("Frame"); f.Size = size; f.Position = pos or UDim2.new(); f.BackgroundColor3 = Color3.new(1,1,1); f.BorderSizePixel = 0; f.ZIndex = wrap.ZIndex; f.Parent = wrap
        Instance.new("UICorner", f).CornerRadius = UDim.new(0, thickness/2)
        local g = Instance.new("UIGradient"); g.Color = ColorSequence.new(c1, c2); if rot then g.Rotation = rot end; g.Parent = f
        return g
    end
    local t, b, l, r = createSide(UDim2.new(1,0,0,thickness), nil, nil, RAINBOW_COLORS[1], RAINBOW_COLORS[8]), createSide(UDim2.new(1,0,0,thickness), UDim2.new(0,0,1,-thickness), nil, RAINBOW_COLORS[8], RAINBOW_COLORS[1]), createSide(UDim2.new(0,thickness,1,0), nil, 90, RAINBOW_COLORS[3], RAINBOW_COLORS[6]), createSide(UDim2.new(0,thickness,1,0), UDim2.new(1,-thickness,0,0), 90, RAINBOW_COLORS[6], RAINBOW_COLORS[3])
    table.insert(rainbowWrappers, {top=t, bot=b, lef=l, rig=r, wrap=wrap, obj=obj}); return wrap
end
local function bindWrapMove(obj, wrap, thickness)
    thickness = thickness or 2
    obj:GetPropertyChangedSignal("Position"):Connect(function() wrap.Position = UDim2.new(obj.Position.X.Scale, obj.Position.X.Offset - thickness, obj.Position.Y.Scale, obj.Position.Y.Offset - thickness) end)
    obj:GetPropertyChangedSignal("Size"):Connect(function() wrap.Size = UDim2.new(obj.Size.X.Scale, obj.Size.X.Offset + thickness*2, obj.Size.Y.Scale, obj.Size.Y.Offset + thickness*2) end)
    obj:GetPropertyChangedSignal("Visible"):Connect(function() wrap.Visible = obj.Visible end)
    wrap.Visible = obj.Visible
end
local function onClick(btn, cb)
    btn.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then btn:SetAttribute("clickStart", tick()) end end)
    btn.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then local s = btn:GetAttribute("clickStart"); if s and tick() - s < 0.8 then cb() end; btn:SetAttribute("clickStart", nil) end end)
end
local drag = {inp=nil, tgt=nil, sPos=Vector2.zero, uPos=UDim2.new(), cb=nil}
local function makeDrag(btn, tgt, cb)
    btn.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag.inp, drag.tgt, drag.sPos, drag.uPos, drag.cb = i, tgt, Vector2.new(i.Position.X, i.Position.Y), tgt.Position, cb end end)
end
RunService.RenderStepped:Connect(function() if activeSliderApply then pcall(function() activeSliderApply(UserInputService:GetMouseLocation().X) end) end end)
UserInputService.InputChanged:Connect(function(i) if (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) and drag.inp and drag.tgt and i == drag.inp then local d = Vector2.new(i.Position.X, i.Position.Y) - drag.sPos; drag.tgt.Position = UDim2.new(drag.uPos.X.Scale, drag.uPos.X.Offset + d.X, drag.uPos.Y.Scale, drag.uPos.Y.Offset + d.Y) end end)
UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then if activeSliderEnd then activeSliderEnd() end; if drag.inp and i == drag.inp then local f = drag.cb; drag.inp, drag.tgt, drag.cb = nil, nil, nil; if f then f() end end end end)
local sg = Instance.new("ScreenGui"); sg.Name = "HungModGUI"; sg.ResetOnSpawn = false; sg.IgnoreGuiInset = true; sg.DisplayOrder = 999999; sg.Parent = guiParent
local win = Instance.new("Frame"); win.Size = UDim2.new(0, 310, 0, 280); win.Position = UDim2.new(0, 60, 0.18, 0); win.BackgroundColor3 = Color3.fromRGB(12, 13, 20); win.BorderSizePixel = 0; win.Visible = cfg.open; win.ZIndex = 10; win.Parent = sg; Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)
local winWrap = makeRainbowBorder(win, 3, 12); winWrap.Parent = sg; bindWrapMove(win, winWrap, 3)
local pad = Instance.new("Frame"); pad.Size = UDim2.new(0, 62, 0, 118); pad.Position = UDim2.new(1, -80, 0.5, -59); pad.BackgroundColor3 = Color3.fromRGB(12, 13, 20); pad.BorderSizePixel = 0; pad.Visible = false; pad.ZIndex = 10; pad.Parent = sg; Instance.new("UICorner", pad).CornerRadius = UDim.new(0, 10)
local padWrap = makeRainbowBorder(pad, 2, 10); padWrap.Parent = sg; bindWrapMove(pad, padWrap, 2)
local logo = Instance.new("TextButton"); logo.Size = UDim2.new(0, 50, 0, 50); logo.Position = UDim2.new(0, 10, 0.28, 0); logo.BackgroundColor3 = Color3.fromRGB(12, 13, 20); logo.Text = "H"; logo.TextColor3 = Color3.new(1,1,1); logo.Font = Enum.Font.GothamBlack; logo.TextSize = 24; logo.AutoButtonColor = false; logo.ZIndex = 50; logo.Parent = sg; Instance.new("UICorner", logo).CornerRadius = UDim.new(1, 0)
local logoWrap = makeRainbowBorder(logo, 2, 25); logoWrap.Parent = sg; bindWrapMove(logo, logoWrap, 2)
makeDrag(logo, logo, function() cfg.open = not cfg.open; win.Visible = cfg.open end)
local hdr = Instance.new("TextButton"); hdr.Size = UDim2.new(1, -16, 0, 34); hdr.Position = UDim2.new(0, 8, 0, 8); hdr.BackgroundColor3 = Color3.fromRGB(20, 22, 34); hdr.Text = "  Hung Mod"; hdr.TextColor3 = Color3.new(1,1,1); hdr.Font = Enum.Font.GothamBold; hdr.TextSize = 14; hdr.TextXAlignment = Enum.TextXAlignment.Left; hdr.AutoButtonColor = false; hdr.ZIndex = 20; hdr.Parent = win; Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 8); makeDrag(hdr, win)
local function section(parent, y, txt) local l = Instance.new("TextLabel"); l.Size = UDim2.new(1, -16, 0, 18); l.Position = UDim2.new(0, 8, 0, y); l.BackgroundTransparency = 1; l.Text = txt; l.TextColor3 = Color3.fromRGB(120, 140, 180); l.Font = Enum.Font.GothamBold; l.TextSize = 11; l.TextXAlignment = Enum.TextXAlignment.Left; l.ZIndex = 20; l.Parent = parent end
local function mkSwitch(parent, y, label, val, cb)
    local row = Instance.new("Frame"); row.Size = UDim2.new(1, -16, 0, 30); row.Position = UDim2.new(0, 8, 0, y); row.BackgroundTransparency = 1; row.ZIndex = 20; row.Parent = parent
    local lbl = Instance.new("TextLabel"); lbl.Size = UDim2.new(1, -60, 1, 0); lbl.Position = UDim2.new(0, 4, 0, 0); lbl.BackgroundTransparency = 1; lbl.Text = label; lbl.TextColor3 = Color3.new(1,1,1); lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 12; lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.ZIndex = 20; lbl.Parent = row
    local track = Instance.new("TextButton"); track.Size = UDim2.new(0, 44, 0, 22); track.Position = UDim2.new(1, -44, 0.5, -11); track.BackgroundColor3 = val and Color3.fromRGB(24, 160, 100) or Color3.fromRGB(55, 60, 80); track.Text = ""; track.AutoButtonColor = false; track.ZIndex = 21; track.Parent = row; Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
    local knob = Instance.new("Frame"); knob.Size = UDim2.new(0, 16, 0, 16); knob.Position = val and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8); knob.BackgroundColor3 = Color3.new(1,1,1); knob.BorderSizePixel = 0; knob.ZIndex = 22; knob.Parent = track; Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    local state = val
    onClick(track, function() state = not state; track.BackgroundColor3 = state and Color3.fromRGB(24, 160, 100) or Color3.fromRGB(55, 60, 80); knob.Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8); cb(state) end)
end
local function mkSlider(parent, y, label, mn, mx, val, fn)
    local lbl = Instance.new("TextLabel"); lbl.Size = UDim2.new(1, -80, 0, 16); lbl.Position = UDim2.new(0, 8, 0, y); lbl.BackgroundTransparency = 1; lbl.Text = label; lbl.TextColor3 = Color3.fromRGB(180, 190, 210); lbl.Font = Enum.Font.GothamBold; lbl.TextSize = 11; lbl.TextXAlignment = Enum.TextXAlignment.Left; lbl.ZIndex = 20; lbl.Parent = parent
    local valLbl = Instance.new("TextLabel"); valLbl.Size = UDim2.new(0, 60, 0, 16); valLbl.Position = UDim2.new(1, -68, 0, y); valLbl.BackgroundTransparency = 1; valLbl.Text = tostring(val); valLbl.TextColor3 = Color3.fromRGB(0, 210, 255); valLbl.Font = Enum.Font.GothamBold; valLbl.TextSize = 11; valLbl.TextXAlignment = Enum.TextXAlignment.Right; valLbl.ZIndex = 20; valLbl.Parent = parent
    local hit = Instance.new("TextButton"); hit.Size = UDim2.new(1, -16, 0, 22); hit.Position = UDim2.new(0, 8, 0, y + 16); hit.BackgroundTransparency = 1; hit.Text = ""; hit.AutoButtonColor = false; hit.ZIndex = 21; hit.Parent = parent
    local tr = Instance.new("Frame"); tr.Size = UDim2.new(1, 0, 0, 8); tr.Position = UDim2.new(0, 0, 0.5, -4); tr.BackgroundColor3 = Color3.fromRGB(35, 40, 60); tr.BorderSizePixel = 0; tr.ZIndex = 21; tr.Parent = hit; Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)
    local fl = Instance.new("Frame"); fl.Size = UDim2.new((val-mn)/(mx-mn), 0, 1, 0); fl.BackgroundColor3 = Color3.fromRGB(0, 210, 255); fl.BorderSizePixel = 0; fl.ZIndex = 22; fl.Parent = tr; Instance.new("UICorner", fl).CornerRadius = UDim.new(1, 0)
    local knob = Instance.new("Frame"); knob.Size = UDim2.new(0, 14, 0, 14); knob.AnchorPoint = Vector2.new(0.5, 0.5); knob.Position = UDim2.new((val-mn)/(mx-mn), 0, 0.5, 0); knob.BackgroundColor3 = Color3.new(1,1,1); knob.BorderSizePixel = 0; knob.ZIndex = 23; knob.Parent = tr; Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    local function setX(x) local r = math.clamp((x - tr.AbsolutePosition.X) / math.max(tr.AbsoluteSize.X, 1), 0, 1); local v = math.floor(mn + (mx - mn) * r + 0.5); local norm = (v - mn) / math.max(mx - mn, 1); fl.Size = UDim2.new(norm, 0, 1, 0); knob.Position = UDim2.new(norm, 0, 0.5, 0); valLbl.Text = tostring(v); fn(v) end
    hit.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then activeSliderApply = setX; activeSliderEnd = function() activeSliderApply = nil; activeSliderEnd = nil end; setX(i.Position.X) end end)
end
section(win, 48, "DI CHUYỂN"); mkSwitch(win, 66, "Chạy Nhanh", false, function(v) cfg.spdOn = v end); mkSlider(win, 100, "Tốc độ", 16, 150, cfg.spd, function(v) cfg.spd = v end)
mkSwitch(win, 142, "Bay (Fly)", false, function(v) cfg.flyOn = v; pad.Visible = v; if not v then cfg.up = false; cfg.dn = false end end)
section(win, 182, "HACK"); mkSwitch(win, 200, "Xuyên Tường", false, function(v) cfg.noclip = v end)
section(win, 232, "HIỂN THỊ"); mkSwitch(win, 250, "Định Vị Người Chơi", false, function(v) cfg.esp = v end); mkSwitch(win, 282, "Định Vị Vật Phẩm", false, function(v) cfg.itemEsp = v end)
local upB = Instance.new("TextButton"); upB.Size = UDim2.new(1, -10, 0, 50); upB.Position = UDim2.new(0, 5, 0, 5); upB.BackgroundColor3 = Color3.fromRGB(22, 36, 52); upB.Text = "LÊN ▲"; upB.TextColor3 = Color3.new(1,1,1); upB.Font = Enum.Font.GothamBold; upB.TextSize = 12; upB.AutoButtonColor = false; upB.ZIndex = 20; upB.Parent = pad; Instance.new("UICorner", upB).CornerRadius = UDim.new(0, 8)
local dnB = Instance.new("TextButton"); dnB.Size = UDim2.new(1, -10, 0, 50); dnB.Position = UDim2.new(0, 5, 1, -55); dnB.BackgroundColor3 = Color3.fromRGB(44, 22, 36); dnB.Text = "XUỐNG ▼"; dnB.TextColor3 = Color3.new(1,1,1); dnB.Font = Enum.Font.GothamBold; dnB.TextSize = 11; dnB.AutoButtonColor = false; dnB.ZIndex = 20; dnB.Parent = pad; Instance.new("UICorner", dnB).CornerRadius = UDim.new(0, 8)
local function hold(b, k) b.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then cfg[k] = true end end); b.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then cfg[k] = false end end) end
hold(upB, "up"); hold(dnB, "dn")
local espFolder = Instance.new("Folder"); espFolder.Name = "HungESP"; espFolder.Parent = sg; local espCache = {}
local function createESP(plr) if plr == lp or espCache[plr] then return end; local box = Instance.new("Frame"); box.BackgroundTransparency = 1; box.BorderSizePixel = 2; box.BorderColor3 = Color3.fromRGB(255,255,255); box.Visible = false; box.Parent = espFolder; local name = Instance.new("TextLabel"); name.Size = UDim2.new(0, 120, 0, 14); name.BackgroundTransparency = 1; name.Text = plr.Name; name.TextColor3 = Color3.fromRGB(255,255,255); name.TextStrokeTransparency = 0; name.Font = Enum.Font.GothamBold; name.TextSize = 11; name.Parent = box; espCache[plr] = {box = box, name = name} end
local function removeESP(plr) if espCache[plr] then espCache[plr].box:Destroy(); espCache[plr] = nil end end
Players.PlayerAdded:Connect(createESP); Players.PlayerRemoving:Connect(removeESP); for _, p in ipairs(Players:GetPlayers()) do createESP(p) end
local itemEspFolder = Instance.new("Folder"); itemEspFolder.Name = "HungItemESP"; itemEspFolder.Parent = sg; local itemEspCache = {}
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
        if pn:find("fruit") or pn:find("item") or pn:find("pickup") or pn:find("loot") or pn:find("collect") then return true end
    end
    if part:FindFirstChildOfClass("ProximityPrompt") or part:FindFirstChildOfClass("ClickDetector") then return true end
    return false
end
local function createItemESP(item) if itemEspCache[item] then return end; local box = Instance.new("Frame"); box.BackgroundTransparency = 1; box.BorderSizePixel = 2; box.BorderColor3 = Color3.fromRGB(255,255,255); box.Visible = false; box.Parent = itemEspFolder; local name = Instance.new("TextLabel"); name.Size = UDim2.new(0, 100, 0, 14); name.BackgroundTransparency = 1; name.Text = item.Name; name.TextColor3 = Color3.fromRGB(255,255,255); name.TextStrokeTransparency = 0; name.Font = Enum.Font.GothamBold; name.TextSize = 10; name.Parent = box; itemEspCache[item] = {box = box, name = name} end
local function removeItemESP(item) if itemEspCache[item] then itemEspCache[item].box:Destroy(); itemEspCache[item] = nil end end
local function scanItems() for _, item in ipairs(Workspace:GetDescendants()) do if isItem(item) then createItemESP(item) end end end
Workspace.DescendantAdded:Connect(function(desc) if isItem(desc) then task.wait(0.1); createItemESP(desc) end end); Workspace.DescendantRemoving:Connect(function(desc) if itemEspCache[desc] then removeItemESP(desc) end end); scanItems()
local flyBV, flyPrev = nil, false
local function enableFly() local c = lp.Character; local hrp = c and c:FindFirstChild("HumanoidRootPart"); if not hrp then return end; if flyBV then flyBV:Destroy() end; flyBV = Instance.new("BodyVelocity"); flyBV.Name = "HungFlyBV"; flyBV.MaxForce = Vector3.new(math.huge, math.huge, math.huge); flyBV.Velocity = Vector3.zero; flyBV.P = 10000; flyBV.Parent = hrp end
local function disableFly() if flyBV then flyBV:Destroy(); flyBV = nil end end
RunService.Heartbeat:Connect(function(dt) local c = lp.Character; local h = c and c:FindFirstChildOfClass("Humanoid"); local r = c and (c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart); if not h or not r then return end; if cfg.flyOn and not flyPrev then enableFly() elseif not cfg.flyOn and flyPrev then disableFly() end; flyPrev = cfg.flyOn; local vSpd = cfg.spdOn and cfg.spd or 16; h.WalkSpeed = vSpd; if cfg.flyOn and flyBV and flyBV.Parent then local md = h.MoveDirection; local flat = Vector3.new(md.X, 0, md.Z); local hv = flat.Magnitude > 0.001 and (flat.Unit * vSpd) or Vector3.zero; local vv = (cfg.up and vSpd or 0) - (cfg.dn and vSpd or 0); flyBV.Velocity = Vector3.new(hv.X, vv, hv.Z) end; if cfg.noclip then for _, part in ipairs(c:GetDescendants()) do if part:IsA("BasePart") then pcall(function() part.CanCollide = false end) end end end end)
RunService.RenderStepped:Connect(function() local cam = Workspace.CurrentCamera; if not cam then return end; if not cfg.esp then for _, d in pairs(espCache) do d.box.Visible = false end else for plr, d in pairs(espCache) do local ch = plr.Character; local hrp = ch and ch:FindFirstChild("HumanoidRootPart"); local hum = ch and ch:FindFirstChildOfClass("Humanoid"); if hrp and hum and hum.Health > 0 then local sp, onScreen = cam:WorldToViewportPoint(hrp.Position + Vector3.new(0, 3, 0)); if onScreen then d.box.Visible = true; d.box.Size = UDim2.new(0, 40, 0, 40); d.box.Position = UDim2.new(0, sp.X - 20, 0, sp.Y - 20); d.name.Position = UDim2.new(0, -40, 0, -16) else d.box.Visible = false end else d.box.Visible = false end end end; if not cfg.itemEsp then for _, d in pairs(itemEspCache) do d.box.Visible = false end else for item, d in pairs(itemEspCache) do local pos = item:IsA("BasePart") and item.Position or (item:IsA("Model") and item.PrimaryPart and item.PrimaryPart.Position); if pos then local sp, onScreen = cam:WorldToViewportPoint(pos); if onScreen then d.box.Visible = true; d.box.Size = UDim2.new(0, 30, 0, 30); d.box.Position = UDim2.new(0, sp.X - 15, 0, sp.Y - 15); d.name.Position = UDim2.new(0, -35, 0, -14) else d.box.Visible = false end else d.box.Visible = false end end end end)
RunService.RenderStepped:Connect(function() local t = os.clock() * 0.5; for _, r in ipairs(rainbowWrappers) do pcall(function() local function rot(colArr, shift) local out = {}; for i, c in ipairs(colArr) do local time = ((i-1) / #colArr + shift) % 1; table.insert(out, ColorSequenceKeypoint.new(time, c)) end; table.sort(out, function(a,b) return a.Time < b.Time end); if out[1].Time > 0 then table.insert(out, 1, ColorSequenceKeypoint.new(0, out[1].Value)) end; if out[#out].Time < 1 then table.insert(out, ColorSequenceKeypoint.new(1, out[#out].Value)) end; return ColorSequence.new(out) end; r.top.Color = rot(RAINBOW_COLORS, t); r.bot.Color = rot(RAINBOW_COLORS, -t); r.lef.Color = rot(RAINBOW_COLORS, t + 0.3); r.rig.Color = rot(RAINBOW_COLORS, -t + 0.3) end) end end)
