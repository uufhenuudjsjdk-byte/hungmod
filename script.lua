local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

local lp = Players.LocalPlayer
local guiParent
pcall(function() guiParent = gethui and gethui() end)
if not guiParent then pcall(function() guiParent = CoreGui end) end
if not guiParent then guiParent = lp:WaitForChild("PlayerGui") end
if guiParent:FindFirstChild("HungModGUI") then guiParent.HungModGUI:Destroy() end

local cfg = {
	open = true,
	spdOn = false, spd = 36,
	flyOn = false, up = false, dn = false,
	noclip = false,
	esp = false,
	itemEsp = false,
	espColor = Color3.fromRGB(255, 60, 60) -- Màu chung cho cả 2 loại ESP
}

local activeSliderApply = nil
local activeSliderEnd = nil

-- ===== RAINBOW FRAME WRAPPER =====
local RAINBOW_COLORS = {
	Color3.fromRGB(255,40,40),
	Color3.fromRGB(255,140,0),
	Color3.fromRGB(255,235,0),
	Color3.fromRGB(60,255,120),
	Color3.fromRGB(0,190,255),
	Color3.fromRGB(90,60,255),
	Color3.fromRGB(200,40,255),
	Color3.fromRGB(255,40,140)
}

local rainbowWrappers = {}

local function makeRainbowBorder(obj, thickness, cornerRadius)
	thickness = thickness or 2
	local wrap = Instance.new("Frame")
	wrap.Name = "RB_" .. obj.Name
	wrap.BackgroundTransparency = 1
	wrap.BorderSizePixel = 0
	wrap.Size = UDim2.new(obj.Size.X.Scale, obj.Size.X.Offset + thickness*2, obj.Size.Y.Scale, obj.Size.Y.Offset + thickness*2)
	wrap.Position = UDim2.new(obj.Position.X.Scale, obj.Position.X.Offset - thickness, obj.Position.Y.Scale, obj.Position.Y.Offset - thickness)
	wrap.ZIndex = math.max(0, obj.ZIndex - 1)
	
	local wrapRadius = (cornerRadius or 10) + thickness
	Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, wrapRadius)

	local top = Instance.new("Frame")
	top.Size = UDim2.new(1, 0, 0, thickness)
	top.BackgroundColor3 = Color3.new(1,1,1)
	top.BorderSizePixel = 0
	top.ZIndex = wrap.ZIndex
	top.Parent = wrap
	Instance.new("UICorner", top).CornerRadius = UDim.new(0, thickness/2)
	local gt = Instance.new("UIGradient")
	gt.Color = ColorSequence.new(RAINBOW_COLORS[1], RAINBOW_COLORS[8])
	gt.Parent = top

	local bot = Instance.new("Frame")
	bot.Size = UDim2.new(1, 0, 0, thickness)
	bot.Position = UDim2.new(0, 0, 1, -thickness)
	bot.BackgroundColor3 = Color3.new(1,1,1)
	bot.BorderSizePixel = 0
	bot.ZIndex = wrap.ZIndex
	bot.Parent = wrap
	Instance.new("UICorner", bot).CornerRadius = UDim.new(0, thickness/2)
	local gb = Instance.new("UIGradient")
	gb.Color = ColorSequence.new(RAINBOW_COLORS[8], RAINBOW_COLORS[1])
	gb.Parent = bot

	local lef = Instance.new("Frame")
	lef.Size = UDim2.new(0, thickness, 1, 0)
	lef.BackgroundColor3 = Color3.new(1,1,1)
	lef.BorderSizePixel = 0
	lef.ZIndex = wrap.ZIndex
	lef.Parent = wrap
	Instance.new("UICorner", lef).CornerRadius = UDim.new(0, thickness/2)
	local gl = Instance.new("UIGradient")
	gl.Color = ColorSequence.new(RAINBOW_COLORS[3], RAINBOW_COLORS[6])
	gl.Rotation = 90
	gl.Parent = lef

	local rig = Instance.new("Frame")
	rig.Size = UDim2.new(0, thickness, 1, 0)
	rig.Position = UDim2.new(1, -thickness, 0, 0)
	rig.BackgroundColor3 = Color3.new(1,1,1)
	rig.BorderSizePixel = 0
	rig.ZIndex = wrap.ZIndex
	rig.Parent = wrap
	Instance.new("UICorner", rig).CornerRadius = UDim.new(0, thickness/2)
	local gr = Instance.new("UIGradient")
	gr.Color = ColorSequence.new(RAINBOW_COLORS[6], RAINBOW_COLORS[3])
	gr.Rotation = 90
	gr.Parent = rig

	table.insert(rainbowWrappers, {top = gt, bot = gb, lef = gl, rig = gr, wrap = wrap, obj = obj})
	return wrap
