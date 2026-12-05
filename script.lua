local P,R,U,C,W=game:GetService"Players",game:GetService"RunService",game:GetService"UserInputService",game:GetService"CoreGui",game:GetService"Workspace"
local lp=P.LocalPlayer
local gp=(gethui and gethui())or C or lp:WaitForChild"PlayerGui"
if gp:FindFirstChild"H"then gp.H:Destroy()end
local c={o=true,s=false,sp=36,f=false,u=false,d=false,n=false,e=false,i=false,k=false,a=false,fs=200,g=false,ar=false,amr=50,am="h",t="m"}
local asa,ase,sv,fv,fp,at=nil,nil,nil,nil,false,nil
local function oc(b,cb)b.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then b:SetAttribute("c",tick())end end)b.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then local s=b:GetAttribute"c"if s and tick()-s<0.8 then cb()end b:SetAttribute("c",nil)end end)end
local dr={i=nil,t=nil,s=Vector2.zero,u=UDim2.new(),cb=nil}
local function md(b,t,cb)b.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr.i,dr.t,dr.s,dr.u,dr.cb=i,t,Vector2.new(i.Position.X,i.Position.Y),t.Position,cb end end)end
R.RenderStepped:Connect(function()if asa then pcall(function()asa(U:GetMouseLocation().X)end)end end)
U.InputChanged:Connect(function(i)if(i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch)and dr.i and dr.t and i==dr.i then local d=Vector2.new(i.Position.X,i.Position.Y)-dr.s dr.t.Position=UDim2.new(dr.u.X.Scale,dr.u.X.Offset+d.X,dr.u.Y.Scale,dr.u.Y.Offset+d.Y)end end)
U.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then if ase then ase()end if dr.i and i==dr.i then local f=dr.cb dr.i,dr.t,dr.cb=nil,nil,nil if f then f()end end end end)
local sg=Instance.new"ScreenGui"sg.Name="H"sg.ResetOnSpawn=false sg.IgnoreGuiInset=true sg.DisplayOrder=999999 sg.Parent=gp
local w=Instance.new"Frame"w.Size=UDim2.new(0,380,0,300)w.Position=UDim2.new(0,60,0.18,0)w.BackgroundColor3=Color3.fromRGB(12,13,20)w.BorderSizePixel=0 w.Visible=true w.ZIndex=10 w.Parent=sg Instance.new("UICorner",w).CornerRadius=UDim.new(0,12)
local p=Instance.new"Frame"p.Size=UDim2.new(0,62,0,118)p.Position=UDim2.new(1,-80,0.5,-59)p.BackgroundColor3=Color3.fromRGB(12,13,20)p.BorderSizePixel=0 p.Visible=false p.ZIndex=10 p.Parent=sg Instance.new("UICorner",p).CornerRadius=UDim.new(0,10)
local lo=Instance.new"TextButton"lo.Size=UDim2.new(0,50,0,50)lo.Position=UDim2.new(0,10,0.28,0)lo.BackgroundColor3=Color3.fromRGB(12,13,20)lo.Text="H"lo.TextColor3=Color3.new(1,1,1)lo.Font=Enum.Font.GothamBlack lo.TextSize=24 lo.AutoButtonColor=false lo.ZIndex=50 lo.Parent=sg Instance.new("UICorner",lo).CornerRadius=UDim.new(1,0)
md(lo,lo,function()c.o=not c.o w.Visible=c.o end)
local h=Instance.new"Frame"h.Size=UDim2.new(1,-16,0,34)h.Position=UDim2.new(0,8,0,8)h.BackgroundColor3=Color3.fromRGB(20,22,34)h.BorderSizePixel=0 h.ZIndex=20 h.Parent=w Instance.new("UICorner",h).CornerRadius=UDim.new(0,8)
local ht=Instance.new"TextLabel"ht.Size=UDim2.new(1,-70,1,0)ht.Position=UDim2.new(0,12,0,0)ht.BackgroundTransparency=1 ht.Text="  Hung Mod"ht.TextColor3=Color3.new(1,1,1)ht.Font=Enum.Font.GothamBold ht.TextSize=14 ht.TextXAlignment=Enum.TextXAlignment.Left ht.ZIndex=21 ht.Parent=h
md(h,w)
local mb=Instance.new"TextButton"mb.Size=UDim2.new(0,28,0,22)mb.Position=UDim2.new(1,-62,0.5,-11)mb.BackgroundColor3=Color3.fromRGB(55,60,80)mb.Text="-"mb.TextColor3=Color3.new(1,1,1)mb.Font=Enum.Font.GothamBold mb.TextSize=16 mb.AutoButtonColor=false mb.ZIndex=22 mb.Parent=h Instance.new("UICorner",mb).CornerRadius=UDim.new(0,6)
oc(mb,function()c.o=false w.Visible=false end)
local cb=Instance.new"TextButton"cb.Size=UDim2.new(0,28,0,22)cb.Position=UDim2.new(1,-30,0.5,-11)cb.BackgroundColor3=Color3.fromRGB(220,60,60)cb.Text="X"cb.TextColor3=Color3.new(1,1,1)cb.Font=Enum.Font.GothamBold cb.TextSize=12 cb.AutoButtonColor=false cb.ZIndex=22 cb.Parent=h Instance.new("UICorner",cb).CornerRadius=UDim.new(0,6)
oc(cb,function()sg:Destroy()end)
local tb=Instance.new"Frame"tb.Size=UDim2.new(1,-16,0,30)tb.Position=UDim2.new(0,8,0,46)tb.BackgroundColor3=Color3.fromRGB(18,20,30)tb.BorderSizePixel=0 tb.ZIndex=20 tb.Parent=w Instance.new("UICorner",tb).CornerRadius=UDim.new(0,8)
local tbs,tcs={},{}
local function mt(pa,x,l,id)
local b=Instance.new"TextButton"b.Size=UDim2.new(0,85,1,-4)b.Position=UDim2.new(0,x,0,2)b.BackgroundColor3=id==c.t and Color3.fromRGB(30,34,50)or Color3.fromRGB(18,20,30)b.Text=l b.TextColor3=id==c.t and Color3.fromRGB(255,255,255)or Color3.fromRGB(140,150,170)b.Font=Enum.Font.GothamBold b.TextSize=11 b.AutoButtonColor=false b.ZIndex=21 b.Parent=pa Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
tbs[id]=b
local ct=Instance.new"Frame"ct.Size=UDim2.new(1,-16,1,-90)ct.Position=UDim2.new(0,8,0,82)ct.BackgroundTransparency=1 ct.Visible=id==c.t ct.ZIndex=20 ct.Parent=w
tcs[id]=ct
oc(b,function()c.t=id for id2,b2 in pairs(tbs)do if id2==id then b2.BackgroundColor3=Color3.fromRGB(30,34,50)b2.TextColor3=Color3.fromRGB(255,255,255)else b2.BackgroundColor3=Color3.fromRGB(18,20,30)b2.TextColor3=Color3.fromRGB(140,150,170)end end for id2,c2 in pairs(tcs)do c2.Visible=(id2==id)end end)
end
mt(tb,4,"Di chuyen","m")mt(tb,93,"Hack","h")mt(tb,182,"Chien dau","c")mt(tb,271,"Dinh vi","e")
local fc=Instance.new"TextButton"fc.Size=UDim2.new(0,c.fs,0,c.fs)fc.Position=UDim2.new(0.5,0,0.5,0)fc.AnchorPoint=Vector2.new(0.5,0.5)fc.BackgroundColor3=Color3.fromRGB(255,255,255)fc.BackgroundTransparency=0.85 fc.BorderSizePixel=2 fc.BorderColor3=Color3.fromRGB(255,255,255)fc.Text=""fc.AutoButtonColor=false fc.Visible=false fc.ZIndex=999 fc.Parent=sg Instance.new("UICorner",fc).CornerRadius=UDim.new(1,0)local function sc(pa,y,tx)local l=Instance.new"TextLabel"l.Size=UDim2.new(1,-16,0,18)l.Position=UDim2.new(0,8,0,y)l.BackgroundTransparency=1 l.Text=tx l.TextColor3=Color3.fromRGB(120,140,180)l.Font=Enum.Font.GothamBold l.TextSize=11 l.TextXAlignment=Enum.TextXAlignment.Left l.ZIndex=20 l.Parent=pa end
local function ms(pa,y,lb,vl,cb)
local r=Instance.new"Frame"r.Size=UDim2.new(1,-16,0,30)r.Position=UDim2.new(0,8,0,y)r.BackgroundTransparency=1 r.ZIndex=20 r.Parent=pa
local l=Instance.new"TextLabel"l.Size=UDim2.new(1,-60,1,0)l.Position=UDim2.new(0,4,0,0)l.BackgroundTransparency=1 l.Text=lb l.TextColor3=Color3.new(1,1,1)l.Font=Enum.Font.GothamBold l.TextSize=12 l.TextXAlignment=Enum.TextXAlignment.Left l.ZIndex=20 l.Parent=r
local t=Instance.new"TextButton"t.Size=UDim2.new(0,44,0,22)t.Position=UDim2.new(1,-44,0.5,-11)t.BackgroundColor3=vl and Color3.fromRGB(24,160,100)or Color3.fromRGB(55,60,80)t.Text=""t.AutoButtonColor=false t.ZIndex=21 t.Parent=r Instance.new("UICorner",t).CornerRadius=UDim.new(1,0)
local k=Instance.new"Frame"k.Size=UDim2.new(0,16,0,16)k.Position=vl and UDim2.new(1,-19,0.5,-8)or UDim2.new(0,3,0.5,-8)k.BackgroundColor3=Color3.new(1,1,1)k.BorderSizePixel=0 k.ZIndex=22 k.Parent=t Instance.new("UICorner",k).CornerRadius=UDim.new(1,0)
local st=vl
oc(t,function()st=not st t.BackgroundColor3=st and Color3.fromRGB(24,160,100)or Color3.fromRGB(55,60,80)k.Position=st and UDim2.new(1,-19,0.5,-8)or UDim2.new(0,3,0.5,-8)cb(st)end)
end
local function ml(pa,y,lb,mn,mx,vl,fn)
local l=Instance.new"TextLabel"l.Size=UDim2.new(1,-80,0,16)l.Position=UDim2.new(0,8,0,y)l.BackgroundTransparency=1 l.Text=lb l.TextColor3=Color3.fromRGB(180,190,210)l.Font=Enum.Font.GothamBold l.TextSize=11 l.TextXAlignment=Enum.TextXAlignment.Left l.ZIndex=20 l.Parent=pa
local v=Instance.new"TextLabel"v.Size=UDim2.new(0,60,0,16)v.Position=UDim2.new(1,-68,0,y)v.BackgroundTransparency=1 v.Text=tostring(vl)v.TextColor3=Color3.fromRGB(0,210,255)v.Font=Enum.Font.GothamBold v.TextSize=11 v.TextXAlignment=Enum.TextXAlignment.Right v.ZIndex=20 v.Parent=pa
local hi=Instance.new"TextButton"hi.Size=UDim2.new(1,-16,0,22)hi.Position=UDim2.new(0,8,0,y+16)hi.BackgroundTransparency=1 hi.Text=""hi.AutoButtonColor=false hi.ZIndex=21 hi.Parent=pa
local tr=Instance.new"Frame"tr.Size=UDim2.new(1,0,0,8)tr.Position=UDim2.new(0,0,0.5,-4)tr.BackgroundColor3=Color3.fromRGB(35,40,60)tr.BorderSizePixel=0 tr.ZIndex=21 tr.Parent=hi Instance.new("UICorner",tr).CornerRadius=UDim.new(1,0)
local fl=Instance.new"Frame"fl.Size=UDim2.new((vl-mn)/(mx-mn),0,1,0)fl.BackgroundColor3=Color3.fromRGB(0,210,255)fl.BorderSizePixel=0 fl.ZIndex=22 fl.Parent=tr Instance.new("UICorner",fl).CornerRadius=UDim.new(1,0)
local k=Instance.new"Frame"k.Size=UDim2.new(0,14,0,14)k.AnchorPoint=Vector2.new(0.5,0.5)k.Position=UDim2.new((vl-mn)/(mx-mn),0,0.5,0)k.BackgroundColor3=Color3.new(1,1,1)k.BorderSizePixel=0 k.ZIndex=23 k.Parent=tr Instance.new("UICorner",k).CornerRadius=UDim.new(1,0)
local function sx(x)local r2=math.clamp((x-tr.AbsolutePosition.X)/math.max(tr.AbsoluteSize.X,1),0,1)local v2=math.floor(mn+(mx-mn)*r2+0.5)local n=(v2-mn)/math.max(mx-mn,1)fl.Size=UDim2.new(n,0,1,0)k.Position=UDim2.new(n,0,0.5,0)v.Text=tostring(v2)fn(v2)end
hi.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then asa=sx ase=function()asa=nil ase=nil end sx(i.Position.X)end end)
end
local function mt2(pa,y,lb,opts,def,cb)
local r=Instance.new"Frame"r.Size=UDim2.new(1,-16,0,30)r.Position=UDim2.new(0,8,0,y)r.BackgroundTransparency=1 r.ZIndex=20 r.Parent=pa
local l=Instance.new"TextLabel"l.Size=UDim2.new(1,-140,1,0)l.Position=UDim2.new(0,4,0,0)l.BackgroundTransparency=1 l.Text=lb l.TextColor3=Color3.new(1,1,1)l.Font=Enum.Font.GothamBold l.TextSize=12 l.TextXAlignment=Enum.TextXAlignment.Left l.ZIndex=20 l.Parent=r
local st=def local btns={}
for i,opt in ipairs(opts)do
local b=Instance.new"TextButton"b.Size=UDim2.new(0,60,1,-6)b.Position=UDim2.new(1,-140+(i-1)*62,0,3)b.BackgroundColor3=st==opt and Color3.fromRGB(24,160,100)or Color3.fromRGB(55,60,80)b.Text=opt b.TextColor3=Color3.new(1,1,1)b.Font=Enum.Font.GothamBold b.TextSize=10 b.AutoButtonColor=false b.ZIndex=21 b.Parent=r Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
btns[opt]=b
oc(b,function()st=opt for k2,v2 in pairs(btns)do v2.BackgroundColor3=k2==st and Color3.fromRGB(24,160,100)or Color3.fromRGB(55,60,80)end cb(st)end)
end
end
sc(tcs["m"],8,"DI CHUYEN")ms(tcs["m"],26,"Chay Nhanh",false,function(v)c.s=v end)ml(tcs["m"],60,"Toc do",16,150,c.sp,function(v)c.sp=v end)ms(tcs["m"],102,"Bay (Fly)",false,function(v)c.f=v p.Visible=v if not v then c.u=false c.d=false end end)
sc(tcs["h"],8,"HACK")ms(tcs["h"],26,"Xuyen Tuong",false,function(v)c.n=v end)ms(tcs["h"],60,"God Mode",false,function(v)c.g=v end)
sc(tcs["c"],8,"CHIEN DAU")ms(tcs["c"],26,"Aimbot",false,function(v)c.a=v fc.Visible=v end)ml(tcs["c"],60,"Vong FOV",100,500,c.fs,function(v)c.fs=v fc.Size=UDim2.new(0,v,0,v)end)mt2(tcs["c"],94,"Aim vao",{"Dau","Nguoi"},c.am=="h"and"Dau"or"Nguoi",function(v)c.am=v=="Dau"and"h"or"p"end)ms(tcs["c"],124,"Kill Aura",false,function(v)c.ar=v end)ml(tcs["c"],154,"Khoang cach",10,100,c.amr,function(v)c.amr=v end)
sc(tcs["e"],8,"HIEN THI")ms(tcs["e"],26,"Dinh Vi Nguoi Choi",false,function(v)c.e=v end)ms(tcs["e"],60,"Dinh Vi Vat Pham",false,function(v)c.i=v end)ms(tcs["e"],94,"Khung Xuong ESP",false,function(v)c.k=v end)
local si=Instance.new"TextLabel"si.Size=UDim2.new(0,80,0,16)si.Position=UDim2.new(1,-88,1,-20)si.BackgroundTransparency=1 si.Text="Q.Hung"si.TextColor3=Color3.fromRGB(90,100,120)si.Font=Enum.Font.GothamBold si.TextSize=11 si.TextXAlignment=Enum.TextXAlignment.Right si.ZIndex=20 si.Parent=w
local upB=Instance.new"TextButton"upB.Size=UDim2.new(1,-10,0,50)upB.Position=UDim2.new(0,5,0,5)upB.BackgroundColor3=Color3.fromRGB(22,36,52)upB.Text="LEN"upB.TextColor3=Color3.new(1,1,1)upB.Font=Enum.Font.GothamBold upB.TextSize=12 upB.AutoButtonColor=false upB.ZIndex=20 upB.Parent=p Instance.new("UICorner",upB).CornerRadius=UDim.new(0,8)
local dnB=Instance.new"TextButton"dnB.Size=UDim2.new(1,-10,0,50)dnB.Position=UDim2.new(0,5,1,-55)dnB.BackgroundColor3=Color3.fromRGB(44,22,36)dnB.Text="XUONG"dnB.TextColor3=Color3.new(1,1,1)dnB.Font=Enum.Font.GothamBold dnB.TextSize=11 dnB.AutoButtonColor=false dnB.ZIndex=20 dnB.Parent=p Instance.new("UICorner",dnB).CornerRadius=UDim.new(0,8)
local function hold(b,k)b.InputBegan:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then c[k]=true end end)b.InputEnded:Connect(function(i)if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then c[k]=false end end)end
hold(upB,"u")hold(dnB,"d")local ef=Instance.new"Folder"ef.Name="HE"ef.Parent=sg local ec={}
local function ce(pl)if pl==lp or ec[pl]then return end local b=Instance.new"Frame"b.BackgroundTransparency=1 b.BorderSizePixel=2 b.BorderColor3=Color3.fromRGB(255,255,255)b.Visible=false b.Parent=ef local n=Instance.new"TextLabel"n.Size=UDim2.new(0,120,0,14)n.BackgroundTransparency=1 n.Text=pl.Name n.TextColor3=Color3.fromRGB(255,255,255)n.TextStrokeTransparency=0 n.Font=Enum.Font.GothamBold n.TextSize=11 n.Parent=b ec[pl]={b=b,n=n}end
local function re(pl)if ec[pl]then ec[pl].b:Destroy()ec[pl]=nil end end
P.PlayerAdded:Connect(ce)P.PlayerRemoving:Connect(re)for _,p in ipairs(P:GetPlayers())do ce(p)end
local ief=Instance.new"Folder"ief.Name="HI"ief.Parent=sg local ic={}
local function ii(pt)
if not pt:IsA"BasePart"and not pt:IsA"Model"then return false end
local n=pt.Name:lower()
local kws={"item","pickup","collect","loot","fruit","berry","apple","banana","bomb","chest","coin","gem","potion","food","weapon","sword","gun"}
for _,kw in ipairs(kws)do if n:find(kw)then return true end end
if pt:GetAttribute"Item"or pt:GetAttribute"Pickup"or pt:GetAttribute"Collectible"then return true end
local pr=pt.Parent
if pr then local pn=pr.Name:lower()for _,kw in ipairs(kws)do if pn:find(kw)then return true end end end
if pt:FindFirstChildOfClass"ProximityPrompt"or pt:FindFirstChildOfClass"ClickDetector"then return true end
return false
end
local function ci(it)if ic[it]then return end local b=Instance.new"Frame"b.BackgroundTransparency=1 b.BorderSizePixel=2 b.BorderColor3=Color3.fromRGB(255,255,255)b.Visible=false b.Parent=ief local n=Instance.new"TextLabel"n.Size=UDim2.new(0,100,0,14)n.BackgroundTransparency=1 n.Text=it.Name n.TextColor3=Color3.fromRGB(255,255,255)n.TextStrokeTransparency=0 n.Font=Enum.Font.GothamBold n.TextSize=10 n.Parent=b ic[it]={b=b,n=n}end
local function ri(it)if ic[it]then ic[it].b:Destroy()ic[it]=nil end end
local function si2()for _,it in ipairs(W:GetDescendants())do if ii(it)then ci(it)end end end
W.DescendantAdded:Connect(function(d)if ii(d)then task.wait(0.1)ci(d)end end)W.DescendantRemoving:Connect(function(d)if ic[d]then ri(d)end end)si2()
local sf=Instance.new"Folder"sf.Name="HS"sf.Parent=sg local skc={}
local function cs(pl)
if pl==lp or skc[pl]then return end
local sk={}
local ps={{"h","t"},{"t","la"},{"t","ra"},{"t","ll"},{"t","rl"}}
for _,pr in ipairs(ps)do
local ln=Instance.new"Frame"ln.BackgroundColor3=Color3.fromRGB(255,255,255)ln.BorderSizePixel=0 ln.Visible=false ln.ZIndex=100 ln.Parent=sf
sk[pr[1].."_"..pr[2]]=ln
end
skc[pl]=sk
end
local function rs(pl)if skc[pl]then for _,ln in pairs(skc[pl])do ln:Destroy()end skc[pl]=nil end end
P.PlayerAdded:Connect(cs)P.PlayerRemoving:Connect(rs)for _,p in ipairs(P:GetPlayers())do cs(p)end
local function gp2(ch,ns)for _,n in ipairs(ns)do local p=ch:FindFirstChild(n)if p then return p end end return nil end
local function dl(ln,p1,p2,cm)
local s1,v1=cm:WorldToViewportPoint(p1)local s2,v2=cm:WorldToViewportPoint(p2)
if not(v1 and v2)then ln.Visible=false return end
local dx,dy=s2.X-s1.X,s2.Y-s1.Y local dist=math.sqrt(dx*dx+dy*dy)
if dist<1 then ln.Visible=false return end
ln.Visible=true ln.Size=UDim2.new(0,dist,0,2)ln.Position=UDim2.new(0,(s1.X+s2.X)/2-dist/2,0,(s1.Y+s2.Y)/2-1)ln.Rotation=math.deg(math.atan2(dy,dx))
endlocal function ef2(r)if fv then fv:Destroy()end fv=Instance.new"BodyVelocity"fv.Name="HFV"fv.MaxForce=Vector3.new(math.huge,math.huge,math.huge)fv.Velocity=Vector3.zero fv.P=10000 fv.Parent=r end
local function df()if fv then fv:Destroy()fv=nil end end
R.Heartbeat:Connect(function(dt)
local ch=lp.Character local hu=ch and ch:FindFirstChildOfClass"Humanoid"local rt=ch and(ch:FindFirstChild"HumanoidRootPart"or ch.PrimaryPart)
if not hu or not rt then return end
if c.f and not fp then ef2(rt)elseif not c.f and fp then df()end
fp=c.f
local vs=c.s and c.sp or 16
hu.WalkSpeed=vs
if c.g then pcall(function()if not ch:FindFirstChild"ForceField"then Instance.new("ForceField").Parent=ch end hu.Health=hu.MaxHealth end)end
if c.s and not c.f then
if not sv or not sv.Parent then sv=Instance.new"BodyVelocity"sv.MaxForce=Vector3.new(math.huge,0,math.huge)sv.P=10000 sv.Parent=rt end
local md=hu.MoveDirection sv.Velocity=md.Magnitude>0.001 and(md.Unit*vs)or Vector3.zero
elseif sv then sv:Destroy()sv=nil end
if c.f and fv and fv.Parent then
local md=hu.MoveDirection local fl=Vector3.new(md.X,0,md.Z)
local hv=fl.Magnitude>0.001 and(fl.Unit*vs)or Vector3.zero
local vv=(c.u and vs or 0)-(c.d and vs or 0)
fv.Velocity=Vector3.new(hv.X,vv,hv.Z)
end
if c.ar then
for _,pl in ipairs(P:GetPlayers())do
if pl~=lp and pl.Character then
local eh=pl.Character:FindFirstChildOfClass"Humanoid"local er=pl.Character:FindFirstChild"HumanoidRootPart"
if eh and er and eh.Health>0 and(er.Position-rt.Position).Magnitude<=c.amr then pcall(function()eh.Health=0 end)end
end
end
end
if c.n then for _,pt in ipairs(ch:GetDescendants())do if pt:IsA"BasePart"then pcall(function()pt.CanCollide=false end)end end end
end)
R.RenderStepped:Connect(function()
local cm=W.CurrentCamera if not cm then return end
if c.a and fc.Visible then
local ch=lp.Character local rt=ch and ch:FindFirstChild"HumanoidRootPart"
if rt then
local cc=Vector2.new(cm.ViewportSize.X/2,cm.ViewportSize.Y/2)local rd=c.fs/2
if at and at.Parent then
local eh=at.Parent:FindFirstChildOfClass"Humanoid"local er=at
if eh and er and eh.Health>0 then
local sp,vis=cm:WorldToViewportPoint(er.Position)
local d=(Vector2.new(sp.X,sp.Y)-cc).Magnitude
if vis and d<=rd then pcall(function()cm.CFrame=CFrame.new(cm.CFrame.Position,er.Position)end)else at=nil end
else at=nil end
else
at=nil local best,bestD=nil,rd
for _,pl in ipairs(P:GetPlayers())do
if pl~=lp and pl.Character then
local ch2=pl.Character local eh=ch2:FindFirstChildOfClass"Humanoid"
local tp=c.am=="h"and gp2(ch2,{"Head"})or ch2:FindFirstChild"HumanoidRootPart"
if eh and tp and eh.Health>0 then
local sp,vis=cm:WorldToViewportPoint(tp.Position)
if vis then local d=(Vector2.new(sp.X,sp.Y)-cc).Magnitude if d<bestD then bestD=d best=tp end end
end
end
end
at=best
if best then pcall(function()cm.CFrame=CFrame.new(cm.CFrame.Position,best.Position)end)end
end
end
else at=nil end
if not c.e then for _,d in pairs(ec)do d.b.Visible=false end else for pl,d in pairs(ec)do local ch=pl.Character local hr=ch and ch:FindFirstChild"HumanoidRootPart"local hu=ch and ch:FindFirstChildOfClass"Humanoid"if hr and hu and hu.Health>0 then local sp,on=cm:WorldToViewportPoint(hr.Position+Vector3.new(0,3,0))if on then d.b.Visible=true d.b.Size=UDim2.new(0,40,0,40)d.b.Position=UDim2.new(0,sp.X-20,0,sp.Y-20)d.n.Position=UDim2.new(0,-40,0,-16)else d.b.Visible=false end else d.b.Visible=false end end end
if not c.i then for _,d in pairs(ic)do d.b.Visible=false end else for it,d in pairs(ic)do local pos=it:IsA"BasePart"and it.Position or(it:IsA"Model"and it.PrimaryPart and it.PrimaryPart.Position)if pos then local sp,on=cm:WorldToViewportPoint(pos)if on then d.b.Visible=true d.b.Size=UDim2.new(0,30,0,30)d.b.Position=UDim2.new(0,sp.X-15,0,sp.Y-15)d.n.Position=UDim2.new(0,-35,0,-14)else d.b.Visible=false end else d.b.Visible=false end end end
if not c.k then for _,sk in pairs(skc)do for _,ln in pairs(sk)do ln.Visible=false end end
else
for pl,sk in pairs(skc)do
local ch=pl.Character local hu=ch and ch:FindFirstChildOfClass"Humanoid"
if ch and hu and hu.Health>0 then
local hd=gp2(ch,{"Head"})local ts=gp2(ch,{"UpperTorso","Torso","HumanoidRootPart"})
local la=gp2(ch,{"LeftUpperArm","Left Arm"})local ra=gp2(ch,{"RightUpperArm","Right Arm"})
local ll=gp2(ch,{"LeftUpperLeg","Left Leg"})local rl=gp2(ch,{"RightUpperLeg","Right Leg"})
if hd and ts then dl(sk.h_t,hd.Position,ts.Position,cm)else if sk.h_t then sk.h_t.Visible=false end end
if ts and la then dl(sk.t_la,ts.Position,la.Position,cm)else if sk.t_la then sk.t_la.Visible=false end end
if ts and ra then dl(sk.t_ra,ts.Position,ra.Position,cm)else if sk.t_ra then sk.t_ra.Visible=false end end
if ts and ll then dl(sk.t_ll,ts.Position,ll.Position,cm)else if sk.t_ll then sk.t_ll.Visible=false end end
if ts and rl then dl(sk.t_rl,ts.Position,rl.Position,cm)else if sk.t_rl then sk.t_rl.Visible=false end end
else for _,ln in pairs(sk)do ln.Visible=false end end
end
end
end)
print("Hung Mod Loaded!")