end

local function bindWrapMove(obj, wrap, thickness)
	thickness = thickness or 2
	obj:GetPropertyChangedSignal("Position"):Connect(function()
		wrap.Position = UDim2.new(obj.Position.X.Scale, obj.Position.X.Offset - thickness, obj.Position.Y.Scale, obj.Position.Y.Offset - thickness)
	end)
	obj:GetPropertyChangedSignal("Size"):Connect(function()
		wrap.Size = UDim2.new(obj.Size.X.Scale, obj.Size.X.Offset + thickness*2, obj.Size.Y.Scale, obj.Size.Y.Offset + thickness*2)
	end)
	obj:GetPropertyChangedSignal("Visible"):Connect(function()
		wrap.Visible = obj.Visible
	end)
	wrap.Visible = obj.Visible
end

-- ===== CLICK =====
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

-- ===== DRAG =====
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
		pcall(function()
			local pos = UserInputService:GetMouseLocation()
			activeSliderApply(pos.X)
		end)
	end
end)

UserInputService.InputChanged:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
		if drag.inp and drag.tgt and i == drag.inp then
			local d = Vector2.new(i.Position.X, i.Position.Y) - drag.sPos
			drag.tgt.Position = UDim2.new(drag.uPos.X.Scale, drag.uPos.X.Offset + d.X, drag.uPos.Y.Scale, drag.uPos.Y.Offset + d.Y)
		end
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

-- ===== GUI =====
local sg = Instance.new("ScreenGui")
sg.Name = "HungModGUI"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.DisplayOrder = 999999
sg.Parent = guiParent

local win = Instance.new("Frame")
win.Size = UDim2.new(0, 310, 0, 340)
win.Position = UDim2.new(0, 60, 0.18, 0)
win.BackgroundColor3 = Color3.fromRGB(12, 13, 20)
win.BorderSizePixel = 0
win.Visible = cfg.open
win.ZIndex = 10
win.Parent = sg
Instance.new("UICorner", win).CornerRadius = UDim.new(0, 12)

local winWrap = makeRainbowBorder(win, 3, 12)
winWrap.Parent = sg
bindWrapMove(win, winWrap, 3)

-- PAD FLY
local pad = Instance.new("Frame")
pad.Size = UDim2.new(0, 62, 0, 118)
pad.Position = UDim2.new(1, -80, 0.5, -59)
pad.BackgroundColor3 = Color3.fromRGB(12, 13, 20)
pad.BorderSizePixel = 0
pad.Visible = false
pad.ZIndex = 10
pad.Parent = sg
Instance.new("UICorner", pad).CornerRadius = UDim.new(0, 10)
local padWrap = makeRainbowBorder(pad, 2, 10)
padWrap.Parent = sg
bindWrapMove(pad, padWrap, 2)

-- LOGO
local logo = Instance.new("TextButton")
logo.Size = UDim2.new(0, 50, 0, 50)
logo.Position = UDim2.new(0, 10, 0.28, 0)
logo.BackgroundColor3 = Color3.fromRGB(12, 13, 20)
logo.Text = "H"
logo.TextColor3 = Color3.new(1,1,1)
logo.Font = Enum.Font.GothamBlack
logo.TextSize = 24
logo.AutoButtonColor = false
logo.ZIndex = 50
logo.Parent = sg
Instance.new("UICorner", logo).CornerRadius = UDim.new(1, 0)
local logoWrap = makeRainbowBorder(logo, 2, 25)
logoWrap.Parent = sg
bindWrapMove(logo, logoWrap, 2)
makeDrag(logo, logo, function()
	cfg.open = not cfg.open
	win.Visible = cfg.open
end)

-- HEADER
local hdr = Instance.new("TextButton")
hdr.Size = UDim2.new(1, -16, 0, 34)
hdr.Position = UDim2.new(0, 8, 0, 8)
hdr.BackgroundColor3 = Color3.fromRGB(20, 22, 34)
hdr.Text = "  Hung Mod"
hdr.TextColor3 = Color3.new(1,1,1)
hdr.Font = Enum.Font.GothamBold
hdr.TextSize = 14
hdr.TextXAlignment = Enum.TextXAlignment.Left
hdr.AutoButtonColor = false
hdr.ZIndex = 20
hdr.Parent = win
Instance.new("UICorner", hdr).CornerRadius = UDim.new(0, 8)
makeDrag(hdr, win)

-- SECTION
local function section(parent, y, txt)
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

-- SWITCH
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
	lbl.TextColor3 = Color3.new(1,1,1)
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
	knob.BackgroundColor3 = Color3.new(1,1,1)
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

-- SLIDER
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
	fl.Size = UDim2.new((val-mn)/(mx-mn), 0, 1, 0)
	fl.BackgroundColor3 = Color3.fromRGB(0, 210, 255)
	fl.BorderSizePixel = 0
	fl.ZIndex = 22
	fl.Parent = tr
	Instance.new("UICorner", fl).CornerRadius = UDim.new(1, 0)

	local knob = Instance.new("Frame")
	knob.Size = UDim2.new(0, 14, 0, 14)
	knob.AnchorPoint = Vector2.new(0.5, 0.5)
	knob.Position = UDim2.new((val-mn)/(mx-mn), 0, 0.5, 0)
	knob.BackgroundColor3 = Color3.new(1,1,1)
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
			activeSliderEnd = function()
				activeSliderApply = nil
				activeSliderEnd = nil
			end
			setX(i.Position.X)
		end
	end)
end

-- COLOR PICKER POPUP
local colorPickerFrame = nil
local colorPickerCallback = nil

local function showColorPicker(currentColor, callback)
	if colorPickerFrame then
		colorPickerFrame:Destroy()
	end
	
	colorPickerCallback = callback
	
	colorPickerFrame = Instance.new("Frame")
	colorPickerFrame.Size = UDim2.new(0, 200, 0, 180)
	colorPickerFrame.Position = UDim2.new(0.5, -100, 0.5, -90)
	colorPickerFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 34)
	colorPickerFrame.BorderSizePixel = 0
	colorPickerFrame.ZIndex = 100
	colorPickerFrame.Parent = sg
	Instance.new("UICorner", colorPickerFrame).CornerRadius = UDim.new(0, 10)
	
	local cpWrap = makeRainbowBorder(colorPickerFrame, 2, 10)
	cpWrap.Parent = sg
	bindWrapMove(colorPickerFrame, cpWrap, 2)
	
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 30)
	title.Position = UDim2.new(0, 0, 0, 0)
	title.BackgroundColor3 = Color3.fromRGB(30, 32, 44)
	title.Text = "Chọn Màu Định Vị"
	title.TextColor3 = Color3.new(1,1,1)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 13
	title.ZIndex = 101
	title.Parent = colorPickerFrame
	Instance.new("UICorner", title).CornerRadius = UDim.new(0, 10)
	
	local colors = {
		Color3.fromRGB(255, 60, 60),
		Color3.fromRGB(255, 140, 0),
		Color3.fromRGB(255, 235, 0),
		Color3.fromRGB(60, 255, 120),
		Color3.fromRGB(0, 190, 255),
		Color3.fromRGB(90, 60, 255),
		Color3.fromRGB(200, 40, 255),
		Color3.fromRGB(255, 40, 140),
		Color3.fromRGB(255, 255, 255),
		Color3.fromRGB(0, 255, 200)
	}
	
	local container = Instance.new("Frame")
	container.Size = UDim2.new(1, -20, 1, -50)
	container.Position = UDim2.new(0, 10, 0, 40)
	container.BackgroundTransparency = 1
	container.ZIndex = 101
	container.Parent = colorPickerFrame
	
	for i, color in ipairs(colors) do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0, 40, 0, 40)
		btn.Position = UDim2.new(0, ((i-1) % 5) * 45, 0, math.floor((i-1) / 5) * 45)
		btn.BackgroundColor3 = color
		btn.Text = ""
		btn.AutoButtonColor = false
		btn.BorderSizePixel = 0
		btn.ZIndex = 102
		btn.Parent = container
		Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
		
		onClick(btn, function()
			if colorPickerCallback then
				colorPickerCallback(color)
			end
			colorPickerFrame:Destroy()
			colorPickerFrame = nil
		end)
	end
end

-- BUILD MENU - Gọn gàng
section(win, 48, "DI CHUYỂN")
mkSwitch(win, 66, "Chạy Nhanh", false, function(v) cfg.spdOn = v end)
mkSlider(win, 100, "Tốc độ", 16, 150, cfg.spd, function(v) cfg.spd = v end)
mkSwitch(win, 142, "Bay (Fly)", false, function(v)
	cfg.flyOn = v
	pad.Visible = v
	if not v then cfg.up = false; cfg.dn = false end
end)

section(win, 182, "HACK")
mkSwitch(win, 200, "Xuyên Tường", false, function(v) cfg.noclip = v end)

section(win, 232, "HIỂN THỊ")
mkSwitch(win, 250, "Định Vị Người Chơi", false, function(v) cfg.esp = v end)
mkSwitch(win, 282, "Định Vị Vật Phẩm", false, function(v) cfg.itemEsp = v end)

-- Nút chỉnh màu chung cho cả 2 loại ESP
local colorBtn = Instance.new("TextButton")
colorBtn.Size = UDim2.new(1, -16, 0, 26)
colorBtn.Position = UDim2.new(0, 8, 0, 314)
colorBtn.BackgroundColor3 = cfg.espColor
colorBtn.Text = "🎨 Chỉnh Màu Định Vị"
colorBtn.TextColor3 = Color3.new(1,1,1)
colorBtn.Font = Enum.Font.GothamBold
colorBtn.TextSize = 12
colorBtn.AutoButtonColor = false
colorBtn.ZIndex = 21
colorBtn.Parent = win
Instance.new("UICorner", colorBtn).CornerRadius = UDim.new(0, 6)

onClick(colorBtn, function()
	showColorPicker(cfg.espColor, function(color)
		cfg.espColor = color
		colorBtn.BackgroundColor3 = color
	end)
end)

-- PAD FLY
local upB = Instance.new("TextButton")
upB.Size = UDim2.new(1, -10, 0, 50)
upB.Position = UDim2.new(0, 5, 0, 5)
upB.BackgroundColor3 = Color3.fromRGB(22, 36, 52)
upB.Text = "LÊN ▲"
upB.TextColor3 = Color3.new(1,1,1)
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
dnB.Text = "XUỐNG ▼"
dnB.TextColor3 = Color3.new(1,1,1)
dnB.Font = Enum.Font.GothamBold
dnB.TextSize = 11
dnB.AutoButtonColor = false
dnB.ZIndex = 20
dnB.Parent = pad
Instance.new("UICorner", dnB).CornerRadius = UDim.new(0, 8)

local function hold(b, k)
	b.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then cfg[k] = true end end)
	b.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then cfg[k] = false end end)
end
hold(upB, "up")
hold(dnB, "dn")

-- ESP NGƯỜI CHƠI
local espFolder = Instance.new("Folder")
espFolder.Name = "HungESP"
espFolder.Parent = sg

local espCache = {}

local function createESP(plr)
	if plr == lp then return end
	if espCache[plr] then return end

	local box = Instance.new("Frame")
	box.BackgroundTransparency = 1
	box.BorderSizePixel = 2
	box.BorderColor3 = cfg.espColor
	box.Visible = false
	box.Parent = espFolder

	local name = Instance.new("TextLabel")
	name.Size = UDim2.new(0, 120, 0, 14)
	name.BackgroundTransparency = 1
	name.Text = plr.Name
	name.TextColor3 = cfg.espColor
	name.TextStrokeTransparency = 0
	name.Font = Enum.Font.GothamBold
	name.TextSize = 11
	name.Parent = box

	espCache[plr] = {box = box, name = name}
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

-- ESP VẬT PHẨM
local itemEspFolder = Instance.new("Folder")
itemEspFolder.Name = "HungItemESP"
itemEspFolder.Parent = sg

local itemEspCache = {}

local function isItem(part)
	if not part:IsA("BasePart") and not part:IsA("Model") then return false end
	
	local name = part.Name:lower()
	if name:find("item") or name:find("pickup") or name:find("collect") or name:find("loot") then
		return true
	end
	
	if part:GetAttribute("Item") or part:GetAttribute("Pickup") or part:GetAttribute("Collectible") then
		return true
	end
	
	local parent = part.Parent
	if parent and (parent.Name:lower():find("item") or parent.Name:lower():find("pickup") or parent.Name:lower():find("loot")) then
		return true
	end
	
	return false
end

local function createItemESP(item)
	if itemEspCache[item] then return end
	
	local box = Instance.new("Frame")
	box.BackgroundTransparency = 1
	box.BorderSizePixel = 2
	box.BorderColor3 = cfg.espColor
	box.Visible = false
	box.Parent = itemEspFolder
	
	local name = Instance.new("TextLabel")
	name.Size = UDim2.new(0, 100, 0, 14)
	name.BackgroundTransparency = 1
	name.Text = item.Name
	name.TextColor3 = cfg.espColor
	name.TextStrokeTransparency = 0
	name.Font = Enum.Font.GothamBold
	name.TextSize = 10
	name.Parent = box
	
	itemEspCache[item] = {box = box, name = name}
end

local function removeItemESP(item)
	if itemEspCache[item] then
		itemEspCache[item].box:Destroy()
		itemEspCache[item] = nil
	end
end

local function scanItems()
	for _, item in ipairs(Workspace:GetDescendants()) do
		if isItem(item) then
			createItemESP(item)
		end
	end
end

Workspace.DescendantAdded:Connect(function(desc)
	if isItem(desc) then
		task.wait(0.1)
		createItemESP(desc)
	end
end)

Workspace.DescendantRemoving:Connect(function(desc)
	if itemEspCache[desc] then
		removeItemESP(desc)
	end
end)

scanItems()

-- FLY BV
local flyBV = nil
local flyPrev = false

local function enableFly()
	local c = lp.Character
	local hrp = c and c:FindFirstChild("HumanoidRootPart")
	if not hrp then return end
	if flyBV then flyBV:Destroy() end
	flyBV = Instance.new("BodyVelocity")
	flyBV.Name = "HungFlyBV"
	flyBV.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
	flyBV.Velocity = Vector3.zero
	flyBV.P = 10000
	flyBV.Parent = hrp
end

local function disableFly()
	if flyBV then flyBV:Destroy(); flyBV = nil end
end

-- LOGIC
RunService.Heartbeat:Connect(function(dt)
	local c = lp.Character
	local h = c and c:FindFirstChildOfClass("Humanoid")
	local r = c and (c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart)
	if not h or not r then return end

	if cfg.flyOn and not flyPrev then
		enableFly()
	elseif not cfg.flyOn and flyPrev then
		disableFly()
	end
	flyPrev = cfg.flyOn

	local vSpd = cfg.spdOn and cfg.spd or 16
	h.WalkSpeed = vSpd

	if cfg.flyOn and flyBV and flyBV.Parent then
		local md = h.MoveDirection
		local flat = Vector3.new(md.X, 0, md.Z)
		local hv = flat.Magnitude > 0.001 and (flat.Unit * vSpd) or Vector3.zero
		local vv = (cfg.up and vSpd or 0) - (cfg.dn and vSpd or 0)
		flyBV.Velocity = Vector3.new(hv.X, vv, hv.Z)
	end

	if cfg.noclip then
		for _, part in ipairs(c:GetDescendants()) do
			if part:IsA("BasePart") then
				pcall(function() part.CanCollide = false end)
			end
		end
	end
end)

-- ESP UPDATE
RunService.RenderStepped:Connect(function()
	local cam = Workspace.CurrentCamera
	if not cam then return end
	
	-- Update ESP người chơi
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
					d.box.BorderColor3 = cfg.espColor
					d.name.Position = UDim2.new(0, -40, 0, -16)
					d.name.TextColor3 = cfg.espColor
				else
					d.box.Visible = false
				end
			else
				d.box.Visible = false
			end
		end
	end
	
	-- Update ESP vật phẩm
	if not cfg.itemEsp then
		for _, d in pairs(itemEspCache) do d.box.Visible = false end
	else
		for item, d in pairs(itemEspCache) do
			local pos = nil
			if item:IsA("BasePart") then
				pos = item.Position
			elseif item:IsA("Model") and item.PrimaryPart then
				pos = item.PrimaryPart.Position
			end
			
			if pos then
				local sp, onScreen = cam:WorldToViewportPoint(pos)
				if onScreen then
					d.box.Visible = true
					d.box.Size = UDim2.new(0, 30, 0, 30)
					d.box.Position = UDim2.new(0, sp.X - 15, 0, sp.Y - 15)
					d.box.BorderColor3 = cfg.espColor
					d.name.Position = UDim2.new(0, -35, 0, -14)
					d.name.TextColor3 = cfg.espColor
				else
					d.box.Visible = false
				end
			else
				d.box.Visible = false
			end
		end
	end
end)

-- RAINBOW ANIMATE
RunService.RenderStepped:Connect(function()
	local t = os.clock() * 0.5
	for _, r in ipairs(rainbowWrappers) do
		pcall(function()
			local function rot(colArr, shift)
				local out = {}
				for i, c in ipairs(colArr) do
					local time = ((i-1) / #colArr + shift) % 1
					table.insert(out, ColorSequenceKeypoint.new(time, c))
				end
				table.sort(out, function(a,b) return a.Time < b.Time end)
				if out[1].Time > 0 then table.insert(out, 1, ColorSequenceKeypoint.new(0, out[1].Value)) end
				if out[#out].Time < 1 then table.insert(out, ColorSequenceKeypoint.new(1, out[#out].Value)) end
				return ColorSequence.new(out)
			end
			r.top.Color = rot(RAINBOW_COLORS, t)
			r.bot.Color = rot(RAINBOW_COLORS, -t)
			r.lef.Color = rot(RAINBOW_COLORS, t + 0.3)
			r.rig.Color = rot(RAINBOW_COLORS, -t + 0.3)
		end)
	end
end)
