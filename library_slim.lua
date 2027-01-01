-- =====================================================================
-- Aether UI - consolidated single file (compact build)
-- Base 4.0 + patches 4.1 .. 9.1 merged into one file.
-- Public API, saved-file formats and worker endpoints are unchanged.
-- Dense layout: same token stream as the full build (verified), so
-- behaviour is identical; only whitespace and comments were removed.
-- =====================================================================
-- SECTION 1 - SERVICES, HELPERS, UTIL & THEME
local cloneref=cloneref or function (o)return o end local function Svc(n)return cloneref(game:GetService(n))end local Players=Svc("Players")local RunService=Svc("RunService")
local UIS=Svc("UserInputService")local TweenService=Svc("TweenService")local HttpService=Svc("HttpService")local CoreGui=Svc("CoreGui")local Stats=Svc("Stats")
local GuiService=Svc("GuiService")local Market=Svc("MarketplaceService")local Teleport=Svc("TeleportService")local TextService=Svc("TextService")local LocalPlayer=Players.LocalPlayer
local function PickFont(...)
		for _,n in ipairs({...})do
				local ok,f=pcall(function ()return Enum.Font[n]end)if ok and f then return f end
		end return Enum.Font.Gotham
end
local Lib={Version="4.0.0",Name="Aether",ConfigFolder="Aether",Flags={},Options={},Toggles={},Registry={},Connections={},Keybinds={},Panels={},Rainbows={},
Unloaded=false,Visible=true,Popup=nil,Scale=1,NotifyEnabled=true,UserScaled=false,ESPOptions={},ESPHooks={},PreviewTarget=nil,ImgAssets={},PreviewCache={},BlockList={},
LinkPreviews=true,ShowImages=true,ShareServer=true,Touch=UIS.TouchEnabled and not UIS.KeyboardEnabled,ToggleKey=Enum.KeyCode.RightShift,AnimMode="Full",AnimSpeed=1,ShowPill=true,Font=PickFont("BuilderSansMedium",
"GothamMedium"),FontBold=PickFont("BuilderSansBold","GothamBold"),IconSources={"https://raw.githubusercontent.com/Footagesus/Icons/main/Main.lua",
"https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua",},CustomIcons={},DefaultChatUrl="https://aether-chat.j6n7.workers.dev",PtrShift=Vector2.zero,StartTime=os.clock(),}
Lib.Theme={Bg=Color3.fromRGB(14,14,17),Surface=Color3.fromRGB(18,18,22),Card=Color3.fromRGB(21,21,26),Field=Color3.fromRGB(29,29,35),
FieldHover=Color3.fromRGB(37,37,44),Stroke=Color3.fromRGB(40,40,48),Accent=Color3.fromRGB(86,182,170),OnAccent=Color3.fromRGB(10,16,15),Text=Color3.fromRGB(226,
228,234),SubText=Color3.fromRGB(140,144,157),Dim=Color3.fromRGB(92,95,107),Good=Color3.fromRGB(92,184,128),Bad=Color3.fromRGB(224,96,104),
Warn=Color3.fromRGB(222,174,86),}
Lib.Themes={Dark={Bg=Color3.fromRGB(14,14,17),Surface=Color3.fromRGB(18,18,22),Card=Color3.fromRGB(21,21,26),Field=Color3.fromRGB(29,29,35),
FieldHover=Color3.fromRGB(37,37,44),Stroke=Color3.fromRGB(40,40,48),Text=Color3.fromRGB(226,228,234),SubText=Color3.fromRGB(140,144,157),Dim=Color3.fromRGB(92,
95,107)},Midnight={Bg=Color3.fromRGB(9,11,20),Surface=Color3.fromRGB(13,16,28),Card=Color3.fromRGB(16,20,34),Field=Color3.fromRGB(24,29,48),
FieldHover=Color3.fromRGB(32,38,62),Stroke=Color3.fromRGB(36,43,68),Text=Color3.fromRGB(224,230,245),SubText=Color3.fromRGB(135,146,175),Dim=Color3.fromRGB(86,
96,125)},Graphite={Bg=Color3.fromRGB(24,24,26),Surface=Color3.fromRGB(30,30,33),Card=Color3.fromRGB(35,35,38),Field=Color3.fromRGB(45,45,49),
FieldHover=Color3.fromRGB(56,56,61),Stroke=Color3.fromRGB(62,62,68),Text=Color3.fromRGB(235,235,238),SubText=Color3.fromRGB(160,160,168),Dim=Color3.fromRGB(110,
110,118)},Mocha={Bg=Color3.fromRGB(19,15,14),Surface=Color3.fromRGB(25,20,18),Card=Color3.fromRGB(30,24,22),Field=Color3.fromRGB(41,33,30),
FieldHover=Color3.fromRGB(53,43,39),Stroke=Color3.fromRGB(60,49,45),Text=Color3.fromRGB(240,230,224),SubText=Color3.fromRGB(165,148,139),Dim=Color3.fromRGB(115,
99,91)},Forest={Bg=Color3.fromRGB(12,17,14),Surface=Color3.fromRGB(16,22,18),Card=Color3.fromRGB(19,27,22),Field=Color3.fromRGB(27,38,31),
FieldHover=Color3.fromRGB(35,49,40),Stroke=Color3.fromRGB(40,56,46),Text=Color3.fromRGB(222,236,227),SubText=Color3.fromRGB(135,160,144),Dim=Color3.fromRGB(88,
109,96)},Light={Bg=Color3.fromRGB(244,245,248),Surface=Color3.fromRGB(236,238,243),Card=Color3.fromRGB(255,255,255),Field=Color3.fromRGB(230,233,240),
FieldHover=Color3.fromRGB(218,222,232),Stroke=Color3.fromRGB(206,211,223),Text=Color3.fromRGB(28,31,40),SubText=Color3.fromRGB(88,94,110),Dim=Color3.fromRGB(140,
146,162)},Glass={Bg=Color3.fromRGB(10,10,12),Surface=Color3.fromRGB(16,16,20),Card=Color3.fromRGB(22,22,26),Field=Color3.fromRGB(30,30,36),
FieldHover=Color3.fromRGB(42,42,50),Stroke=Color3.fromRGB(68,70,80),Accent=Color3.fromRGB(238,240,245),OnAccent=Color3.fromRGB(14,14,18),Text=Color3.fromRGB(242,243,246),SubText=Color3.fromRGB(162,165,176),Dim=Color3.fromRGB(104,108,120)},}
local function Merge(d,g)
		local o={}for k,v in pairs(d)do o[k]=v end for k,v in pairs(g or {})do o[k]=v end return o
end local function Round(n,d)local m=10^(d or 0)return math.floor(n*m+0.5)/m end local function Clamp(n,a,b)return math.max(a,math.min(b,n))end local function Lerp(a,b,t)return a+(b-a)*t end
local function Map(n,a,b,c,d)if b==a then return c end return c+(n-a)*(d-c)/(b-a)end local function Trim(s)return (tostring(s):gsub("^%s+",""):gsub("%s+$",""))end
local function IndexOf(t,v)for i,x in ipairs(t)do if x==v then return i end end end local function H(n)return Lib.Touch and math.floor(n*1.1+0.5)or n end
local function ToHex(c)return string.format("%02X%02X%02X",math.floor(c.R*255+0.5),math.floor(c.G*255+0.5),math.floor(c.B*255+0.5))end local function FromHex(hex)
		hex=tostring(hex):gsub("#","")if #hex==3 then hex=hex:sub(1,1):rep(2)..hex:sub(2,2):rep(2)..hex:sub(3,3):rep(2)end if #hex~=6 then return nil end
		local r,g,b=tonumber(hex:sub(1,2),16),tonumber(hex:sub(3,4),16),tonumber(hex:sub(5,6),16)if not (r and g and b)then return nil end return Color3.fromRGB(r,g,b)
end local function Clock(sec)
		sec=math.max(0,math.floor(sec))local h,m,s=math.floor(sec/3600),math.floor(sec%3600/60),sec%60 if h>0 then return string.format("%dh %02dm %02ds",h,m,s)end
		return string.format("%dm %02ds",m,s)
end local function Measure(text,size,font,maxW)
		local ok,v=pcall(function ()return TextService:GetTextSize(text,size,font,Vector2.new(maxW,10000))end)if ok and v then return v end return Vector2.new(maxW,size+2)
end local function CloneChar(char)
		local saved={}for _,d in ipairs(char:GetDescendants())do
				if not d.Archivable then
						table.insert(saved,d)pcall(function ()d.Archivable=true end)
				end
		end local was=char.Archivable pcall(function ()char.Archivable=true end)local ok,clone=pcall(function ()return char:Clone()end)pcall(function ()char.Archivable=was end)
		for _,d in ipairs(saved)do pcall(function ()d.Archivable=false end)end if ok and clone then return clone end
end Lib.Util={Merge=Merge,Round=Round,Clamp=Clamp,Lerp=Lerp,Map=Map,Trim=Trim,ToHex=ToHex,FromHex=FromHex,Clock=Clock}local function Safe(fn,...)
		if type(fn)~="function"then return end local ok,err=pcall(fn,...)if not ok then warn("[Aether] "..tostring(err))end return ok
-- SECTION 2 - CORE UI FACTORIES, ICONS, POPUPS, TOOLTIPS, INPUT
end local STAGE={}local Signal={}Signal.__index=Signal function Signal.new()return setmetatable({_h={}},Signal)end function Signal:Connect(fn)
		local h={fn=fn,alive=true}table.insert(self._h,h)return {Disconnect=function ()h.alive=false end}
end function Signal:Fire(...)
		for i=#self._h,1,-1 do if not self._h[i].alive then table.remove(self._h,i)end end for _,h in ipairs(self._h)do if h.alive then Safe(h.fn,...)end end
end function Lib:Connect(signal,fn)
		local c=signal:Connect(fn)table.insert(self.Connections,c)return c
end function Lib:Themed(inst,prop,key)
		table.insert(self.Registry,{inst,prop,key})inst[prop]=self.Theme[key]
end STAGE.Lib_SetThemeColor_1=function (self,key,color)
		self.Theme[key]=color for i=#self.Registry,1,-1 do
				local r=self.Registry[i]if r[1].Parent==nil then
						table.remove(self.Registry,i)
				elseif r[3]==key then
						pcall(function ()r[1][r[2]]=color end)
				end
		end
end Lib.SetThemeColor=STAGE.Lib_SetThemeColor_1
Lib._Modals={}
function Lib:_RefreshModalsTheme()
	for i=#self._Modals,1,-1 do
		local m=self._Modals[i]
		if not m or not m.Gui or not m.Gui.Parent then
			table.remove(self._Modals,i)
		elseif m.RefreshTheme then
			pcall(m.RefreshTheme,m)
		end
	end
end
do
	local _origSTC=Lib.SetThemeColor
	function Lib:SetThemeColor(key,color)
		local res=_origSTC(self,key,color)
		self:_RefreshModalsTheme()
		return res
	end
end
function Lib:SetAccent(color)
		local lum=0.299*color.R+0.587*color.G+0.114*color.B self:SetThemeColor("OnAccent",lum>0.55 and Color3.fromRGB(10,12,16)or Color3.new(1,1,1))self:SetThemeColor("Accent",color)
		local w=self.MainWindow
		if w then
			if w._RestyleDock then w:_RestyleDock()end
			if w.Tabs then for _,t in ipairs(w.Tabs)do if t.Rail and t.Rail.Style then t.Rail:Style(t==w.ActiveTab,true)end end end
		end
end Lib.Glass,Lib.GlassT={},0 function Lib:_Glass(inst,mult)
		table.insert(self.Glass,{inst,mult or 1})inst.BackgroundTransparency=Clamp(self.GlassT*(mult or 1),0,1)
end function Lib:SetGlass(t)
		self.GlassT=Clamp(tonumber(t)or 0,0,0.8)for i=#self.Glass,1,-1 do
				local g=self.Glass[i]if g[1].Parent==nil then table.remove(self.Glass,i)else g[1].BackgroundTransparency=Clamp(self.GlassT*g[2],0,1)end
		end
end function Lib:SetTheme(name)
		local t=self.Themes[name]if not t then return false end for k,v in pairs(t)do self:SetThemeColor(k,v)end
		if name=="Glass"then
			self:SetGlass(0.24)
			local w=self.MainWindow if w and w._RestyleDock then w:_RestyleDock()end
		elseif self._lastTheme=="Glass"then
			local op=self.Options and self.Options.WinOpacity and (tonumber(self.Options.WinOpacity.Value)or 0)or 0
			self:SetGlass(op/100)
		end
		self._lastTheme=name
		local w=self.MainWindow
		if w and w.Tabs then for _,t in ipairs(w.Tabs)do if t.Rail and t.Rail.Style then t.Rail:Style(t==w.ActiveTab,true)end end end
		if self._Tables then for _,tb in ipairs(self._Tables)do if tb._RefreshTheme then pcall(tb._RefreshTheme,tb)end end end
		return true
end local TextClasses={TextLabel=true,TextButton=true,TextBox=true}
local BorderClasses={Frame=true,ScrollingFrame=true,TextButton=true,TextLabel=true,TextBox=true,ImageLabel=true,ImageButton=true,ViewportFrame=true}local function New(class,props,children)
		local inst=Instance.new(class)props=props or {}local theme,parent=props.Theme,props.Parent if BorderClasses[class]then inst.BorderSizePixel=0 end if TextClasses[class]then
				inst.BackgroundTransparency=1 inst.Font=Lib.Font inst.TextSize=13 if class=="TextButton"then inst.AutoButtonColor=false end if class=="TextBox"then inst.ClearTextOnFocus=false end
				if props.TextColor3==nil and not (theme and theme.TextColor3)then
						theme=theme or {}theme.TextColor3="Text"
				end
		end if class=="ImageLabel"or class=="ImageButton"then inst.BackgroundTransparency=1 end if class=="ScrollingFrame"then
				inst.BackgroundTransparency=1 inst.ScrollBarImageColor3=Lib.Theme.Stroke inst.ScrollBarThickness=3 inst.CanvasSize=UDim2.new()inst.ScrollingDirection=Enum.ScrollingDirection.Y
				inst.BottomImage="rbxasset://textures/ui/Scroll/scroll-middle.png"inst.TopImage="rbxasset://textures/ui/Scroll/scroll-middle.png"
				inst.MidImage="rbxasset://textures/ui/Scroll/scroll-middle.png"
		end for k,v in pairs(props)do if k~="Theme"and k~="Parent"then inst[k]=v end end if theme then for prop,key in pairs(theme)do Lib:Themed(inst,prop,key)end end
		for _,child in ipairs(children or {})do child.Parent=inst end if parent then inst.Parent=parent end return inst
end local function Corner(p,r)return New("UICorner",{CornerRadius=UDim.new(0,r or 5),Parent=p})end local function Stroke(p,key,th,tr)
		return New("UIStroke",{Thickness=th or 1,Transparency=tr or 0,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Theme={Color=key or "Stroke"},Parent=p})
end local function Pad(p,l,t,r,b)
		return New("UIPadding",{PaddingLeft=UDim.new(0,l or 0),PaddingTop=UDim.new(0,t or l or 0),PaddingRight=UDim.new(0,r or l or 0),PaddingBottom=UDim.new(0,b or t or l or 0),Parent=p})
end local function List(p,pad,dir,ha,va)
		return New("UIListLayout",{Padding=UDim.new(0,pad or 0),FillDirection=dir or Enum.FillDirection.Vertical,HorizontalAlignment=ha or Enum.HorizontalAlignment.Left,
		VerticalAlignment=va or Enum.VerticalAlignment.Top,SortOrder=Enum.SortOrder.LayoutOrder,Parent=p})
end local function AnimDur(d)
	if Lib.AnimMode=="Off"then return 0 end
	local mult=(Lib.AnimMode=="Fast")and 0.55 or 1
	local spd=math.max(0.25,tonumber(Lib.AnimSpeed)or 1)
	return math.max(0.01,(d or 0.14)*mult/spd)
end
local function CreateCornerGrip(parent,radius,zBase)
	local r=math.max(6,tonumber(radius)or 10)
	local z=zBase or 50
	local grip=New("TextButton",{Name="ResizeGrip",Text="",Size=UDim2.fromOffset(math.max(20,r+10),math.max(20,r+10)),AnchorPoint=Vector2.new(1,1),Position=UDim2.fromScale(1,1),ZIndex=z,AutoButtonColor=false,BackgroundTransparency=1,Parent=parent})
	local clip=New("Frame",{Name="ArcClip",AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,2,1,2),Size=UDim2.fromOffset(r+6,r+6),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=z,Parent=grip})
	local ring=New("Frame",{Name="ArcRing",AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-2,1,-2),Size=UDim2.fromOffset(r*2+2,r*2+2),BackgroundTransparency=1,ZIndex=z+1,Parent=clip})
	Corner(ring,r+1)
	local st=Instance.new("UIStroke")
	st.Thickness=2.2
	st.Color=Lib.Theme.SubText
	st.Transparency=0.35
	st.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
	st.Parent=ring
	local function SetActive(on)
		local col=on and Lib.Theme.Accent or Lib.Theme.SubText
		local tr=on and 0 or 0.35
		local th=on and 2.8 or 2.2
		TweenService:Create(st,TweenInfo.new(AnimDur(0.11),Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Color=col,Transparency=tr,Thickness=th}):Play()
	end
	return grip,st,SetActive
end
local function AttachRipple(btn,tintKey)
	if not btn or not btn:IsA("GuiButton")then return end
	btn.ClipsDescendants=true
	btn.InputBegan:Connect(function (input)
		if not Lib.IsPress or not Lib.IsPress(input)or AnimDur(0.1)<=0 then return end
		local p=Lib.Pointer(input)-btn.AbsolutePosition
		local sz=btn.AbsoluteSize
		local maxD=math.max(sz.X,sz.Y)*2.2
		local r=New("Frame",{Name="Ripple",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromOffset(p.X,p.Y),Size=UDim2.fromOffset(8,8),BackgroundTransparency=0.76,ZIndex=btn.ZIndex+1,Theme={BackgroundColor3=tintKey or "Text"},Parent=btn})
		Corner(r,maxD/2)
		Lib.Tween(r,{Size=UDim2.fromOffset(maxD,maxD),BackgroundTransparency=1},0.34,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		task.delay(math.max(AnimDur(0.36),0.04),function ()if r.Parent then r:Destroy()end end)
	end)
end
local function AttachOverscroll(sf)
	if not sf or not sf:IsA("ScrollingFrame")then return end
	local child=nil
	local resetGen=0
	local offset=0
	sf.InputChanged:Connect(function (i)
		if i.UserInputType~=Enum.UserInputType.MouseWheel or AnimDur(0.1)<=0 then return end
		if not child or not child.Parent then
			for _,c in ipairs(sf:GetChildren())do if c:IsA("Frame")then child=c break end end
		end
		if not child then return end
		local maxY=math.max(0,sf.AbsoluteCanvasSize.Y-sf.AbsoluteSize.Y)
		local dir=i.Position.Z
		local atTop=(sf.CanvasPosition.Y<=1 and dir>0)
		local atBot=(sf.CanvasPosition.Y>=maxY-1 and dir<0)
		if not atTop and not atBot then return end
		resetGen=resetGen+1 local g=resetGen
		local step=dir*7
		offset=Clamp(offset+step,-12,12)
		local damped=offset/(1+math.abs(offset)/14)
		child.Position=UDim2.fromOffset(0,damped)
		task.delay(0.08,function ()
			if resetGen==g and child and child.Parent then
				offset=0
				Lib.Tween(child,{Position=UDim2.fromOffset(0,0)},0.26,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
			end
		end)
	end)
end
local function Tween(inst,props,d,style,dir)
	if typeof(inst)=="Instance"and type(props)=="table"then
		if props.BackgroundTransparency~=nil and (inst:GetAttribute("p75bar")or inst:GetAttribute("p70flat"))then
			local rest,n={},0 for k,v in pairs(props)do
				if k~="BackgroundTransparency"then rest[k]=v n=n+1 end
			end if n==0 then
				return {Completed=Signal.new(),Cancel=function ()end,Play=function ()end,Pause=function ()end}
			end props=rest
		end
	end
	local dur=AnimDur(d or 0.14)
	if dur<=0 then
		for k,v in pairs(props)do pcall(function ()inst[k]=v end)end
		return {Completed=Signal.new(),Cancel=function ()end,Play=function ()end,Pause=function ()end}
	end
	local t=TweenService:Create(inst,TweenInfo.new(dur,style or Enum.EasingStyle.Quad,dir or Enum.EasingDirection.Out),props)t:Play()return t
end local function Sink(f)f.Active=true return f end Lib.New,Lib.Corner,Lib.Stroke,Lib.Pad,Lib.List,Lib.Tween,Lib.Sink=New,Corner,Stroke,Pad,List,Tween,Sink
Lib.AttachRipple,Lib.AttachOverscroll,Lib.AnimDur=AttachRipple,AttachOverscroll,AnimDur
Lib.AddTopHighlight=function (f,inset)
	local pad=inset or 6
	return New("Frame",{Name="CardTopHighlight",Size=UDim2.new(1,-pad*2,0,1),Position=UDim2.fromOffset(pad,0),BackgroundColor3=WHITE,BackgroundTransparency=0.94,BorderSizePixel=0,ZIndex=2,Parent=f})
end
local X,Y=Enum.AutomaticSize.X,Enum.AutomaticSize.Y local LEFT,CENTER,RIGHT=Enum.TextXAlignment.Left,Enum.TextXAlignment.Center,Enum.TextXAlignment.Right local WHITE=Color3.new(1,1,1)
local function Wrap(label,container,extra,minH)
		label.TextWrapped=true label.AutomaticSize=Enum.AutomaticSize.None minH=minH or 14 local function Fit()
				if setthreadidentity then pcall(setthreadidentity,8)end
				pcall(function ()
						if not label.Parent then return end local h=math.max(math.ceil(label.TextBounds.Y),minH)local sx=label.Size.X
						if label.Size.Y.Offset~=h then label.Size=UDim2.new(sx.Scale,sx.Offset,0,h)end if container and container.Parent then
								local cs=container.Size container.Size=UDim2.new(cs.X.Scale,cs.X.Offset,0,h+(extra or 0))
						end
				end)
		end label:GetPropertyChangedSignal("TextBounds"):Connect(Fit)label:GetPropertyChangedSignal("AbsoluteSize"):Connect(Fit)label:GetPropertyChangedSignal("Text"):Connect(function ()task.defer(Fit)end)Fit()task.defer(Fit)
end function Lib.KnobOn()
		local c=Lib.Theme.Accent return (0.299*c.R+0.587*c.G+0.114*c.B)>0.6 and Lib.Theme.OnAccent or WHITE
end local function Fetch(url)
		local ok,body=pcall(function ()return game:HttpGet(url)end)if ok and type(body)=="string"and #body>0 then return body end
		local req=(syn and syn.request)or request or http_request or (http and http.request)or (fluxus and fluxus.request)if req then
				local ok2,res=pcall(req,{Url=url,Method="GET"})if ok2 and type(res)=="table"and res.StatusCode==200 and type(res.Body)=="string"then return res.Body end
		end
end local IconMod,IconInit,IconCache=nil,false,{}local function Probe(mod)
		local ok,r=pcall(function ()local fn=mod.Icon or mod.GetIcon or mod.icon return fn("x")end)return ok and r~=nil
end local function InitIcons()
		if IconInit then return end IconInit=true for _,src in ipairs(Lib.IconSources)do
				local body=Fetch(src)local fn=body and loadstring(body)if fn then
						local ok,mod=pcall(fn)if ok and type(mod)=="table"then
								if mod.SetIconsType then pcall(mod.SetIconsType,"lucide")end if Probe(mod)then IconMod=mod break end
						end
				end
		end
end local function ToAsset(i)if type(i)=="number"then return "rbxassetid://"..i end return tostring(i)end local function ResolveIcon(name)
		name=tostring(name)if IconCache[name]~=nil then return IconCache[name]or nil end local res=false if Lib.CustomIcons[name]then
				res={Image=Lib.CustomIcons[name]}
		elseif name:find("rbxasset")then
				res={Image=name}
		elseif IconMod then
				local ok,r=pcall(function ()local fn=IconMod.Icon or IconMod.GetIcon or IconMod.icon return fn(name)end)if ok and r then
						if type(r)=="string"then
								res={Image=r}
						elseif type(r)=="table"then
								local img=r[1]or r.Image or r.Id or r.id local rect=type(r[2])=="table"and r[2]or r local pos=rect.ImageRectPosition or rect.ImageRectOffset or rect.Position
								local sz=rect.ImageRectSize or rect.Size if img then res={Image=img,Pos=pos,Size=sz}end
						end
				end
		end IconCache[name]=res return res or nil
end STAGE.Lib_Icon_1=function (name,size,key,props,fallback)
		local img=New("ImageLabel",Merge({Size=UDim2.fromOffset(size,size),Theme={ImageColor3=key or "SubText"}},props))local r=ResolveIcon(name)if r then
				img.Image=ToAsset(r.Image)if r.Pos then img.ImageRectOffset=r.Pos end if r.Size then img.ImageRectSize=r.Size end
		else
				New("TextLabel",{Text=fallback or "•",Font=Lib.FontBold,TextSize=math.max(size-2,8),Size=UDim2.fromScale(1,1),Theme={TextColor3=key or "SubText"},Parent=img})
		end return img
end Lib.Icon=STAGE.Lib_Icon_1 local function Tint(img,color,d)
		Tween(img,{ImageColor3=color},d or 0.14)local t=img:FindFirstChildOfClass("TextLabel")if t then Tween(t,{TextColor3=color},d or 0.14)end
end local function IconButton(parent,icon,fallback,size,tip,hover,restT)
		restT=restT or 1 local b=New("TextButton",{Text="",Size=UDim2.fromOffset(size,size),ZIndex=3,Parent=parent})
		local fill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=restT,Theme={BackgroundColor3=hover=="Bad"and "Bad"or "Field"},Parent=b})Corner(fill,6)
		if restT<1 then Stroke(fill,"Stroke",1,0.4)end local img=Lib.Icon(icon,14,"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=4,Parent=b},fallback)
		local api={Button=b,Icon=img,Rest="SubText",Fill=fill}
		b.MouseEnter:Connect(function ()if restT<1 then Tween(fill,{BackgroundColor3=Lib.Theme.FieldHover},0.08)else Tween(fill,{BackgroundTransparency=hover=="Bad"and 0.8 or 0.35},
		0.08)end Tint(img,Lib.Theme[hover or "Text"],0.1)end)
		b.MouseLeave:Connect(function ()if restT<1 then Tween(fill,{BackgroundColor3=Lib.Theme.Field},0.1)else Tween(fill,{BackgroundTransparency=1},0.1)end Tint(img,Lib.Theme[api.Rest],0.1)end)
		if tip then Lib:AddTooltip(b,tip)end return api
end local function GetGuiParent()
		local ok,parent=pcall(function ()if gethui then return gethui()end end)if ok and parent then return parent end ok,parent=pcall(function ()return CoreGui end)if ok and parent then
				local test=Instance.new("Folder")local okp=pcall(function ()test.Parent=parent end)test:Destroy()if okp then return parent end
		end return LocalPlayer:WaitForChild("PlayerGui")
end local function MakeGui(order)
		local c={}for i=1,12 do c[i]=string.char(math.random(97,122))end local gui=Instance.new("ScreenGui")gui.Name,gui.ResetOnSpawn,gui.IgnoreGuiInset=table.concat(c),false,true
		gui.ZIndexBehavior,gui.DisplayOrder=Enum.ZIndexBehavior.Sibling,order if syn and syn.protect_gui then pcall(syn.protect_gui,gui)end gui.Parent=GetGuiParent()return gui
end Lib.Gui,Lib.Overlay=MakeGui(900),MakeGui(960)if getgenv then
		local env=getgenv()if type(env.__AetherUI)=="table"and env.__AetherUI.Unload and env.__AetherUI~=Lib then pcall(function ()env.__AetherUI:Unload()end)end env.__AetherUI=Lib
end local function GetViewport()
		local s=Lib.Gui.AbsoluteSize if s.X>0 and s.Y>0 then return s end local cam=workspace.CurrentCamera return cam and cam.ViewportSize or Vector2.new(1280,720)
end local function IsPress(i)return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local function IsMove(i)return i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch end local function Pointer(input)
		if input and input.UserInputType==Enum.UserInputType.Touch then
				return Vector2.new(input.Position.X,input.Position.Y+(Lib.TouchDY or GuiService:GetGuiInset().Y))
		end return UIS:GetMouseLocation()+Lib.PtrShift
end local function IsOver(frame,pos)
		if not frame or not frame.Parent then return false end local m=pos or Pointer()local p,s=frame.AbsolutePosition,frame.AbsoluteSize
		return m.X>=p.X and m.X<=p.X+s.X and m.Y>=p.Y and m.Y<=p.Y+s.Y
end local function Press(btn,fn)
		local last=0 local function Go()
				if os.clock()-last<0.25 then return end last=os.clock()fn()
		end btn.InputBegan:Connect(function (i)if i.UserInputType==Enum.UserInputType.MouseButton1 then Go()end end)btn.Activated:Connect(Go)
end local function LockScroll(inst,locked)
		local sf=inst:FindFirstAncestorWhichIsA("ScrollingFrame")if sf then sf.ScrollingEnabled=not locked end local w=Lib.MainWindow
		if w then for _,t in ipairs(w.Tabs)do t.Scroll.ScrollingEnabled=not locked end end
end Lib.IsOver,Lib.IsPress,Lib.IsMove,Lib.Pointer,Lib.GetViewport,Lib.Press=IsOver,IsPress,IsMove,Pointer,GetViewport,Press if not Lib.Touch then
		local insetY=GuiService:GetGuiInset().Y local cands,seen={},{}for _,y in ipairs({0,insetY,-insetY,36,-36,58,-58})do
				if not seen[y]then seen[y]=true table.insert(cands,y)end
		end local pg=MakeGui(995)Lib.ProbeGui=pg local votes,probes,total,frames,done={},{},0,0,false for i=1,#cands do
				votes[i]=0 local p=Instance.new("Frame")p.AnchorPoint,p.Size=Vector2.new(0.5,0.5),UDim2.fromOffset(12,12)p.BackgroundTransparency,p.BorderSizePixel=1,0 p.Parent=pg
				p.MouseMoved:Connect(function ()votes[i]=votes[i]+1 total=total+1 end)probes[i]=p
		end
		Lib:Connect(RunService.RenderStepped,function ()if done then return end frames=frames+1 local m,o=UIS:GetMouseLocation(),pg.AbsolutePosition for i,y in ipairs(cands)do probes[i].
		Position=UDim2.fromOffset(m.X-o.X,m.Y+y-o.Y)end if total>=30 then local best=1 for i=2,#cands do if votes[i]>votes[best]then best=i end end if votes[best]>=total*0.6
		then Lib.PtrShift=Vector2.new(0,cands[best])end done=true elseif frames>2400 then done=true end if done then pcall(function ()pg:Destroy()end)Lib.ProbeGui=nil end end)
end local function OverlayOrigin()
		local ok,p=pcall(function ()return Lib.Overlay.AbsolutePosition end)return (ok and p)or Vector2.zero
end local function WinBounds()
		local w=Lib.MainWindow if not w or not w.Main or not w.Main.Parent or w.Minimized then return nil end local o=OverlayOrigin()local p,s=w.Main.AbsolutePosition-o,w.Main.AbsoluteSize
		return {p.X+6,p.Y+6,p.X+s.X-6,p.Y+s.Y-6}
end local function PlaceBelow(anchor,w,h,gap,alignRight,bounds)
		local origin=OverlayOrigin()local ap,as=anchor.AbsolutePosition-origin,anchor.AbsoluteSize local vp=Lib.Overlay.AbsoluteSize gap=gap or 4 local function Room(b)
				local minX,minY,maxX,maxY=4,4,vp.X-4,vp.Y-4 if b then
						minX,minY=math.max(minX,b[1]),math.max(minY,b[2])maxX,maxY=math.min(maxX,b[3]),math.min(maxY,b[4])
				end return minX,minY,maxX,maxY,maxY-(ap.Y+as.Y)-gap,ap.Y-gap-minY
		end local minX,minY,maxX,maxY,below,above=Room(bounds)if bounds and math.max(below,above)<math.min(h,90)then
				minX,minY,maxX,maxY,below,above=Room(nil)
		end local useBelow if below>=h then useBelow=true elseif above>=h then useBelow=false else useBelow=below>=above end local hh=math.min(h,math.max(useBelow and below or above,24))
		local y=useBelow and (ap.Y+as.Y+gap)or (ap.Y-gap-hh)local x=alignRight and (ap.X+as.X-w)or ap.X x=Clamp(x,minX,math.max(minX,maxX-w))return Vector2.new(x,y),hh
end local function PlaceAt(pos,w,h)
		local vp=Lib.Overlay.AbsoluteSize local p=pos-OverlayOrigin()return Vector2.new(Clamp(p.X,4,math.max(4,vp.X-w-4)),Clamp(p.Y,4,math.max(4,vp.Y-h-4)))
end  function Lib:_Catcher()
		if self._catcher and self._catcher.Parent then return self._catcher end
		local c=New("TextButton",{Name="PopupCatcher",Text="",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2,Visible=false,Active=true,Parent=self.Overlay})
		c.InputBegan:Connect(function (i)if IsPress(i)then Lib:ClosePopup()end end)
		c.InputChanged:Connect(function (i)if i.UserInputType==Enum.UserInputType.MouseWheel then Lib:ClosePopup()end end)self._catcher=c return c
end function Lib:OpenPopup(frame,closeFn,ignore,noCatch)
		self:ClosePopup()self.Popup={Frame=frame,Close=closeFn,Ignore=ignore,NoCatch=noCatch}if not noCatch then self:_Catcher().Visible=true end
end function Lib:ClosePopup()
		local p=self.Popup self.Popup=nil if self._catcher then self._catcher.Visible=false end if p then Safe(p.Close)end
end
Lib:Connect(UIS.InputBegan,function (input)local p=Lib.Popup if p and p.NoCatch and IsPress(input)then local pos=Pointer(input)if not IsOver(p.Frame,
pos)and not (p.Ignore and IsOver(p.Ignore,pos))then task.defer(function ()if Lib.Popup==p then Lib:ClosePopup()end end)end end end)
Lib:Connect(RunService.Heartbeat,function ()local c,p=Lib._catcher,Lib.Popup if p and (not p.Frame or not p.Frame.Parent or not p.Frame.Visible)then Lib.Popup,p=nil,
nil end if c and c.Visible and (not p or p.NoCatch)then c.Visible=false end end)
do
		local tip=New("TextLabel",{Name="Tooltip",Visible=false,AutomaticSize=Enum.AutomaticSize.XY,Size=UDim2.new(),TextSize=11,BackgroundTransparency=0.06,
		Theme={BackgroundColor3="Card",TextColor3="Text"},ZIndex=50,Parent=Lib.Overlay})
		Corner(tip,5)Stroke(tip,"Stroke",1,0.52)Pad(tip,8,4,8,4)local source=nil function Lib:AddTooltip(inst,text)
				if Lib.Touch or not text or text==""then return end local hover=false
				inst.MouseEnter:Connect(function ()hover=true task.delay(0.42,function ()if hover and not Lib.Unloaded then source=text tip.Text=tostring(type(text)=="function"and text()or text)
				tip.Visible=true end end)end)
				inst.MouseLeave:Connect(function ()hover=false tip.Visible=false source=nil end)inst.InputBegan:Connect(function (i)if IsPress(i)then hover=false tip.Visible=false source=nil end end)
		end
		Lib:Connect(RunService.RenderStepped,function ()if tip.Visible then if type(source)=="function"then tip.Text=tostring(source())end local m=UIS:GetMouseLocation()tip.Position=UDim2
		.fromOffset(m.X+12,m.Y+20)end end)
end Lib.FPS=60 do
		local frames,last=0,os.clock()
		Lib:Connect(RunService.RenderStepped,function ()frames=frames+1 local now=os.clock()if now-last>=0.5 then Lib.FPS=math.floor(frames/(now-last)+0.5)frames,last=0,now end end)
end function Lib:GetPing()
		local ok,v=pcall(function ()return Stats.Network.ServerStatsItem["Data Ping"]:GetValue()end)return (ok and v)and math.floor(v+0.5)or 0
end
Lib:Connect(RunService.RenderStepped,function ()if next(Lib.Rainbows)==nil then return end local hue=(os.clock()%6)/6 for p in pairs(Lib.Rainbows)do p.Hue=hue p:_Display()p:
_Fire(p.Transparency)end end)
local KeyShort={LeftControl="LCtrl",RightControl="RCtrl",LeftShift="LShift",RightShift="RShift",LeftAlt="LAlt",RightAlt="RAlt",Return="Enter",Backspace="Bksp",Escape="Esc",
Insert="Ins",Delete="Del",PageUp="PgUp",PageDown="PgDn",CapsLock="Caps",Zero="0",One="1",Two="2",Three="3",Four="4",Five="5",Six="6",Seven="7",Eight="8",
Nine="9"}
local function KeyName(key)
		if key==nil or key=="None"then return "None"end if typeof(key)=="EnumItem"then
				local n=key.Name if key.EnumType==Enum.UserInputType then
						if n=="MouseButton1"then return "MB1"elseif n=="MouseButton2"then return "MB2"elseif n=="MouseButton3"then return "MB3"end
				end return KeyShort[n]or n
		end return tostring(key)
end local function ResolveKey(name)
		if name==nil or name=="None"then return nil end if typeof(name)=="EnumItem"then return name end if name=="MB1"then return Enum.UserInputType.MouseButton1 end
		if name=="MB2"then return Enum.UserInputType.MouseButton2 end if name=="MB3"then return Enum.UserInputType.MouseButton3 end local ok,k=pcall(function ()return Enum.KeyCode[name]end)
		if ok and k then return k end for full,short in pairs(KeyShort)do
				if short==name then
						local ok2,k2=pcall(function ()return Enum.KeyCode[full]end)if ok2 and k2 then return k2 end
				end
		end
end local AvatarCache={}local function GetAvatar(userId,cb,kind,size)
		local key=userId..":"..tostring(kind or "HeadShot")if AvatarCache[key]then cb(AvatarCache[key])return end
		task.spawn(function ()local ok,url=pcall(function ()return (Players:GetUserThumbnailAsync(userId,Enum.ThumbnailType[kind or "HeadShot"],Enum.ThumbnailSize[size or "Size48x48"]))end)
		if ok and url then AvatarCache[key]=url cb(url)end end)
-- SECTION 3 - PANELS & DOCK CORE (panel solver layers live in the patch sections)
end STAGE.Lib__NewPanel_1=function (self,name,frame,startShown)
		local scale=New("UIScale",{Scale=Lib.Scale,Parent=frame})local p={Name=name,Frame=frame,Scale=scale,Enabled=startShown and true or false,_shown=startShown and true or false,_gen=0,_animating=false}
		local function GetFx()
			local st=frame:FindFirstChildOfClass("UIStroke")
			local sh=frame.Parent and frame.Parent:FindFirstChild(frame.Name.."_Shadow")
			local blur=sh and sh:FindFirstChild("Blur")
			return st,blur
		end
		local function CancelTweens()
			if p._tw then for _,tw in ipairs(p._tw)do pcall(function ()tw:Cancel()end)end end
			p._tw={}
		end
		local function Track(inst,props,dur,style,dir)
			local d=AnimDur(dur)
			if d<=0 then
				for k,v in pairs(props)do pcall(function ()inst[k]=v end)end
				return nil
			end
			local tw=TweenService:Create(inst,TweenInfo.new(d,style,dir or Enum.EasingDirection.Out),props)
			table.insert(p._tw,tw)tw:Play()return tw
		end
		local function ActivePill()
			if Lib.FloatingPill and Lib.FloatingPill.Parent and Lib.FloatingPill.Visible then return Lib.FloatingPill end
			if Lib.MobileButton and Lib.MobileButton.Parent and Lib.MobileButton.Visible then return Lib.MobileButton end
			return nil
		end
		local function GetPillGoal(restPos)
			if name~="Window" then return nil end
			local pill=ActivePill()
			if not pill then return nil end
			local pCenter=pill.AbsolutePosition+pill.AbsoluteSize/2
			local curAbs=p._restAbs or frame.AbsolutePosition
			local curSz=p._restAbsSz or frame.AbsoluteSize
			local targetSz=curSz*0.16
			local targetAbs=pCenter-targetSz/2
			return UDim2.new(restPos.X.Scale,restPos.X.Offset+(targetAbs.X-curAbs.X),restPos.Y.Scale,restPos.Y.Offset+(targetAbs.Y-curAbs.Y))
		end
		local function PulsePill()
			local pill=ActivePill()
			local ps=pill and pill:FindFirstChildOfClass("UIScale")
			if not ps or AnimDur(0.1)<=0 then return end
			ps.Scale=1.12
			TweenService:Create(ps,TweenInfo.new(AnimDur(0.22),Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
		end
		local function Restore(st,blur,base)
			-- Always cancel in-flight morph tweens first so a late frame at low FPS can never overwrite frame.Position with pillPos
			CancelTweens()
			if p._restPos then frame.Position=p._restPos end
			scale.Scale=base
			frame.BackgroundTransparency=p._restBg or Clamp(Lib.GlassT,0,1)
			if st and p._restSt~=nil then st.Transparency=p._restSt end
			if blur and p._restBlur~=nil then blur.ImageTransparency=p._restBlur end
			p._animating=false
		end
		frame.Visible=p._shown function p:Refresh(instant)
				local win=Lib.MainWindow local hiddenByMin=self.Side and not self.Moved and win and win.Minimized local want=Lib.Visible and self.Enabled and not hiddenByMin
				if want==self._shown then return end self._shown=want self._gen=self._gen+1 local gen,base=self._gen,Lib.Scale
				local st,blur=GetFx()
				-- Only capture _restPos when the frame is actually visible & idle (never read back a stale pill morph position!)
				if not self._animating and (frame.Visible or self._restPos==nil) then
					self._restPos=frame.Position
					self._restAbs=frame.AbsolutePosition
					self._restAbsSz=frame.AbsoluteSize
					self._restBg=self._keepTransparent and 1 or Clamp(Lib.GlassT,0,1)
					self._restSt=st and st.Transparency or 0
					self._restBlur=blur and blur.ImageTransparency or 0.22
				end
				CancelTweens()
				if instant or AnimDur(0.2)<=0 then
					frame.Visible=want Restore(st,blur,base)return
				end
				local restPos=self._restPos or frame.Position
				local pillPos=GetPillGoal(restPos)
				local targetPos=pillPos or UDim2.new(restPos.X.Scale,restPos.X.Offset,restPos.Y.Scale,restPos.Y.Offset+14)
				local targetScale=pillPos and (base*0.16)or (base*0.90)
				local openScale=pillPos and (base*0.16)or (base*0.92)
				local restBg=self._restBg or 0
				local restSt=self._restSt or 0
				local restBlur=self._restBlur or 0.22
				self._animating=true
				if want then
					if not frame.Visible then
						frame.Visible=true
						scale.Scale=openScale
						frame.Position=targetPos
						frame.BackgroundTransparency=math.min(restBg+(pillPos and 0.65 or 0.35),0.96)
						if st then st.Transparency=math.min(restSt+0.55,0.95)end
						if blur then blur.ImageTransparency=0.95 end
					end
					local od=pillPos and 0.26 or 0.22
					Track(scale,{Scale=base},od,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
					local posTw=Track(frame,{Position=restPos,BackgroundTransparency=restBg},od,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
					if st then Track(st,{Transparency=restSt},0.20,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end
					if blur then Track(blur,{ImageTransparency=restBlur},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end
					if pillPos then PulsePill()end
					if posTw then
						posTw.Completed:Once(function ()if self._gen==gen then Restore(st,blur,base)end end)
					else
						task.delay(AnimDur(od)+0.02,function ()if self._gen==gen then Restore(st,blur,base)end end)
					end
				else
					local cd=pillPos and 0.21 or 0.15
					Track(scale,{Scale=targetScale},cd,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
					local posTw=Track(frame,{Position=targetPos,BackgroundTransparency=math.min(restBg+(pillPos and 0.7 or 0.45),1)},cd,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
					if st then Track(st,{Transparency=1},cd-0.02,Enum.EasingStyle.Quad,Enum.EasingDirection.In)end
					if blur then Track(blur,{ImageTransparency=1},cd-0.01,Enum.EasingStyle.Quad,Enum.EasingDirection.In)end
					if posTw then
						posTw.Completed:Once(function ()
							if self._gen==gen then
								frame.Visible=false Restore(st,blur,Lib.Scale)
								if pillPos then PulsePill()end
							end
						end)
					else
						task.delay(AnimDur(cd)+0.02,function ()
							if self._gen==gen then
								frame.Visible=false Restore(st,blur,Lib.Scale)
								if pillPos then PulsePill()end
							end
						end)
					end
				end
		end function p:Set(state,instant)
				self.Enabled=state and true or false self:Refresh(instant)if self.OnChanged then Safe(self.OnChanged,self.Enabled)end
		end Lib.Panels[name]=p if name~="Window"then Lib:_Glass(frame,1)end return p
end Lib._NewPanel=STAGE.Lib__NewPanel_1 function Lib:SetVisible(state)
		self.Visible=state and true or false if not self.Visible then self:ClosePopup()elseif self.MainWindow then task.defer(function ()self.MainWindow:Clamp()end)end
		for _,p in pairs(self.Panels)do p:Refresh()end
end function Lib:ToggleVisible()self:SetVisible(not self.Visible)end
Lib:Connect(UIS.InputBegan,function (input)if UIS:GetFocusedTextBox()then return end if Lib.ToggleKey~=Enum.KeyCode.Unknown and input.KeyCode==Lib.ToggleKey then Lib:ToggleVisible()elseif Lib.MinimizeKey and Lib.MinimizeKey~=Enum.KeyCode.Unknown and input.KeyCode==Lib.MinimizeKey and Lib.MainWindow then Lib.MainWindow:ToggleMinimize()end end)
STAGE.Lib__ApplyScale_1=function (self,s)
		local w=self.MainWindow local old,cx,cy=self.Scale,nil,nil if w and w.Main then
				local p=w.Main.Position cx,cy=p.X.Offset+w.W*old/2,p.Y.Offset+(w.Minimized and 46 or w.H)*old/2
		end self.Scale=Clamp(tonumber(s)or 1,0.5,1.5)for _,p in pairs(self.Panels)do p.Scale.Scale=self.Scale end
		if self._Modals then
			for i=#self._Modals,1,-1 do
				local m=self._Modals[i]
				if not m or not m.Gui or not m.Gui.Parent then table.remove(self._Modals,i)
				else
					if m.ApplyScale then pcall(m.ApplyScale,m,self.Scale)end
					if m.DockedSide and m.PlaceDocked then pcall(m.PlaceDocked,m,m.DockedSide,false)end
				end
			end
		end
		if w then
				w:_Fit()if cx then
						local hh=w.Minimized and 46 or w.H w.Main.Position=UDim2.fromOffset(cx-w.W*self.Scale/2,cy-hh*self.Scale/2)w:Clamp(true)
				end for _,p in pairs(self.Panels)do if p.Side then self:_Place(p)end end
		end
end Lib._ApplyScale=STAGE.Lib__ApplyScale_1 STAGE.Lib_SetScale_1=function (self,s)
		self.UserScaled=true self:_ApplyScale(s)
end Lib.SetScale=STAGE.Lib_SetScale_1
local function AddShadow(target,radius,spread,trans,offsetY)
	if not target or not target.Parent then return nil end
	if target.ZIndex<2 then target.ZIndex=2 end
	local w=target.Size.X.Offset
	if not spread then spread=(w>0 and w<340)and 72 or ((w>=600)and 128 or 100)end
	trans=trans or 0.22
	offsetY=offsetY or 6
	local sh=Instance.new("Frame")
	sh.Name=target.Name.."_Shadow"
	sh.BackgroundTransparency=1
	sh.BorderSizePixel=0
	sh.ClipsDescendants=false
	sh.Active=false
	sh.Selectable=false
	sh.ZIndex=target.ZIndex-1
	sh.AnchorPoint=target.AnchorPoint
	sh.Size=target.Size
	sh.Position=target.Position
	sh.Visible=target.Visible
	sh.Parent=target.Parent
	local img=Instance.new("ImageLabel")
	img.Name="Blur"
	img.BackgroundTransparency=1
	img.BorderSizePixel=0
	img.Active=false
	img.Selectable=false
	img.Image="rbxassetid://8992230677"
	img.ImageColor3=Color3.new(0,0,0)
	img.ImageTransparency=trans
	img.ScaleType=Enum.ScaleType.Slice
	img.SliceCenter=Rect.new(Vector2.new(99,99),Vector2.new(99,99))
	img.AnchorPoint=Vector2.new(0.5,0.5)
	img.Position=UDim2.new(0.5,0,0.5,offsetY)
	img.Size=UDim2.new(1,spread,1,spread)
	img.ZIndex=sh.ZIndex
	img.Parent=sh
	local shScale=Instance.new("UIScale")
	shScale.Scale=1
	shScale.Parent=sh
	local boundUS,usConn=nil,nil
	local function sync()
		if not sh.Parent or not target.Parent then return end
		sh.AnchorPoint=target.AnchorPoint
		sh.Size=target.Size
		sh.Position=target.Position
		sh.Visible=target.Visible
		local sc=(boundUS and boundUS.Parent)and boundUS.Scale or 1
		if math.abs(shScale.Scale-sc)>0.0001 then shScale.Scale=sc end
	end
	local function bindScale(us)
		if us==boundUS then return end
		if usConn then pcall(function ()usConn:Disconnect()end)usConn=nil end
		boundUS=us
		if us then
			usConn=us:GetPropertyChangedSignal("Scale"):Connect(sync)
		end
		sync()
	end
	bindScale(target:FindFirstChildOfClass("UIScale"))
	local c1=target:GetPropertyChangedSignal("Position"):Connect(sync)
	local c2=target:GetPropertyChangedSignal("Size"):Connect(sync)
	local c3=target:GetPropertyChangedSignal("AnchorPoint"):Connect(sync)
	local c4=target:GetPropertyChangedSignal("Visible"):Connect(sync)
	local c5=target.ChildAdded:Connect(function (ch)
		if ch:IsA("UIScale")then bindScale(ch)end
	end)
	local c6=target.ChildRemoved:Connect(function (ch)
		if ch==boundUS then bindScale(target:FindFirstChildOfClass("UIScale"))end
	end)
	target.Destroying:Connect(function ()
		c1:Disconnect()c2:Disconnect()c3:Disconnect()c4:Disconnect()c5:Disconnect()c6:Disconnect()
		if usConn then pcall(function ()usConn:Disconnect()end)end
		pcall(function ()sh:Destroy()end)
	end)
	return sh
end
function Lib:_AddShadow(target,radius,spread,trans,offsetY)return AddShadow(target,radius,spread,trans,offsetY)end
function Lib:_DockPos(panel)
		local win,s=self.MainWindow,self.Scale local pos=win.Main.Position local ax,ay,aw=pos.X.Offset,pos.Y.Offset,win.W*s local vp=GetViewport()
		local pw,ph=(panel.CW or panel.W)*s,(panel.CH or panel.H)*s local x=(panel.Side=="left")and (ax-12-pw)or (ax+aw+12)if win.Dragged then return Vector2.new(x,ay)end
		return Vector2.new(Clamp(x,4,math.max(4,vp.X-pw-4)),Clamp(ay,4,math.max(4,vp.Y-ph-4)))
end function Lib:_HasRoom(panel)
		local win,s=self.MainWindow,self.Scale local pos=win.Main.Position local vp=GetViewport()local pw=(panel.CW or panel.W)*s if win.Dragged then return true end
		if panel.Side=="left"then return pos.X.Offset-12-pw>=4 end return pos.X.Offset+win.W*s+12+pw<=vp.X-4
end STAGE.Lib__Place_1=function (self,panel,animate)
		local win=self.MainWindow if not win or panel.Moved or not panel.Side then return end local vp,s=GetViewport(),self.Scale
		local w,h=math.min(panel.W,(vp.X-8)/s),math.min(panel.H,(vp.Y-8)/s)panel.CW,panel.CH=w,h panel.Frame.Size=UDim2.fromOffset(w,h)local p if self:_HasRoom(panel)then
				p=self:_DockPos(panel)
		else
				p=Vector2.new(Clamp((vp.X-w*s)/2,4,math.max(4,vp.X-w*s-4)),Clamp((vp.Y-h*s)/2,4,math.max(4,vp.Y-h*s-4)))
		end local target=UDim2.fromOffset(p.X,p.Y)if animate then Tween(panel.Frame,{Position=target},0.22,Enum.EasingStyle.Quint)else panel.Frame.Position=target end
end Lib._Place=STAGE.Lib__Place_1 STAGE.Lib__MakePanel_1=function (self,name,title,icon,w,h,side,short)
		local vp,s=GetViewport(),self.Scale w,h=math.min(w,(vp.X-8)/s),math.min(h,(vp.Y-8)/s)
		local frame=Sink(New("Frame",{Name=name,Size=UDim2.fromOffset(w,h),Theme={BackgroundColor3="Bg"},Parent=self.Gui}))Corner(frame,8)Stroke(frame)AddShadow(frame,8)local panel=self:_NewPanel(name,frame,false)
		panel.Side,panel.W,panel.H=side,w,h local head=New("Frame",{Name="Head",Size=UDim2.new(1,0,0,38),BackgroundTransparency=1,Parent=frame})
		New("Frame",{Size=UDim2.new(1,-24,0,1),Position=UDim2.fromOffset(12,37),BackgroundTransparency=0.35,Theme={BackgroundColor3="Stroke"},Parent=frame})
		Lib.Icon(icon,14,"SubText",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,12,0.5,0),Parent=head})
		panel.TitleLabel=New("TextLabel",{Text=title,Font=Lib.FontBold,TextSize=13,Size=UDim2.new(1,-100,1,0),Position=UDim2.fromOffset(33,0),TextXAlignment=LEFT,Parent=head})
		local close=IconButton(head,"x","×",H(26),"Close","Bad")close.Button.AnchorPoint,close.Button.Position=Vector2.new(1,0.5),UDim2.new(1,-8,0.5,0)
		close.Button.Activated:Connect(function ()panel.UserSet=true panel:Set(false)end)local dock=IconButton(head,"link","o",H(26),"Snap back to the menu","Accent")
		dock.Button.AnchorPoint,dock.Button.Position,dock.Button.Visible=Vector2.new(1,0.5),UDim2.new(1,-(8+H(26)+2),0.5,0),false function panel:Dock(animate)
				self.Moved=false dock.Button.Visible=false Lib:_Place(self,animate~=false)self:Refresh()
		end dock.Button.Activated:Connect(function ()panel:Dock(true)end)
		self:MakeDraggable(head,frame,{OnMove=function ()panel.Moved=true dock.Button.Visible=true end,OnEnd=function ()if not self.MainWindow then return end if (frame.AbsolutePosition-self
		:_DockPos(panel)).Magnitude<36 then panel:Dock(true)end end,})
		panel.Head=head if self.MainWindow then self.MainWindow:_AddPanelButton(panel,icon,short or title,title)end return panel,frame
-- SECTION 4 - WINDOW, TABS, SUB-TABS, GROUPBOXES, ELEMENTS, PICKERS, NOTIFY, DIALOG, PROMPT
end Lib._MakePanel=STAGE.Lib__MakePanel_1 local Elements,Groupbox,SubTab,Tab,Window={},{},{},{},{}SubTab.__index,Tab.__index,Window.__index=SubTab,Tab,Window
local BoxMT={__index=function (_,k)local v=Groupbox[k]if v~=nil then return v end return Elements[k]end}
Lib.Elements,Lib.Window,Lib.Tab,Lib.SubTab,Lib.Groupbox=Elements,Window,Tab,SubTab,Groupbox local function SideButton(parent,icon,text,order,compact)
		local b={}b.Button=New("TextButton",{Text="",Size=UDim2.new(1,0,0,H(30)),LayoutOrder=order,ZIndex=3,Parent=parent})
		b.Fill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=2,Theme={BackgroundColor3="Field"},Parent=b.Button})Corner(b.Fill,6)
		b.Icon=Lib.Icon(icon,15,"Dim",{AnchorPoint=Vector2.new(0.5,0.5),Position=compact and UDim2.fromScale(0.5,0.5)or UDim2.new(0,18,0.5,0),ZIndex=4,Parent=b.Button})
		if not compact then
				b.Label=New("TextLabel",{Text=text,Font=Lib.Font,TextSize=12,Size=UDim2.new(1,-38,1,0),Position=UDim2.fromOffset(34,0),TextXAlignment=LEFT,ZIndex=4,
				TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=b.Button})
		end b.Active=false b._iconBasePos=b.Icon.Position b._iconBumpGen=0 function b:Style(active,instant)
				local becameActive=(active==true and self.Active~=true)
				self.Active=active
				if self.Label then self.Label.Font=active and Lib.FontBold or Lib.Font end
				Tween(self.Fill,{BackgroundTransparency=1},0.10)
				if instant then
					Tint(self.Icon,active and Lib.Theme.Accent or Lib.Theme.Dim,0.01)
					if self.Label then self.Label.TextColor3=active and Lib.Theme.Text or Lib.Theme.SubText end
					if self._iconBasePos then self.Icon.Position=self._iconBasePos end
				else
					Tint(self.Icon,active and Lib.Theme.Accent or Lib.Theme.Dim,0.16)
					if self.Label then Tween(self.Label,{TextColor3=active and Lib.Theme.Text or Lib.Theme.SubText},0.16)end
					if becameActive and self.Icon and self.Icon.Parent and AnimDur(0.1)>0 then
						local base=self._iconBasePos or self.Icon.Position
						local curX=self.Icon.Position.X
						local basePos=UDim2.new(curX.Scale,curX.Offset,base.Y.Scale,base.Y.Offset)
						self._iconBasePos=basePos
						self._iconBumpGen=(self._iconBumpGen or 0)+1
						local gen=self._iconBumpGen
						Tween(self.Icon,{Position=UDim2.new(basePos.X.Scale,basePos.X.Offset,basePos.Y.Scale,basePos.Y.Offset+2.5)},0.08,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
						task.delay(AnimDur(0.08),function ()
							if self.Icon and self.Icon.Parent and self._iconBumpGen==gen then
								Tween(self.Icon,{Position=basePos},0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
							end
						end)
					end
				end
		end b.Button.MouseEnter:Connect(function ()if not b.Active then Tween(b.Fill,{BackgroundTransparency=0.68},0.08)if b.Label then Tween(b.Label,{TextColor3=Lib.Theme.Text},0.08)end end end)
		b.Button.MouseLeave:Connect(function ()if not b.Active then Tween(b.Fill,{BackgroundTransparency=1},0.10)if b.Label then Tween(b.Label,{TextColor3=Lib.Theme.SubText},0.10)end end end)return b
end local function Chip(parent,icon,text,order)
		local b={Active=false,Count=0,Compact=false}local tw,th=Lib.Touch and 38 or 30,Lib.Touch and 22 or 16 local kn=th-6 local function KX(on)return on and (tw-kn-3)or 3 end
		b.Button=New("TextButton",{Text="",Size=UDim2.new(1,0,0,H(32)),LayoutOrder=order,Parent=parent})
		b.Fill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=0.6,Theme={BackgroundColor3="Field"},Parent=b.Button})Corner(b.Fill,7)
		b.Icon=Lib.Icon(icon,15,"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,19,0.5,0),ZIndex=2,Parent=b.Button})
		b.Label=New("TextLabel",{Text=text,TextSize=13,Size=UDim2.new(1,-(38+tw+14),1,0),Position=UDim2.fromOffset(38,0),TextXAlignment=LEFT,ZIndex=2,
		TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=b.Button})
		b.Track=New("Frame",{Size=UDim2.fromOffset(tw,th),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-9,0.5,0),ZIndex=2,Theme={BackgroundColor3="Stroke"},Parent=b.Button})
		Corner(b.Track,th/2)b.Knob=New("Frame",{Size=UDim2.fromOffset(kn,kn),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,3,0.5,0),ZIndex=3,Theme={BackgroundColor3="Dim"},Parent=b.Track})
		Corner(b.Knob,kn/2)
		b.Dot=New("Frame",{Size=UDim2.fromOffset(6,6),AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-4,1,-4),Visible=false,ZIndex=3,Theme={BackgroundColor3="Accent"},Parent=b.Button})
		Corner(b.Dot,3)b.BadgeFrame=New("Frame",{Size=UDim2.fromOffset(15,15),Position=UDim2.new(0,24,0,-3),Visible=false,ZIndex=6,Theme={BackgroundColor3="Bad"},Parent=b.Button})
		Corner(b.BadgeFrame,8)b.BadgeText=New("TextLabel",{Text="1",Font=Lib.FontBold,TextSize=9,Size=UDim2.fromScale(1,1),TextColor3=WHITE,ZIndex=7,Parent=b.BadgeFrame})
		function b:Layout(_,compact)
				self.Compact=compact and true or false self.Label.Visible=not self.Compact self.Track.Visible=not self.Compact self.Dot.Visible=self.Compact and self.Active
				self.Icon.Position=self.Compact and UDim2.fromScale(0.5,0.5)or UDim2.new(0,19,0.5,0)self.BadgeFrame.AnchorPoint=self.Compact and Vector2.new(1,0)or Vector2.new(0,0)
				self.BadgeFrame.Position=self.Compact and UDim2.new(1,-1,0,1)or UDim2.new(0,24,0,-3)
		end function b:Style(on)
				self.Active=on if self.Compact then
						Tween(self.Fill,{BackgroundColor3=on and Lib.Theme.FieldHover or Lib.Theme.Field,BackgroundTransparency=on and 0 or 0.6},0.14)
				else
						Tween(self.Fill,{BackgroundTransparency=on and 0.3 or 0.6},0.14)
				end Tween(self.Track,{BackgroundColor3=on and Lib.Theme.Accent or Lib.Theme.Stroke},0.14)
				Tween(self.Knob,{Position=UDim2.new(0,KX(on),0.5,0),BackgroundColor3=on and Lib.KnobOn()or Lib.Theme.Dim},0.18,Enum.EasingStyle.Quint)
				Tint(self.Icon,on and Lib.Theme.Accent or Lib.Theme.SubText)Tween(self.Label,{TextColor3=on and Lib.Theme.Text or Lib.Theme.SubText},0.14)self.Dot.Visible=self.Compact and on
		end function b:SetBadge(n)
				self.Count=n self.BadgeFrame.Visible=n>0 self.BadgeText.Text=n>9 and "9+"or tostring(n)
		end function b:AddBadge()self:SetBadge(self.Count+1)end b.Button.MouseEnter:Connect(function ()if not b.Active then Tween(b.Fill,{BackgroundTransparency=0.35},0.08)end end)
		b.Button.MouseLeave:Connect(function ()if not b.Active then Tween(b.Fill,{BackgroundTransparency=0.6},0.1)end end)return b
end STAGE.Lib_CreateWindow_1=function (self,cfg)
		cfg=Merge({Title="Aether",Subtitle="",Icon="layout-grid",Size=nil,ToggleKey=Enum.KeyCode.RightShift,Folder=nil,Accent=nil,SearchPlaceholder="Search settings...",
		MinSize=Vector2.new(400,280),Sidebar="full"},cfg)
		self.Name=cfg.Title self.ConfigFolder=cfg.Folder or cfg.Title if cfg.ToggleKey then self.ToggleKey=cfg.ToggleKey end if cfg.MinimizeKey then self.MinimizeKey=cfg.MinimizeKey end InitIcons()if cfg.Accent then self:SetAccent(cfg.Accent)end
		local scale,aw,ah=self:_Metrics()local explicit=typeof(cfg.Size)=="UDim2"self.Scale=scale
		local win=setmetatable({Cfg=cfg,Tabs={},PanelButtons={},Locked=false,Auto=not explicit,UserSized=false,BaseW=explicit and cfg.Size.X.Offset or aw,
		BaseH=explicit and cfg.Size.Y.Offset or ah},Window)
		self.MainWindow=win local vp,s=GetViewport(),self.Scale local W,Hh=math.min(win.BaseW,(vp.X-16)/s),math.min(win.BaseH,(vp.Y-16)/s)win.W,win.H=W,Hh local compact=cfg.Sidebar~="full"
		local SW=compact and 54 or 122 win.SW,win.Compact=SW,compact win.OneCol=(W-SW-24)*s<440
		local main=Sink(New("Frame",{Name="Window",Size=UDim2.fromOffset(W,Hh),Position=UDim2.fromOffset((vp.X-W*s)/2,(vp.Y-Hh*s)/2),BackgroundTransparency=1,Parent=self.Gui}))
		Corner(main,8)Stroke(main,"Stroke",1,0.45)AddShadow(main,8)win.Main=main win.Panel=self:_NewPanel("Window",main,true) win.Panel._keepTransparent=true win.Panel._restBg=1
		New("Frame",{Name="TopHighlight",Size=UDim2.new(1,-16,0,1),Position=UDim2.fromOffset(8,0),BackgroundColor3=WHITE,BackgroundTransparency=0.93,BorderSizePixel=0,ZIndex=30,Parent=main})
		-- Single-layer split backgrounds (zero double/triple alpha overlap at high UI Transparency)
		win.BodyClip=New("Frame",{Name="BodyBgClip",Position=UDim2.fromOffset(SW,0),Size=UDim2.new(1,-SW,1,0),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=0,Parent=main})
		win.BodyBg=New("Frame",{Name="BodyBg",Position=UDim2.fromOffset(-10,0),Size=UDim2.new(1,10,1,0),ZIndex=0,Theme={BackgroundColor3="Bg"},Parent=win.BodyClip})
		Corner(win.BodyBg,8)self:_Glass(win.BodyBg,1)
		local side=New("Frame",{Name="Sidebar",Size=UDim2.new(0,SW,1,0),BackgroundTransparency=1,Parent=main})win.Side=side
		win.SideBgClip=New("Frame",{Name="SideBgClip",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=0,Parent=side})
		win.SideBg=New("Frame",{Name="SideBg",Size=UDim2.new(1,10,1,0),ZIndex=0,Theme={BackgroundColor3="Surface"},Parent=win.SideBgClip})
		Corner(win.SideBg,8)self:_Glass(win.SideBg,1)
		win.SideDiv=New("Frame",{Size=UDim2.new(0,1,1,0),Position=UDim2.fromOffset(SW,0),BackgroundTransparency=0.48,Theme={BackgroundColor3="Stroke"},Parent=main})
		win.SideLabels={}win.SideBtns={}win.SideCollapsed=compact
		local brand=New("Frame",{Size=UDim2.new(1,0,0,50),BackgroundTransparency=1,Parent=side})win.Brand=brand
		local function SyncDockedModals()
			if not Lib._Modals then return end
			for i=#Lib._Modals,1,-1 do
				local m=Lib._Modals[i]
				if not m or not m.Gui or not m.Gui.Parent then table.remove(Lib._Modals,i)
				elseif m.DockedSide and m.PlaceDocked then pcall(m.PlaceDocked,m,m.DockedSide,false)end
			end
		end
		local dragOpts={Check=function ()return not win.Locked end,Momentum=true,OnMove=function ()win.Dragged=true SyncDockedModals()end,OnEnd=function ()win:Clamp()SyncDockedModals()end}self:MakeDraggable(brand,main,dragOpts)
		local isCustomLogo=(type(cfg.Icon)=="string"and(cfg.Icon:find("rbxasset")~=nil or cfg.Icon:find("^http")~=nil))or (cfg.LogoTint==false)
		local logoSz=isCustomLogo and 22 or 19
		win.IsCustomLogo=isCustomLogo win.LogoSize=logoSz
		win.Logo=Lib.Icon(cfg.Icon,logoSz,isCustomLogo and nil or "Accent",{AnchorPoint=Vector2.new(0.5,0.5),Position=win.Compact and UDim2.fromScale(0.5,0.5)or UDim2.new(0,22,0.5,0),Parent=brand},
		tostring(cfg.Title):sub(1,1):upper())
		if isCustomLogo and win.Logo then
				-- Keep full-color custom logos un-tinted with subtle rounded corners
				win.Logo.ImageColor3=WHITE
				for i=#Lib.Registry,1,-1 do
					local r=Lib.Registry[i]
					if r and r[1]==win.Logo and r[2]=="ImageColor3"then table.remove(Lib.Registry,i)end
				end
				Corner(win.Logo,5)
		end
		if not win.Compact then
				win.BrandLabel=New("TextLabel",{Text="",Font=Lib.FontBold,TextSize=18,TextColor3=WHITE,Size=UDim2.new(1,-46,1,0),Position=UDim2.fromOffset(38,0),TextXAlignment=LEFT,
				TextTruncate=Enum.TextTruncate.AtEnd,Parent=brand})
				for i=#Lib.Registry,1,-1 do
					local r=Lib.Registry[i]
					if r and r[1]==win.BrandLabel and r[2]=="TextColor3"then table.remove(Lib.Registry,i)end
				end
				win.BrandLabel.TextColor3=WHITE
				local bGrad=New("UIGradient",{Rotation=0,Color=ColorSequence.new({
					ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),
					ColorSequenceKeypoint.new(0.20,Color3.fromRGB(255,255,255)),
					ColorSequenceKeypoint.new(0.38,Color3.fromRGB(120,120,128)),
					ColorSequenceKeypoint.new(0.50,Color3.fromRGB(18,18,22)),
					ColorSequenceKeypoint.new(0.62,Color3.fromRGB(120,120,128)),
					ColorSequenceKeypoint.new(0.80,Color3.fromRGB(255,255,255)),
					ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255)),
				}),Offset=Vector2.new(0,0),Parent=win.BrandLabel})
				win.BrandGrad=bGrad
				local gradConn=nil
				gradConn=RunService.RenderStepped:Connect(function ()
					if not win.BrandLabel or not win.BrandLabel.Parent or not bGrad.Parent then
						if gradConn then gradConn:Disconnect()gradConn=nil end
						return
					end
					-- Slow organic wandering rotation + elliptical drift (white base, wider dark gradient band)
					local t=os.clock()
					local rot=(t*16+math.sin(t*0.31)*42+math.cos(t*0.19)*28)%360
					local ox=math.sin(t*0.43)*0.48+math.cos(t*0.23)*0.18
					local oy=math.cos(t*0.37)*0.42+math.sin(t*0.17)*0.16
					bGrad.Rotation=rot
					bGrad.Offset=Vector2.new(ox,oy)
				end)
				task.spawn(function ()
					local lbl=win.BrandLabel
					local function alive()return lbl and lbl.Parent and Lib.Gui and Lib.Gui.Parent end
					local function waitSafe(sec)
						local stop=os.clock()+sec
						while os.clock()<stop do
							if not alive()then return false end
							task.wait(0.05)
						end
						return alive()
					end
					while alive() do
						if win._introPlaying then
							if not waitSafe(0.08)then return end
							continue
						end
						local full=tostring(win.Cfg and win.Cfg.Title or cfg.Title or "Zenth")
						-- Type forward
						for i=1,#full do
							if not alive()then return end
							if win._introPlaying then break end
							lbl.Text=full:sub(1,i)
							if not waitSafe(0.11)then return end
						end
						if win._introPlaying then continue end
						-- Hold ~10s while gradient sweeps across the completed title
						if not waitSafe(10.0)then return end
						if win._introPlaying then continue end
						-- Delete backward
						for i=#full-1,0,-1 do
							if not alive()then return end
							if win._introPlaying then break end
							lbl.Text=full:sub(1,i)
							if not waitSafe(0.08)then return end
						end
						if not waitSafe(0.45)then return end
					end
				end)
				table.insert(win.SideLabels,win.BrandLabel)
		end if win.Compact then Lib:AddTooltip(brand,cfg.Title)end
		-- Shared-element sliding pill indicator for active sidebar tab
		win.SideIndicator=New("Frame",{Name="SideIndicator",Position=UDim2.fromOffset(8,70),Size=UDim2.new(1,-16,0,H(30)),BackgroundTransparency=0.25,ZIndex=1,Visible=false,Theme={BackgroundColor3="Field"},Parent=side})
		Corner(win.SideIndicator,6)Stroke(win.SideIndicator,"Stroke",1,0.55)
		win.TabList=New("Frame",{Position=UDim2.fromOffset(8,52),Size=UDim2.new(1,-16,1,-146),BackgroundTransparency=1,ZIndex=2,Parent=side})
		List(win.TabList,2)
		if not win.Compact then
			local gLbl=New("TextLabel",{Text="MAIN",Font=Lib.FontBold,TextSize=9,Size=UDim2.new(1,0,0,14),LayoutOrder=0,TextXAlignment=LEFT,ZIndex=3,Theme={TextColor3="Dim"},Parent=win.TabList})
			Pad(gLbl,8,0,0,0)table.insert(win.SideLabels,gLbl)
		end
		win.Bottom=New("Frame",{AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,8,1,-8),Size=UDim2.new(1,-16,0,0),AutomaticSize=Y,BackgroundTransparency=1,ZIndex=2,Parent=side})
		List(win.Bottom,5,Enum.FillDirection.Vertical,Enum.HorizontalAlignment.Left,Enum.VerticalAlignment.Bottom)
		local function SyncBottomIndicator()
			if win._MoveSideIndicator and win.ActiveTab and win.ActiveTab.Rail and win.ActiveTab.Rail.Button and win.ActiveTab.Rail.Button.Parent==win.Bottom then
				win._MoveSideIndicator(win,win.ActiveTab,true)
			end
		end
		win.Bottom:GetPropertyChangedSignal("AbsolutePosition"):Connect(SyncBottomIndicator)
		win.Bottom:GetPropertyChangedSignal("AbsoluteSize"):Connect(SyncBottomIndicator)
		local me=New("TextButton",{Name="Profile",Text="",Size=UDim2.new(1,0,0,H(38)),LayoutOrder=99,Parent=win.Bottom})
		New("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.fromOffset(0,-4),BackgroundTransparency=0.45,Theme={BackgroundColor3="Stroke"},Parent=me})
		win.MeFill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Theme={BackgroundColor3="Field"},Parent=me})Corner(win.MeFill,6)
		local av=New("ImageLabel",{Size=UDim2.fromOffset(24,24),AnchorPoint=Vector2.new(0,0.5),Position=win.Compact and UDim2.new(0.5,-12,0.5,0)or UDim2.new(0,6,0.5,0),
		BackgroundTransparency=0,ZIndex=2,Theme={BackgroundColor3="Field"},Parent=me})
		Corner(av,12)win.Avatar=av GetAvatar(LocalPlayer.UserId,function (url)if av.Parent and not win.NameHidden then av.Image=url end end)if win.Compact then
				Lib:AddTooltip(me,"Profile")
		else
				win.NameLabel=New("TextLabel",{Text=LocalPlayer.DisplayName,Font=Lib.FontBold,TextSize=11,Size=UDim2.new(1,-56,0,14),Position=UDim2.fromOffset(36,6),TextXAlignment=LEFT,
				TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=2,Parent=me})
				local uLbl=New("TextLabel",{Text="@"..LocalPlayer.Name,TextSize=10,Size=UDim2.new(1,-56,0,12),Position=UDim2.fromOffset(36,20),TextXAlignment=LEFT,ZIndex=2,Theme={TextColor3="Dim"},Parent=me})
				win.UserLabel=uLbl
				local chev=Lib.Icon("chevron-right",11,"Dim",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),ZIndex=2,Parent=me},">")
				table.insert(win.SideLabels,win.NameLabel)table.insert(win.SideLabels,uLbl)
				if chev then win.MeChev=chev end
				Lib:AddTooltip(me,function ()return win.SideCollapsed and "Profile"or nil end)
		end me.MouseEnter:Connect(function ()if win.ActiveTab~=win.ProfileTab then Tween(win.MeFill,{BackgroundTransparency=0.65},0.08)end end)
		me.MouseLeave:Connect(function ()if win.ActiveTab~=win.ProfileTab then Tween(win.MeFill,{BackgroundTransparency=1},0.1)end end)me.Activated:Connect(function ()win:OpenProfile()end)
		local header=New("Frame",{Name="Header",Position=UDim2.fromOffset(SW+1,0),Size=UDim2.new(1,-(SW+1),0,46),BackgroundTransparency=1,Parent=main})win.Header=header local lastTap=0
		self:MakeDraggable(header,main,Merge(dragOpts,{OnTap=function ()if os.clock()-lastTap<0.35 then lastTap=0 win:ToggleMinimize()else lastTap=os.clock()end end}))
		-- Notion/Linear-style subtle floating toggle pill straddling the vertical sidebar divider
		local sBtn=New("TextButton",{Name="SidebarEdgeToggle",Text="",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromOffset(SW,46),Size=UDim2.fromOffset(18,18),
		BackgroundTransparency=0.35,ZIndex=25,Theme={BackgroundColor3="Field"},Parent=main})
		Corner(sBtn,9)local sStroke=Stroke(sBtn,"Stroke",1,0.55)
		local sIcon=Lib.Icon(compact and "chevron-right"or "chevron-left",11,"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ImageTransparency=0.45,ZIndex=26,Parent=sBtn},compact and ">"or "<")
		local sScale=New("UIScale",{Scale=1,Parent=sBtn})
		sBtn.MouseEnter:Connect(function ()
			Tint(sIcon,Lib.Theme.Accent,0.10)
			if sIcon:IsA("ImageLabel")then Tween(sIcon,{ImageTransparency=0},0.10)end
			Tween(sStroke,{Color=Lib.Theme.Accent,Transparency=0.25},0.12)
			Tween(sBtn,{BackgroundColor3=Lib.Theme.FieldHover,BackgroundTransparency=0},0.12)
			if AnimDur(0.1)>0 then Tween(sScale,{Scale=1.12},0.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out)end
		end)
		sBtn.MouseLeave:Connect(function ()
			Tint(sIcon,Lib.Theme.SubText,0.12)
			if sIcon:IsA("ImageLabel")then Tween(sIcon,{ImageTransparency=0.45},0.14)end
			Tween(sStroke,{Color=Lib.Theme.Stroke,Transparency=0.55},0.14)
			Tween(sBtn,{BackgroundColor3=Lib.Theme.Field,BackgroundTransparency=0.35},0.14)
			if AnimDur(0.1)>0 then Tween(sScale,{Scale=1},0.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)end
		end)
		Lib:AddTooltip(sBtn,function ()return win.SideCollapsed and "Expand sidebar"or "Collapse sidebar"end)
		sBtn.Activated:Connect(function ()win:ToggleSidebar()end)
		win.SideToggleBtn={Button=sBtn,Icon=sIcon,Stroke=sStroke}win.SideToggleScale=sScale
		if compact then sBtn.Visible=false end
		win.TitleLabel=New("TextLabel",{Text="",Font=Lib.FontBold,TextSize=15,Size=UDim2.new(0.5,-10,0,18),Position=UDim2.fromOffset(14,7),TextXAlignment=LEFT,
		TextTruncate=Enum.TextTruncate.AtEnd,Parent=header})
		win.SubLabel=New("TextLabel",{Text="",TextSize=11,Size=UDim2.new(0.5,-10,0,13),Position=UDim2.fromOffset(14,25),TextXAlignment=LEFT,
		TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="Dim"},Parent=header})
		local closeB=IconButton(header,"x","×",H(26),"Close","Bad")closeB.Button.AnchorPoint,closeB.Button.Position=Vector2.new(1,0.5),UDim2.new(1,-12,0,23)
		closeB.Button.Activated:Connect(function ()Lib:SetVisible(false)end)local minB=IconButton(header,"minus","-",H(26),function ()return win.Minimized and "Restore"or "Minimize"end,"Accent")
		minB.Button.AnchorPoint,minB.Button.Position=Vector2.new(1,0.5),UDim2.new(1,-(12+H(26)+6),0,23)minB.Button.Activated:Connect(function ()win:ToggleMinimize()end)
		win.MinBtn,win.MinIcon=minB,minB.Icon local sw=Clamp((W-SW)*0.38,100,220)
		local search=New("Frame",{Size=UDim2.fromOffset(sw,H(26)),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-(12+(H(26)+6)*2),0,23),
		BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=header})
		Lib:_Glass(search,0.7)Corner(search,5)local searchStroke=Stroke(search,"Stroke",1,0.4)
		local searchIcon=Lib.Icon("search",13,"Dim",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0),Parent=search},"?")
		win.SearchBox=New("TextBox",{Text="",PlaceholderText=cfg.SearchPlaceholder,PlaceholderColor3=Lib.Theme.Dim,TextSize=12,Size=UDim2.new(1,-48,1,0),
		Position=UDim2.fromOffset(28,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Parent=search})
		local clear=New("TextButton",{Text="×",TextSize=15,Size=UDim2.fromOffset(20,20),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-3,0.5,0),Visible=false,
		Theme={TextColor3="SubText"},Parent=search})
		-- Dusk-style subtle focus: only the search icon lights up cleanly
		clear.Activated:Connect(function ()win.SearchBox.Text=""end)
		win.SearchBox.Focused:Connect(function ()Tint(searchIcon,Lib.Theme.Accent,0.12)Tween(searchStroke,{Transparency=0.28},0.12)end)
		win.SearchBox.FocusLost:Connect(function ()Tint(searchIcon,Lib.Theme.Dim,0.14)Tween(searchStroke,{Color=Lib.Theme.Stroke,Transparency=0.4},0.14)end)
		win:_BuildSearch(search,clear)
		win.HeaderDiv=New("Frame",{Name="HeaderSubDivider",Position=UDim2.new(0,0,1,-1),Size=UDim2.new(1,0,0,1),BackgroundTransparency=0.58,ZIndex=5,Theme={BackgroundColor3="Stroke"},Parent=header})
		win.SubBar=New("Frame",{Name="SubBar",Position=UDim2.fromOffset(SW+14,49),Size=UDim2.new(1,-(SW+28),0,30),BackgroundTransparency=1,Visible=false,Parent=main})
		local ctrlHolder=New("Frame",{Name="SubBarCollapseControls",AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(52,24),BackgroundTransparency=1,ZIndex=12,Visible=false,Parent=win.SubBar})
		win.CollapseCtrl=ctrlHolder
		local function MakeSubBarBtn(name,iconName,xOff,tipText,collapsed)
			local btn=New("TextButton",{Name=name,Text="",Size=UDim2.fromOffset(24,24),Position=UDim2.fromOffset(xOff,0),BackgroundTransparency=0.55,ZIndex=13,Theme={BackgroundColor3="Field"},Parent=ctrlHolder})
			Corner(btn,5)Stroke(btn,"Stroke",1,0.5)
			Lib.Icon(iconName,13,"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=14,Parent=btn},collapsed and "^" or "v")
			Lib:AddTooltip(btn,tipText)
			btn.MouseEnter:Connect(function ()Tween(btn,{BackgroundTransparency=0.2},0.08)end)
			btn.MouseLeave:Connect(function ()Tween(btn,{BackgroundTransparency=0.55},0.1)end)
			btn.Activated:Connect(function ()
				local t=win.ActiveTab
				local s=t and t.ActiveSub
				if s and type(s.Groupboxes)=="table" then
					for _,gb in ipairs(s.Groupboxes) do
						if gb and gb.Collapsible and gb.SetCollapsed then pcall(gb.SetCollapsed,gb,collapsed) end
					end
				end
			end)
			return btn
		end
		MakeSubBarBtn("CollapseAllBtn","chevrons-up",0,"Collapse All",true)
		MakeSubBarBtn("ExpandAllBtn","chevrons-down",28,"Expand All",false)
		win.Pages=New("Frame",{Name="Pages",Position=UDim2.fromOffset(SW+12,52),Size=UDim2.new(1,-(SW+20),1,-60),BackgroundTransparency=1,ClipsDescendants=true,Parent=main})
		win.Pages:GetPropertyChangedSignal("AbsoluteSize"):Connect(function ()win:_Relayout()end)
		local grip,gripStroke,SetGripActive=CreateCornerGrip(main,10,12)
		local winResizing=false
		grip.MouseEnter:Connect(function ()SetGripActive(true)end)
		grip.MouseLeave:Connect(function ()if not winResizing then SetGripActive(false)end end)
		grip.InputBegan:Connect(function (input)if not IsPress(input)then return end local isTouch=input.UserInputType==Enum.UserInputType.Touch local sc=Lib.Scale local start,
		size0=Pointer(input),main.AbsoluteSize/sc winResizing=true SetGripActive(true)LockScroll(grip,true)local mc,ec mc=UIS.InputChanged:Connect(function (i)if isTouch then if i~=input then return end elseif i.UserInputType~=
		Enum.UserInputType.MouseMovement then return end local d,v=(Pointer(i)-start)/sc,GetViewport()local maxW,maxH=(v.X-16)/sc,(v.Y-16)/sc local nw=Clamp(size0.X+d.X,
		math.min(cfg.MinSize.X,maxW),maxW)local nh=Clamp(size0.Y+d.Y,math.min(cfg.MinSize.Y,maxH),maxH)win.W,win.H,win.BaseW,win.BaseH,win.UserSized=nw,nh,nw,
		nh,true main.Size=UDim2.fromOffset(nw,nh)end)ec=UIS.InputEnded:Connect(function (i)local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.
		MouseButton1)if fin then winResizing=false SetGripActive(false)mc:Disconnect()ec:Disconnect()LockScroll(grip,false)win:Clamp()end end)end)
		win.Grip=grip local function Replace()
			for _,p in pairs(Lib.Panels)do if p.Side then Lib:_Place(p)end end
			for i=#Lib._Modals,1,-1 do
				local m=Lib._Modals[i]
				if not m or not m.Gui or not m.Gui.Parent then table.remove(Lib._Modals,i)
				elseif m.DockedSide and m.PlaceDocked then pcall(m.PlaceDocked,m,m.DockedSide,false)end
			end
		end main:GetPropertyChangedSignal("Position"):Connect(Replace)
		main:GetPropertyChangedSignal("Size"):Connect(Replace)
		Lib:Connect(self.Gui:GetPropertyChangedSignal("AbsoluteSize"),function ()if win.Auto and not win.UserSized and not Lib.UserScaled then win:AutoFit()else win:_Fit()end end)
		if self.ShowPill~=false then
			if self.Touch then self:CreateMobileButton()else self:CreateFloatingPill()end
		end
		if not compact then
			local l=self:_GetUiLayout()
			if l and l.sidebarCollapsed==true then
				task.defer(function ()if win.Main and win.Main.Parent then win:SetSidebarCollapsed(true,true)end end)
			end
		end
		if cfg.Intro==true then
			win.Main.Visible=false
			win.Panel._shown=false
			win._introPending=true
		end
		return win
end Lib.CreateWindow=STAGE.Lib_CreateWindow_1 STAGE.Window__Fit_1=function (self)
		local vp,s=GetViewport(),Lib.Scale local w,h=math.min(self.BaseW,(vp.X-16)/s),math.min(self.BaseH,(vp.Y-16)/s)self.W,self.H=w,h
		self.Main.Size=UDim2.fromOffset(w,self.Minimized and 46 or h)self:Clamp(true)
end Window._Fit=STAGE.Window__Fit_1 STAGE.Window_AutoFit_1=function (self,resetPosition)
		local s,w,h=Lib:_Metrics()self.BaseW,self.BaseH=w,h Lib:_ApplyScale(s)local sl=Lib.Options.UiScale if sl then sl:SetValue(math.floor(Lib.Scale*100+0.5),true)end
		if resetPosition then self:ResetPosition()end
end Window.AutoFit=STAGE.Window_AutoFit_1 STAGE.Window_Clamp_1=function (self,strict)
		local vp,s=GetViewport(),Lib.Scale local sz=Vector2.new(self.W*s,self.H*s)local pos=self.Main.Position local x,y if strict then
				x=Clamp(pos.X.Offset,4,math.max(4,vp.X-sz.X-4))y=Clamp(pos.Y.Offset,4,math.max(4,vp.Y-sz.Y-4))
		else
				x=Clamp(pos.X.Offset,44-sz.X,vp.X-44)y=Clamp(pos.Y.Offset,14-52*s,vp.Y-24)
		end if x~=pos.X.Offset or y~=pos.Y.Offset then
				self.Main.Position=UDim2.new(pos.X.Scale,x,pos.Y.Scale,y)
		end
end Window.Clamp=STAGE.Window_Clamp_1 function Window:ResetPosition()
		self.Dragged=false local vp,s=GetViewport(),Lib.Scale self.Main.Position=UDim2.fromOffset((vp.X-self.W*s)/2,(vp.Y-self.H*s)/2)self:Clamp(true)
end STAGE.Window_SetMinimized_1=function (self,state,instant)
		state=state and true or false if self.Minimized==state then return end self.Minimized=state self._minGen=(self._minGen or 0)+1 local gen=self._minGen Lib:ClosePopup()
		local main,MINH=self.Main,46 if self.MinBtn then
				self.MinBtn.Rest=state and "Accent"or "SubText"Tint(self.MinBtn.Icon,Lib.Theme[self.MinBtn.Rest],0.12)
		end for _,p in pairs(Lib.Panels)do p:Refresh()end local function Body(v)
				for _,f in ipairs({self.Pages,self.TabList,self.Bottom,self.Grip})do f.Visible=v end
				if self.SideToggleBtn and self.SideToggleBtn.Button and not self.Compact then self.SideToggleBtn.Button.Visible=v end
				if v then self:_UpdateSubBar()else self.SubBar.Visible=false end
		end if state then
				self.Bottom.Position=UDim2.new(0,8,0,self.H-8)main.ClipsDescendants=true local function Done()if self._minGen==gen then Body(false)end end
				if instant then main.Size=UDim2.fromOffset(self.W,MINH)Done()return end local t=Tween(main,{Size=UDim2.fromOffset(self.W,MINH)},0.3,Enum.EasingStyle.Quint)t.Completed:Connect(Done)
		else
				Body(true)main.ClipsDescendants=true local function Done()
						if self._minGen~=gen then return end main.ClipsDescendants=false self.Bottom.Position=UDim2.new(0,8,1,-8)self.Grip.Visible=true
				end if instant then main.Size=UDim2.fromOffset(self.W,self.H)Done()return end local t=Tween(main,{Size=UDim2.fromOffset(self.W,self.H)},0.34,Enum.EasingStyle.Quint)
				t.Completed:Connect(Done)
		end
end Window.SetMinimized=STAGE.Window_SetMinimized_1 function Window:ToggleMinimize()self:SetMinimized(not self.Minimized)end function Window:SetTransparency(t)Lib:SetGlass(t)end
function Window:SetLocked(s)self.Locked=s and true or false end function Window:SetNameHidden(s)
		self.NameHidden=s and true or false
		if self.NameLabel then self.NameLabel.Text=self.NameHidden and "Hidden"or LocalPlayer.DisplayName end
		if self.UserLabel then self.UserLabel.Text=self.NameHidden and "@hidden"or ("@"..LocalPlayer.Name)end
		if self._ProfileStats then
			if self._ProfileStats.Display then self._ProfileStats.Display:SetValue(self.NameHidden and "Hidden"or LocalPlayer.DisplayName)end
			if self._ProfileStats.User then self._ProfileStats.User:SetValue(self.NameHidden and "@hidden"or ("@"..LocalPlayer.Name))end
			if self._ProfileStats.Id then self._ProfileStats.Id:SetValue(self.NameHidden and "Hidden"or tostring(LocalPlayer.UserId))end
		end
		local key=LocalPlayer.UserId..":HeadShot"
		if self.NameHidden then self.Avatar.Image=""elseif AvatarCache[key]then self.Avatar.Image=AvatarCache[key]end
end function Window:_Relayout()
		local one=self.Pages.AbsoluteSize.X<440 if one==self.OneCol then return end self.OneCol=one for _,t in ipairs(self.Tabs)do for _,s in ipairs(t.Subs)do s:_SetColumns(one)end end
end function Window:SetTitle(t)self.Cfg.Title=t if self.BrandLabel then self.BrandLabel.Text=t end Lib.Name=t self:_UpdateSub()end
function Window:SetSubtitle(t)self.Cfg.Subtitle=t self:_UpdateSub()end
function Window:PlayIntro(opts)
	opts=type(opts)=="table" and opts or {}
	local onDone=opts.OnComplete
	local main=self.Main
	if not main or not main.Parent or not Lib.Overlay or not Lib.Overlay.Parent then
		if onDone then pcall(onDone)end
		return
	end
	if self._introOverlay and self._introOverlay.Parent then
		pcall(function ()self._introOverlay:Destroy()end)
		self._introOverlay=nil
	end
	self._introGen=(self._introGen or 0)+1
	local gen=self._introGen
	local fullTitle=tostring(opts.Title or (self.Cfg and self.Cfg.Title) or "Zenth")
	local accent=Lib.Theme.Accent or Color3.fromRGB(86,182,170)
	local bgCol=Lib.Theme.Bg or Color3.fromRGB(16,18,22)

	local function revealFinal()
		self._introPending=false
		self._introPlaying=false
		if self._introOverlay and self._introOverlay.Parent then
			pcall(function ()self._introOverlay:Destroy()end)
		end
		self._introOverlay=nil
		if not main.Parent then return end
		main.ClipsDescendants=false
		main.Size=UDim2.fromOffset(self.W,self.Minimized and 46 or self.H)
		if self.Logo then self.Logo.Visible=true end
		if self.BrandLabel then
			self.BrandLabel.Text=fullTitle
			self.BrandLabel.Visible=true
		end
		if self.SideToggleBtn and self.SideToggleBtn.Button and not self.Compact then
			self.SideToggleBtn.Button.Visible=not self.Minimized
		end
		if self.Grip then self.Grip.Visible=not self.Minimized end
		if self.Panel then
			self.Panel._shown=Lib.Visible~=false and self.Panel.Enabled~=false
			self.Panel.Scale.Scale=Lib.Scale
			main.Visible=self.Panel._shown
		else
			main.Visible=Lib.Visible~=false
		end
		if self.Minimized then self:SetMinimized(false,true)end
		self:Clamp(true)
	end

	-- Respect reduced-motion / disabled animations
	if opts.Instant or AnimDur(0.3)<=0 or self.Minimized then
		revealFinal()
		if onDone then pcall(onDone)end
		return
	end

	self._introPlaying=true
	self._introPending=false
	local s=Lib.Scale or 1
	local vp=GetViewport()
	local cx,cy=vp.X*0.5,vp.Y*0.5
	local logoSizeStart=64
	local titleFontSz=34
	local gap=14
	local measured=TextService:GetTextSize(fullTitle,titleFontSz,Lib.FontBold,Vector2.new(600,60))
	local textW=math.max(20,math.ceil(measured.X))
	local totalW=logoSizeStart+gap+textW
	local logoFinalX=cx-totalW*0.5+logoSizeStart*0.5
	local wordFinalX=logoFinalX+logoSizeStart*0.5+gap

	-- Prepare real window hidden at its final top-left position
	if self.Logo then self.Logo.Visible=false end
	if self.BrandLabel then self.BrandLabel.Visible=false end
	if self.SideToggleBtn and self.SideToggleBtn.Button then self.SideToggleBtn.Button.Visible=false end
	if self.Grip then self.Grip.Visible=false end
	main.Visible=false
	if self.Panel then self.Panel._shown=false self.Panel.Scale.Scale=s end
	self:Clamp(true)

	-- Full-screen overlay (click/tap anywhere skips)
	local overlay=New("TextButton",{
		Name="ZenthIntroOverlay",
		Text="",
		AutoButtonColor=false,
		BackgroundTransparency=1,
		Size=UDim2.fromScale(1,1),
		ZIndex=500,
		Parent=Lib.Overlay,
	})
	self._introOverlay=overlay

	local scrim=New("Frame",{
		Name="Scrim",
		BackgroundColor3=bgCol,
		BackgroundTransparency=1,
		BorderSizePixel=0,
		Size=UDim2.fromScale(1,1),
		ZIndex=500,
		Parent=overlay,
	})

	-- Logo anchor holder (moves from screen center -> left -> sidebar header)
	local logoHolder=New("Frame",{
		Name="LogoHolder",
		AnchorPoint=Vector2.new(0.5,0.5),
		Position=UDim2.fromOffset(cx,cy),
		Size=UDim2.fromOffset(logoSizeStart,logoSizeStart),
		BackgroundTransparency=1,
		ZIndex=503,
		Parent=overlay,
	})
	local logoScale=New("UIScale",{Scale=1,Parent=logoHolder})

	-- Phase 1: Two-tone Prism Z stroke draw (split into upper WHITE + lower ACCENT halves)
	local zStage=New("Frame",{
		Name="ZStrokeStage",
		AnchorPoint=Vector2.new(0.5,0.5),
		Position=UDim2.fromScale(0.5,0.5),
		Size=UDim2.fromOffset(64,64),
		BackgroundTransparency=1,
		ZIndex=504,
		Parent=logoHolder,
	})
	local upperHalf=New("Frame",{
		Name="UpperPrism",
		Size=UDim2.fromScale(1,1),
		Position=UDim2.fromOffset(0,0),
		BackgroundTransparency=1,
		ZIndex=505,
		Parent=zStage,
	})
	local lowerHalf=New("Frame",{
		Name="LowerPrism",
		Size=UDim2.fromScale(1,1),
		Position=UDim2.fromOffset(0,0),
		BackgroundTransparency=1,
		ZIndex=504,
		Parent=zStage,
	})
	local topStroke=New("Frame",{
		AnchorPoint=Vector2.new(0,0.5),
		Position=UDim2.fromOffset(8,14),
		Size=UDim2.fromOffset(0,11),
		BackgroundColor3=WHITE,
		BorderSizePixel=0,
		ZIndex=505,
		Parent=upperHalf,
	})
	Corner(topStroke,3)
	-- Static centered rotated bars (avoids Roblox Rotation-around-center drift while resizing!)
	-- Midpoint=(32,32), Angle=137.35 deg -> local -X is top-right (52,13.5), local +X is bottom-left (12,50.5)
	local diagUpper=New("Frame",{
		AnchorPoint=Vector2.new(0.5,0.5),
		Position=UDim2.fromOffset(32,32),
		Size=UDim2.fromOffset(55,10.5),
		Rotation=137.35,
		BackgroundColor3=WHITE,
		BorderSizePixel=0,
		ZIndex=504,
		Parent=upperHalf,
	})
	Corner(diagUpper,3)
	local diagGradU=New("UIGradient",{Rotation=0,Transparency=NumberSequence.new(1),Parent=diagUpper})
	local diagLower=New("Frame",{
		AnchorPoint=Vector2.new(0.5,0.5),
		Position=UDim2.fromOffset(32,32),
		Size=UDim2.fromOffset(55,10.5),
		Rotation=137.35,
		BackgroundColor3=accent,
		BorderSizePixel=0,
		ZIndex=504,
		Parent=lowerHalf,
	})
	Corner(diagLower,3)
	local diagGradL=New("UIGradient",{Rotation=0,Transparency=NumberSequence.new(1),Parent=diagLower})
	local function applyBandWipe(grad,lo,hi,p)
		local fillEnd=Clamp(p,0,hi)
		if fillEnd<=lo+0.002 then
			grad.Transparency=NumberSequence.new(1)
			return
		end
		local pts={}
		if lo>0.002 then
			table.insert(pts,NumberSequenceKeypoint.new(0,1))
			table.insert(pts,NumberSequenceKeypoint.new(math.max(0.001,lo-0.003),1))
			table.insert(pts,NumberSequenceKeypoint.new(lo,0))
		else
			table.insert(pts,NumberSequenceKeypoint.new(0,0))
		end
		if fillEnd>=0.998 then
			table.insert(pts,NumberSequenceKeypoint.new(1,0))
		else
			local a=Clamp(math.max(lo+0.002,fillEnd),0.002,0.994)
			local b=Clamp(a+0.02,a+0.002,0.998)
			if a>pts[#pts].Time+0.001 then table.insert(pts,NumberSequenceKeypoint.new(a,0))end
			if b>pts[#pts].Time+0.001 then table.insert(pts,NumberSequenceKeypoint.new(b,1))end
			table.insert(pts,NumberSequenceKeypoint.new(1,1))
		end
		grad.Transparency=NumberSequence.new(pts)
	end
	local function setDiagWipe(p)
		applyBandWipe(diagGradU,0,0.508,p)
		applyBandWipe(diagGradL,0.492,1,p)
	end
	local botStroke=New("Frame",{
		AnchorPoint=Vector2.new(0,0.5),
		Position=UDim2.fromOffset(8,50),
		Size=UDim2.fromOffset(0,11),
		BackgroundColor3=accent,
		BorderSizePixel=0,
		ZIndex=505,
		Parent=lowerHalf,
	})
	Corner(botStroke,3)

	-- Phase 2: Custom Zenth emblem tile + diagonal sheen sweep on snap
	local hasImg=self.IsCustomLogo and self.Logo and self.Logo:IsA("ImageLabel") and self.Logo.Image~=""
	local logoImg=nil
	local logoCorner=nil
	local sheenFrame=nil
	local sheenGrad=nil
	if hasImg then
		logoImg=New("ImageLabel",{
			Name="LogoEmblem",
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),
			Size=UDim2.fromOffset(logoSizeStart,logoSizeStart),
			BackgroundTransparency=1,
			Image=self.Logo.Image,
			ImageTransparency=1,
			ZIndex=506,
			Parent=logoHolder,
		})
		logoCorner=Corner(logoImg,15)
		sheenFrame=New("Frame",{
			Name="LogoSheen",
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),
			Size=UDim2.fromOffset(logoSizeStart,logoSizeStart),
			BackgroundColor3=WHITE,
			BackgroundTransparency=0,
			BorderSizePixel=0,
			Visible=false,
			ZIndex=507,
			Parent=logoHolder,
		})
		Corner(sheenFrame,15)
		sheenGrad=New("UIGradient",{
			Rotation=35,
			Offset=Vector2.new(-0.95,0),
			Transparency=NumberSequence.new({
				NumberSequenceKeypoint.new(0,1),
				NumberSequenceKeypoint.new(0.36,1),
				NumberSequenceKeypoint.new(0.48,0.40),
				NumberSequenceKeypoint.new(0.52,0.34),
				NumberSequenceKeypoint.new(0.64,1),
				NumberSequenceKeypoint.new(1,1),
			}),
			Parent=sheenFrame,
		})
	end

	-- Phase 3: Wordmark reveal (anchor Left-Center so docking to BrandLabel aligns to the pixel)
	local wordHolder=New("Frame",{
		Name="WordHolder",
		AnchorPoint=Vector2.new(0,0.5),
		Position=UDim2.fromOffset(wordFinalX,cy),
		Size=UDim2.fromOffset(textW+16,52),
		BackgroundTransparency=1,
		ClipsDescendants=true,
		ZIndex=502,
		Parent=overlay,
	})
	local wordScale=New("UIScale",{Scale=1,Parent=wordHolder})
	local wordLbl=New("TextLabel",{
		Text=fullTitle,
		Font=Lib.FontBold,
		TextSize=titleFontSz,
		TextColor3=WHITE,
		TextTransparency=1,
		TextXAlignment=LEFT,
		TextYAlignment=Enum.TextYAlignment.Center,
		BackgroundTransparency=1,
		Position=UDim2.fromOffset(-18,0),
		Size=UDim2.fromScale(1,1),
		ZIndex=503,
		Parent=wordHolder,
	})
	local wordGrad=New("UIGradient",{
		Rotation=15,
		Offset=Vector2.new(-0.3,0),
		Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,WHITE),
			ColorSequenceKeypoint.new(0.42,WHITE),
			ColorSequenceKeypoint.new(0.55,accent),
			ColorSequenceKeypoint.new(0.70,WHITE),
			ColorSequenceKeypoint.new(1,WHITE),
		}),
		Parent=wordLbl,
	})

	local skipped=false
	overlay.Activated:Connect(function ()
		skipped=true
	end)

	local function alive()
		return (not skipped) and self._introGen==gen and overlay.Parent~=nil and main.Parent~=nil and Lib.Gui and Lib.Gui.Parent~=nil
	end
	local function waitStep(sec)
		local stop=os.clock()+sec
		while os.clock()<stop do
			if not alive()then return false end
			RunService.Heartbeat:Wait()
		end
		return alive()
	end

	task.spawn(function ()
		local okRun,runErr=pcall(function ()
		-- Subtle scrim fade in
		TweenService:Create(scrim,TweenInfo.new(0.24,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=0.62}):Play()

		-- Pha 1: Draw geometric Z strictly in order: top (L->R), diagonal (R->L), bottom (L->R)
		TweenService:Create(topStroke,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(48,11)}):Play()
		if not waitStep(0.20)then return end

		-- Diagonal stroke wipe (0 -> 1 along fixed 137.35° bar = top-right to bottom-left)
		local diagDur=0.26
		local diagStart=os.clock()
		while true do
			if not alive()then return end
			local alpha=Clamp((os.clock()-diagStart)/diagDur,0,1)
			local eased=1-(1-alpha)*(1-alpha)
			setDiagWipe(eased)
			if alpha>=1 then break end
			RunService.Heartbeat:Wait()
		end

		-- Bottom horizontal stroke (left -> right)
		TweenService:Create(botStroke,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(48,11)}):Play()
		if not waitStep(0.26)then return end

		-- Pha 2: Prism Split & Snap -> morph into Zenth emblem + diagonal sheen sweep
		local splitInfo=TweenInfo.new(0.18,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
		TweenService:Create(upperHalf,splitInfo,{Position=UDim2.fromOffset(7,-6)}):Play()
		TweenService:Create(lowerHalf,splitInfo,{Position=UDim2.fromOffset(-7,6)}):Play()
		if not waitStep(0.32)then return end

		-- Snap back together sharply
		local snapInfo=TweenInfo.new(0.12,Enum.EasingStyle.Quint,Enum.EasingDirection.In)
		TweenService:Create(upperHalf,snapInfo,{Position=UDim2.fromOffset(0,0)}):Play()
		TweenService:Create(lowerHalf,snapInfo,{Position=UDim2.fromOffset(0,0)}):Play()
		if not waitStep(0.12)then return end

		-- Impact recoil + reveal emblem + sheen glint
		logoScale.Scale=0.92
		TweenService:Create(logoScale,TweenInfo.new(0.24,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
		if logoImg then
			TweenService:Create(logoImg,TweenInfo.new(0.12,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{ImageTransparency=0}):Play()
			for _,b in ipairs({topStroke,diagUpper,diagLower,botStroke})do
				TweenService:Create(b,TweenInfo.new(0.10,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=1}):Play()
			end
			if sheenFrame and sheenGrad then
				sheenFrame.Visible=true
				sheenGrad.Offset=Vector2.new(-0.95,0)
				TweenService:Create(sheenGrad,TweenInfo.new(0.36,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Offset=Vector2.new(0.95,0)}):Play()
				task.delay(0.38,function ()
					if sheenFrame and sheenFrame.Parent then sheenFrame.Visible=false end
				end)
			end
		end
		if not waitStep(0.36)then return end

		-- Pha 3: Slide logo left + wordmark reveal
		if sheenFrame then sheenFrame.Visible=false end
		TweenService:Create(logoHolder,TweenInfo.new(0.42,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.fromOffset(logoFinalX,cy)}):Play()
		TweenService:Create(wordLbl,TweenInfo.new(0.40,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{
			TextTransparency=0,
			Position=UDim2.fromOffset(0,0),
		}):Play()
		TweenService:Create(wordGrad,TweenInfo.new(0.78,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut),{Offset=Vector2.new(0.45,0)}):Play()
		if not waitStep(0.85)then return end

		-- Pha 4: Window unfold top->bottom + shared-element dock to sidebar header (1.81s -> 2.31s)
		local winPos=Vector2.new(main.Position.X.Offset,main.Position.Y.Offset)
		local targetLogoSz=(self.LogoSize or 22)*s
		local isCol=self.Compact or self.SideCollapsed
		local targetLogoPos=winPos+Vector2.new((isCol and self.SW*0.5 or 22)*s,25*s)
		local targetTitlePos=winPos+Vector2.new(38*s,25*s)
		local dur=0.50
		local info=TweenInfo.new(dur,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)

		main.ClipsDescendants=true
		main.Size=UDim2.fromOffset(self.W,0)
		main.Visible=true
		if self.Panel then self.Panel._shown=true self.Panel.Scale.Scale=s end

		local mainTw=TweenService:Create(main,info,{Size=UDim2.fromOffset(self.W,self.H)})
		mainTw:Play()
		TweenService:Create(scrim,TweenInfo.new(dur*0.85,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundTransparency=1}):Play()
		TweenService:Create(logoHolder,info,{Position=UDim2.fromOffset(targetLogoPos.X,targetLogoPos.Y)}):Play()
		TweenService:Create(logoScale,info,{Scale=targetLogoSz/logoSizeStart}):Play()
		if logoCorner then
			TweenService:Create(logoCorner,info,{CornerRadius=UDim.new(0,math.max(4,math.floor(5*s+0.5)))}):Play()
		end
		if not isCol then
			TweenService:Create(wordHolder,info,{Position=UDim2.fromOffset(targetTitlePos.X,targetTitlePos.Y)}):Play()
			TweenService:Create(wordScale,info,{Scale=(18*s)/titleFontSz}):Play()
		else
			TweenService:Create(wordLbl,TweenInfo.new(0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{TextTransparency=1}):Play()
		end

		-- Wait cleanly for dock completion (or skip)
		local stopAt=os.clock()+dur+0.02
		while os.clock()<stopAt do
			if not alive()then break end
			RunService.Heartbeat:Wait()
		end
		end)
		if not okRun then warn("[Aether] PlayIntro error:",runErr)end
		revealFinal()
		if onDone then pcall(onDone)end
	end)
end
local function FadeTextLTR(label,newText,baseY,dur)
	if not label or not label.Parent then return end
	local gen=(label:GetAttribute("_ltrGen")or 0)+1
	label:SetAttribute("_ltrGen",gen)
	local grad=label:FindFirstChild("_LTRFade")
	local d=AnimDur(dur or 0.28)
	local basePos=UDim2.fromOffset(14,baseY)
	label.Text=newText
	label.TextTransparency=0
	if d<=0 or newText=="" then
		label.Position=basePos
		if grad then grad.Enabled=false end
		return
	end
	if not grad then
		grad=Instance.new("UIGradient")
		grad.Name="_LTRFade"
		grad.Rotation=0
		grad.Parent=label
	end
	local feather=0.14
	local function applyWipe(edge)
		local v0=Clamp((0-(edge-feather))/(2*feather),0,1)
		local v1=Clamp((1-(edge-feather))/(2*feather),0,1)
		local pts={NumberSequenceKeypoint.new(0,v0)}
		local a=edge-feather
		local b=edge+feather
		if a>0.002 and a<0.996 then
			table.insert(pts,NumberSequenceKeypoint.new(a,0))
		end
		if b>0.004 and b<0.998 and b>(pts[#pts].Time+0.002) then
			table.insert(pts,NumberSequenceKeypoint.new(b,1))
		end
		table.insert(pts,NumberSequenceKeypoint.new(1,v1))
		grad.Transparency=NumberSequence.new(pts)
	end
	-- Start fully hidden on the left (pure smooth fade-in, no slide/bounce)
	label.Position=basePos
	applyWipe(-feather)
	grad.Enabled=true
	local startAt=os.clock()
	local conn
	conn=RunService.Heartbeat:Connect(function ()
		if not label.Parent or label:GetAttribute("_ltrGen")~=gen then
			if conn then conn:Disconnect()end
			return
		end
		local t=Clamp((os.clock()-startAt)/d,0,1)
		-- easeOutQuad
		local eased=1-(1-t)^2
		local lw=math.max(label.AbsoluteSize.X,1)
		local maxT=Clamp((label.TextBounds.X/lw),0.18,1)
		local edge=Lerp(-feather,maxT+feather,eased)
		applyWipe(edge)
		if t>=1 then
			conn:Disconnect()
			label.Position=basePos
			grad.Enabled=false
		end
	end)
end
STAGE.Window__UpdateSub_1=function (self)
		local tab=self.ActiveTab
		local sub=tab and tab.ActiveSub
		local titleText=tab and tab.Name or ""
		local subText=""
		if sub and sub.Name and sub.Name~="" and (tab and #tab.Subs>1)then
			subText=sub.Name
		elseif self.Cfg.Subtitle~=""then
			subText=self.Cfg.Subtitle
		elseif sub and sub.Name and sub.Name~=""then
			subText=sub.Name
		end
		if self._lastTitleText==nil then
			self._lastTitleText=titleText
			self.TitleLabel.Text=titleText
		elseif self._lastTitleText~=titleText then
			self._lastTitleText=titleText
			FadeTextLTR(self.TitleLabel,titleText,7,0.45)
		end
		if self._lastSubText==nil then
			self._lastSubText=subText
			self.SubLabel.Text=subText
		elseif self._lastSubText~=subText then
			self._lastSubText=subText
			FadeTextLTR(self.SubLabel,subText,25,0.40)
		end
end Window._UpdateSub=STAGE.Window__UpdateSub_1 function Window:_LayoutDock()
		if self.DockTitle and self.DockTitle:IsA("TextLabel")then self.DockTitle.Visible=not self.Compact end for _,b in ipairs(self.PanelButtons)do b:Layout(nil,self.Compact)end
end function Window:_RestyleDock()for _,b in ipairs(self.PanelButtons)do b:Style(b.Active)end end STAGE.Window__AddPanelButton_1=function (self,panel,icon,label,tip)
		if not self.Dock then
				self.Dock=New("Frame",{Name="Dock",Size=UDim2.new(1,0,0,0),AutomaticSize=Y,LayoutOrder=50,BackgroundTransparency=1,Parent=self.Bottom})List(self.Dock,4)if self.Compact then
						self.DockTitle=New("Frame",{Size=UDim2.new(1,0,0,1),LayoutOrder=0,BackgroundTransparency=0.4,Theme={BackgroundColor3="Stroke"},Parent=self.Dock})
				else
						self.DockTitle=New("TextLabel",{Text="PANELS",Font=Lib.FontBold,TextSize=10,Size=UDim2.new(1,0,0,14),LayoutOrder=0,TextXAlignment=LEFT,Visible=true,
						Theme={TextColor3="Dim"},Parent=self.Dock})
						Pad(self.DockTitle,6,0,0,0)
				end
		end local b=Chip(self.Dock,icon,label,#self.PanelButtons+1)table.insert(self.PanelButtons,b)self:_LayoutDock()Lib:AddTooltip(b.Button,tip or label)
		b.Button.Activated:Connect(function ()panel.UserSet=true panel:Set(not panel.Enabled)end)panel.RailButton=b panel.OnChanged=function (state)
				b:Style(state)if state then b:SetBadge(0)end local t=Lib.Toggles["Show"..panel.Name]if t and t.Value~=state then t:SetValue(state,true)end
		end return b
end Window._AddPanelButton=STAGE.Window__AddPanelButton_1 local MoveSubIndicator STAGE.Window_AddTab_1=function (self,name,icon,hidden)
		local isSys=(name=="Settings")
		local mainCount=0
		for _,t in ipairs(self.Tabs)do if t.Name~="Settings"then mainCount+=1 end end
		local order=isSys and 90 or (mainCount+1)
		local railParent=isSys and self.Bottom or self.TabList
		if isSys and not self.Bottom:FindFirstChild("SysTabSep") then
			New("Frame",{Name="SysTabSep",Size=UDim2.new(1,0,0,1),LayoutOrder=89,BackgroundTransparency=0.55,Theme={BackgroundColor3="Stroke"},Parent=self.Bottom})
		end
		local tab=setmetatable({Window=self,Name=name,Subs={},Default=nil,ActiveSub=nil,Hidden=hidden,_subGen=0},Tab)tab.Rail=SideButton(railParent,icon or "circle",name,order,self.Compact)
		if tab.Rail.Label and self.SideLabels then table.insert(self.SideLabels,tab.Rail.Label)end
		if hidden then tab.Rail.Button.Visible=false end
		if not hidden then Lib:AddTooltip(tab.Rail.Button,function ()return (self.Compact or self.SideCollapsed)and name or nil end)end
		tab.Rail.Button.Activated:Connect(function ()self:SelectTab(tab)end)
		tab.Scroll=New("ScrollingFrame",{Name="Page_"..name,Size=UDim2.fromScale(1,1),AutomaticCanvasSize=Y,ClipsDescendants=true,Visible=false,Parent=self.Pages})Pad(tab.Scroll,0,0,8,12)AttachOverscroll(tab.Scroll)
		-- No UIListLayout on tab.Stack so subtab frames slide freely left/right (Dusk-style dual-page swipe)
		tab.Stack=New("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Y,BackgroundTransparency=1,ClipsDescendants=false,Parent=tab.Scroll})
		tab.PillHolder=New("ScrollingFrame",{Name="PillScroll_"..name,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,Visible=false,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new(),ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,Parent=self.SubBar})
		List(tab.PillHolder,18,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Left,Enum.VerticalAlignment.Top)
		tab.PillHolder:GetPropertyChangedSignal("CanvasPosition"):Connect(function ()
			if tab.ActiveSub and os.clock()>=(tab._subIndAnimUntil or 0) then MoveSubIndicator(tab,tab.ActiveSub,true) end
		end)
		-- Smooth mouse-wheel horizontal scrolling with zero visible scrollbar
		tab.PillHolder.InputChanged:Connect(function (i)
			if i.UserInputType~=Enum.UserInputType.MouseWheel then return end
			local maxX=math.max(0,tab.PillHolder.AbsoluteCanvasSize.X-tab.PillHolder.AbsoluteWindowSize.X)
			if maxX<=0 then return end
			local sc=(Lib.Scale and Lib.Scale>0)and Lib.Scale or 1
			local step=(i.Position.Z>0 and -56 or 56)/sc
			local tgtX=Clamp(tab.PillHolder.CanvasPosition.X+step,0,maxX)
			Tween(tab.PillHolder,{CanvasPosition=Vector2.new(tgtX,0)},0.12,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		end)
		tab.SubIndicator=New("Frame",{Name="SubIndicator",Size=UDim2.new(0,0,0,2),Position=UDim2.new(0,0,1,-2),BackgroundTransparency=0,ZIndex=6,Visible=false,Theme={BackgroundColor3="Accent"},Parent=self.SubBar})Corner(tab.SubIndicator,1)
		table.insert(self.Tabs,tab)
		if not self.ActiveTab and not hidden then self:SelectTab(tab)end return tab
end Window.AddTab=STAGE.Window_AddTab_1
function Window:AddSidebarButton(label,icon,order,callback,tooltip)
	if not self.TabList:FindFirstChild("ToolsSep") then
		local sepWrap=New("Frame",{Name="ToolsSep",Size=UDim2.new(1,0,0,10),LayoutOrder=48,BackgroundTransparency=1,Parent=self.TabList})
		New("Frame",{Position=UDim2.new(0,0,0.5,0),Size=UDim2.new(1,0,0,1),BackgroundTransparency=0.55,Theme={BackgroundColor3="Stroke"},Parent=sepWrap})
	end
	if not self.Compact and not self.TabList:FindFirstChild("SysHeader") then
		local sh=New("TextLabel",{Name="SysHeader",Text="TOOLS",Font=Lib.FontBold,TextSize=9,Size=UDim2.new(1,0,0,14),LayoutOrder=49,TextXAlignment=LEFT,ZIndex=3,Theme={TextColor3="Dim"},Parent=self.TabList})
		Pad(sh,8,0,0,0)if self.SideLabels then table.insert(self.SideLabels,sh)end
	end
	local btn=New("TextButton",{Name="Sidebar"..tostring(label):gsub("%s+",""),Text="",Size=UDim2.new(1,0,0,H(28)),LayoutOrder=order or 95,BackgroundTransparency=1,Theme={BackgroundColor3="Field"},Parent=self.TabList})
	Corner(btn,6)
	local ic=Lib.Icon(icon or "circle",14,"Dim",{AnchorPoint=Vector2.new(0.5,0.5),Position=self.Compact and UDim2.fromScale(0.5,0.5)or UDim2.new(0,18,0.5,0),ZIndex=2,Parent=btn},tostring(label):sub(1,1):upper())
	local tl=nil
	if not self.Compact then
		tl=New("TextLabel",{Text=label,Font=Lib.Font,TextSize=12,Size=UDim2.new(1,-38,1,0),Position=UDim2.fromOffset(34,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=2,Theme={TextColor3="SubText"},Parent=btn})
		if self.SideLabels then table.insert(self.SideLabels,tl)end
	end
	if tooltip~=false then
		Lib:AddTooltip(btn,function ()return (self.Compact or self.SideCollapsed)and (tooltip or label)or nil end)
	end
	if self.SideBtns then table.insert(self.SideBtns,{btn=btn,icon=ic,label=tl})end
	btn.MouseEnter:Connect(function ()Tween(btn,{BackgroundTransparency=0.68},0.08)Tint(ic,Lib.Theme.Accent,0.10)if tl then Tween(tl,{TextColor3=Lib.Theme.Text},0.08)end end)
	btn.MouseLeave:Connect(function ()Tween(btn,{BackgroundTransparency=1},0.10)Tint(ic,Lib.Theme.Dim,0.10)if tl then Tween(tl,{TextColor3=Lib.Theme.SubText},0.10)end end)
	if callback then btn.Activated:Connect(function ()Safe(callback)end)end
	return btn
end
local MoveSideIndicator
function Window:SetSidebarCollapsed(state,instant)
	if self.Compact then return end
	state=state and true or false
	if self.SideCollapsed==state and not instant then return end
	self.SideCollapsed=state
	if not instant and Lib and Lib._GetUiLayout and Lib._SaveUiLayout then
		local l=Lib:_GetUiLayout()
		if type(l)=="table" then l.sidebarCollapsed=state Lib:_SaveUiLayout()end
	end
	self._sideGen=(self._sideGen or 0)+1
	local gen=self._sideGen
	local targetSW=state and 54 or 122
	self.SW=targetSW
	local multi=self.ActiveTab~=nil and #self.ActiveTab.Subs>1
	local top=multi and 82 or 52
	local dur=instant and 0 or AnimDur(0.36)
	-- Button tactile pop (subtle spring squash/bounce) & icon swap
	if self.SideToggleBtn and self.SideToggleBtn.Icon then
		local ico=self.SideToggleBtn.Icon
		local nm=state and "chevron-right"or "chevron-left"
		local r=ResolveIcon(nm)
		if r and ico:IsA("ImageLabel") then
			ico.Image=ToAsset(r.Image)
			if r.Pos then ico.ImageRectOffset=r.Pos end
			if r.Size then ico.ImageRectSize=r.Size end
		end
	end
	if not instant and self.SideToggleScale and dur>0 then
		self.SideToggleScale.Scale=0.84
		Tween(self.SideToggleScale,{Scale=1},0.28,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
	end
	-- Fade text labels out fast before collapsing; fade back in slightly delayed when expanding
	-- Keep Visible = true so UIListLayout never shifts tab/button icons vertically (fixes SideIndicator offset!)
	local function applyLabelTrans(val,t,sty,dir)
		for _,lbl in ipairs(self.SideLabels or {})do
			if lbl and lbl.Parent then
				lbl.Visible=true
				if t<=0 then lbl.TextTransparency=val
				else Tween(lbl,{TextTransparency=val},t,sty,dir)end
			end
		end
		if self.MeChev and self.MeChev.Parent then
			local p=self.MeChev:IsA("ImageLabel")and "ImageTransparency"or "TextTransparency"
			self.MeChev.Visible=true
			if t<=0 then self.MeChev[p]=val
			else Tween(self.MeChev,{[p]=val},t,sty,dir)end
		end
	end
	if dur<=0 then
		self.Side.Size=UDim2.new(0,targetSW,1,0)
		if self.BodyClip then self.BodyClip.Position=UDim2.fromOffset(targetSW,0)self.BodyClip.Size=UDim2.new(1,-targetSW,1,0)end
		if self.SideDiv then self.SideDiv.Position=UDim2.fromOffset(targetSW,0)end
		if self.SideToggleBtn and self.SideToggleBtn.Button then self.SideToggleBtn.Button.Position=UDim2.fromOffset(targetSW,46)end
		if self.Header then self.Header.Position=UDim2.fromOffset(targetSW+1,0)self.Header.Size=UDim2.new(1,-(targetSW+1),0,46)end
		self.SubBar.Position=UDim2.fromOffset(targetSW+14,49)self.SubBar.Size=UDim2.new(1,-(targetSW+28),0,30)
		self.Pages.Position=UDim2.fromOffset(targetSW+12,top)self.Pages.Size=UDim2.new(1,-(targetSW+20),1,-(top+8))
		if self.Logo then self.Logo.Position=state and UDim2.fromScale(0.5,0.5)or UDim2.new(0,22,0.5,0)end
		if self.Avatar then self.Avatar.Position=state and UDim2.new(0.5,-12,0.5,0)or UDim2.new(0,6,0.5,0)end
		for _,tb in ipairs(self.Tabs)do
			if tb.Rail and tb.Rail.Icon then tb.Rail.Icon.Position=state and UDim2.fromScale(0.5,0.5)or UDim2.new(0,18,0.5,0)end
		end
		for _,sb in ipairs(self.SideBtns or {})do
			if sb.icon then sb.icon.Position=state and UDim2.fromScale(0.5,0.5)or UDim2.new(0,18,0.5,0)end
		end
		applyLabelTrans(state and 1 or 0,0)
		MoveSideIndicator(self,self.ActiveTab,true)
		return
	end
	local springStyle=Enum.EasingStyle.Back
	local springDir=Enum.EasingDirection.Out
	if state then
		-- Phase 1: fast text fade-out before width shrinks
		applyLabelTrans(1,0.09,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
		task.delay(AnimDur(0.11),function ()
			if self._sideGen==gen and self.SideCollapsed then applyLabelTrans(1,0)end
		end)
	else
		-- Expanding: fade labels in smoothly after space opens up
		task.delay(AnimDur(0.12),function ()
			if self._sideGen==gen and not self.SideCollapsed then
				applyLabelTrans(0,0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
			end
		end)
	end
	local delayW=state and 0.03 or 0
	local function runWidth()
		if self._sideGen~=gen then return end
		Tween(self.Side,{Size=UDim2.new(0,targetSW,1,0)},0.34,springStyle,springDir)
		if self.BodyClip then Tween(self.BodyClip,{Position=UDim2.fromOffset(targetSW,0),Size=UDim2.new(1,-targetSW,1,0)},0.34,springStyle,springDir)end
		if self.SideDiv then Tween(self.SideDiv,{Position=UDim2.fromOffset(targetSW,0)},0.34,springStyle,springDir)end
		if self.SideToggleBtn and self.SideToggleBtn.Button then Tween(self.SideToggleBtn.Button,{Position=UDim2.fromOffset(targetSW,46)},0.34,springStyle,springDir)end
		if self.Header then Tween(self.Header,{Position=UDim2.fromOffset(targetSW+1,0),Size=UDim2.new(1,-(targetSW+1),0,46)},0.34,springStyle,springDir)end
		Tween(self.SubBar,{Position=UDim2.fromOffset(targetSW+14,49),Size=UDim2.new(1,-(targetSW+28),0,30)},0.34,springStyle,springDir)
		Tween(self.Pages,{Position=UDim2.fromOffset(targetSW+12,top),Size=UDim2.new(1,-(targetSW+20),1,-(top+8))},0.34,springStyle,springDir)
		if self.Logo then Tween(self.Logo,{Position=state and UDim2.fromScale(0.5,0.5)or UDim2.new(0,22,0.5,0)},0.32,springStyle,springDir)end
		if self.Avatar then Tween(self.Avatar,{Position=state and UDim2.new(0.5,-12,0.5,0)or UDim2.new(0,6,0.5,0)},0.32,springStyle,springDir)end
		for _,tb in ipairs(self.Tabs)do
			if tb.Rail and tb.Rail.Icon then
				Tween(tb.Rail.Icon,{Position=state and UDim2.fromScale(0.5,0.5)or UDim2.new(0,18,0.5,0)},0.32,springStyle,springDir)
			end
		end
		for _,sb in ipairs(self.SideBtns or {})do
			if sb.icon then
				Tween(sb.icon,{Position=state and UDim2.fromScale(0.5,0.5)or UDim2.new(0,18,0.5,0)},0.32,springStyle,springDir)
			end
		end
		if self.SideIndicator and self.SideIndicator.Visible then
			Tween(self.SideIndicator,{Size=UDim2.new(1,-16,0,self.SideIndicator.Size.Y.Offset)},0.34,springStyle,springDir)
		end
	end
	if delayW>0 then task.delay(AnimDur(delayW),runWidth)else runWidth()end
end
function Window:ToggleSidebar()self:SetSidebarCollapsed(not self.SideCollapsed)end
STAGE.Window__UpdateSubBar_1=function (self,skipIndSnap)
		local tab=self.ActiveTab local multi=tab~=nil and #tab.Subs>1 local top=multi and 82 or 52 self.SubBar.Visible=multi and not self.Minimized
		if self.HeaderDiv then self.HeaderDiv.Visible=not self.Minimized end
		local anyCollapse=false
		if self.CollapseCtrl then
			local sub=tab and tab.ActiveSub
			if sub and type(sub.Groupboxes)=="table" then
				for _,gb in ipairs(sub.Groupboxes) do if gb and gb.Collapsible then anyCollapse=true break end end
			end
			self.CollapseCtrl.Visible=anyCollapse
		end
		self.Pages.Position=UDim2.fromOffset(self.SW+12,top)self.Pages.Size=UDim2.new(1,-(self.SW+20),1,-(top+8))
		local rightReserve=anyCollapse and 60 or 0
		for _,t in ipairs(self.Tabs)do
			t.PillHolder.Visible=(t==tab)
			t.PillHolder.Size=UDim2.new(1,-rightReserve,1,0)
			if t.SubIndicator then t.SubIndicator.Visible=(t==tab and multi and not self.Minimized)end
		end
		if not skipIndSnap and tab and tab.ActiveSub and multi and os.clock()>=(tab._subIndAnimUntil or 0) then task.defer(function ()if os.clock()>=(tab._subIndAnimUntil or 0) then MoveSubIndicator(tab,tab.ActiveSub,true)end end) end
end Window._UpdateSubBar=STAGE.Window__UpdateSubBar_1
local function StaggerSub(sub)
	if not sub or not sub.Groupboxes or AnimDur(0.1)<=0 then return end
	local idx=0
	for _,gb in ipairs(sub.Groupboxes)do
		local f=gb and gb.Frame
		if f and f.Parent and f.Visible then
			idx=idx+1
			local sc=f:FindFirstChild("_StaggerScale")
			if not sc then sc=New("UIScale",{Name="_StaggerScale",Scale=1,Parent=f})end
			local tok=(f:GetAttribute("_sTok")or 0)+1
			f:SetAttribute("_sTok",tok)
			sc.Scale=0.975
			local delay=(idx-1)*0.025
			task.delay(delay,function ()
				if f.Parent and f:GetAttribute("_sTok")==tok then
					Tween(sc,{Scale=1},0.20,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				end
			end)
		end
	end
end
MoveSideIndicator=function (win,tab,instant)
	local ind=win and win.SideIndicator
	if not ind or not ind.Parent then return end
	if not tab or tab==win.ProfileTab or tab.Hidden then
		ind.Visible=false return
	end
	local b=tab.Rail and tab.Rail.Button
	if not b or not b.Parent then return end
	local function Apply()
		if not b.Parent or not ind.Parent or not win.Side or not win.Side.Parent then return end
		local sc=(Lib.Scale and Lib.Scale>0)and Lib.Scale or 1
		local ry=(b.AbsolutePosition.Y-win.Side.AbsolutePosition.Y)/sc
		local rh=b.AbsoluteSize.Y/sc
		if rh<=0 then return end
		local tgtPos=UDim2.fromOffset(8,ry)
		local tgtSz=UDim2.new(1,-16,0,rh)
		if instant or not ind.Visible then
			ind.Position=tgtPos ind.Size=tgtSz ind.Visible=true
		else
			Tween(ind,{Position=tgtPos,Size=tgtSz},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		end
	end
	if b.AbsoluteSize.Y>0 then Apply()else task.defer(Apply)end
end
Window._MoveSideIndicator=MoveSideIndicator
MoveSubIndicator=function (tab,sub,instant)
	local ind=tab and tab.SubIndicator
	local sb=tab and tab.Window and tab.Window.SubBar
	local ph=tab and tab.PillHolder
	if not ind or not ind.Parent or not sb or not ph or not sub or not sub.Pill then return end
	local function Apply()
		if not sub.Pill.Parent or not ind.Parent or not sb.Parent or not ph.Parent then return end
		local sc=(Lib.Scale and Lib.Scale>0)and Lib.Scale or 1
		local rx=(sub.Pill.AbsolutePosition.X-sb.AbsolutePosition.X)/sc
		local rw=sub.Pill.AbsoluteSize.X/sc
		if rw<=0 then return end
		-- Auto-scroll active subtab pill into view when switching tabs/subtabs
		if not instant and ph:IsA("ScrollingFrame") then
			local maxX=math.max(0,ph.AbsoluteCanvasSize.X-ph.AbsoluteWindowSize.X)
			if maxX>0 then
				local relLeft=(sub.Pill.AbsolutePosition.X-ph.AbsolutePosition.X)/sc+ph.CanvasPosition.X
				local relRight=relLeft+rw
				local viewW=ph.AbsoluteWindowSize.X/sc
				local curX=ph.CanvasPosition.X
				local tgtX=curX
				if relLeft<curX+4 then tgtX=math.max(0,relLeft-8)
				elseif relRight>curX+viewW-4 then tgtX=math.min(maxX,relRight-viewW+8) end
				if math.abs(tgtX-curX)>1 then
					Tween(ph,{CanvasPosition=Vector2.new(tgtX,0)},0.20,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				end
			end
		end
		-- Clip underline strictly to the scrollable PillHolder viewport so it never overlaps Collapse/Expand buttons
		local clipLeft=(ph.AbsolutePosition.X-sb.AbsolutePosition.X)/sc
		local clipRight=clipLeft+(ph.AbsoluteSize.X/sc)
		local vl=math.max(rx,clipLeft)
		local vr=math.min(rx+rw,clipRight)
		local vw=vr-vl
		if vw<=1 then
			ind.Visible=false
			return
		end
		ind.Visible=(tab==tab.Window.ActiveTab and #tab.Subs>1 and not tab.Window.Minimized)
		local tgtPos=UDim2.new(0,vl,1,-2)
		local tgtSz=UDim2.fromOffset(vw,2)
		if tab._subIndTw then pcall(function ()tab._subIndTw:Cancel()end)tab._subIndTw=nil end
		if instant or not ind.Visible then
			tab._subIndAnimUntil=0
			ind.Position=tgtPos ind.Size=tgtSz
		else
			local dur=AnimDur(0.30)
			if dur<=0 then
				tab._subIndAnimUntil=0
				ind.Position=tgtPos ind.Size=tgtSz
			else
				tab._subIndAnimUntil=os.clock()+dur+0.02
				tab._subIndTw=Tween(ind,{Position=tgtPos,Size=tgtSz},0.30,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
			end
		end
	end
	if sub.Pill.AbsoluteSize.X>0 then Apply()else task.defer(Apply)end
end
STAGE.Window_SelectTab_1=function (self,tab)
		if self.ActiveTab==tab then return end local first=self.ActiveTab==nil Lib:ClosePopup()
		local prev=self.ActiveTab
		self._tabGen=(self._tabGen or 0)+1
		local gen=self._tabGen
		if prev and prev.Subs then
			for _,s in ipairs(prev.Subs) do
				if s._Hovered then s._Hovered=false if s._ApplyPillVisual then s._ApplyPillVisual(true)end end
			end
		end
		local animate=(not first and prev~=nil and prev~=tab and AnimDur(0.2)>0)
		for _,t in ipairs(self.Tabs)do
				if t~=tab and not (animate and t==prev) then
					t.Scroll.Visible=false
					t.Scroll.Position=UDim2.new()
				end
				t.Rail:Style(t==tab)
		end
		self.ActiveTab=tab if self.MeFill then Tween(self.MeFill,{BackgroundTransparency=(tab==self.ProfileTab)and 0.3 or 1},0.14)end self:_UpdateSub()self:_UpdateSubBar()
		MoveSideIndicator(self,tab,first)
		if tab.ActiveSub then MoveSubIndicator(tab,tab.ActiveSub,true)end
		if animate then
				local oldIdx=IndexOf(self.Tabs,prev)or 0
				local newIdx=IndexOf(self.Tabs,tab)or 0
				local dir=(newIdx>=oldIdx)and 1 or -1
				local sc=(Lib.Scale and Lib.Scale>0)and Lib.Scale or 1
				local slideH=math.max(self.Pages.AbsoluteSize.Y/sc,260)
				local prevSc=prev.Scroll:FindFirstChild("_SpringScale")or New("UIScale",{Name="_SpringScale",Scale=1,Parent=prev.Scroll})
				local nextSc=tab.Scroll:FindFirstChild("_SpringScale")or New("UIScale",{Name="_SpringScale",Scale=1,Parent=tab.Scroll})
				prev.Scroll.Visible=true
				prev.Scroll.Position=UDim2.new()
				prevSc.Scale=1
				tab.Scroll.Visible=true
				tab.Scroll.Position=UDim2.fromOffset(0,dir*slideH)
				nextSc.Scale=0.985
				-- Zero-overlap dual-page glide + restrained 8px spring settle (avoids aggressive 10% Back.Out overshoot)
				Tween(prev.Scroll,{Position=UDim2.fromOffset(0,-dir*slideH)},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				Tween(tab.Scroll,{Position=UDim2.fromOffset(0,-dir*8)},0.24,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				Tween(nextSc,{Scale=1},0.26,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				task.delay(AnimDur(0.24),function ()
					if self._tabGen==gen and tab and tab.Scroll then
						Tween(tab.Scroll,{Position=UDim2.new()},0.14,Enum.EasingStyle.Sine,Enum.EasingDirection.Out)
					end
				end)
				task.delay(AnimDur(0.22)+0.02,function ()
					if self._tabGen==gen and prev and prev~=self.ActiveTab and prev.Scroll then
						prev.Scroll.Visible=false
						prev.Scroll.Position=UDim2.new()
						prevSc.Scale=1
					end
				end)
				task.delay(AnimDur(0.38)+0.02,function ()
					if self._tabGen==gen and tab and tab.Scroll then
						tab.Scroll.Position=UDim2.new()
						nextSc.Scale=1
					end
				end)
		else
				tab.Scroll.Visible=true
				tab.Scroll.Position=UDim2.new()
				local sc=tab.Scroll:FindFirstChild("_SpringScale")
				if sc then sc.Scale=1 end
		end
end Window.SelectTab=STAGE.Window_SelectTab_1 function Window:OpenProfile()
		if not self.ProfileTab then self.ProfileTab=Lib:_BuildProfile(self)end self:SelectTab(self.ProfileTab)
end function Tab:Show()self.Window:SelectTab(self)end  function Window:Goto(gb,row)
		if self.Minimized then self:SetMinimized(false,true)end local sub=gb.Sub local tab=sub.Tab self:SelectTab(tab)tab:SelectSub(sub)if gb.Collapsed then gb:SetCollapsed(false)end
		task.spawn(function ()task.wait(0.12)if not row.Parent then return end local sc=tab.Scroll local y=row.AbsolutePosition.Y-sc.AbsolutePosition.Y+sc.CanvasPosition.Y-28 Tween(sc,
		{CanvasPosition=Vector2.new(0,math.max(0,y))},0.25)local hl=New("Frame",{Size=UDim2.new(1,10,1,6),Position=UDim2.fromOffset(-5,-3),BackgroundTransparency=0.7,
		ZIndex=0,Theme={BackgroundColor3="Accent"},Parent=row})Corner(hl,4)Tween(hl,{BackgroundTransparency=1},1.4)task.delay(1.5,function ()hl:Destroy()end)end)
end function Lib:SetPillSize(sz)
		local defSz=self.Touch and 50 or 46
		local s=Clamp(math.floor((tonumber(sz)or defSz)+0.5),28,64)
		self.PillSize=s
		local pill=self.FloatingPill
		if not pill or not pill.Parent then return end
		pill.Size=UDim2.fromOffset(s,s)
		local c=pill:FindFirstChildOfClass("UICorner")
		if c then c.CornerRadius=UDim.new(0,math.floor(s/2))end
		local pImg=pill:FindFirstChildOfClass("ImageLabel")or pill:FindFirstChildOfClass("TextLabel")
		if pImg then
			local isCustom=(self._pillIsCustom==true)
			local logoSz=isCustom and math.floor(s*0.68+0.5)or math.floor(s*0.48+0.5)
			pImg.Size=UDim2.fromOffset(logoSz,logoSz)
			if isCustom then
				local ic=pImg:FindFirstChildOfClass("UICorner")
				if ic then ic.CornerRadius=UDim.new(0,math.floor(logoSz/2))end
			end
		end
		local gSz=self.Gui and self.Gui.AbsoluteSize or GetViewport()
		if gSz.X>0 and gSz.Y>0 then
			if type(self._pillSnapToEdge)=="function" then
				self._pillSnapToEdge()
			else
				local p=pill.Position
				pill.Position=UDim2.fromOffset(Clamp(p.X.Offset,10,math.max(10,gSz.X-s-10)),Clamp(p.Y.Offset,12,math.max(12,gSz.Y-s-12)))
			end
		end
end function Lib:ResetPillPosition()
		local l=self:_GetUiLayout()
		l.pill=nil
		self:_SaveUiLayout()
		local pill=self.FloatingPill
		local defSz=self.Touch and 50 or 46
		self:SetPillSize(defSz)
		if not pill or not pill.Parent then return end
		local gSz=self.Gui and self.Gui.AbsoluteSize or GetViewport()
		if gSz.X<=0 then gSz=GetViewport()end
		local gAbs=self.Gui and self.Gui.AbsolutePosition or Vector2.zero
		local insetTop=math.max(0,-gAbs.Y)
		local minTop=insetTop+72
		local nx=14
		local ny=Clamp(math.floor(gSz.Y*0.28),minTop,math.max(minTop,gSz.Y-defSz-24))
		Tween(pill,{Position=UDim2.fromOffset(nx,ny)},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		l.pill={x=math.floor(nx+0.5),y=math.floor(ny+0.5)}
		self:_SaveUiLayout()
end
function Lib:CreateFloatingPill()
		if self.FloatingPill and self.FloatingPill.Parent then return self.FloatingPill end
		local gSz=self.Gui.AbsoluteSize
		if gSz.X<=0 then gSz=GetViewport()end
		local win=self.MainWindow
		local defSz=self.Touch and 50 or 46
		local pillSz=Clamp(math.floor((tonumber(self.PillSize)or defSz)+0.5),28,64)
		self.PillSize=pillSz
		local gAbs=self.Gui.AbsolutePosition
		local insetTop=math.max(0,-gAbs.Y)
		local startX=14
		local minTop=insetTop+72
		local topY=Clamp(math.floor(gSz.Y*0.28),minTop,math.max(minTop,gSz.Y-pillSz-24))
		local savedLayout=self:_GetUiLayout()
		if savedLayout and savedLayout.pill and tonumber(savedLayout.pill.x) and tonumber(savedLayout.pill.y) then
			startX=Clamp(tonumber(savedLayout.pill.x),10,math.max(10,gSz.X-pillSz-10))
			topY=Clamp(tonumber(savedLayout.pill.y),insetTop+10,math.max(insetTop+10,gSz.Y-pillSz-12))
		end
		local pill=New("TextButton",{Name="FloatingPill",Text="",AutoButtonColor=false,Size=UDim2.fromOffset(pillSz,pillSz),Position=UDim2.fromOffset(startX,topY),BackgroundTransparency=0,ZIndex=30,Visible=self.ShowPill~=false,Theme={BackgroundColor3="Surface"},Parent=self.Gui})
		Corner(pill,math.floor(pillSz/2))local pst=Stroke(pill,"Accent",1.2,0.38)self:_Glass(pill,0.92)AddShadow(pill,math.floor(pillSz/2),36,0.22,4)
		local pScale=New("UIScale",{Scale=1,Parent=pill})
		local pIco=win and win.Cfg.Icon or "sparkles"
		local pCustom=(type(pIco)=="string"and(pIco:find("rbxasset")~=nil or pIco:find("^http")~=nil))or (win and win.Cfg.LogoTint==false)
		self._pillIsCustom=pCustom
		local logoSz=pCustom and math.floor(pillSz*0.68+0.5)or math.floor(pillSz*0.48+0.5)
		local pImg=Lib.Icon(pIco,logoSz,pCustom and nil or "Accent",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=32,Parent=pill},"Z")
		if pCustom and pImg then
			pImg.ImageColor3=WHITE
			for i=#Lib.Registry,1,-1 do
				local r=Lib.Registry[i]
				if r and r[1]==pImg and r[2]=="ImageColor3"then table.remove(Lib.Registry,i)end
			end
			Corner(pImg,math.floor(logoSz/2))
		end
		local pillSnapTw=nil
		local function SnapToEdge()
			if not pill.Parent then return end
			local ds=Lib._ActiveSmoothDrags and Lib._ActiveSmoothDrags[pill]
			if ds and ds.conn then pcall(function ()ds.conn:Disconnect()end)ds.conn=nil end
			if pillSnapTw then pcall(function ()pillSnapTw:Cancel()end)pillSnapTw=nil end
			local gAbs=self.Gui.AbsolutePosition
			local v=self.Gui.AbsoluteSize
			if v.X<=0 or v.Y<=0 then v=GetViewport()end
			-- Account for Roblox topbar inset when IgnoreGuiInset=true (e.g. gAbs.Y = -58)
			local insetTop=math.max(0,-gAbs.Y)
			local sz=self.PillSize or pill.Size.X.Offset
			local px,py=pill.Position.X.Offset,pill.Position.Y.Offset
			local mSide,mTop,mBot=10,insetTop+10,12
			local minX,maxX=mSide,math.max(mSide,v.X-sz-mSide)
			local minY,maxY=mTop,math.max(mTop,v.Y-sz-mBot)
			local dL=math.abs(px-minX)
			local dR=math.abs(maxX-px)
			local dT=math.abs(py-minY)
			local dB=math.abs(maxY-py)
			local mn=math.min(dL,dR,dT,dB)
			local nx,ny=Clamp(px,minX,maxX),Clamp(py,minY,maxY)
			if mn==dL then nx=minX elseif mn==dR then nx=maxX elseif mn==dT then ny=minY else ny=maxY end
			pillSnapTw=Tween(pill,{Position=UDim2.fromOffset(nx,ny)},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
			local l=self:_GetUiLayout()
			l.pill={x=math.floor(nx+0.5),y=math.floor(ny+0.5)}
			self:_SaveUiLayout()
		end
		self._pillSnapToEdge=SnapToEdge
		pill.MouseEnter:Connect(function ()
			Tween(pst,{Color=Lib.Theme.Accent,Transparency=0.08},0.12)
			Tween(pScale,{Scale=1.08},0.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
		end)
		pill.MouseLeave:Connect(function ()
			Tween(pst,{Color=Lib.Theme.Accent,Transparency=0.38},0.14)
			Tween(pScale,{Scale=1},0.16,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		end)
		self:MakeDraggable(pill,pill,{OnTap=function ()Lib:ToggleVisible()end,OnEnd=SnapToEdge})
		self:Connect(self.Gui:GetPropertyChangedSignal("AbsoluteSize"),function ()if pill.Visible then SnapToEdge()end end)
		self.FloatingPill=pill
		return pill
end
function Lib:CreateMobileButton()
		if self.MobileButton then return self.MobileButton end
		local btn=New("TextButton",{Name="MobileToggle",Text="",Size=UDim2.fromOffset(44,44),Position=UDim2.new(0,12,0.55,0),BackgroundTransparency=0,ZIndex=20,Visible=self.ShowPill~=false,
		Theme={BackgroundColor3="Surface"},Parent=self.Gui})
		Corner(btn,12)Stroke(btn,"Accent",1,0.4)New("UIScale",{Scale=1,Parent=btn})local win=self.MainWindow
		local mIco=win and win.Cfg.Icon or "menu"
		local mCustom=(type(mIco)=="string"and(mIco:find("rbxasset")~=nil or mIco:find("^http")~=nil))or (win and win.Cfg.LogoTint==false)
		local mImg=Lib.Icon(mIco,mCustom and 26 or 22,mCustom and nil or "Accent",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=21,Parent=btn})
		if mCustom and mImg then
			mImg.ImageColor3=WHITE
			for i=#Lib.Registry,1,-1 do
				local r=Lib.Registry[i]
				if r and r[1]==mImg and r[2]=="ImageColor3"then table.remove(Lib.Registry,i)end
			end
			Corner(mImg,6)
		end
		self:MakeDraggable(btn,btn,{OnTap=function ()Lib:ToggleVisible()end})self.MobileButton=btn return btn
end STAGE.Tab_AddSubTab_1=function (self,name,icon)
		local win=self.Window local sub=setmetatable({Tab=self,Name=name,Groupboxes={}},SubTab)
		sub.Frame=New("Frame",{Name="Sub_"..name,Size=UDim2.new(1,0,0,0),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=#self.Subs+1,Visible=false,Parent=self.Stack})
		sub.Layout=List(sub.Frame,8,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Left,Enum.VerticalAlignment.Top)local function Col(order)
				local c=New("Frame",{Size=UDim2.new(0.5,-4,0,0),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=order,Parent=sub.Frame})List(c,8)return c
		end sub.Left,sub.Right=Col(1),Col(2)
		sub.Pill=New("TextButton",{Name="Pill_"..name,Text=name,TextSize=13,Size=UDim2.fromOffset(0,H(28)),AutomaticSize=X,LayoutOrder=#self.Subs+1,
		Theme={TextColor3="SubText"},Parent=self.PillHolder})
		sub.Under=New("Frame",{Size=UDim2.new(0,0,0,2),AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,0),BackgroundTransparency=1,Theme={BackgroundColor3="Accent"},Parent=sub.Pill})
		sub._Hovered=false
		sub._PillTweens=nil
		function sub._ApplyPillVisual(instant)
			local on=(self.ActiveSub==sub)
			local hov=(sub._Hovered==true)
			-- Active underline is handled by the shared sliding tab.SubIndicator; sub.Under only shows subtle hover preview
			local tgtSize=(not on and hov)and UDim2.new(0.65,0,0,2)or UDim2.new(0,0,0,2)
			local tgtTrans=(not on and hov)and 0.55 or 1
			local tgtCol=on and Lib.Theme.Text or (hov and Lib.Theme.SubText:Lerp(Lib.Theme.Text,0.75)or Lib.Theme.SubText)
			if sub._PillTweens then
				for _,tw in ipairs(sub._PillTweens) do pcall(tw.Cancel,tw)end
				sub._PillTweens=nil
			end
			if instant then
				sub.Under.Size=tgtSize sub.Under.BackgroundTransparency=tgtTrans sub.Pill.TextColor3=tgtCol return
			end
			local dur=(on or hov)and 0.18 or 0.16
			local sty=(on or hov)and Enum.EasingStyle.Quint or Enum.EasingStyle.Quad
			local t1=TweenService:Create(sub.Under,TweenInfo.new(AnimDur(dur),sty,Enum.EasingDirection.Out),{Size=tgtSize,BackgroundTransparency=tgtTrans})
			local t2=TweenService:Create(sub.Pill,TweenInfo.new(AnimDur(dur),sty,Enum.EasingDirection.Out),{TextColor3=tgtCol})
			sub._PillTweens={t1,t2}t1:Play()t2:Play()
		end
		sub.Pill.MouseEnter:Connect(function ()sub._Hovered=true sub._ApplyPillVisual(false)end)
		sub.Pill.MouseLeave:Connect(function ()sub._Hovered=false sub._ApplyPillVisual(false)end)
		sub.Pill.Activated:Connect(function ()self:SelectSub(sub)end)table.insert(self.Subs,sub)sub:_SetColumns(win.OneCol)if not self.ActiveSub then self:SelectSub(sub)else sub._ApplyPillVisual(true)end
		if win.ActiveTab==self then win:_UpdateSubBar()end return sub
end Tab.AddSubTab=STAGE.Tab_AddSubTab_1 function SubTab:_SetColumns(one)
		if self._FullWidth then
				if self.Left then self.Left.Visible=false end
				if self.Right then self.Right.Visible=false end
				return
		end
		if one then
				self.Layout.FillDirection=Enum.FillDirection.Vertical self.Left.Size,self.Right.Size=UDim2.new(1,0,0,0),UDim2.new(1,0,0,0)
		else
				self.Layout.FillDirection=Enum.FillDirection.Horizontal self.Left.Size,self.Right.Size=UDim2.new(0.5,-4,0,0),UDim2.new(0.5,-4,0,0)
		end
end STAGE.Tab_SelectSub_1=function (self,sub)
		local prev=self.ActiveSub
		self.ActiveSub=sub
		self._subGen=(self._subGen or 0)+1
		local gen=self._subGen
		local isLive=(self.Window.ActiveTab==self and prev~=nil and prev~=sub)
		for _,s in ipairs(self.Subs)do
			if s~=sub and not (isLive and s==prev) then
				s.Frame.Visible=false
				s.Frame.Position=UDim2.new()
			end
			if s._ApplyPillVisual then s._ApplyPillVisual(false)else Tween(s.Pill,{TextColor3=(s==sub)and Lib.Theme.Text or Lib.Theme.SubText},0.14)Tween(s.Under,{BackgroundTransparency=(s==sub)and 0 or 1},0.14)end
		end
		if self.Window.ActiveTab==self then
			self.Window:_UpdateSubBar(true)
			MoveSubIndicator(self,sub,prev==nil or prev==sub)
			if isLive and AnimDur(0.2)>0 then
				local oldIdx=IndexOf(self.Subs,prev)or 0
				local newIdx=IndexOf(self.Subs,sub)or 0
				local dir=(newIdx>=oldIdx)and 1 or -1
				local sc=(Lib.Scale and Lib.Scale>0)and Lib.Scale or 1
				local slideW=math.max((self.Window.Pages.AbsoluteSize.X/sc),280)
				local prevSc=prev.Frame:FindFirstChild("_SpringScale")or New("UIScale",{Name="_SpringScale",Scale=1,Parent=prev.Frame})
				local nextSc=sub.Frame:FindFirstChild("_SpringScale")or New("UIScale",{Name="_SpringScale",Scale=1,Parent=sub.Frame})
				prev.Frame.Visible=true
				prev.Frame.Position=UDim2.new()
				prevSc.Scale=1
				sub.Frame.Visible=true
				sub.Frame.Position=UDim2.fromOffset(dir*slideW,0)
				nextSc.Scale=0.985
				self.Scroll.CanvasPosition=Vector2.new(0,0)
				-- Zero-overlap dual-page glide + restrained 8px spring settle (avoids aggressive 10% Back.Out overshoot)
				Tween(prev.Frame,{Position=UDim2.fromOffset(-dir*slideW,0)},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				Tween(sub.Frame,{Position=UDim2.fromOffset(-dir*8,0)},0.24,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				Tween(nextSc,{Scale=1},0.26,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				task.delay(AnimDur(0.24),function ()
					if self._subGen==gen and sub and sub.Frame then
						Tween(sub.Frame,{Position=UDim2.new()},0.14,Enum.EasingStyle.Sine,Enum.EasingDirection.Out)
					end
				end)
				task.delay(AnimDur(0.22)+0.02,function ()
					if self._subGen==gen and prev and prev~=self.ActiveSub and prev.Frame then
						prev.Frame.Visible=false
						prev.Frame.Position=UDim2.new()
						prevSc.Scale=1
					end
				end)
				task.delay(AnimDur(0.38)+0.02,function ()
					if self._subGen==gen and sub and sub.Frame then
						sub.Frame.Position=UDim2.new()
						nextSc.Scale=1
					end
				end)
			else
				sub.Frame.Visible=true
				sub.Frame.Position=UDim2.new()
				local sc=sub.Frame:FindFirstChild("_SpringScale")
				if sc then sc.Scale=1 end
			end
		else
			sub.Frame.Visible=true
			sub.Frame.Position=UDim2.new()
		end
		if self.Window and self.Window.ActiveTab==self then self.Window:_UpdateSub()end
end Tab.SelectSub=STAGE.Tab_SelectSub_1 function Tab:_Default()
		if not self.Default then self.Default=self:AddSubTab("General")end return self.Default
end function Tab:AddGroupbox(n,side,o)return self:_Default():AddGroupbox(n,side,o)end function Tab:AddLeftGroupbox(n,o)return self:_Default():AddGroupbox(n,"Left",o)end
function Tab:AddRightGroupbox(n,o)return self:_Default():AddGroupbox(n,"Right",o)end function SubTab:AddLeftGroupbox(n,o)return self:AddGroupbox(n,"Left",o)end
function SubTab:AddRightGroupbox(n,o)return self:AddGroupbox(n,"Right",o)end STAGE.SubTab_AddGroupbox_1=function (self,name,side,opts)
		opts=opts or {}local column=(side=="Right")and self.Right or self.Left local box=setmetatable({Name=name,Sub=self,Order=0,Entries={},Collapsed=false},BoxMT)box.Groupbox=box
		local frame=New("Frame",{Name="Groupbox_"..name,Size=UDim2.new(1,0,0,0),AutomaticSize=Y,LayoutOrder=#self.Groupboxes+1,Theme={BackgroundColor3="Card"},Parent=column})Lib:_Glass(frame,1)
		Corner(frame,6)Stroke(frame,"Stroke",1,0.58)
		New("Frame",{Name="CardTopHighlight",Size=UDim2.new(1,-12,0,1),Position=UDim2.fromOffset(6,0),BackgroundColor3=WHITE,BackgroundTransparency=0.94,BorderSizePixel=0,ZIndex=2,Parent=frame})
		local head=New("TextButton",{Name="Head",Text="",Size=UDim2.new(1,0,0,30),Parent=frame})local tx=12 if opts.Icon then
				Lib.Icon(opts.Icon,13,"SubText",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,12,0.5,0),Parent=head})tx=32
		end box.TitleLabel=New("TextLabel",{Text=name,Font=Lib.FontBold,TextSize=12,Size=UDim2.new(1,-(tx+30),1,0),Position=UDim2.fromOffset(tx,0),TextXAlignment=LEFT,Parent=head})
		New("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.fromOffset(0,30),BackgroundTransparency=0.62,Theme={BackgroundColor3="Stroke"},Parent=frame})
		local container=New("Frame",{Name="Container",Size=UDim2.new(1,0,0,0),Position=UDim2.fromOffset(0,31),AutomaticSize=Y,BackgroundTransparency=1,Parent=frame})Pad(container,12,9,12,12)
		List(container,8)box.Frame,box.Container=frame,container box.Collapsible=opts.Collapsible and true or false local arrow local animToken,activeTweens=0,nil if opts.Collapsible then
				arrow=Lib.Icon("chevron-down",14,"Dim",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Parent=head},"v")
				head.Activated:Connect(function ()box:SetCollapsed(not box.Collapsed)end)
		end function box:SetCollapsed(state)
				if not arrow then return end
				state=(state==true)self.Collapsed=state
				animToken=animToken+1 local tok=animToken
				if activeTweens then for _,tw in ipairs(activeTweens)do pcall(tw.Cancel,tw)end activeTweens=nil end
				local info=TweenInfo.new(AnimDur(state and 0.2 or 0.24),Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				local twA=TweenService:Create(arrow,info,{Rotation=state and -90 or 0})
				activeTweens={twA}twA:Play()
				local sc=(Lib.Scale and Lib.Scale>0)and Lib.Scale or 1
				local headH=(head.Size.Y.Offset>0)and head.Size.Y.Offset or 30
				local curH=frame.AbsoluteSize.Y/sc
				frame.ClipsDescendants=true
				if state then
					if curH<=headH+1 or not container.Visible then
						container.Visible=false frame.Size=UDim2.new(1,0,0,0)frame.AutomaticSize=Y frame.ClipsDescendants=false activeTweens=nil return
					end
					frame.AutomaticSize=Enum.AutomaticSize.None frame.Size=UDim2.new(1,0,0,curH)
					local twF=TweenService:Create(frame,info,{Size=UDim2.new(1,0,0,headH)})table.insert(activeTweens,twF)
					twF.Completed:Connect(function ()if animToken~=tok then return end container.Visible=false frame.Size=UDim2.new(1,0,0,0)frame.AutomaticSize=Y frame.ClipsDescendants=false activeTweens=nil end)
					twF:Play()
				else
					local startH=container.Visible and math.max(headH,curH)or headH
					frame.AutomaticSize=Enum.AutomaticSize.None frame.Size=UDim2.new(1,0,0,startH)container.Visible=true
					task.spawn(function ()
						task.wait()
						if animToken~=tok or not frame.Parent or not container.Parent then return end
						local contH=container.AbsoluteSize.Y/sc local tgtH=headH+1+math.max(0,contH)
						if tgtH<=startH+1 then frame.Size=UDim2.new(1,0,0,0)frame.AutomaticSize=Y frame.ClipsDescendants=false activeTweens=nil return end
						local twF=TweenService:Create(frame,info,{Size=UDim2.new(1,0,0,tgtH)})table.insert(activeTweens,twF)
						twF.Completed:Connect(function ()if animToken~=tok then return end frame.Size=UDim2.new(1,0,0,0)frame.AutomaticSize=Y frame.ClipsDescendants=false activeTweens=nil end)
						twF:Play()
					end)
				end
		end table.insert(self.Groupboxes,box)if self.Window and self.Window.ActiveTab==self.Tab and self.Tab.ActiveSub==self then self.Window:_UpdateSubBar()end return box
end SubTab.AddGroupbox=STAGE.SubTab_AddGroupbox_1
STAGE.SubTab_AddTable_1=function (self,cfg)
		cfg=Merge({Title="Table",Icon=nil,FullWidth=true,Side="Left",Summary="",RefreshText="Refresh",OnRefresh=nil,Legend=nil,Columns={},RowHeight=24,Rows=nil},cfg)
		local fullW=(cfg.FullWidth~=false)
		local parentCol
		if fullW then
				self._FullWidth=true
				if self.Left then self.Left.Visible=false end
				if self.Right then self.Right.Visible=false end
				parentCol=self.Frame
		else
				parentCol=(cfg.Side=="Right")and self.Right or self.Left
		end
		local card=New("Frame",{Name="Table_"..tostring(cfg.Title),Size=UDim2.new(1,0,0,0),AutomaticSize=Y,LayoutOrder=#self.Groupboxes+1,Theme={BackgroundColor3="Card"},Parent=parentCol})
		Lib:_Glass(card,1)Corner(card,6)Stroke(card,"Stroke",1,0.58)
		New("Frame",{Name="CardTopHighlight",Size=UDim2.new(1,-12,0,1),Position=UDim2.fromOffset(6,0),BackgroundColor3=WHITE,BackgroundTransparency=0.94,BorderSizePixel=0,ZIndex=2,Parent=card})
		local head=New("Frame",{Name="Head",Size=UDim2.new(1,0,0,30),BackgroundTransparency=1,Parent=card})
		local tx=12
		if cfg.Icon then
				Lib.Icon(cfg.Icon,13,"SubText",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,12,0.5,0),Parent=head})tx=32
		end
		local hasRefresh=(type(cfg.OnRefresh)=="function")
		local titleLbl=New("TextLabel",{Name="Title",Text=tostring(cfg.Title),Font=Lib.FontBold,TextSize=12,Size=UDim2.fromOffset(0,30),AutomaticSize=X,Position=UDim2.fromOffset(tx,0),TextXAlignment=LEFT,Parent=head})
		local summaryLbl=New("TextLabel",{Name="Summary",Text=tostring(cfg.Summary or ""),TextSize=11,Size=UDim2.new(1,-(tx+(hasRefresh and 140 or 20)),1,0),Position=UDim2.fromOffset(tx+10,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=head})
		local function AlignSummary()
				local tb=(titleLbl.TextBounds and titleLbl.TextBounds.X)or 0
				local ab=(titleLbl.AbsoluteSize and titleLbl.AbsoluteSize.X)or 0
				local tw=math.max(tb,ab,16)
				local sx=tx+tw+12
				local rightReserve=hasRefresh and 94 or 12
				summaryLbl.Position=UDim2.fromOffset(sx,0)
				summaryLbl.Size=UDim2.new(1,-(sx+rightReserve),1,0)
		end
		titleLbl:GetPropertyChangedSignal("AbsoluteSize"):Connect(AlignSummary)
		titleLbl:GetPropertyChangedSignal("TextBounds"):Connect(AlignSummary)
		task.defer(AlignSummary)
		if hasRefresh then
				local rBtn=New("TextButton",{Name="RefreshBtn",Text="",AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(74,21),AutoButtonColor=false,ClipsDescendants=true,Theme={BackgroundColor3="Field"},Parent=head})
				Corner(rBtn,5)Stroke(rBtn,"Stroke",1,0.52)
				local rc=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Parent=rBtn})
				List(rc,4,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Center,Enum.VerticalAlignment.Center)
				Lib.Icon("refresh-cw",11,"SubText",{LayoutOrder=1,Parent=rc})
				New("TextLabel",{Text=tostring(cfg.RefreshText or "Refresh"),TextSize=11,Size=UDim2.fromOffset(0,14),AutomaticSize=X,LayoutOrder=2,Theme={TextColor3="Text"},Parent=rc})
				rBtn.MouseEnter:Connect(function ()Tween(rBtn,{BackgroundColor3=Lib.Theme.FieldHover},0.12)end)
				rBtn.MouseLeave:Connect(function ()Tween(rBtn,{BackgroundColor3=Lib.Theme.Field},0.12)end)
				AttachRipple(rBtn,"Accent")
				rBtn.Activated:Connect(function ()cfg.OnRefresh()end)
		end
		New("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.fromOffset(0,30),BackgroundTransparency=0.62,Theme={BackgroundColor3="Stroke"},Parent=card})
		local body=New("Frame",{Name="Body",Size=UDim2.new(1,0,0,0),Position=UDim2.fromOffset(0,31),AutomaticSize=Y,BackgroundTransparency=1,Parent=card})
		Pad(body,10,8,10,10)List(body,5)
		local legendDots={}
		if type(cfg.Legend)=="table" and #cfg.Legend>0 then
				local lRow=New("Frame",{Name="Legend",Size=UDim2.new(1,0,0,14),BackgroundTransparency=1,LayoutOrder=1,Parent=body})
				List(lRow,14,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Left,Enum.VerticalAlignment.Center)
				for i,it in ipairs(cfg.Legend) do
						local chip=New("Frame",{Size=UDim2.fromOffset(0,14),AutomaticSize=X,BackgroundTransparency=1,LayoutOrder=i,Parent=lRow})
						List(chip,5,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Left,Enum.VerticalAlignment.Center)
						local isKey=(type(it.Color)=="string" and Lib.Theme[it.Color]~=nil)
						local dot=New("Frame",{Size=UDim2.fromOffset(6,6),BorderSizePixel=0,LayoutOrder=1,BackgroundColor3=isKey and Lib.Theme[it.Color] or (it.Color or Lib.Theme.SubText),Parent=chip})
						if isKey then Lib:Themed(dot,"BackgroundColor3",it.Color) end
						Corner(dot,3)
						New("TextLabel",{Text=tostring(it.Label or ""),TextSize=11,Size=UDim2.fromOffset(0,14),AutomaticSize=X,LayoutOrder=2,Theme={TextColor3="SubText"},Parent=chip})
						table.insert(legendDots,dot)
				end
		end
		local cols=cfg.Columns or {}
		local colAlign=function (a)
				if a=="Right" or a==Enum.TextXAlignment.Right then return Enum.TextXAlignment.Right end
				if a=="Center" or a==Enum.TextXAlignment.Center then return Enum.TextXAlignment.Center end
				return LEFT
		end
		-- Compute fixed-width left/right column positions cleanly so the Flex column fills all remaining width
		local padX,gap=8,6
		local leftOff,rightOff=padX,padX
		local flexIdx=nil
		local colMeta={}
		for i,c in ipairs(cols) do
				if c.Flex then flexIdx=i break end
		end
		if not flexIdx and #cols>0 then flexIdx=math.min(2,#cols) end
		for i=1,(flexIdx and flexIdx-1 or #cols) do
				local w=tonumber(cols[i].Width)or 56
				colMeta[i]={pos=UDim2.new(0,leftOff,0,0),size=UDim2.new(0,w,1,0)}
				leftOff=leftOff+w+gap
		end
		if flexIdx then
				for i=#cols,flexIdx+1,-1 do
						local w=tonumber(cols[i].Width)or 72
						rightOff=rightOff+w
						colMeta[i]={pos=UDim2.new(1,-rightOff,0,0),size=UDim2.new(0,w,1,0)}
						rightOff=rightOff+gap
				end
				colMeta[flexIdx]={pos=UDim2.new(0,leftOff,0,0),size=UDim2.new(1,-(leftOff+rightOff),1,0)}
		end
		local hdrRow=New("Frame",{Name="Columns",Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,LayoutOrder=2,Parent=body})
		for i,c in ipairs(cols) do
				local m=colMeta[i]
				if m then
						New("TextLabel",{Text=tostring(c.Title or c.Key or ""),Font=Lib.FontBold,TextSize=11,Position=m.pos,Size=m.size,TextXAlignment=colAlign(c.Align),Theme={TextColor3="SubText"},Parent=hdrRow})
				end
		end
		New("Frame",{Size=UDim2.new(1,0,0,1),BackgroundTransparency=0.68,LayoutOrder=3,Theme={BackgroundColor3="Stroke"},Parent=body})
		local rowsHolder=New("Frame",{Name="Rows",Size=UDim2.new(1,0,0,0),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=4,Parent=body})
		List(rowsHolder,1)
		local rowPool={}
		local rowH=tonumber(cfg.RowHeight)or 24
		local function ResolveCol(v)
				if typeof(v)=="Color3" then return v,nil end
				if type(v)=="string" and Lib.Theme[v] then return Lib.Theme[v],v end
				return Lib.Theme.Text,"Text"
		end
		local tblObj={Frame=card,Name=cfg.Title,TitleLabel=titleLbl,SummaryLabel=summaryLbl,RowsHolder=rowsHolder,Entries={}}
		local function EnsureRow(i)
				if rowPool[i] then return rowPool[i] end
				local isAlt=(i%2==0)
				local rf=New("Frame",{Name="Row_"..i,Size=UDim2.new(1,0,0,rowH),BackgroundTransparency=isAlt and 0.68 or 1,BorderSizePixel=0,LayoutOrder=i,Theme=isAlt and {BackgroundColor3="Field"} or nil,Parent=rowsHolder})
				Corner(rf,4)
				local lbls={}
				for ci,c in ipairs(cols) do
						local m=colMeta[ci]
						if m then
								local lbl=New("TextLabel",{Text="",RichText=true,Font=c.Bold and Lib.FontBold or Lib.Font,TextSize=tonumber(c.TextSize)or 12,Position=m.pos,Size=m.size,TextXAlignment=colAlign(c.Align),TextTruncate=Enum.TextTruncate.AtEnd,Parent=rf})
								lbls[ci]=lbl
						end
				end
				rf.MouseEnter:Connect(function ()rf.BackgroundColor3=Lib.Theme.FieldHover rf.BackgroundTransparency=0.35 end)
				rf.MouseLeave:Connect(function ()
						if isAlt then rf.BackgroundColor3=Lib.Theme.Field rf.BackgroundTransparency=0.68 else rf.BackgroundTransparency=1 end
				end)
				local entry={Frame=rf,Labels=lbls,KeyMap={}}
				rowPool[i]=entry
				return entry
		end
		function tblObj:SetSummary(txt)
				summaryLbl.Text=tostring(txt or "")
		end
		function tblObj:SetTitle(txt)
				titleLbl.Text=tostring(txt or "")
				AlignSummary()
				task.defer(AlignSummary)
		end
		function tblObj:SetVisible(s)
				card.Visible=(s==true)
		end
		function tblObj:SetRows(rows)
				rows=rows or {}
				for i,r in ipairs(rows) do
						local entry=EnsureRow(i)
						entry.Frame.Visible=true
						local cells=r.Cells or r
						local baseCol,baseKey=ResolveCol(r.Color)
						for ci,c in ipairs(cols) do
								local lbl=entry.Labels[ci]
								if lbl then
										local k=c.Key or ci
										lbl.Text=tostring(cells[k] or "")
										local cOverride=r.Colors and r.Colors[k]
										local col,ck=baseCol,baseKey
										if cOverride then col,ck=ResolveCol(cOverride) end
										lbl.TextColor3=col
										entry.KeyMap[ci]=ck
								end
						end
				end
				for i=#rows+1,#rowPool do
						rowPool[i].Frame.Visible=false
				end
		end
		-- Keep theme-keyed row text colors synced on SetTheme
		local prevRows=nil
		local origSetRows=tblObj.SetRows
		function tblObj:SetRows(rows)
				prevRows=rows
				origSetRows(self,rows)
		end
		if type(cfg.Rows)=="table" then tblObj:SetRows(cfg.Rows) end
		function tblObj:_RefreshTheme()
				if prevRows then origSetRows(self,prevRows) end
		end
		Lib._Tables=Lib._Tables or {}
		table.insert(Lib._Tables,tblObj)
		table.insert(self.Groupboxes,tblObj)
		if self.Window and self.Window.ActiveTab==self.Tab and self.Tab.ActiveSub==self then self.Window:_UpdateSubBar() end
		return tblObj
end
SubTab.AddTable=STAGE.SubTab_AddTable_1
function Tab:AddTable(cfg)return self:_Default():AddTable(cfg)end
function Groupbox:SetTitle(t)self.TitleLabel.Text=t self.Name=t end function Groupbox:SetVisible(s)self.Frame.Visible=s end
function Groupbox:_NextOrder()self.Order=self.Order+10 return self.Order end local DepBox={}function Elements:AddDependencyBox()
		local box=setmetatable({Order=0,Dependencies={}},{__index=function (_,k)local v=DepBox[k]if v~=nil then return v end return Elements[k]end})box.Groupbox=self.Groupbox
		box.Holder=New("Frame",{Name="DependencyBox",Size=UDim2.new(1,0,0,0),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=self:_NextOrder(),Parent=self.Container})List(box.Holder,8)
		box.Container=box.Holder function box:_NextOrder()self.Order=self.Order+10 return self.Order end return box
end function DepBox:Update()
		local visible=true for _,dep in ipairs(self.Dependencies)do
				local v=dep[1].Value if type(v)=="table"then
						if not v[dep[2]]then visible=false break end
				elseif v~=dep[2]then visible=false break end
		end self.Holder.Visible=visible self.Holder.AutomaticSize=visible and Y or Enum.AutomaticSize.None if not visible then self.Holder.Size=UDim2.new(1,0,0,0)end
end function DepBox:SetupDependencies(deps)
		self.Dependencies=deps for _,d in ipairs(deps)do d[1]:OnChanged(function ()self:Update()end)end self:Update()
end function Elements:_Row(height)
		return New("Frame",{Name="Row",Size=UDim2.new(1,0,0,height),BackgroundTransparency=1,LayoutOrder=self:_NextOrder(),Parent=self.Container})
end local function NewObject(kind,idx,info,row,owner,text)
		local obj={Type=kind,Index=idx,Info=info,Row=row,Changed=Signal.new(),Visible=true,_ok=true}function obj:OnChanged(fn)return self.Changed:Connect(fn)end function obj:_Fire(...)
				if self.Index then Lib.Flags[self.Index]=self.Value end Safe(self.Info.Callback,self.Value,...)self.Changed:Fire(self.Value,...)
		end function obj:SetVisible(s)self.Visible=s and true or false self.Row.Visible=self.Visible end if idx then
				Lib.Options[idx]=obj if kind=="Toggle"then Lib.Toggles[idx]=obj end
		end if owner and owner.Groupbox and text then
				table.insert(owner.Groupbox.Entries,{row=row,obj=obj,name=tostring(text),text=(tostring(text).." "..tostring(info.Keywords or "")):lower()})
		end return obj
end local function Static(owner,row)
		if owner.Groupbox then table.insert(owner.Groupbox.Entries,{row=row,obj={Visible=true,_ok=true},name="",text="",static=true})end
end local function AddonHolder(obj)
		if obj.AddonFrame then return obj.AddonFrame end
		local f=New("Frame",{Name="Addons",AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-(obj.AddonOffset or 0),0,0),Size=UDim2.new(0,0,1,0),AutomaticSize=X,
		BackgroundTransparency=1,ZIndex=3,Parent=obj.Row})
		List(f,5,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Right,Enum.VerticalAlignment.Center)obj.AddonFrame=f
		f:GetPropertyChangedSignal("AbsoluteSize"):Connect(function ()local l=obj.Label if l and l.Parent then l.Size=UDim2.new(1,-((obj.LabelLeft or 0)+(obj.AddonOffset or 0)+f.
		AbsoluteSize.X+8),l.Size.Y.Scale,l.Size.Y.Offset)end end)
		return f
end local function InlinePanel(row)
		local n=(row:GetAttribute("PanelCount")or 0)+1 row:SetAttribute("PanelCount",n)
		local p=New("Frame",{Name="Inline",Size=UDim2.new(1,0,0,0),BackgroundTransparency=0,ClipsDescendants=true,Visible=false,LayoutOrder=row.LayoutOrder+n,
		Theme={BackgroundColor3="Surface"},Parent=row.Parent})
		Corner(p,6)Stroke(p,"Stroke",1,0.2)local o={Frame=p,Open=false,_gen=0}function o:Set(state,h)
				self.Open=state self._gen=self._gen+1 local gen=self._gen if state then
						p.Visible=true Tween(p,{Size=UDim2.new(1,0,0,h)},0.18,Enum.EasingStyle.Quint)
				else
						local t=Tween(p,{Size=UDim2.new(1,0,0,0)},0.14,Enum.EasingStyle.Quint)t.Completed:Connect(function ()if self._gen==gen then p.Visible=false end end)
				end
		end function o:Resize(h)if self.Open then Tween(p,{Size=UDim2.new(1,0,0,h)},0.1)end end return o
end function Elements:AddLabel(text,wrap)
		local row=New("Frame",{Name="Label",Size=UDim2.new(1,0,0,16),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=self:_NextOrder(),Parent=self.Container})
		local label=New("TextLabel",{Text=text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,Theme={TextColor3="SubText"},Parent=row})
		if wrap~=false then Wrap(label,nil,nil,16)else label.TextTruncate=Enum.TextTruncate.AtEnd end local obj=NewObject("Label",nil,{},row,self,text)
		obj.TextLabel,obj.Label,obj.Text=label,label,text function obj:SetText(t)label.Text=t self.Text=t end function obj:AddColorPicker(i,inf)return Lib:_CreateColorPicker(self,i,inf)end
		function obj:AddKeyPicker(i,inf)return Lib:_CreateKeyPicker(self,i,inf)end return obj
end function Elements:AddParagraph(title,text)
		local row=New("Frame",{Name="Paragraph",Size=UDim2.new(1,0,0,16),AutomaticSize=Y,BackgroundTransparency=1,LayoutOrder=self:_NextOrder(),Parent=self.Container})List(row,3)
		local t=New("TextLabel",{Text=title,Font=Lib.FontBold,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,LayoutOrder=1,Parent=row})
		local b=New("TextLabel",{Text=text or "",TextSize=12,Size=UDim2.new(1,0,0,14),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,
		Theme={TextColor3="SubText"},Parent=row})
		Wrap(b)local obj=NewObject("Paragraph",nil,{},row,self,title)function obj:SetTitle(v)t.Text=v end function obj:SetText(v)b.Text=v end return obj
end function Elements:AddSection(text)
		local row=self:_Row(18)
		New("TextLabel",{Text=string.upper(text),Font=Lib.FontBold,TextSize=10,Size=UDim2.fromScale(1,1),TextXAlignment=LEFT,Position=UDim2.fromOffset(0,3),Theme={TextColor3="Dim"},Parent=row})
		Static(self,row)return row
end function Elements:AddDivider(text)
		local row=self:_Row(text and 14 or 5)if text then
				New("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.fromScale(0,0.5),Theme={BackgroundColor3="Stroke"},Parent=row})
				local l=New("TextLabel",{Text=text,TextSize=10,AutomaticSize=X,Size=UDim2.fromOffset(0,14),AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0.5,0),
				BackgroundTransparency=0,Theme={TextColor3="Dim",BackgroundColor3="Card"},Parent=row})
				Pad(l,6,0,6,0)Lib:_Glass(l,1)
		else
				New("Frame",{Size=UDim2.new(1,0,0,1),Position=UDim2.fromOffset(0,2),BackgroundTransparency=0.35,Theme={BackgroundColor3="Stroke"},Parent=row})
		end Static(self,row)return row
end function Elements:AddBlank(h)
		local row=self:_Row(h or 6)Static(self,row)return row
end function Elements:AddCallout(text,kind)
		local key=({info="Accent",success="Good",warn="Warn",error="Bad"})[kind or "info"]or "Accent"
		local row=New("Frame",{Name="Callout",Size=UDim2.new(1,0,0,30),BackgroundTransparency=0.88,LayoutOrder=self:_NextOrder(),Theme={BackgroundColor3=key},Parent=self.Container})Corner(row,5)
		New("Frame",{Size=UDim2.new(0,2,1,-10),Position=UDim2.fromOffset(6,5),Theme={BackgroundColor3=key},Parent=row})
		local l=New("TextLabel",{Text=text,TextSize=12,Size=UDim2.new(1,-28,0,14),Position=UDim2.fromOffset(18,8),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,Parent=row})
		Wrap(l,row,16)Static(self,row)local o={Row=row}function o:SetText(t)l.Text=t end return o
end function Elements:AddImage(info)
		info=Merge({Image="",Height=90,Fit=true,Round=6},type(info)=="table"and info or {Image=info})local row=self:_Row(info.Height)
		local img=New("ImageLabel",{Image=ToAsset(info.Image),Size=UDim2.fromScale(1,1),ScaleType=info.Fit and Enum.ScaleType.Fit or Enum.ScaleType.Crop,Parent=row})Corner(img,info.Round)
		Static(self,row)local o={Row=row,Image=img}function o:SetImage(v)img.Image=ToAsset(v)end return o
end local function FitLabelHit(row,label,lhit,obj,reserve)
		local function Fit()
				if setthreadidentity then pcall(setthreadidentity,8)end
				pcall(function ()
						if not row.Parent then return end local sc=math.max(Lib.Scale,0.01)local addon=obj.AddonFrame and (obj.AddonFrame.AbsoluteSize.X/sc)or 0
						local avail=math.max(row.AbsoluteSize.X/sc-reserve-addon-8,0)lhit.Size=UDim2.new(0,math.min(label.TextBounds.X+8,avail),1,0)
				end)
		end label:GetPropertyChangedSignal("TextBounds"):Connect(Fit)label:GetPropertyChangedSignal("AbsoluteSize"):Connect(Fit)row:GetPropertyChangedSignal("AbsoluteSize"):Connect(Fit)
		task.defer(Fit)
end function Elements:AddToggle(idx,info)
		info=Merge({Text=idx or "Toggle",Default=false,Risky=false,Disabled=false},info)local row=self:_Row(H(26))local obj=NewObject("Toggle",idx,info,row,self,info.Text)
		obj.Value=info.Default and true or false obj._def=obj.Value if idx then Lib.Flags[idx]=obj.Value end local tw,th=Lib.Touch and 42 or 32,Lib.Touch and 24 or 18 local kn=th-6
		local function KX(on)return on and (tw-kn-3)or 3 end obj.AddonOffset=tw+10
		local label=New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,-(tw+8),1,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,
		TextColor3=info.Risky and Lib.Theme.Bad or (obj.Value and Lib.Theme.Text or Lib.Theme.SubText),Parent=row})
		local track=New("Frame",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(tw,th),Theme={BackgroundColor3="Field"},Parent=row})Corner(track,th/2)
		Lib:_Glass(track,0.7)local tStroke=Stroke(track,"Stroke",1,obj.Value and 1 or 0.15)
		local fill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=obj.Value and 0 or 1,Theme={BackgroundColor3="Accent"},Parent=track})Corner(fill,th/2)
		local knob=New("Frame",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,KX(obj.Value),0.5,0),Size=UDim2.fromOffset(kn,kn),ZIndex=2,
		BackgroundColor3=obj.Value and Lib.KnobOn()or Lib.Theme.Dim,Parent=track})
		Corner(knob,kn/2)local lockIco=info.Locked and Lib.Icon("lock",12,"Warn",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-(tw+6),0.5,0),ZIndex=2,Parent=row},"L")or nil
		if info.Locked then label.Size=UDim2.new(1,-(tw+24),1,0) obj.AddonOffset=tw+24 end
		local hit=New("TextButton",{Name="SwitchHit",Text="",Size=UDim2.new(0,tw+8,1,0),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,4,0,0),ZIndex=2,Parent=row})
		local lhit=New("TextButton",{Name="LabelHit",Text="",Size=UDim2.new(0,0,1,0),ZIndex=2,Parent=row})FitLabelHit(row,label,lhit,obj,obj.AddonOffset)Lib:_AttachPinMenu(lhit,obj)
		Lib:_AttachPinMenu(hit,obj)obj.Label=label
		local flipTok=0
		local function Render()
				flipTok=flipTok+1 local tok=flipTok
				Tween(fill,{BackgroundTransparency=obj.Value and 0 or 1},0.14)Tween(tStroke,{Transparency=obj.Value and 1 or 0.15},0.14)
				if AnimDur(0.1)>0 then
					Tween(knob,{Size=UDim2.fromOffset(kn+6,math.max(kn-1,6)),Position=UDim2.new(0,KX(obj.Value),0.5,0),BackgroundColor3=obj.Value and Lib.KnobOn()or Lib.Theme.Dim},0.10,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
					task.delay(AnimDur(0.08),function ()
						if flipTok==tok and knob.Parent then
							Tween(knob,{Size=UDim2.fromOffset(kn,kn)},0.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
						end
					end)
				else
					knob.Size=UDim2.fromOffset(kn,kn)knob.Position=UDim2.new(0,KX(obj.Value),0.5,0)knob.BackgroundColor3=obj.Value and Lib.KnobOn()or Lib.Theme.Dim
				end
				if not info.Risky then Tween(label,{TextColor3=obj.Value and Lib.Theme.Text or Lib.Theme.SubText},0.12)end
		end function obj:SetValue(v,silent)
				if info.Locked then v=false end
				v=v and true or false if self.Value==v then return end self.Value=v Render()if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end function obj:SetText(t)label.Text=t end function obj:SetDisabled(s)info.Disabled=s label.TextTransparency=s and 0.55 or (info.Locked and 0.35 or 0) track.BackgroundTransparency=s and 0.5 or (info.Locked and 0.45 or 0)end
		function obj:Toggle()if info.Locked then Safe(info.OnLocked or function ()Lib:ShowPremiumDialog(info.Text)end)return end self:SetValue(not self.Value)end function obj:AddColorPicker(i,inf)return Lib:_CreateColorPicker(self,i,inf)end
		function obj:AddKeyPicker(i,inf)return Lib:_CreateKeyPicker(self,i,inf)end local function Flip()if Lib._PinHold or info.Disabled then return end if info.Locked then Safe(info.OnLocked or function ()Lib:ShowPremiumDialog(info.Text)end)return end obj:SetValue(not obj.Value)end
		if info.Locked then obj.Value=false if idx then Lib.Flags[idx]=false end if lockIco then Lib:AddTooltip(lockIco,"Premium feature — click to upgrade")end end
		hit.Activated:Connect(Flip)lhit.Activated:Connect(Flip)obj:SetDisabled(info.Disabled)Lib:AddTooltip(row,info.Locked and ("Premium · "..tostring(info.Tooltip or info.Text))or info.Tooltip)return obj
end function Elements:AddCheckbox(idx,info)
		info=Merge({Text=idx or "Checkbox",Default=false,Disabled=false},info)local row=self:_Row(H(24))local obj=NewObject("Toggle",idx,info,row,self,info.Text)
		obj.Value=info.Default and true or false obj._def=obj.Value if idx then Lib.Flags[idx]=obj.Value end local bs=Lib.Touch and 20 or 16 obj.AddonOffset,obj.LabelLeft=0,bs+10
		local box=New("Frame",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(bs,bs),Theme={BackgroundColor3="Field"},Parent=row})
		Corner(box,4)Stroke(box,"Stroke",1,0.2)local fill=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=obj.Value and 0 or 1,Theme={BackgroundColor3="Accent"},Parent=box})
		Corner(fill,4)local tick=Lib.Icon("check",bs-4,"OnAccent",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=3,Visible=obj.Value,Parent=box},"✓")
		local label=New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,-(bs+10),1,0),Position=UDim2.fromOffset(bs+10,0),TextXAlignment=LEFT,
		TextTruncate=Enum.TextTruncate.AtEnd,TextColor3=obj.Value and Lib.Theme.Text or Lib.Theme.SubText,Parent=row})
		local hit=New("TextButton",{Name="BoxHit",Text="",Size=UDim2.new(0,bs+6,1,0),ZIndex=2,Parent=row})
		local lhit=New("TextButton",{Name="LabelHit",Text="",Size=UDim2.new(0,0,1,0),Position=UDim2.fromOffset(bs+6,0),ZIndex=2,Parent=row})FitLabelHit(row,label,lhit,obj,bs+10)obj.Label=label
		local function Render()
				Tween(fill,{BackgroundTransparency=obj.Value and 0 or 1},0.12)tick.Visible=obj.Value Tween(label,{TextColor3=obj.Value and Lib.Theme.Text or Lib.Theme.SubText},0.12)
		end function obj:SetValue(v,silent)
				v=v and true or false if self.Value==v then return end self.Value=v Render()if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end function obj:SetText(t)label.Text=t end function obj:SetDisabled(s)info.Disabled=s label.TextTransparency=s and 0.55 or 0 end
		function obj:AddColorPicker(i,inf)return Lib:_CreateColorPicker(self,i,inf)end function obj:AddKeyPicker(i,inf)return Lib:_CreateKeyPicker(self,i,inf)end
		local function Flip()if not info.Disabled then obj:SetValue(not obj.Value)end end hit.Activated:Connect(Flip)lhit.Activated:Connect(Flip)Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddButton(textOrInfo,func)
		local info=type(textOrInfo)=="table"and textOrInfo or {Text=textOrInfo,Func=func}info=Merge({Text="Button",Func=function ()end,DoubleClick=false,Disabled=false,Icon=nil},info)
		local row=self:_Row(H(28))local obj=NewObject("Button",nil,info,row,self,info.Text)
		local button=New("TextButton",{Text=info.Text,TextSize=13,Size=UDim2.fromScale(1,1),BackgroundTransparency=0,ClipsDescendants=true,TextTruncate=Enum.TextTruncate.AtEnd,
		Theme={BackgroundColor3="Field",TextColor3="SubText"},Parent=row})
		Corner(button,5)if info.Icon then
				button.TextXAlignment=LEFT Pad(button,30,3,10,3)
		else
				Pad(button,10,3,10,3)
		end Lib:_Glass(button,0.7)local stroke=Stroke(button,"Stroke",1,0.3)local padL,padT,padR,padB=info.Icon and 30 or 10,3,10,3
		local flash=New("Frame",{Size=UDim2.new(1,padL+padR,1,padT+padB),Position=UDim2.fromOffset(-padL,-padT),BackgroundTransparency=1,Theme={BackgroundColor3="Accent"},Parent=button})
		Corner(flash,5)if info.Icon then
				Lib.Icon(info.Icon,14,"SubText",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,-20,0.5,0),Parent=button})
		end if info.Locked then
				button.TextTransparency=0.32
				Lib.Icon("lock",12,"Warn",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,padR-8,0.5,0),ZIndex=3,Parent=button},"L")
		end button.MouseEnter:Connect(function ()if info.Disabled then return end Tween(button,{BackgroundColor3=Lib.Theme.FieldHover,TextColor3=Lib.Theme.Text},0.08)end)
		button.MouseLeave:Connect(function ()Tween(button,{BackgroundColor3=Lib.Theme.Field,TextColor3=Lib.Theme.SubText},0.12)end)AttachRipple(button,"Accent")local armed=false
		button.Activated:Connect(function ()if info.Disabled then return end if info.Locked then Safe(info.OnLocked or function ()Lib:ShowPremiumDialog(info.Text)end)return end if info.DoubleClick then if not armed then armed=true button.Text="Tap again to confirm"stroke.Color,
		stroke.Transparency=Lib.Theme.Warn,0 task.delay(2,function ()if armed then armed=false button.Text=info.Text stroke.Color,stroke.Transparency=Lib.Theme.Stroke,
		0.3 end end)return end armed=false button.Text=info.Text stroke.Color,stroke.Transparency=Lib.Theme.Stroke,0.3 end flash.BackgroundTransparency=0.86 Tween(flash,
		{BackgroundTransparency=1},0.3)Safe(info.Func)obj.Changed:Fire()end)
		function obj:SetText(t)info.Text=t button.Text=t end function obj:SetDisabled(s)info.Disabled=s button.TextTransparency=s and 0.6 or (info.Locked and 0.32 or 0)end function obj:Click()if info.Locked then Safe(info.OnLocked or function ()Lib:ShowPremiumDialog(info.Text)end)return end Safe(info.Func)end
		Lib:AddTooltip(row,info.Locked and ("Premium · "..tostring(info.Tooltip or info.Text))or info.Tooltip)return obj
end function Elements:AddButtonRow(buttons)
		local n=math.max(#buttons,1)local row=self:_Row(H(28))List(row,6,Enum.FillDirection.Horizontal)local out={}for i,bi in ipairs(buttons)do
				local b=New("TextButton",{Text=bi.Text or "Button",TextSize=12,Size=UDim2.new(1/n,-(6*(n-1))/n,1,0),LayoutOrder=i,BackgroundTransparency=0,
				TextTruncate=Enum.TextTruncate.AtEnd,Theme={BackgroundColor3="Field",TextColor3="SubText"},Parent=row})
				Corner(b,5)Stroke(b,"Stroke",1,0.3)Pad(b,8,2,8,2)Lib:_Glass(b,0.7)b.MouseEnter:Connect(function ()Tween(b,{BackgroundColor3=Lib.Theme.FieldHover,TextColor3=Lib.Theme.Text},0.08)end)
				b.MouseLeave:Connect(function ()Tween(b,{BackgroundColor3=Lib.Theme.Field,TextColor3=Lib.Theme.SubText},0.12)end)AttachRipple(b,"Accent")b.Activated:Connect(function ()Safe(bi.Func)end)out[i]=b
		end Static(self,row)return out
end function Elements:AddSlider(idx,info)
		info=Merge({Text=idx or "Slider",Min=0,Max=100,Default=0,Rounding=0,Prefix="",Suffix="",Display=nil,Disabled=false},info)local row=self:_Row(H(38))
		local obj=NewObject("Slider",idx,info,row,self,info.Text)obj.Min,obj.Max=info.Min,info.Max obj.Value=Clamp(info.Default,info.Min,info.Max)obj._def=obj.Value
		if idx then Lib.Flags[idx]=obj.Value end
		local label=New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,-72,0,18),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=row})
		local valueBox=New("TextBox",{Text="",TextSize=12,Size=UDim2.fromOffset(66,18),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),TextXAlignment=RIGHT,
		ClearTextOnFocus=true,Theme={BackgroundColor3="Field"},Parent=row})
		Corner(valueBox,4)Pad(valueBox,8,0,8,0)local vStroke=Stroke(valueBox,"Stroke",1,1)local th=Lib.Touch and 6 or 3
		local track=New("Frame",{Size=UDim2.new(1,0,0,th),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0,H(30)),Theme={BackgroundColor3="Field"},Parent=row})Corner(track,2)
		Lib:_Glass(track,0.7)local fill=New("Frame",{Size=UDim2.fromScale(0,1),Theme={BackgroundColor3="Accent"},Parent=track})Corner(fill,2)local ks=Lib.Touch and 14 or 10
		local knob=New("Frame",{Size=UDim2.fromOffset(ks,ks),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),ZIndex=2,BackgroundColor3=WHITE,Parent=track})Corner(knob,ks/2)
		local knobRing=Stroke(knob,"Accent",2,0.85)
		local hit=New("TextButton",{Text="",Size=UDim2.new(1,0,0,H(22)),Position=UDim2.fromOffset(0,H(19)),ZIndex=3,Parent=row})local function Format(v)
				if info.Display then return tostring(info.Display(v))end local s=info.Rounding>0 and string.format("%."..info.Rounding.."f",v)or tostring(math.floor(v+0.5))
				return info.Prefix..s..info.Suffix
		end local function Render()
				local ratio=Clamp(Map(obj.Value,obj.Min,obj.Max,0,1),0,1)if obj._drag then
						fill.Size=UDim2.fromScale(ratio,1)knob.Position=UDim2.fromScale(ratio,0.5)
				else
						Tween(fill,{Size=UDim2.fromScale(ratio,1)},0.1)Tween(knob,{Position=UDim2.fromScale(ratio,0.5)},0.1)
				end if not valueBox:IsFocused()then valueBox.Text=Format(obj.Value)end
		end function obj:SetValue(v,silent)
				v=tonumber(v)if not v then return end v=Clamp(Round(v,info.Rounding),self.Min,self.Max)if v==self.Value then Render()return end self.Value=v Render()
				if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end function obj:SetMin(v)self.Min=v self:SetValue(self.Value,true)Render()end function obj:SetMax(v)self.Max=v self:SetValue(self.Value,true)Render()end
		function obj:SetText(t)label.Text=t end
		local restTrackPos=UDim2.new(0,0,0,H(30))
		local function FromPos(pos)
				local w=math.max(track.AbsoluteSize.X,1)
				local raw=(pos.X-track.AbsolutePosition.X)/w
				obj:SetValue(Lerp(obj.Min,obj.Max,Clamp(raw,0,1)))
				-- Elastic rubber-band overshoot at 0% and 100% edges (Dusk-style tactile give)
				local over=0
				if raw<0 then over=raw*w elseif raw>1 then over=(raw-1)*w end
				if over~=0 and AnimDur(0.1)>0 then
					local mag=math.abs(over)
					local pull=math.clamp(mag/(1+mag/18),0,6)*((over<0)and -1 or 1)
					track.Position=UDim2.new(0,pull,0,H(30))
				else
					track.Position=restTrackPos
				end
		end
		local knobScale=New("UIScale",{Scale=1,Parent=knob})
		hit.MouseEnter:Connect(function ()if not info.Disabled then Tween(knobRing,{Transparency=0.55},0.12)end end)
		hit.MouseLeave:Connect(function ()if not obj._drag then Tween(knobRing,{Transparency=0.85},0.14)end end)
		hit.InputBegan:Connect(function (input)if info.Disabled or not IsPress(input)then return end local isTouch=input.UserInputType==Enum.UserInputType.Touch obj._drag=true LockScroll(row,
		true)Tween(label,{TextColor3=Lib.Theme.Text},0.08)Tween(knobScale,{Scale=1.22},0.09,Enum.EasingStyle.Quint)Tween(knobRing,{Transparency=0.32},0.09)FromPos(Pointer(input))local mc,ec mc=UIS.InputChanged:Connect(function (i)if isTouch then if i==input then FromPos(Pointer(
		i))end elseif i.UserInputType==Enum.UserInputType.MouseMovement then FromPos(Pointer(i))end end)ec=UIS.InputEnded:Connect(function (i)local fin=isTouch and (i==input)or (not
		isTouch and i.UserInputType==Enum.UserInputType.MouseButton1)if fin then obj._drag=false LockScroll(row,false)Tween(label,{TextColor3=Lib.Theme.SubText},
		0.12)Tween(knobScale,{Scale=1},0.14,Enum.EasingStyle.Back)Tween(knobRing,{Transparency=0.85},0.14)Tween(track,{Position=restTrackPos},0.22,Enum.EasingStyle.Back)mc:Disconnect()ec:Disconnect()end end)end)
		valueBox.Focused:Connect(function ()valueBox.BackgroundTransparency=0 Tween(vStroke,{Transparency=0.2,Color=Lib.Theme.Accent},0.08)valueBox.Text=tostring(obj.Value)end)
		valueBox.FocusLost:Connect(function ()valueBox.BackgroundTransparency=1 Tween(vStroke,{Transparency=1},0.08)local n=tonumber(valueBox.Text:match("%-?[%d%.]+"))if n then obj:
		SetValue(n)end valueBox.Text=Format(obj.Value)end)
		Render()Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddRange(idx,info)
		info=Merge({Text=idx or "Range",Min=0,Max=100,Default={25,75},Rounding=0,Prefix="",Suffix="",Disabled=false},info)local row=self:_Row(H(38))
		local obj=NewObject("Range",idx,info,row,self,info.Text)obj.Min,obj.Max=info.Min,info.Max local lo,hi=tonumber(info.Default[1])or info.Min,tonumber(info.Default[2])or info.Max
		obj.Value={Min=Clamp(math.min(lo,hi),info.Min,info.Max),Max=Clamp(math.max(lo,hi),info.Min,info.Max)}obj._def={Min=obj.Value.Min,Max=obj.Value.Max}if idx then Lib.Flags[idx]=obj.Value end
		local label=New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,-110,0,18),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=row})
		local vl=New("TextLabel",{Text="",TextSize=12,Size=UDim2.fromOffset(106,18),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),TextXAlignment=RIGHT,Parent=row})
		local th=Lib.Touch and 6 or 3 local track=New("Frame",{Size=UDim2.new(1,0,0,th),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0,H(30)),Theme={BackgroundColor3="Field"},Parent=row})
		Corner(track,2)Lib:_Glass(track,0.7)local fill=New("Frame",{Size=UDim2.fromScale(1,1),Theme={BackgroundColor3="Accent"},Parent=track})Corner(fill,2)
		local ks=Lib.Touch and 14 or 10
		local k1=New("Frame",{Size=UDim2.fromOffset(ks,ks),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),ZIndex=2,BackgroundColor3=WHITE,Parent=track})
		local k2=New("Frame",{Size=UDim2.fromOffset(ks,ks),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(1,0.5),ZIndex=2,BackgroundColor3=WHITE,Parent=track})Corner(k1,ks/2)Corner(k2,ks/2)Stroke(k1,"Accent",2,0.85)Stroke(k2,"Accent",2,0.85)
		local hit=New("TextButton",{Text="",Size=UDim2.new(1,0,0,H(22)),Position=UDim2.fromOffset(0,H(19)),ZIndex=3,Parent=row})local function Fmt(v)
				local s=info.Rounding>0 and string.format("%."..info.Rounding.."f",v)or tostring(math.floor(v+0.5))return info.Prefix..s..info.Suffix
		end local function Render()
				local a=Clamp(Map(obj.Value.Min,obj.Min,obj.Max,0,1),0,1)local b=Clamp(Map(obj.Value.Max,obj.Min,obj.Max,0,1),0,1)fill.Position,fill.Size=UDim2.fromScale(a,0),UDim2.fromScale(b-a,1)
				k1.Position,k2.Position=UDim2.fromScale(a,0.5),UDim2.fromScale(b,0.5)vl.Text=Fmt(obj.Value.Min).." - "..Fmt(obj.Value.Max)
		end function obj:SetValue(v,silent)
				if type(v)~="table"then return end local a,b=tonumber(v.Min or v[1]),tonumber(v.Max or v[2])if not (a and b)then return end
				a,b=Clamp(Round(a,info.Rounding),self.Min,self.Max),Clamp(Round(b,info.Rounding),self.Min,self.Max)if a>b then a,b=b,a end self.Value={Min=a,Max=b}Render()
				if silent then if idx then Lib.Flags[idx]=self.Value end else self:_Fire()end
		end
		hit.InputBegan:Connect(function (input)if info.Disabled or not IsPress(input)then return end local isTouch=input.UserInputType==Enum.UserInputType.Touch LockScroll(row,
		true)local function Ratio(pos)return Clamp((pos.X-track.AbsolutePosition.X)/math.max(track.AbsoluteSize.X,1),0,1)end local r=Ratio(Pointer(input))local ra,
		rb=Map(obj.Value.Min,obj.Min,obj.Max,0,1),Map(obj.Value.Max,obj.Min,obj.Max,0,1)local which if ra==rb then which=r<ra and "Min"or "Max"else which=(math.abs(r-ra)
		<=math.abs(r-rb))and "Min"or "Max"end local function Upd(pos)local v=Lerp(obj.Min,obj.Max,Ratio(pos))local a,b=obj.Value.Min,obj.Value.Max if which=="Min"then a=math
		.min(v,b)else b=math.max(v,a)end obj:SetValue({Min=a,Max=b})end Upd(Pointer(input))local mc,ec mc=UIS.InputChanged:Connect(function (i)if isTouch then if i==input
		then Upd(Pointer(i))end elseif i.UserInputType==Enum.UserInputType.MouseMovement then Upd(Pointer(i))end end)ec=UIS.InputEnded:Connect(function (i)local fin
		=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.MouseButton1)if fin then LockScroll(row,false)mc:Disconnect()ec:Disconnect()end end)end)
		Render()Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddInput(idx,info)
		info=Merge({Text=idx or "Input",Default="",Placeholder="",Numeric=false,Finished=false,MaxLength=200},info)local fh=H(26)local row=self:_Row(info.Text~=""and (fh+20)or fh)
		local obj=NewObject("Input",idx,info,row,self,info.Text)obj.Value=tostring(info.Default)obj._def=obj.Value if idx then Lib.Flags[idx]=obj.Value end local y=0 if info.Text~=""then
				New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,Theme={TextColor3="SubText"},Parent=row})y=20
		end local field=New("Frame",{Size=UDim2.new(1,0,0,fh),Position=UDim2.fromOffset(0,y),BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=row})Corner(field,5)
		Lib:_Glass(field,0.7)local stroke=Stroke(field,"Stroke",1,0.3)
		local box=New("TextBox",{Text=obj.Value,PlaceholderText=info.Placeholder,PlaceholderColor3=Lib.Theme.Dim,TextSize=13,Size=UDim2.new(1,-20,1,0),
		Position=UDim2.fromOffset(10,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Parent=field})
		box.Focused:Connect(function ()Tween(stroke,{Color=Lib.Theme.Accent,Transparency=0.1},0.1)end)local function Clean(t)
				if info.Numeric then t=t:gsub("[^%d%.%-]","")end return t:sub(1,info.MaxLength)
		end
		box.FocusLost:Connect(function (enter)Tween(stroke,{Color=Lib.Theme.Stroke,Transparency=0.3},0.1)if info.Finished and not enter then return end box.Text=Clean(box.Text)obj.
		Value=box.Text obj:_Fire()end)
		if not info.Finished then
				box:GetPropertyChangedSignal("Text"):Connect(function ()if not box:IsFocused()then return end local c=Clean(box.Text)if c~=box.Text then box.Text=c return end obj.Value=c obj:_Fire()end)
		end function obj:SetValue(v,silent)
				v=tostring(v or "")self.Value=v box.Text=v if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddTextArea(idx,info)
		info=Merge({Text=idx or "Text",Default="",Placeholder="",Height=80,MaxLength=2000},info)local y=info.Text~=""and 20 or 0 local row=self:_Row(info.Height+y)
		local obj=NewObject("Input",idx,info,row,self,info.Text)obj.Value=tostring(info.Default)obj._def=obj.Value if idx then Lib.Flags[idx]=obj.Value end if info.Text~=""then
				New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,Theme={TextColor3="SubText"},Parent=row})
		end local field=New("Frame",{Size=UDim2.new(1,0,0,info.Height),Position=UDim2.fromOffset(0,y),BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=row})Corner(field,5)
		Lib:_Glass(field,0.7)local stroke=Stroke(field,"Stroke",1,0.3)
		local box=New("TextBox",{Text=obj.Value,PlaceholderText=info.Placeholder,PlaceholderColor3=Lib.Theme.Dim,TextSize=13,Size=UDim2.new(1,-20,1,-14),
		Position=UDim2.fromOffset(10,7),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,MultiLine=true,TextWrapped=true,ClipsDescendants=true,Parent=field})
		box.Focused:Connect(function ()Tween(stroke,{Color=Lib.Theme.Accent,Transparency=0.1},0.1)end)
		box.FocusLost:Connect(function ()Tween(stroke,{Color=Lib.Theme.Stroke,Transparency=0.3},0.1)box.Text=box.Text:sub(1,info.MaxLength)obj.Value=box.Text obj:_Fire()end)
		function obj:SetValue(v,silent)
				v=tostring(v or "")self.Value=v box.Text=v if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end return obj
end function Elements:AddDropdown(idx,info)
		info=Merge({Text=idx or "Dropdown",Values={},Default=nil,Multi=false,AllowNull=false,MaxVisible=7,Searchable=nil,Placeholder="Select...",SpecialType=nil,
		ExcludeLocalPlayer=false,Disabled=false},info)
		local hasText=info.Text~=""local fh=H(26)local row=self:_Row(hasText and (fh+20)or fh)local obj=NewObject("Dropdown",idx,info,row,self,info.Text)local function PlayerValues()
				local out={}for _,p in ipairs(Players:GetPlayers())do
						if not (info.ExcludeLocalPlayer and p==LocalPlayer)then table.insert(out,p.Name)end
				end table.sort(out)return out
		end obj.Values=info.SpecialType=="Player"and PlayerValues()or info.Values if info.Searchable==nil then info.Searchable=info.SpecialType=="Player"or #obj.Values>7 end
		local function InitValue()
				local def=info.Default if info.Multi then
						local t={}if type(def)=="table"then
								for k,v in pairs(def)do
										if type(k)=="number"then t[type(v)=="number"and obj.Values[v]or v]=true elseif v then t[k]=true end
								end
						elseif type(def)=="string"then t[def]=true elseif type(def)=="number"and obj.Values[def]then t[obj.Values[def]]=true end return t
				end if type(def)=="number"then return obj.Values[def]end if type(def)=="string"then return def end if info.AllowNull then return nil end return obj.Values[1]
		end obj.Value=InitValue()if info.Multi then
				obj._def={}for k,v in pairs(obj.Value)do obj._def[k]=v end
		else
				obj._def=obj.Value
		end if idx then Lib.Flags[idx]=obj.Value end local y=0 if hasText then
				New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,Theme={TextColor3="SubText"},Parent=row})y=20
		end local field=New("TextButton",{Name="Field",Text="",Size=UDim2.new(1,0,0,fh),Position=UDim2.fromOffset(0,y),BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=row})
		Corner(field,5)Lib:_Glass(field,0.7)local fieldStroke=Stroke(field,"Stroke",1,0.3)
		local valueLabel=New("TextLabel",{Text="",TextSize=13,Size=UDim2.new(1,info.Locked and -52 or -34,1,0),Position=UDim2.fromOffset(10,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Parent=field})
		local chevron=Lib.Icon("chevron-down",14,"Dim",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),Parent=field},"v")
		if info.Locked then valueLabel.TextTransparency=0.35 Lib.Icon("lock",12,"Warn",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-26,0.5,0),ZIndex=2,Parent=field},"L")end local function DisplayText()
				if info.Multi then
						local picked={}for _,v in ipairs(obj.Values)do if obj.Value[v]then table.insert(picked,v)end end if #picked==0 then return info.Placeholder,true end
						if #picked<=2 then return table.concat(picked,", "),false end return #picked.." selected",false
				end if obj.Value==nil then return info.Placeholder,true end return tostring(obj.Value),false
		end local panel=InlinePanel(row)local pf=panel.Frame local optH=H(26)local searchH=info.Searchable and 34 or 0 local search if info.Searchable then
				local sb=New("Frame",{Size=UDim2.new(1,-12,0,24),Position=UDim2.fromOffset(6,5),BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=pf})Corner(sb,4)
				search=New("TextBox",{Text="",PlaceholderText="Search...",PlaceholderColor3=Lib.Theme.Dim,TextSize=12,Size=UDim2.new(1,-16,1,0),Position=UDim2.fromOffset(8,0),
				TextXAlignment=LEFT,Parent=sb})
		end local scroll=New("ScrollingFrame",{Size=UDim2.new(1,-8,1,-(8+searchH)),Position=UDim2.fromOffset(4,4+searchH),AutomaticCanvasSize=Y,ScrollBarThickness=2,Parent=pf})List(scroll,2)
		local buttons={}local function IsSelected(v)if info.Multi then return obj.Value[v]==true end return obj.Value==v end local function PanelH()
				local count=0 for _,b in ipairs(buttons)do if b.Visible then count=count+1 end end return math.min(math.max(count,1),info.MaxVisible)*(optH+2)+8+searchH
		end local function Style(open)
				Tween(fieldStroke,{Color=open and Lib.Theme.Accent or Lib.Theme.Stroke,Transparency=open and 0.1 or 0.3},0.1)Tween(chevron,{Rotation=open and 180 or 0},0.12)
		end local function Select(v)
				if info.Multi then
						obj.Value[v]=(not obj.Value[v])or nil obj:_Refresh()obj:_Fire()
				else
						if obj.Value==v and info.AllowNull then obj.Value=nil else obj.Value=v end obj:_Refresh()obj:_Fire()obj:Close()
				end
		end local function BuildButtons()
				for _,b in ipairs(buttons)do b:Destroy()end buttons={}for i,v in ipairs(obj.Values)do
						local b=New("TextButton",{Name=tostring(v),Text="",Size=UDim2.new(1,0,0,optH),BackgroundTransparency=1,LayoutOrder=i,Theme={BackgroundColor3="Field"},Parent=scroll})Corner(b,4)
						New("TextLabel",{Name="T",Text=tostring(v),TextSize=13,Size=UDim2.new(1,-40,1,0),Position=UDim2.fromOffset(10,0),TextXAlignment=LEFT,
						TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=b})
						if info.Multi then
								local box=New("Frame",{Name="Mark",Size=UDim2.fromOffset(13,13),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-9,0.5,0),BackgroundTransparency=0,
								Theme={BackgroundColor3="Field"},Parent=b})
								Corner(box,3)Stroke(box,"Stroke",1,0.2)
								New("TextLabel",{Name="Tick",Text="✓",Font=Enum.Font.GothamBold,TextSize=10,Size=UDim2.fromScale(1,1),TextTransparency=1,Theme={TextColor3="OnAccent"},Parent=box})
						else
								local dot=New("Frame",{Name="Mark",Size=UDim2.fromOffset(6,6),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-11,0.5,0),BackgroundTransparency=1,
								Theme={BackgroundColor3="Accent"},Parent=b})
								Corner(dot,3)
						end b.MouseEnter:Connect(function ()if not IsSelected(v)then Tween(b,{BackgroundTransparency=0.4},0.06)end end)
						b.MouseLeave:Connect(function ()if not IsSelected(v)then Tween(b,{BackgroundTransparency=1},0.06)end end)Press(b,function ()Select(v)end)table.insert(buttons,b)
				end obj:_Refresh()
		end if search then
				search:GetPropertyChangedSignal("Text"):Connect(function ()local q=search.Text:lower()for _,b in ipairs(buttons)do b.Visible=q==""or b.Name:lower():find(q,1,
				true)~=nil end panel:Resize(PanelH())end)
		end function obj:_Refresh()
				local t,empty=DisplayText()valueLabel.Text=t valueLabel.TextColor3=empty and Lib.Theme.Dim or Lib.Theme.Text for i,b in ipairs(buttons)do
						local v=obj.Values[i]local sel=IsSelected(v)b.BackgroundTransparency=sel and 0.5 or 1 local tl=b:FindFirstChild("T")
						if tl then tl.TextColor3=sel and Lib.Theme.Text or Lib.Theme.SubText end local m=b:FindFirstChild("Mark")if m then
								if info.Multi then
										m.BackgroundColor3=sel and Lib.Theme.Accent or Lib.Theme.Field local tk=m:FindFirstChild("Tick")if tk then tk.TextTransparency=sel and 0 or 1 end
								else
										m.BackgroundTransparency=sel and 0 or 1
								end
						end
				end
		end function obj:Open()
				if info.Disabled or panel.Open then return end if info.Locked then Safe(info.OnLocked or function ()Lib:ShowPremiumDialog(info.Text)end)return end BuildButtons()if search then search.Text=""end panel:Set(true,PanelH())Style(true)
		end function obj:Close()
				if not panel.Open then return end panel:Set(false)Style(false)
		end function obj:SetValue(v,silent)
				if info.Locked then return end
				if info.Multi then
						local t={}if type(v)=="table"then
								for k,val in pairs(v)do if type(k)=="number"then t[val]=true elseif val then t[k]=true end end
						end self.Value=t
				else
						self.Value=v
				end self:_Refresh()if silent then if idx then Lib.Flags[idx]=self.Value end else self:_Fire()end
		end function obj:SetValues(values)
				self.Values=values if info.Multi then
						for k in pairs(self.Value)do if not IndexOf(values,k)then self.Value[k]=nil end end
				elseif self.Value~=nil and not IndexOf(values,self.Value)then
						self.Value=(not info.AllowNull)and values[1]or nil
				end self:_Refresh()if panel.Open then BuildButtons()panel:Resize(PanelH())end
		end function obj:GetActive()
				local out={}if info.Multi then for _,v in ipairs(self.Values)do if self.Value[v]then table.insert(out,v)end end end return out
		end function obj:SetDisabled(s)info.Disabled=s valueLabel.TextTransparency=s and 0.6 or 0 end field.Activated:Connect(function ()if panel.Open then obj:Close()else obj:Open()end end)
		field.MouseEnter:Connect(function ()if not panel.Open then Tween(field,{BackgroundColor3=Lib.Theme.FieldHover},0.08)end end)
		field.MouseLeave:Connect(function ()Tween(field,{BackgroundColor3=Lib.Theme.Field},0.1)end)if info.SpecialType=="Player"then
				local function Update()obj:SetValues(PlayerValues())end Lib:Connect(Players.PlayerAdded,Update)Lib:Connect(Players.PlayerRemoving,function ()task.defer(Update)end)
		end obj:_Refresh()Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddSegmented(idx,info)
		info=Merge({Text=idx or "Segmented",Values={},Default=1,Disabled=false},info)local hasText=info.Text~=""local fh=H(26)local row=self:_Row(hasText and (fh+20)or fh)
		local obj=NewObject("Segmented",idx,info,row,self,info.Text)obj.Values=info.Values obj.Value=type(info.Default)=="number"and obj.Values[info.Default]or info.Default or obj.Values[1]
		obj._def=obj.Value if idx then Lib.Flags[idx]=obj.Value end local y=0 if hasText then
				New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,Theme={TextColor3="SubText"},Parent=row})y=20
		end local bar=New("Frame",{Size=UDim2.new(1,0,0,fh),Position=UDim2.fromOffset(0,y),BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=row})
		Corner(bar,5)Stroke(bar,"Stroke",1,0.3)Lib:_Glass(bar,0.7)local n=math.max(#obj.Values,1)
		local sel=New("Frame",{Size=UDim2.new(1/n,-4,1,-4),Position=UDim2.new(0,2,0,2),BackgroundTransparency=0.8,Theme={BackgroundColor3="Accent"},Parent=bar})Corner(sel,4)local buttons={}
		local function Render()
				local i=IndexOf(obj.Values,obj.Value)or 1 Tween(sel,{Position=UDim2.new((i-1)/n,2,0,2)},0.14,Enum.EasingStyle.Quint)
				for j,b in ipairs(buttons)do Tween(b,{TextColor3=(j==i)and Lib.Theme.Text or Lib.Theme.SubText},0.12)end
		end for i,v in ipairs(obj.Values)do
				local b=New("TextButton",{Text=tostring(v),TextSize=12,Size=UDim2.new(1/n,0,1,0),Position=UDim2.new((i-1)/n,0,0,0),ZIndex=2,
				TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=bar})
				Pad(b,4,0,4,0)b.Activated:Connect(function ()if not info.Disabled then obj:SetValue(v)end end)buttons[i]=b
		end function obj:SetValue(v,silent)
				if not IndexOf(self.Values,v)or self.Value==v then return end self.Value=v Render()if silent then if idx then Lib.Flags[idx]=v end else self:_Fire()end
		end function obj:SetDisabled(s)info.Disabled=s end task.defer(Render)Lib:AddTooltip(row,info.Tooltip)return obj
end function Elements:AddStat(idx,info)
		info=Merge({Text=idx or "Stat",Default="-"},info)local row=self:_Row(H(20))local obj=NewObject("Stat",idx,info,row,self,info.Text)obj.Value=info.Default
		New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(0.42,0,1,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=row})
		local v=New("TextLabel",{Text=tostring(obj.Value),TextSize=13,Size=UDim2.new(0.58,0,1,0),Position=UDim2.fromScale(0.42,0),TextXAlignment=RIGHT,
		TextTruncate=Enum.TextTruncate.AtEnd,Parent=row})
		function obj:SetValue(val,color)self.Value=val v.Text=tostring(val)v.TextColor3=color or Lib.Theme.Text end return obj
end function Elements:AddProgress(idx,info)
		info=Merge({Text=idx or "Progress",Min=0,Max=100,Default=0,Suffix="%",Rounding=0},info)local row=self:_Row(H(30))local obj=NewObject("Progress",idx,info,row,self,info.Text)
		obj.Value=Clamp(info.Default,info.Min,info.Max)New("TextLabel",{Text=info.Text,TextSize=13,Size=UDim2.new(1,-60,0,16),TextXAlignment=LEFT,Theme={TextColor3="SubText"},Parent=row})
		local vl=New("TextLabel",{Text="",TextSize=12,Size=UDim2.fromOffset(60,16),AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),TextXAlignment=RIGHT,Parent=row})
		local back=New("Frame",{Size=UDim2.new(1,0,0,4),Position=UDim2.new(0,0,1,-6),Theme={BackgroundColor3="Field"},Parent=row})Corner(back,2)
		local fill=New("Frame",{Size=UDim2.fromScale(0,1),Theme={BackgroundColor3="Accent"},Parent=back})Corner(fill,2)local function Render()
				Tween(fill,{Size=UDim2.fromScale(Clamp(Map(obj.Value,info.Min,info.Max,0,1),0,1),1)},0.2)
				vl.Text=(info.Rounding>0 and string.format("%."..info.Rounding.."f",obj.Value)or tostring(math.floor(obj.Value+0.5)))..info.Suffix
		end function obj:SetValue(v)self.Value=Clamp(tonumber(v)or self.Value,info.Min,info.Max)Render()end Render()return obj
end function Elements:AddLog(idx,info)
		info=Merge({Text="",Height=110,MaxLines=100},info)local row=self:_Row(info.Height)local obj=NewObject("Log",idx,info,row,self,info.Text~=""and info.Text or nil)
		local scroll=New("ScrollingFrame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=0,AutomaticCanvasSize=Y,Theme={BackgroundColor3="Field"},Parent=row})
		Corner(scroll,5)Stroke(scroll,"Stroke",1,0.3)List(scroll,1)Pad(scroll,8,6,8,6)Lib:_Glass(scroll,0.7)local count=0 local colors={info="SubText",good="Good",warn="Warn",bad="Bad"}
		function obj:Log(text,kind)
				count=count+1
				local l=New("TextLabel",{Text=os.date("%H:%M:%S").." "..tostring(text),TextSize=11,Size=UDim2.new(1,0,0,13),TextXAlignment=LEFT,
				TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=count,Theme={TextColor3=colors[kind or "info"]or "SubText"},Parent=scroll})
				Wrap(l,nil,nil,13)local kids={}for _,c in ipairs(scroll:GetChildren())do if c:IsA("TextLabel")then table.insert(kids,c)end end
				if #kids>info.MaxLines then table.sort(kids,function (a,b)return a.LayoutOrder<b.LayoutOrder end)kids[1]:Destroy()end task.defer(function ()scroll.CanvasPosition=Vector2.new(0,1e6)end)
		end function obj:Clear()for _,c in ipairs(scroll:GetChildren())do if c:IsA("TextLabel")then c:Destroy()end end end return obj
end function Elements:AddAvatar3D(height)
		local S=height or 160 local row=self:_Row(S)Static(self,row)local sub=self.Groupbox.Sub
		local holder=New("Frame",{Name="Avatar3D",Size=UDim2.fromScale(1,1),BackgroundTransparency=0,ClipsDescendants=true,Theme={BackgroundColor3="Surface"},Parent=row})
		Corner(holder,8)Stroke(holder,"Stroke",1,0.3)
		local vp=New("ViewportFrame",{Size=UDim2.fromOffset(S,S),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),BackgroundTransparency=1,
		Ambient=Color3.fromRGB(165,165,178),LightColor=Color3.fromRGB(255,244,230),LightDirection=Vector3.new(-0.4,-0.6,-0.7),Parent=holder})
		local cam=Instance.new("Camera")cam.FieldOfView=30 cam.Parent=vp vp.CurrentCamera=cam
		local msg=New("TextLabel",{Text="Loading avatar...",TextSize=11,Size=UDim2.fromScale(1,1),Theme={TextColor3="Dim"},Parent=holder})
		local hint=New("TextLabel",{Text="drag to rotate",TextSize=10,AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-5),Size=UDim2.new(1,0,0,12),ZIndex=4,
		Theme={TextColor3="Dim"},Parent=holder})
		task.delay(4,function ()if hint.Parent then Tween(hint,{TextTransparency=1},0.6)end end)local st={model=nil,angle=0.35,base=0,vel=0,dist=10,drag=false,idle=0}local function Build()
				if st.model then st.model:Destroy()st.model=nil end local char=LocalPlayer.Character
				if not (char and char:FindFirstChild("HumanoidRootPart"))then msg.Text="Loading avatar..."msg.Visible=true return end local clone=CloneChar(char)
				if not clone then msg.Text="Preview unavailable"msg.Visible=true return end for _,d in ipairs(clone:GetDescendants())do
						if d:IsA("BaseScript")or d:IsA("Sound")or d:IsA("Highlight")or d:IsA("BillboardGui")or d:IsA("SurfaceGui")or d:IsA("ForceField")
								or d:IsA("ParticleEmitter")or d:IsA("Fire")or d:IsA("Smoke")or d:IsA("Sparkles")or d:IsA("Beam")or d:IsA("Trail")then
								d:Destroy()
						elseif d:IsA("BasePart")then
								d.Anchored,d.CanCollide,d.Massless=true,false,true
						end
				end local hum=clone:FindFirstChildOfClass("Humanoid")if hum then
						hum.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None hum.HealthDisplayType=Enum.HumanoidHealthDisplayType.AlwaysOff
				end clone.Parent=vp local cf,size=clone:GetBoundingBox()local croot=clone:FindFirstChild("HumanoidRootPart")local look=croot and croot.CFrame.LookVector or Vector3.new(0,0,-1)
				st.base=math.atan2(look.X,look.Z)clone:PivotTo(CFrame.new(-cf.Position)*clone:GetPivot())st.dist=((size.Y/0.8)/2)/math.tan(math.rad(cam.FieldOfView)/2)+size.Z/2 st.model=clone
				msg.Visible=false
		end Build()Lib:Connect(LocalPlayer.CharacterAdded,function ()task.wait(1.5)if holder.Parent then Build()end end)
		task.delay(2,function ()if holder.Parent and not st.model then Build()end end)local hit=New("TextButton",{Text="",Size=UDim2.fromScale(1,1),ZIndex=5,Parent=holder})
		hit.InputBegan:Connect(function (input)if not IsPress(input)then return end local isTouch=input.UserInputType==Enum.UserInputType.Touch LockScroll(hit,
		true)st.drag=true if hint.TextTransparency<1 then Tween(hint,{TextTransparency=1},0.3)end local last,lastT=Pointer(input).X,os.clock()local mc,
		ec mc=UIS.InputChanged:Connect(function (i)if isTouch then if i~=input then return end elseif i.UserInputType~=Enum.UserInputType.MouseMovement then return end local x,t=Pointer(i).X,
		os.clock()local d=(x-last)/math.max(Lib.Scale,0.01)*0.014 st.angle=st.angle-d st.vel=Lerp(st.vel,Clamp(-d/math.max(t-lastT,1/240),-10,10),0.4)last,
		lastT=x,t end)ec=UIS.InputEnded:Connect(function (i)local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.MouseButton1)if not fin then return end mc
		:Disconnect()ec:Disconnect()LockScroll(hit,false)st.drag=false if os.clock()-lastT>0.08 then st.vel=0 end st.idle=os.clock()+2 end)end)
		Lib:Connect(RunService.RenderStepped,function (dt)if not holder.Parent or not st.model then return end local w=Lib.MainWindow if not (Lib.Visible and sub.Frame.Visible and sub.Tab.Scroll.
		Visible and not (w and w.Minimized))then return end if not st.drag then st.angle=st.angle+st.vel*dt st.vel=st.vel*math.exp(-dt*3.5)if os.clock()>st.idle then st.angle=st
		.angle+0.55*dt end end local a=st.angle+st.base cam.CFrame=CFrame.lookAt(Vector3.new(math.sin(a),0.06,math.cos(a))*st.dist,Vector3.zero)end)
		return row
end local function DragArea(frame,fn,guard)
		frame.Active=true
		frame.InputBegan:Connect(function (input)if not IsPress(input)then return end if guard and not guard()then return end local isTouch=input.UserInputType==Enum.UserInputType.Touch LockScroll(
		frame,true)local function Update(pos)local p,s=frame.AbsolutePosition,frame.AbsoluteSize fn(Clamp((pos.X-p.X)/math.max(s.X,1),0,1),Clamp((pos.Y-p.Y)/math.
		max(s.Y,1),0,1))end Update(Pointer(input))local mc,ec mc=UIS.InputChanged:Connect(function (i)if isTouch then if i==input then Update(Pointer(i))end elseif i.UserInputType
		==Enum.UserInputType.MouseMovement then Update(Pointer(i))end end)ec=UIS.InputEnded:Connect(function (i)local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.
		UserInputType.MouseButton1)if fin then mc:Disconnect()ec:Disconnect()LockScroll(frame,false)end end)end)
end
local Rainbow=ColorSequence.new({ColorSequenceKeypoint.new(0.00,Color3.fromHSV(0.00,1,1)),ColorSequenceKeypoint.new(0.17,Color3.fromHSV(0.17,1,1)),
ColorSequenceKeypoint.new(0.33,Color3.fromHSV(0.33,1,1)),ColorSequenceKeypoint.new(0.50,Color3.fromHSV(0.50,1,1)),ColorSequenceKeypoint.new(0.67,Color3.fromHSV(0.67,1,
1)),ColorSequenceKeypoint.new(0.83,Color3.fromHSV(0.83,1,1)),ColorSequenceKeypoint.new(1.00,Color3.fromHSV(1.00,1,1)),})
STAGE.Lib__CreateColorPicker_1=function (self,owner,idx,info)
		info=Merge({Default=Color3.new(1,1,1),Transparency=nil,Rainbow=true},info)local holder=AddonHolder(owner)local picker=NewObject("ColorPicker",idx,info,owner.Row)
		picker.Hue,picker.Sat,picker.Vib=info.Default:ToHSV()picker.Value,picker.Transparency,picker.RainbowOn=info.Default,info.Transparency,false picker._def=info.Default
		if idx then Lib.Flags[idx]=picker.Value end
		local swatch=New("TextButton",{Text="",Size=UDim2.fromOffset(Lib.Touch and 30 or 24,Lib.Touch and 18 or 14),BackgroundTransparency=0,BackgroundColor3=picker.Value,
		LayoutOrder=#holder:GetChildren(),Parent=holder})
		Corner(swatch,3)local swStroke=Stroke(swatch,"Stroke",1)local hasAlpha=info.Transparency~=nil local svH=110 local height=8+svH+8+12+8+(hasAlpha and 20 or 0)+24+10
		local panel=InlinePanel(owner.Row)local popup=panel.Frame local function Hit(parent)return New("TextButton",{Text="",Size=UDim2.fromScale(1,1),ZIndex=5,Parent=parent})end
		local sv=New("Frame",{Size=UDim2.new(1,-16,0,svH),Position=UDim2.fromOffset(8,8),BackgroundTransparency=0,BackgroundColor3=Color3.fromHSV(picker.Hue,1,1),Parent=popup})Corner(sv,4)
		local white=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=0,BackgroundColor3=WHITE,ZIndex=2,Parent=sv})Corner(white,4)
		New("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)}),Parent=white})
		local black=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=0,BackgroundColor3=Color3.new(0,0,0),ZIndex=3,Parent=sv})Corner(black,4)
		New("UIGradient",{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)}),Parent=black})
		local svMarker=New("Frame",{Size=UDim2.fromOffset(10,10),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,ZIndex=4,Parent=sv})Corner(svMarker,5)Stroke(svMarker,"Text",2)
		local svHit=Hit(sv)local hueBar=New("Frame",{Size=UDim2.new(1,-16,0,12),Position=UDim2.fromOffset(8,8+svH+8),BackgroundTransparency=0,BackgroundColor3=WHITE,Parent=popup})Corner(hueBar,3)
		New("UIGradient",{Color=Rainbow,Parent=hueBar})
		local hueMarker=New("Frame",{Size=UDim2.fromOffset(4,16),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),BackgroundTransparency=0,BackgroundColor3=WHITE,
		ZIndex=4,Parent=hueBar})
		Corner(hueMarker,2)Stroke(hueMarker,"Bg",1)local hueHit=Hit(hueBar)local nextY=8+svH+8+12+8 local alphaBar,alphaMarker,alphaHit if hasAlpha then
				alphaBar=New("Frame",{Size=UDim2.new(1,-16,0,12),Position=UDim2.fromOffset(8,nextY),BackgroundTransparency=0,BackgroundColor3=picker.Value,Parent=popup})Corner(alphaBar,3)
				New("UIGradient",{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)}),Parent=alphaBar})
				alphaMarker=New("Frame",{Size=UDim2.fromOffset(4,16),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),BackgroundTransparency=0,BackgroundColor3=WHITE,
				ZIndex=4,Parent=alphaBar})
				Corner(alphaMarker,2)Stroke(alphaMarker,"Bg",1)alphaHit=Hit(alphaBar)nextY=nextY+20
		end
		local hexBox=New("TextBox",{Text="",PlaceholderText="HEX",TextSize=12,Size=UDim2.new(1,-(16+(info.Rainbow and 74 or 0)),0,24),Position=UDim2.fromOffset(8,nextY),
		BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=popup})
		Corner(hexBox,4)Stroke(hexBox,"Stroke",1,0.3)
		local rbBtn=New("TextButton",{Text="Rainbow",TextSize=11,Size=UDim2.fromOffset(66,24),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,nextY),
		BackgroundTransparency=0,Visible=info.Rainbow,Theme={BackgroundColor3="Field",TextColor3="SubText"},Parent=popup})
		Corner(rbBtn,4)local rbStroke=Stroke(rbBtn,"Stroke",1,0.3)local function Display()
				picker.Value=Color3.fromHSV(picker.Hue,picker.Sat,picker.Vib)swatch.BackgroundColor3=picker.Value sv.BackgroundColor3=Color3.fromHSV(picker.Hue,1,1)
				svMarker.Position=UDim2.fromScale(picker.Sat,1-picker.Vib)hueMarker.Position=UDim2.fromScale(picker.Hue,0.5)if hexBox~=UIS:GetFocusedTextBox()then hexBox.Text="#"..ToHex(picker.Value)end
				if alphaBar then alphaBar.BackgroundColor3=picker.Value alphaMarker.Position=UDim2.fromScale(picker.Transparency,0.5)end
				rbStroke.Color=picker.RainbowOn and Lib.Theme.Accent or Lib.Theme.Stroke
		end picker._Display=Display function picker:SetValue(color,transparency,silent)
				if typeof(color)~="Color3"then return end local h,s,v=color:ToHSV()if transparency~=nil and hasAlpha then self.Transparency=transparency end self.Hue,self.Sat,self.Vib=h,s,v Display()
				if silent then if idx then Lib.Flags[idx]=self.Value end else self:_Fire(self.Transparency)end
		end function picker:SetRainbow(s)
				self.RainbowOn=s and true or false Lib.Rainbows[self]=self.RainbowOn or nil Display()
		end DragArea(svHit,function (x,y)picker.Sat,picker.Vib=x,1-y Display()picker:_Fire(picker.Transparency)end)
		DragArea(hueHit,function (x)picker.Hue=x if picker.RainbowOn then picker:SetRainbow(false)end Display()picker:_Fire(picker.Transparency)end)
		if alphaHit then DragArea(alphaHit,function (x)picker.Transparency=x Display()picker:_Fire(picker.Transparency)end)end
		hexBox.FocusLost:Connect(function ()local c=FromHex(hexBox.Text)if c then picker:SetValue(c)else Display()end end)
		rbBtn.Activated:Connect(function ()picker:SetRainbow(not picker.RainbowOn)end)function picker:Close()
				if not panel.Open then return end panel:Set(false)swStroke.Color=Lib.Theme.Stroke
		end function picker:Open()
				if panel.Open then return end panel:Set(true,height)swStroke.Color=Lib.Theme.Accent
		end swatch.Activated:Connect(function ()if panel.Open then picker:Close()else picker:Open()end end)Display()return picker
end Lib._CreateColorPicker=STAGE.Lib__CreateColorPicker_1 local KeyModes={"Always","Toggle","Hold"}function Lib:_CreateKeyPicker(owner,idx,info)
		info=Merge({Default="None",Mode="Toggle",SyncToggleState=false,Callback=nil,ChangedCallback=nil},info)local holder=AddonHolder(owner)local picker=NewObject("KeyPicker",idx,info,owner.Row)
		picker.Key,picker.Mode=ResolveKey(info.Default),info.Mode picker.State=(picker.Mode=="Always")picker.Title=(owner.Info and owner.Info.Text)or owner.Text or idx or "Keybind"
		picker.Value={Key=KeyName(picker.Key),Mode=picker.Mode}if idx then Lib.Flags[idx]=picker.Value end
		local button=New("TextButton",{Text="",TextSize=11,AutomaticSize=X,Size=UDim2.fromOffset(0,H(18)),BackgroundTransparency=0,LayoutOrder=100,Theme={BackgroundColor3="Field",
		TextColor3="SubText"},Parent=holder})
		Corner(button,3)Pad(button,6,0,6,0)local binding,bindConn=false,nil local function Sync()
				picker.Value={Key=KeyName(picker.Key),Mode=picker.Mode}if idx then Lib.Flags[idx]=picker.Value end button.Text=binding and "..."or KeyName(picker.Key)
				button.TextColor3=binding and Lib.Theme.Accent or Lib.Theme.SubText
		end function picker:GetState()if self.Mode=="Always"then return true end return self.State end function picker:SetState(state,silent)
				self.State=state and true or false if info.SyncToggleState and owner.Type=="Toggle"then owner:SetValue(self.State)end
				if not silent then Safe(info.Callback,self.State)self.Changed:Fire(self.State)end
		end function picker:SetValue(data,silent)
				if type(data)=="table"then
						self.Key=ResolveKey(data.Key or data[1])self.Mode=data.Mode or data[2]or self.Mode
				else
						self.Key=ResolveKey(data)
				end if self.Mode=="Always"then self.State=true elseif self.Mode=="Hold"then self.State=false end Sync()if not silent then Safe(info.ChangedCallback,self.Key)end
		end function picker:SetMode(mode)
				if not IndexOf(KeyModes,mode)then return end self.Mode=mode self.State=(mode=="Always")Sync()Safe(info.ChangedCallback,self.Key)
		end local pinnable=picker.Index~=nil local MENU_W=100 local menuH=(#KeyModes+(pinnable and 1 or 0))*H(26)+6
		local menu=Sink(New("Frame",{Visible=false,Size=UDim2.fromOffset(MENU_W,menuH),BackgroundTransparency=0,ZIndex=80,Theme={BackgroundColor3="Surface"},Parent=Lib.Overlay}))
		Corner(menu,6)Stroke(menu,"Stroke",1,0)List(menu,0)Pad(menu,3,3,3,3)New("UIScale",{Scale=Lib.Scale,Parent=menu})local mbtn={}for i,mode in ipairs(KeyModes)do
				local b=New("TextButton",{Text=mode,TextSize=12,Size=UDim2.new(1,0,0,H(26)),LayoutOrder=i,ZIndex=81,Theme={TextColor3="SubText"},Parent=menu})
				Press(b,function ()picker:SetMode(mode)Lib:ClosePopup()end)mbtn[mode]=b
		end local pinBtn if pinnable then
				pinBtn=New("TextButton",{Text="",TextSize=12,Size=UDim2.new(1,0,0,H(26)),LayoutOrder=#KeyModes+1,ZIndex=81,Theme={TextColor3="SubText"},Parent=menu})
				Press(pinBtn,function ()if Lib:IsPinned(picker.Index)then Lib:Unpin(picker.Index)else Lib:Pin(picker)end Lib:ClosePopup()end)
		end local function OpenMenu()
				for mode,b in pairs(mbtn)do b.TextColor3=(picker.Mode==mode)and Lib.Theme.Accent or Lib.Theme.SubText end if pinBtn then
						local pinned=Lib:IsPinned(picker.Index)pinBtn.Text=pinned and "Unpin"or "Pin to screen"pinBtn.TextColor3=pinned and Lib.Theme.Accent or Lib.Theme.SubText
				end local pos=PlaceBelow(button,MENU_W*Lib.Scale,menuH*Lib.Scale,4,true,WinBounds())menu.Position=UDim2.fromOffset(pos.X,pos.Y)menu.UIScale.Scale=Lib.Scale menu.Visible=true
				Lib:OpenPopup(menu,function ()menu.Visible=false end,button)
		end button.MouseButton2Click:Connect(OpenMenu)
		button.InputBegan:Connect(function (input)if input.UserInputType~=Enum.UserInputType.Touch then return end local held,c=true,nil c=UIS.InputEnded:Connect(function (i)if i==input then
		held=false c:Disconnect()end end)task.delay(0.45,function ()if held then held=false OpenMenu()end end)end)
		button.Activated:Connect(function ()if binding then binding=false if bindConn then bindConn:Disconnect()bindConn=nil end Sync()return end binding=true Sync()task.wait(0.1)bindConn=UIS.
		InputBegan:Connect(function (input)local key if input.UserInputType==Enum.UserInputType.Keyboard then key=input.KeyCode elseif input.UserInputType==Enum.UserInputType.MouseButton2 or input.
		UserInputType==Enum.UserInputType.MouseButton3 then key=input.UserInputType else return end if bindConn then bindConn:Disconnect()bindConn=nil end binding=false if key==Enum.KeyCode.Escape or
		key==Enum.KeyCode.Backspace then key=nil end picker.Key=key Sync()Safe(info.ChangedCallback,key)end)end)
		table.insert(Lib.Keybinds,picker)Sync()return picker
end local function KeyMatches(p,input)
		if not p.Key then return false end if typeof(p.Key)=="EnumItem"and p.Key.EnumType==Enum.UserInputType then return input.UserInputType==p.Key end return input.KeyCode==p.Key
end
Lib:Connect(UIS.InputBegan,function (input)if UIS:GetFocusedTextBox()then return end for _,kb in ipairs(Lib.Keybinds)do if KeyMatches(kb,input)then if kb.Mode=="Toggle"then kb:
SetState(not kb.State)elseif kb.Mode=="Hold"then kb:SetState(true)end end end end)
Lib:Connect(UIS.InputEnded,function (input)for _,kb in ipairs(Lib.Keybinds)do if kb.Mode=="Hold"and KeyMatches(kb,input)then kb:SetState(false)end end end)
function Elements:AddColorPicker(idx,info)info=info or {}return self:AddLabel(info.Text or idx or "Color"):AddColorPicker(idx,info)end
function Elements:AddKeyPicker(idx,info)info=info or {}return self:AddLabel(info.Text or idx or "Keybind"):AddKeyPicker(idx,info)end STAGE.Lib_CreateWatermark_1=function (self,cfg)
		cfg=Merge({Title=nil,Position=UDim2.new(0.5,0,0,8),ShowGame=true,ShowFPS=true,ShowPing=true},cfg)
		local frame=New("Frame",{Name="Watermark",AnchorPoint=Vector2.new(0.5,0),Position=cfg.Position,Size=UDim2.fromOffset(0,26),AutomaticSize=X,Theme={BackgroundColor3="Bg"},Parent=self.Gui})
		Corner(frame,5)Stroke(frame)Pad(frame,12,0,12,0)
		New("Frame",{Size=UDim2.fromOffset(2,12),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,-7,0.5,0),Theme={BackgroundColor3="Accent"},Parent=frame})
		local label=New("TextLabel",{RichText=true,Text="",TextSize=12,AutomaticSize=X,Size=UDim2.fromOffset(0,26),Parent=frame})local gameName=""if cfg.ShowGame then
				task.spawn(function ()local ok,r=pcall(function ()return Market:GetProductInfo(game.PlaceId).Name end)gameName=ok and r or ""end)
		end local wm={Frame=frame,Enabled=true}local acc=0
		Lib:Connect(RunService.RenderStepped,function (dt)acc=acc+dt if acc<0.25 or not wm.Enabled then return end acc=0 local parts={"<b>"..(cfg.Title or Lib.Name).."</b>"}if cfg.ShowGame
		and gameName~=""then table.insert(parts,(gameName:gsub("[<>&]","")))end if cfg.ShowFPS then table.insert(parts,Lib.FPS.." fps")end if cfg.ShowPing then table.insert(parts,
		Lib:GetPing().." ms")end label.Text=table.concat(parts," <font color='#5C5F6B'>|</font> ")end)
		self:MakeDraggable(frame,frame)function wm:SetVisible(s)self.Enabled=s and true or false frame.Visible=self.Enabled end Lib.Watermark=wm return wm
end Lib.CreateWatermark=STAGE.Lib_CreateWatermark_1 STAGE.Lib_CreateKeybindList_1=function (self,cfg)
		cfg=Merge({Position=UDim2.new(0,10,0.64,0)},cfg)
		local frame=New("Frame",{Name="KeybindList",Position=cfg.Position,Size=UDim2.fromOffset(160,0),AutomaticSize=Y,Visible=false,Theme={BackgroundColor3="Bg"},Parent=self.Gui})
		Corner(frame,5)Stroke(frame)Pad(frame,10,6,10,8)List(frame,2)
		New("TextLabel",{Text="Keybinds",Font=Lib.FontBold,TextSize=12,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,LayoutOrder=0,Parent=frame})local lines={}local kl={Frame=frame,Enabled=true}
		local acc=0
		Lib:Connect(RunService.RenderStepped,function (dt)acc=acc+dt if acc<0.12 then return end acc=0 local n=0 local on,off=ToHex(Lib.Theme.Accent),ToHex(Lib.Theme.Dim)for _,
		kb in ipairs(Lib.Keybinds)do if kb.Key and kb.Mode~="Always"then n=n+1 local l=lines[n]if not l then l=New("TextLabel",{RichText=true,Text="",TextSize=12,
		Size=UDim2.new(1,0,0,14),TextXAlignment=LEFT,LayoutOrder=n,Parent=frame})lines[n]=l end l.Visible=true local title=(tostring(kb.Title):gsub("[<>&]",
		""))local active=kb:GetState()l.Text="<font color='#"..(active and on or off).."'>["..KeyName(kb.Key).."]</font> <font color='#"..(active and ToHex(Lib.Theme.Text)or off).."'>"
		..title.."</font>"end end for i=n+1,#lines do lines[i].Visible=false end frame.Visible=kl.Enabled and n>0 and not (Lib.MainWindow and Lib.MainWindow.Fullscreen)end)
		self:MakeDraggable(frame,frame)function kl:SetVisible(s)self.Enabled=s and true or false if not self.Enabled then frame.Visible=false end end Lib.KeybindList=kl return kl
end Lib.CreateKeybindList=STAGE.Lib_CreateKeybindList_1 do
		local holder local activeToasts={} local MAX_TOASTS=4 local stackHovered=false local unhoverToken=0 local loopStarted=false
		local Kinds={info="Accent",success="Good",error="Bad",warn="Warn"}
		local KindIcons={info="info",success="circle-check",error="circle-x",warn="triangle-alert"}
		local CORNER_R=9 local PERIM_INSET=0
		local function GetHolder()
				if holder and holder.Parent then return holder end
				holder=New("Frame",{Name="Notifications",AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-14,1,-14),Size=UDim2.fromOffset(296,360),BackgroundTransparency=1,ClipsDescendants=false,Parent=Lib.Overlay})
				return holder
		end
		-- 4 zero-overlap rounded-corner clips partitioning the toast perimeter clockwise:
		-- Top (0..W-R, 0..R), Right (W-R..W, 0..H-R), Bottom (R..W, H-R..H), Left (0..R, R..H)
		local function SetPerimeter(t,rem)
				rem=Clamp(rem,0,1)
				local p=t.perim
				if not p then return end
				local W,H=t.curW or t.width,t.height
				local R=CORNER_R
				local tMax=math.max(1,W-R)
				local rMax=math.max(1,H-R)
				local bMax=math.max(1,W-R)
				local lMax=math.max(1,H-R)
				local total=tMax+rMax+bMax+lMax
				local left=rem*total
				-- Consume from Left (bottom-left going up), then Bottom (going right), then Right (going up), then Top (going left)
				local lLen=Clamp(left,0,lMax) left=left-lLen
				local bLen=Clamp(left,0,bMax) left=left-bLen
				local rLen=Clamp(left,0,rMax) left=left-rLen
				local tLen=Clamp(left,0,tMax)
				-- Top segment drains left -> right toward top-right corner (2px outer bleed so Border stroke is never clipped)
				local pad=2
				p.topClip.Visible=(tLen>0.5)
				if p.topClip.Visible then
						local tx=tMax-tLen
						local ox=(tx<=0.5) and -pad or tx
						local ex=(tx<=0.5) and pad or 0
						p.topClip.Position=UDim2.fromOffset(ox,-pad)
						p.topClip.Size=UDim2.fromOffset(tLen+ex,R+pad)
						p.topIn.Position=UDim2.fromOffset(-ox,pad)
						p.topIn.Size=UDim2.fromOffset(W,H)
				end
				-- Right segment drains top -> bottom toward bottom-right corner
				p.rightClip.Visible=(rLen>0.5)
				if p.rightClip.Visible then
						local ry=rMax-rLen
						local oy=(ry<=0.5) and -pad or ry
						local ey=(ry<=0.5) and pad or 0
						p.rightClip.Position=UDim2.fromOffset(W-R,oy)
						p.rightClip.Size=UDim2.fromOffset(R+pad,rLen+ey)
						p.rightIn.Position=UDim2.fromOffset(-(W-R),-oy)
						p.rightIn.Size=UDim2.fromOffset(W,H)
				end
				-- Bottom segment drains right -> left toward bottom-left corner
				p.botClip.Visible=(bLen>0.5)
				if p.botClip.Visible then
						local eb=(bLen>=bMax-0.5) and pad or 0
						p.botClip.Position=UDim2.fromOffset(R,H-R)
						p.botClip.Size=UDim2.fromOffset(bLen+eb,R+pad)
						p.botIn.Position=UDim2.fromOffset(-R,-(H-R))
						p.botIn.Size=UDim2.fromOffset(W,H)
				end
				-- Left segment drains bottom -> top toward top-left corner
				p.leftClip.Visible=(lLen>0.5)
				if p.leftClip.Visible then
						local el=(lLen>=lMax-0.5) and pad or 0
						p.leftClip.Position=UDim2.fromOffset(-pad,R)
						p.leftClip.Size=UDim2.fromOffset(R+pad,lLen+el)
						p.leftIn.Position=UDim2.fromOffset(pad,-R)
						p.leftIn.Size=UDim2.fromOffset(W,H)
				end
		end
		local function LayoutStack()
				if type(setthreadidentity)=="function"then pcall(setthreadidentity,8)end
				local nScale=Clamp(tonumber(Lib.NotifyScale)or 1,0.6,1.5)
				-- Always stack vertically (newest at bottom, older cleanly stacked above — no collapsed hover-only deck)
				local yAccum=0
				for i,t in ipairs(activeToasts) do
						if t.dismissed or not t.wrapper or not t.wrapper.Parent then continue end
						local targetW=t.width
						local targetY=-yAccum
						local targetZ=120-i
						yAccum=yAccum+math.floor(t.height*nScale)+8
						t.curW=targetW
						pcall(function ()
								if t.perimRoot then t.perimRoot.Visible=true end
								SetPerimeter(t,1-(t.elapsed/t.dur))
								t.wrapper.ZIndex=targetZ
								t.card.ZIndex=targetZ
						end)
						local centerOff=math.floor(targetW*nScale*0.5)
						Tween(t.wrapper,{Position=UDim2.new(1,-centerOff,1,targetY),Size=UDim2.fromOffset(targetW,t.height)},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
						Tween(t.scale,{Scale=nScale},0.20,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
						Tween(t.dimCover,{BackgroundTransparency=1},0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				end
		end
		Lib._LayoutToasts=LayoutStack
		local function EnsureLoop()
				if loopStarted then return end loopStarted=true
				Lib:Connect(RunService.Heartbeat,function (dt)
						if #activeToasts==0 then return end
						if stackHovered then return end
						local i=1
						while i<=#activeToasts do
								local t=activeToasts[i]
								if t.dismissed or not t.wrapper.Parent then
										table.remove(activeToasts,i)
								else
										t.elapsed=t.elapsed+dt
										local rem=1-(t.elapsed/t.dur)
										if rem<=0 then
												SetPerimeter(t,0)
												t.dismiss()
												i=i+1
										else
												SetPerimeter(t,rem)
												i=i+1
										end
								end
						end
				end)
		end
		local function SetHoverState(on)
				if type(setthreadidentity)=="function"then pcall(setthreadidentity,8)end
				if on then
						unhoverToken=unhoverToken+1
						stackHovered=true
				else
						unhoverToken=unhoverToken+1
						local tok=unhoverToken
						task.delay(0.10,function ()
								if tok~=unhoverToken then return end
								stackHovered=false
						end)
				end
		end
		local function MakeEdgeClip(parent,key,thick)
				local clip=New("Frame",{BackgroundTransparency=1,ClipsDescendants=true,ZIndex=6,Parent=parent})
				local inner=New("Frame",{BackgroundTransparency=1,ZIndex=6,Parent=clip})
				Corner(inner,CORNER_R)
				local st=New("UIStroke",{Thickness=thick,Transparency=0.08,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=inner})
				Lib:Themed(st,"Color",key)
				return clip,inner
		end
		STAGE.Lib_Notify_1=function (self,a,b,c)
				local info=type(a)=="table"and a or {Text=a,Duration=b,Type=c}
				info=Merge({Title=nil,Text="",Duration=4,Type="info"},info)
				if self.NotifyEnabled==false and info.Type~="error"then return end
				local key=Kinds[info.Type]or "Accent"
				local icoName=KindIcons[info.Type]or "info"
				local hold=GetHolder()
				EnsureLoop()
				-- Compute compact hug width (min 196, max 300) with generous padding so text never clips at the right edge
				local maxCardW=300 local minCardW=196 local padLeft=38 local padRight=16
				local titleStr=info.Title and tostring(info.Title) or ""
				local bodyStr=tostring(info.Text or "")
				local maxTextW=maxCardW-padLeft-padRight
				local tSize=(titleStr~="")and TextService:GetTextSize(titleStr,12,Lib.FontBold,Vector2.new(maxTextW,40))or Vector2.zero
				local bSize=(bodyStr~="")and TextService:GetTextSize(bodyStr,11,Lib.Font,Vector2.new(maxTextW,140))or Vector2.zero
				local needW=math.max(tSize.X,bSize.X)+padLeft+padRight+14
				local cardW=Clamp(math.ceil(needW),minCardW,maxCardW)
				local textH=(titleStr~="" and (tSize.Y+2) or 0)+(bodyStr~="" and bSize.Y or 0)
				local cardH=math.max(textH+20,46)
				local wrapper=New("Frame",{Name="Toast",AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(1,-math.floor(cardW*0.5),1,0),Size=UDim2.fromOffset(cardW,cardH),BackgroundTransparency=1,Parent=hold})
				local sc=New("UIScale",{Scale=1,Parent=wrapper})
				local card=New("Frame",{Size=UDim2.fromScale(1,1),Position=UDim2.fromOffset(cardW+28,0),Active=true,ClipsDescendants=false,Theme={BackgroundColor3="Card"},Parent=wrapper})
				Corner(card,CORNER_R)Stroke(card,"Stroke",1,0.58)self:_Glass(card,0.95)
				New("Frame",{Name="TopHighlight",Size=UDim2.new(1,-18,0,1),Position=UDim2.fromOffset(9,0),BackgroundColor3=WHITE,BackgroundTransparency=0.92,BorderSizePixel=0,ZIndex=4,Parent=card})
				-- Animated colored countdown border running smoothly around the entire toast perimeter
				local perimRoot=New("Frame",{Name="PerimeterRing",Size=UDim2.new(1,-PERIM_INSET*2,1,-PERIM_INSET*2),Position=UDim2.fromOffset(PERIM_INSET,PERIM_INSET),BackgroundTransparency=1,ZIndex=6,Parent=card})
				local topClip,topIn=MakeEdgeClip(perimRoot,key,1.6)
				local rightClip,rightIn=MakeEdgeClip(perimRoot,key,1.6)
				local botClip,botIn=MakeEdgeClip(perimRoot,key,1.6)
				local leftClip,leftIn=MakeEdgeClip(perimRoot,key,1.6)
				-- Bare Lucide status icon (no colored box or border around the icon)
				Lib.Icon(icoName,16,key,{Name="ToastIcon",AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,13,0.5,0),ZIndex=4,Parent=card})
				-- Content (clean title + body, vertically centered)
				local content=New("Frame",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,padLeft,0.5,0),Size=UDim2.new(1,-(padLeft+padRight),0,0),AutomaticSize=Y,BackgroundTransparency=1,ZIndex=3,Parent=card})
				List(content,2)
				if titleStr~="" then
						New("TextLabel",{Text=titleStr,Font=Lib.FontBold,TextSize=12,Size=UDim2.new(1,0,0,14),TextXAlignment=LEFT,LayoutOrder=1,ZIndex=3,Parent=content})
				end
				if bodyStr~="" then
						local body=New("TextLabel",{Text=bodyStr,TextSize=11,Size=UDim2.new(1,0,0,14),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,Theme={TextColor3=titleStr~="" and "SubText"or "Text"},LayoutOrder=2,ZIndex=3,Parent=content})
						Wrap(body)
				end
				-- Subtle depth fade cover for stacked older toasts (keeps text razor sharp, unlike CanvasGroup)
				local dimCover=New("Frame",{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=8,Theme={BackgroundColor3="Bg"},Parent=card})
				Corner(dimCover,CORNER_R)
				local dur=math.max(0.25,tonumber(info.Duration)or 4)
				local tObj={wrapper=wrapper,card=card,scale=sc,dimCover=dimCover,perimRoot=perimRoot,perim={topClip=topClip,topIn=topIn,rightClip=rightClip,rightIn=rightIn,botClip=botClip,botIn=botIn,leftClip=leftClip,leftIn=leftIn},width=cardW,curW=cardW,height=cardH,dur=dur,elapsed=0,dismissed=false}
				local function Dismiss()
						if tObj.dismissed or not card.Parent then return end
						tObj.dismissed=true
						local idx=IndexOf(activeToasts,tObj)
						if idx then table.remove(activeToasts,idx) end
						LayoutStack()
						Tween(card,{Position=UDim2.fromOffset(cardW+32,0)},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.In)
						Tween(sc,{Scale=0.94},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.In)
						task.delay(math.max(AnimDur(0.24),0.02),function ()if wrapper.Parent then wrapper:Destroy()end end)
				end
				tObj.dismiss=Dismiss
				card.MouseEnter:Connect(function ()SetHoverState(true)end)
				card.MouseLeave:Connect(function ()SetHoverState(false)end)
				-- Swipe right to dismiss (Dusk-style toast gesture)
				card.InputBegan:Connect(function (input)
						if tObj.dismissed or not IsPress(input)then return end
						local isTouch=input.UserInputType==Enum.UserInputType.Touch
						local startX=(isTouch and input.Position.X)or UIS:GetMouseLocation().X
						local lastDX=0
						local mc,ec
						mc=UIS.InputChanged:Connect(function (i)
								if tObj.dismissed then return end
								if isTouch then if i~=input then return end elseif i.UserInputType~=Enum.UserInputType.MouseMovement then return end
								local curX=(isTouch and i.Position.X)or UIS:GetMouseLocation().X
								local dx=math.max(-10,curX-startX)
								lastDX=dx
								card.Position=UDim2.fromOffset(dx,0)
						end)
						ec=UIS.InputEnded:Connect(function (i)
								local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.MouseButton1)
								if fin then
										if mc then mc:Disconnect()end if ec then ec:Disconnect()end
										if lastDX>=56 then Dismiss()else Tween(card,{Position=UDim2.new()},0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end
								end
						end)
				end)
				-- Push newest to front & cap visible stack at MAX_TOASTS
				table.insert(activeToasts,1,tObj)
				while #activeToasts>MAX_TOASTS do
						local oldest=activeToasts[#activeToasts]
						table.remove(activeToasts,#activeToasts)
						if oldest and oldest.dismiss then oldest.dismiss() end
				end
				SetPerimeter(tObj,1)
				LayoutStack()
				Tween(card,{Position=UDim2.new()},0.28,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
				return {Close=Dismiss}
		end Lib.Notify=STAGE.Lib_Notify_1 Lib.Toast=Lib.Notify
end function Lib:Dialog(cfg)
		cfg=Merge({Title="Confirm",Text="",Buttons={{Text="OK",Primary=true}}},cfg)
		local dim=New("TextButton",{Text="",AutoButtonColor=false,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BackgroundColor3=Color3.new(0,0,0),ZIndex=100,Parent=self.Overlay})
		local card=Sink(New("Frame",{Size=UDim2.fromOffset(316,0),AutomaticSize=Y,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,12),ZIndex=101,
		Theme={BackgroundColor3="Bg"},Parent=dim}))
		Corner(card,10)Stroke(card,"Stroke",1,0.2)Pad(card,16,14,16,14)List(card,8)AddShadow(card,10,76,0.20,6)
		local baseScale=math.min(1,Lib.Overlay.AbsoluteSize.X/346)
		local cScale=New("UIScale",{Scale=baseScale*0.90,Parent=card})
		New("TextLabel",{Text=cfg.Title,Font=Lib.FontBold,TextSize=14,Size=UDim2.new(1,0,0,20),TextXAlignment=LEFT,LayoutOrder=1,ZIndex=102,Parent=card})
		local body=New("TextLabel",{Text=cfg.Text,TextSize=12,Size=UDim2.new(1,0,0,16),TextXAlignment=LEFT,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,ZIndex=102,
		Theme={TextColor3="SubText"},Parent=card})
		Wrap(body,nil,nil,16)local extra=cfg.Extra and cfg.Extra(card)or nil local bar=New("Frame",{Size=UDim2.new(1,0,0,H(28)),BackgroundTransparency=1,LayoutOrder=4,ZIndex=102,Parent=card})
		List(bar,6,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Right,Enum.VerticalAlignment.Center)
		local closed=false
		local d={}
		function d:Close()
			if closed or not dim.Parent then return end closed=true
			Tween(dim,{BackgroundTransparency=1},0.14,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
			Tween(cScale,{Scale=baseScale*0.92},0.14,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
			Tween(card,{Position=UDim2.new(0.5,0,0.5,10)},0.14,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
			task.delay(math.max(AnimDur(0.15),0.02),function ()if dim.Parent then dim:Destroy()end end)
		end
		dim.Activated:Connect(function ()if cfg.BackdropClose~=false then d:Close()if cfg.OnCancel then Safe(cfg.OnCancel)end end end)
		for i,bt in ipairs(cfg.Buttons)do
				local theme=bt.Danger and {BackgroundColor3="Bad",TextColor3="OnAccent"}
					or (bt.Primary and {BackgroundColor3="Accent",TextColor3="OnAccent"}
					or {BackgroundColor3="Field",TextColor3="Text"})
				local b=New("TextButton",{Text=bt.Text,Font=(bt.Primary or bt.Danger)and Lib.FontBold or Lib.Font,TextSize=12,AutomaticSize=X,Size=UDim2.fromOffset(0,H(28)),BackgroundTransparency=0,LayoutOrder=i,ZIndex=103,Theme=theme,Parent=bar})
				Corner(b,6)Pad(b,14,0,14,0)b.Activated:Connect(function ()d:Close()Safe(bt.Callback,extra and extra.Text or nil)end)
		end
		Tween(dim,{BackgroundTransparency=0.50},0.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
		Tween(cScale,{Scale=baseScale},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		Tween(card,{Position=UDim2.new(0.5,0,0.5,0)},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		return d
end function Lib:Confirm(cfg)
		cfg=Merge({Title="Confirm",Text="Are you sure?",Confirm="Confirm",Cancel="Cancel",Danger=false},cfg)
		return self:Dialog({
			Title=cfg.Title,
			Text=cfg.Text,
			OnCancel=cfg.OnCancel,
			Buttons={
				{Text=cfg.Cancel,Callback=cfg.OnCancel},
				{Text=cfg.Confirm,Primary=not cfg.Danger,Danger=cfg.Danger,Callback=cfg.OnConfirm},
			},
		})
end function Lib:Prompt(cfg,cb)
		cfg=Merge({Title="Input",Text="",Default="",Placeholder="",Confirm="OK",Cancel="Cancel"},cfg)
		return self:Dialog({Title=cfg.Title,Text=cfg.Text,Extra=function (card)local f=New("Frame",{Size=UDim2.new(1,0,0,H(28)),LayoutOrder=3,ZIndex=102,
		Theme={BackgroundColor3="Field"},Parent=card})Corner(f,5)Stroke(f,"Stroke",1,0.3)return New("TextBox",{Text=cfg.Default,PlaceholderText=cfg.Placeholder,
		PlaceholderColor3=Lib.Theme.Dim,TextSize=13,Size=UDim2.new(1,-20,1,0),Position=UDim2.fromOffset(10,0),TextXAlignment=LEFT,ZIndex=103,Parent=f})end,
		Buttons={{Text=cfg.Cancel},{Text=cfg.Confirm,Primary=true,Callback=function (t)Safe(cb,t or "")end}}})
end function Lib:ShowPremiumDialog(featureName,discordUrl)
		local invite=tostring(discordUrl or "https://discord.gg/zXsAMNdFsB")
		local name=tostring(featureName or "This feature")
		return self:Dialog({
			Title="Zenth Premium Required",
			Text=name.." is a Premium feature.\nUpgrade on Discord to remove ads and unlock full AFK queues & automation.",
			Buttons={
				{Text="Close"},
				{Text="Copy Discord",Primary=true,Callback=function ()
					local ok=false
					if type(setclipboard)=="function" then ok=pcall(setclipboard,invite) elseif type(toclipboard)=="function" then ok=pcall(toclipboard,invite) end
					if self.Notify then
						self:Notify({Title=ok and "Discord Copied" or "Discord Invite",Text=ok and "Invite copied! Join to get a Premium key." or invite,Type=ok and "success" or "info",Duration=4})
					end
				end},
			},
		})
-- SECTION 5 - ESP PREVIEW
end local ESP={}ESP.__index=ESP
local R15={{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},{"UpperTorso","RightUpperArm"},
{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},{"LowerTorso","RightUpperLeg"},
{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"},}
local R6={{"Head","Torso"},{"Torso","Left Arm"},{"Torso","Right Arm"},{"Torso","Left Leg"},{"Torso","Right Leg"}}local FeetNames={"LeftFoot","RightFoot","Left Leg","Right Leg"}
local function SetLine(line,pa,pb,color,thick)
		local d=pb-pa line.Visible=true line.BackgroundColor3=color line.Size=UDim2.fromOffset(math.max(d.Magnitude,1),thick or 1)line.Position=UDim2.fromOffset((pa.X+pb.X)/2,(pa.Y+pb.Y)/2)
		line.Rotation=math.deg(math.atan2(d.Y,d.X))
end local function Pill(parent,size,z,color)
		local l=New("TextLabel",{Text="",TextSize=size,Font=Lib.FontBold,AutomaticSize=X,Size=UDim2.fromOffset(0,size+5),BackgroundTransparency=0.38,
		BackgroundColor3=Color3.fromRGB(8,8,12),TextColor3=color or WHITE,ZIndex=z,Parent=parent})
		Corner(l,4)Pad(l,5,0,5,0)return l
end
local StateNames={[Enum.HumanoidStateType.Jumping]="Jumping",[Enum.HumanoidStateType.Freefall]="Falling",[Enum.HumanoidStateType.Climbing]="Climbing",
[Enum.HumanoidStateType.Swimming]="Swimming",[Enum.HumanoidStateType.Dead]="Dead",[Enum.HumanoidStateType.Seated]="Seated"}
local function InBody(self,p)
		return p.X==p.X and p.Y==p.Y and p.X>-10 and p.X<self.BW+10 and p.Y>-10 and p.Y<self.BH+10
end
local ESPOptionNames={Box=true,BoxStyle=true,BoxColor=true,BoxFill=true,FillColor=true,FillTransparency=true,Name=true,NameColor=true,Health=true,Distance=true,Tool=true,
Skeleton=true,SkeletonColor=true,Flags=true,Chams=true,ChamsColor=true,Tracer=true,TracerColor=true,HeadDot=true,HeadDotColor=true,Rotate=true,RotateSpeed=true}
local ServiceAliases={workspace="Workspace",players="Players",lighting="Lighting",replicatedstorage="ReplicatedStorage",serverstorage="ServerStorage",teams="Teams",startergui="StarterGui",
coregui="CoreGui"}
local function ResolvePath(path)
		if typeof(path)=="Instance"then return path end if type(path)~="string"then return nil end local s=Trim(path)if s==""then return nil end local lower=s:lower()
		if lower=="localplayer"or lower=="local player"or lower=="me"or lower=="mycharacter"or lower=="my character"then return LocalPlayer end local segs
		if s:find("/",1,true)then segs=s:split("/")elseif s:find("\\",1,true)then segs=s:split("\\")else segs=s:split(".")end if segs[1]and segs[1]:lower()=="game"then table.remove(segs,1)end
		if #segs==0 then return nil end local cur for i,seg in ipairs(segs)do
				seg=Trim(seg):gsub("^%[",""):gsub("%]$","")if seg==""then return nil end if i==1 then
						if seg:lower()=="localplayer"then
								cur=LocalPlayer
						else
								local ok,svc=pcall(function ()return game:GetService(ServiceAliases[seg:lower()]or seg)end)if ok and svc then cur=svc else cur=game:FindFirstChild(seg)end
						end
				elseif cur==LocalPlayer then
						local segl=seg:lower()if segl=="character"then cur=cur.Character elseif segl=="backpack"then cur=cur.Backpack else cur=cur:FindFirstChild(seg)end
				elseif cur and cur:IsA("Player")and seg:lower()=="character"then
						cur=cur.Character
				else
						cur=cur and cur:FindFirstChild(seg)or nil
				end if not cur then return nil end
		end return cur
end
Lib.ResolvePath = ResolvePath -- ESP Preview & Chat removed in library_slim.lua
local function Short(s, n)
	s = tostring(s)
	if #s <= n then return s end
	return s:sub(1, n - 3) .. "..."
end
local function Copy(text,label)
	if type(setclipboard)=="function" then
		setclipboard(text) Lib:Notify({Title="Copied",Text=label,Type="success",Duration=2.5})
	else
		Lib:Notify({Text="Your executor has no clipboard function.",Type="warn"})
	end
end
function Lib:CreateESPPreview() return nil end
function Lib:SetPreviewData() return nil end
function Lib:SetPreviewTarget() return nil end
function Lib:HookESP() end
function Lib:UnhookESP() end
function Lib:CreateChat() return nil end
function Lib:LoadBlocks() end
function Lib:SaveBlocks() end
function Lib:IsBlocked() return false end
function Lib:Block() end
function Lib:Unblock() end
function Lib:_AfterBlockChange() end
function Lib:JoinServer() end
function Lib:ShareConfigToChat() end
local Reserve={Toggle=52,Button=64,Segmented=128,Dropdown=128,Slider=90} function Window:_BuildSearch(field,clear)
		local win,box=self,self.SearchBox local results=Sink(New("Frame",{Visible=false,BackgroundTransparency=0,ZIndex=90,Theme={BackgroundColor3="Surface"},Parent=Lib.Overlay}))
		Corner(results,6)Stroke(results)
		local rlist=New("ScrollingFrame",{Size=UDim2.new(1,-8,1,-8),Position=UDim2.fromOffset(4,4),ZIndex=91,ScrollBarThickness=2,AutomaticCanvasSize=Y,Parent=results})List(rlist,2)
		local first,live,total,pressAt=nil,{},8,0 local function Drop()for _,c in ipairs(live)do pcall(function ()c:Disconnect()end)end live={}end
		local function Hide()results.Visible=false rlist.ScrollingEnabled=true Drop()end local function Place()
				local w=Clamp(math.max(field.AbsoluteSize.X,290),220,Lib.Overlay.AbsoluteSize.X-8)local bounds if UIS.OnScreenKeyboardVisible then
						local kp=UIS.OnScreenKeyboardPosition if kp.Y>0 then
								local o,vp=OverlayOrigin(),Lib.Overlay.AbsoluteSize bounds={4,4,vp.X-4,math.max(140,kp.Y-o.Y-6)}
						end
				end local pos,hh=PlaceBelow(field,w,math.min(total,340),4,true,bounds)results.Size=UDim2.fromOffset(w,hh)results.Position=UDim2.fromOffset(pos.X,pos.Y)
		end local function Pick(gb,e)
				Hide()if Lib.Popup and Lib.Popup.Frame==results then Lib.Popup=nil end box.Text=""pcall(function ()box:ReleaseFocus()end)task.defer(function ()pcall(function ()win:Goto(gb,e.row)end)end)
		end local function Build(n,tab,sub,gb,e)
				local o=e.obj local kind,info=o.Type,o.Info or {}
				local can=not info.Disabled and (kind=="Toggle"or kind=="Slider"or kind=="Button"or kind=="Segmented"or (kind=="Dropdown"and not info.Multi))
				local hgt=(can and kind=="Slider")and 58 or 38 local reserve=can and Reserve[kind]or 12
				local b=New("TextButton",{Text="",Size=UDim2.new(1,0,0,hgt),LayoutOrder=n,ZIndex=92,Theme={BackgroundColor3="Field"},Parent=rlist})Corner(b,4)
				New("TextLabel",{Text=e.name,TextSize=13,Size=UDim2.new(1,-(8+reserve),0,16),Position=UDim2.fromOffset(8,3),TextXAlignment=LEFT,ZIndex=93,TextTruncate=Enum.TextTruncate.AtEnd,Parent=b})
				New("TextLabel",{Text=tab.Name.." › "..sub.Name.." › "..gb.Name,TextSize=10,Size=UDim2.new(1,-(8+reserve),0,12),Position=UDim2.fromOffset(8,20),
				TextXAlignment=LEFT,ZIndex=93,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="Dim"},Parent=b})
				b.MouseEnter:Connect(function ()Tween(b,{BackgroundColor3=Lib.Theme.FieldHover},0.06)end)b.MouseLeave:Connect(function ()Tween(b,{BackgroundColor3=Lib.Theme.Field},0.08)end)
				local fired=false b.InputBegan:Connect(function (i)if IsPress(i)then pressAt=os.clock()end end)b.Activated:Connect(function ()if fired then return end fired=true Pick(gb,e)end)
				if not can then return hgt end if kind=="Toggle"then
						local tw,th=30,16 local kn=th-6 local sw=New("TextButton",{Text="",Size=UDim2.fromOffset(tw+12,26),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-4,0.5,0),ZIndex=93,Parent=b})
						local tr=New("Frame",{Size=UDim2.fromOffset(tw,th),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=94,BackgroundColor3=Lib.Theme.Stroke,Parent=sw})
						Corner(tr,th/2)local kb=New("Frame",{Size=UDim2.fromOffset(kn,kn),AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,3,0.5,0),ZIndex=95,BackgroundColor3=Lib.Theme.Dim,Parent=tr})
						Corner(kb,kn/2)local function Paint(anim)
								local on=o.Value==true local tc=on and Lib.Theme.Accent or Lib.Theme.Stroke local kp=UDim2.new(0,on and (tw-kn-3)or 3,0.5,0)local kc=on and Lib.KnobOn()or Lib.Theme.Dim if anim then
										Tween(tr,{BackgroundColor3=tc},0.14)Tween(kb,{Position=kp,BackgroundColor3=kc},0.18,Enum.EasingStyle.Quint)
								else
										tr.BackgroundColor3,kb.Position,kb.BackgroundColor3=tc,kp,kc
								end
						end Paint(false)table.insert(live,o.Changed:Connect(function ()Paint(true)end))sw.InputBegan:Connect(function (i)if IsPress(i)then pressAt=os.clock()end end)
						sw.Activated:Connect(function ()o:SetValue(not o.Value)end)
				elseif kind=="Slider"then
						local vl=New("TextLabel",{Text="",TextSize=12,Size=UDim2.fromOffset(78,16),AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-8,0,3),TextXAlignment=RIGHT,ZIndex=93,Parent=b})
						local tr=New("Frame",{Size=UDim2.new(1,-16,0,4),Position=UDim2.new(0,8,1,-14),ZIndex=93,BackgroundColor3=Lib.Theme.Stroke,Parent=b})Corner(tr,2)
						local fl=New("Frame",{Size=UDim2.fromScale(0,1),ZIndex=94,Theme={BackgroundColor3="Accent"},Parent=tr})Corner(fl,2)
						local kn=New("Frame",{Size=UDim2.fromOffset(6,14),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),ZIndex=95,BackgroundColor3=WHITE,Parent=tr})Corner(kn,2)
						local function Paint(anim)
								local r=Clamp(Map(o.Value,o.Min,o.Max,0,1),0,1)local rnd=o.Rounding or 0 vl.Text=(rnd>0 and string.format("%."..rnd.."f",o.Value)or tostring(math.floor(o.Value+0.5)))..(o.Suffix or "")if anim then
										Tween(fl,{Size=UDim2.fromScale(r,1)},0.1)Tween(kn,{Position=UDim2.fromScale(r,0.5)},0.1)
								else
										fl.Size,kn.Position=UDim2.fromScale(r,1),UDim2.fromScale(r,0.5)
								end
						end Paint(false)table.insert(live,o.Changed:Connect(function ()Paint(true)end))
						local hit=New("TextButton",{Text="",Size=UDim2.new(1,-8,0,24),Position=UDim2.fromOffset(4,32),ZIndex=96,Parent=b})
						hit.InputBegan:Connect(function (input)if not IsPress(input)then return end pressAt=os.clock()local isTouch=input.UserInputType==Enum.UserInputType.Touch rlist.ScrollingEnabled=
						false local function From(pos)o:SetValue(Lerp(o.Min,o.Max,Clamp((pos.X-tr.AbsolutePosition.X)/math.max(tr.AbsoluteSize.X,1),0,1)))end From(Pointer(input))
						local mc,ec mc=UIS.InputChanged:Connect(function (i)pressAt=os.clock()if isTouch then if i==input then From(Pointer(i))end elseif i.UserInputType==Enum.UserInputType.
						MouseMovement then From(Pointer(i))end end)ec=UIS.InputEnded:Connect(function (i)local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.
						MouseButton1)if fin then rlist.ScrollingEnabled=true mc:Disconnect()ec:Disconnect()end end)end)
				elseif kind=="Button"then
						local armed=false
						local rb=New("TextButton",{Text="Run",TextSize=12,Size=UDim2.fromOffset(52,22),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),
						BackgroundTransparency=0,ZIndex=93,Theme={BackgroundColor3="Accent",TextColor3="OnAccent"},Parent=b})
						Corner(rb,4)rb.InputBegan:Connect(function (i)if IsPress(i)then pressAt=os.clock()end end)
						rb.Activated:Connect(function ()if info.DoubleClick and not armed then armed=true rb.Text="Sure?"task.delay(2,function ()if armed and rb.Parent then armed=false rb.Text="Run"end
						end)return end armed=false o:Click()rb.Text="Done"task.delay(0.9,function ()if rb.Parent then rb.Text="Run"end end)end)
				else
						local holder=New("Frame",{Size=UDim2.fromOffset(118,24),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),BackgroundTransparency=1,ZIndex=93,Parent=b})
						local val=New("TextLabel",{Text="",TextSize=12,Size=UDim2.new(1,-44,1,0),Position=UDim2.fromOffset(22,0),ZIndex=94,TextTruncate=Enum.TextTruncate.AtEnd,Parent=holder})
						local function Paint()val.Text=o.Value~=nil and tostring(o.Value)or "-"end Paint()table.insert(live,o.Changed:Connect(Paint))local function Step(d)
								local list=o.Values or {}if #list==0 then return end local i=IndexOf(list,o.Value)or (d>0 and 0 or 1)o:SetValue(list[(i-1+d)%#list+1])
						end for _,def in ipairs({{"<",0,-1},{">",1,1}})do
								local sb=New("TextButton",{Text=def[1],TextSize=13,Size=UDim2.fromOffset(20,22),AnchorPoint=Vector2.new(def[2],0.5),Position=UDim2.new(def[2],0,0.5,0),
								BackgroundTransparency=0,ZIndex=94,Theme={BackgroundColor3="FieldHover",TextColor3="SubText"},Parent=holder})
								Corner(sb,4)sb.InputBegan:Connect(function (i)if IsPress(i)then pressAt=os.clock()end end)sb.Activated:Connect(function ()Step(def[3])end)
						end
				end return hgt
		end local function Rebuild()
				Drop()for _,c in ipairs(rlist:GetChildren())do if not c:IsA("UIListLayout")then c:Destroy()end end first=nil local q=box.Text:lower()clear.Visible=q~=""if q==""then Hide()return end
				local n=0 total=8 for _,tab in ipairs(win.Tabs)do for _,sub in ipairs(tab.Subs)do for _,gb in ipairs(sub.Groupboxes)do
						if type(gb.Entries)=="table" then
								local gbName=tostring(gb.Name or ""):lower()
								for _,e in ipairs(gb.Entries)do
										if n<12 and not e.static and (e.text:find(q,1,true)or gbName:find(q,1,true))then
												n=n+1 if not first then first={gb,e}end local hgt=Build(n,tab,sub,gb,e)if n<=7 then total=total+hgt+2 end
										end
								end
						end
				end end end if n==0 then
						New("TextLabel",{Text="No matches",TextSize=12,Size=UDim2.new(1,0,0,30),ZIndex=92,Theme={TextColor3="Dim"},Parent=rlist})total=46
				end Place()if not results.Visible then
						results.Visible=true Lib:OpenPopup(results,Hide,field,true)
				end
		end box:GetPropertyChangedSignal("Text"):Connect(Rebuild)box.FocusLost:Connect(function (enter)if enter and first then Pick(first[1],first[2])end end)local function Refit()
				task.delay(0.3,function ()if results.Visible and os.clock()-pressAt>0.8 then Place()end end)
		end Lib:Connect(UIS:GetPropertyChangedSignal("OnScreenKeyboardVisible"),Refit)Lib:Connect(UIS:GetPropertyChangedSignal("OnScreenKeyboardSize"),Refit)
end
local _ActiveSmoothDrags=Lib._ActiveSmoothDrags or {}
Lib._ActiveSmoothDrags=_ActiveSmoothDrags
Lib.SmoothDrag=false
function Lib:MakeDraggable(handle, target, opts)
	opts = opts or {}
	local function StopDrag(t)
		local st = _ActiveSmoothDrags[t]
		if st then
			if st.conn then pcall(function() st.conn:Disconnect() end) end
			if st.mc then pcall(function() st.mc:Disconnect() end) end
			if st.ec then pcall(function() st.ec:Disconnect() end) end
			_ActiveSmoothDrags[t] = nil
		end
	end
	local cBegan = handle.InputBegan:Connect(function(input)
		if not IsPress(input) then return end
		if opts.Check and not opts.Check() then return end
		StopDrag(target)
		local isTouch = input.UserInputType == Enum.UserInputType.Touch
		local function Raw(i)
			if isTouch then return Vector2.new(i.Position.X, i.Position.Y) end
			return UIS:GetMouseLocation()
		end
		local function GetScale()
			local sg = target:FindFirstAncestorOfClass("ScreenGui")
			local cur = target.Parent
			while cur and cur ~= sg do
				local us = cur:FindFirstChildOfClass("UIScale")
				if us and us.Scale > 0 then return us.Scale end
				cur = cur.Parent
			end
			return 1
		end
		local start, startPos, abs0 = Raw(input), target.Position, target.AbsolutePosition
		local hBot = (handle.AbsolutePosition.Y - abs0.Y) + handle.AbsoluteSize.Y
		local threshold = isTouch and 6 or 3
		local st = { moved = false, dragging = true, goal = startPos, conn = nil, mc = nil, ec = nil }
		_ActiveSmoothDrags[target] = st
		local sc = GetScale()
		if sc <= 0 then sc = 1 end
		local function EnsureLoop()
			if _ActiveSmoothDrags[target] ~= st or st.conn then return end
			st.lastT = os.clock()
			st.conn = RunService.RenderStepped:Connect(function()
				if Lib.Unloaded or _ActiveSmoothDrags[target] ~= st or not target or not target.Parent then
					if _ActiveSmoothDrags[target] == st then StopDrag(target) end
					return
				end
				local now = os.clock()
				local dt = math.clamp(now - (st.lastT or now), 0, 0.5)
				st.lastT = now
				local cur = target.Position
				local g = st.goal
				local dx, dy = g.X.Offset - cur.X.Offset, g.Y.Offset - cur.Y.Offset
				if math.abs(dx) <= 0.15 and math.abs(dy) <= 0.15 then
					target.Position = g
					if not st.dragging then
						if st.conn then pcall(function() st.conn:Disconnect() end) st.conn = nil end
						if not st.mc and not st.ec then _ActiveSmoothDrags[target] = nil end
					end
					return
				end
				local k = st.dragging and 30 or 20
				local a = 1 - math.exp(-k * dt)
				target.Position = UDim2.new(g.X.Scale, cur.X.Offset + dx * a, g.Y.Scale, cur.Y.Offset + dy * a)
			end)
		end
		local lastRaw,lastSampleT=start,os.clock()
		local vx,vy=0,0
		st.mc = UIS.InputChanged:Connect(function(i)
			if _ActiveSmoothDrags[target] ~= st or not st.dragging then return end
			if isTouch then
				if i ~= input then return end
			elseif i.UserInputType ~= Enum.UserInputType.MouseMovement then
				return
			end
			local curRaw = Raw(i)
			local now = os.clock()
			local dt = now - lastSampleT
			if dt > 0.002 then
				local ivx = (curRaw.X - lastRaw.X) / dt
				local ivy = (curRaw.Y - lastRaw.Y) / dt
				vx = vx * 0.45 + ivx * 0.55
				vy = vy * 0.45 + ivy * 0.55
				lastRaw, lastSampleT = curRaw, now
			end
			local d = curRaw - start
			if not st.moved then
				if d.Magnitude < threshold then return end
				st.moved = true
				if opts.OnMove then Safe(opts.OnMove) end
			end
			local vp, sz = GetViewport(), target.AbsoluteSize
			local nx = Clamp(abs0.X + d.X, 40 - sz.X, vp.X - 40)
			local ny = Clamp(abs0.Y + d.Y, 12 - hBot, vp.Y - 24)
			local goal = UDim2.new(startPos.X.Scale, startPos.X.Offset + (nx - abs0.X) / sc, startPos.Y.Scale, startPos.Y.Offset + (ny - abs0.Y) / sc)
			st.goal = goal
			if Lib.SmoothDrag then
				EnsureLoop()
			else
				-- Instant 1:1 hardware-direct drag (zero trailing lerp lag)
				target.Position = goal
			end
		end)
		st.ec = UIS.InputEnded:Connect(function(i)
			if _ActiveSmoothDrags[target] ~= st then return end
			local fin = isTouch and (i == input) or (not isTouch and i.UserInputType == Enum.UserInputType.MouseButton1)
			if fin then
				st.dragging = false
				if st.mc then st.mc:Disconnect() st.mc = nil end
				if st.ec then st.ec:Disconnect() st.ec = nil end
				if st.moved then
					local speed = math.sqrt(vx * vx + vy * vy)
					local stale = (os.clock() - lastSampleT) > 0.08
					if opts.Momentum and not stale and speed > 220 and AnimDur(0.1) > 0 then
						if st.conn then pcall(function() st.conn:Disconnect() end) st.conn = nil end
						local lastT = os.clock()
						local bvx = math.clamp(vx, -1800, 1800) / sc
						local bvy = math.clamp(vy, -1800, 1800) / sc
						st.conn = RunService.RenderStepped:Connect(function()
							if Lib.Unloaded or _ActiveSmoothDrags[target] ~= st or not target or not target.Parent then
								if _ActiveSmoothDrags[target] == st then StopDrag(target) end
								return
							end
							local now = os.clock()
							local dt = math.clamp(now - lastT, 0, 0.05)
							lastT = now
							local decay = math.exp(-7.5 * dt)
							bvx *= decay
							bvy *= decay
							local vp, sz = GetViewport(), target.AbsoluteSize
							local curAbs = target.AbsolutePosition
							local p = target.Position
							local nx = p.X.Offset + bvx * dt
							local ny = p.Y.Offset + bvy * dt
							local nextAbsX = curAbs.X + bvx * dt * sc
							local nextAbsY = curAbs.Y + bvy * dt * sc
							local minX, maxX = 40 - sz.X, vp.X - 40
							local minY, maxY = 12 - hBot, vp.Y - 24
							if nextAbsX < minX then
								nx = p.X.Offset + (minX - curAbs.X) / sc
								bvx = -bvx * 0.35
							elseif nextAbsX > maxX then
								nx = p.X.Offset + (maxX - curAbs.X) / sc
								bvx = -bvx * 0.35
							end
							if nextAbsY < minY then
								ny = p.Y.Offset + (minY - curAbs.Y) / sc
								bvy = -bvy * 0.35
							elseif nextAbsY > maxY then
								ny = p.Y.Offset + (maxY - curAbs.Y) / sc
								bvy = -bvy * 0.35
							end
							target.Position = UDim2.new(p.X.Scale, nx, p.Y.Scale, ny)
							if math.abs(bvx) < 18 and math.abs(bvy) < 18 then
								StopDrag(target)
								if opts.OnEnd then Safe(opts.OnEnd) end
							end
						end)
					elseif Lib.SmoothDrag then
						if opts.OnEnd then
							-- Hand control cleanly to OnEnd (SnapToEdge / TryAutoDock) so SmoothDrag never fights the snap tween
							StopDrag(target)
							Safe(opts.OnEnd)
						else
							EnsureLoop()
						end
					else
						target.Position = st.goal
						StopDrag(target)
						if opts.OnEnd then Safe(opts.OnEnd) end
					end
				else
					StopDrag(target)
					if opts.OnTap then Safe(opts.OnTap) end
				end
			end
		end)
	end)
	table.insert(self.Connections, cBegan)
	return cBegan
end
function Lib:_UiLayoutPath()
	local folder=tostring(self.ConfigFolder or self.Name or "Aether")
	return folder.."/ui_layout.json"
end
function Lib:_GetUiLayout()
	if self._uiLayout then return self._uiLayout end
	self._uiLayout={modals={}}
	if isfile and readfile then
		local path=self:_UiLayoutPath()
		local okE,ex=pcall(isfile,path)
		if okE and ex then
			local okR,raw=pcall(readfile,path)
			if okR and type(raw)=="string" then
				local okJ,data=pcall(HttpService.JSONDecode,HttpService,raw)
				if okJ and type(data)=="table" then
					if type(data.modals)~="table" then data.modals={}end
					self._uiLayout=data
				end
			end
		end
	end
	return self._uiLayout
end
function Lib:_SaveUiLayout()
	if not (writefile and HttpService) then return end
	self._uiSaveGen=(self._uiSaveGen or 0)+1
	local gen=self._uiSaveGen
	task.delay(0.25,function ()
		if self._uiSaveGen~=gen or not self._uiLayout then return end
		local okJ,enc=pcall(HttpService.JSONEncode,HttpService,self._uiLayout)
		if not okJ or type(enc)~="string" then return end
		if isfolder and makefolder then
			local folder=tostring(self.ConfigFolder or self.Name or "Aether")
			local okF,ex=pcall(isfolder,folder)
			if okF and not ex then pcall(makefolder,folder)end
		end
		pcall(function ()if makefolder and isfolder then local cur="" for seg in tostring(self.ConfigFolder or self.Name or "Aether"):gmatch("[^/\\]+")do cur=(cur=="")and seg or (cur.."/"..seg) if not isfolder(cur)then makefolder(cur)end end end end)
		pcall(writefile,self:_UiLayoutPath(),enc)
	end)
end
function Lib:CreateModal(cfg)
	cfg = Merge({Name="AetherModal",Title="Modal",Size=UDim2.fromOffset(260,160),Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),DisplayOrder=940,HeaderHeight=30,Pinnable=false,Resettable=false,Resizable=true,MinSize=nil,CornerRadius=8,TitleSize=11},cfg)
	local parent=(self.Gui and self.Gui.Parent)or (gethui and gethui())or game:GetService("CoreGui")
	local gui=New("ScreenGui",{Name=cfg.Name,ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=cfg.DisplayOrder,Enabled=false,Parent=parent})
	local root=Sink(New("Frame",{Size=cfg.Size,Position=cfg.Position,AnchorPoint=cfg.AnchorPoint,BackgroundTransparency=0,Theme={BackgroundColor3="Bg"},Parent=gui}))
	Corner(root,cfg.CornerRadius)local stroke=Stroke(root,"Stroke",1,0)self:_Glass(root,1)AddShadow(root,cfg.CornerRadius)
	local hh=cfg.HeaderHeight
	local head=New("Frame",{Name="Header",Size=UDim2.new(1,0,0,hh),Active=true,Theme={BackgroundColor3="Surface"},Parent=root})
	Corner(head,cfg.CornerRadius)
	local hFix=New("Frame",{Size=UDim2.new(1,0,0,cfg.CornerRadius),Position=UDim2.new(0,0,1,-cfg.CornerRadius),Theme={BackgroundColor3="Surface"},Parent=head})
	local hDiv=New("Frame",{Name="HeaderDivider",Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,-1),BackgroundTransparency=0.45,ZIndex=2,Theme={BackgroundColor3="Stroke"},Parent=head})
	local btnSz=math.max(20,hh-8)local rightPad=6
	local modal={Gui=gui,Root=root,Header=head,Stroke=stroke,HeaderDivider=hDiv,Pinned=false,DefaultPos=cfg.Position,DefaultAnchor=cfg.AnchorPoint}
	local closeBtn=New("TextButton",{Name="CloseBtn",Size=UDim2.fromOffset(btnSz,btnSz),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-rightPad,0.5,0),Text="×",Font=Lib.FontBold,TextSize=math.max(13,btnSz-8),BackgroundTransparency=0,ZIndex=2,Theme={BackgroundColor3="Field",TextColor3="SubText"},Parent=head})
	Corner(closeBtn,5)
	closeBtn.MouseEnter:Connect(function ()closeBtn.BackgroundColor3=Lib.Theme.FieldHover closeBtn.TextColor3=Lib.Theme.Bad end)
	closeBtn.MouseLeave:Connect(function ()closeBtn.BackgroundColor3=Lib.Theme.Field closeBtn.TextColor3=Lib.Theme.SubText end)
	closeBtn.Activated:Connect(function ()if cfg.OnClose then Safe(cfg.OnClose,modal)else gui.Enabled=false end end)
	modal.CloseBtn=closeBtn rightPad=rightPad+btnSz+4
	local pinBtn,pinIcon
	if cfg.Pinnable then
		pinBtn=New("TextButton",{Name="PinBtn",Size=UDim2.fromOffset(btnSz,btnSz),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-rightPad,0.5,0),Text="",BackgroundTransparency=0,ZIndex=2,Theme={BackgroundColor3="Field"},Parent=head})
		Corner(pinBtn,5)
		pinIcon=Lib.Icon("pin",math.max(11,btnSz-10),"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=3,Parent=pinBtn},"P")
		modal.PinBtn=pinBtn rightPad=rightPad+btnSz+4
		Lib:AddTooltip(pinBtn,"Pin (stay visible when hub is hidden)")
	end
	local resetBtn
	if cfg.Resettable then
		resetBtn=New("TextButton",{Name="ResetBtn",Size=UDim2.fromOffset(btnSz,btnSz),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-rightPad,0.5,0),Text="",BackgroundTransparency=0,ZIndex=2,Theme={BackgroundColor3="Field"},Parent=head})
		Corner(resetBtn,5)
		Lib.Icon("rotate-ccw",math.max(11,btnSz-10),"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=3,Parent=resetBtn},"R")
		resetBtn.MouseEnter:Connect(function ()resetBtn.BackgroundColor3=Lib.Theme.FieldHover end)
		resetBtn.MouseLeave:Connect(function ()resetBtn.BackgroundColor3=Lib.Theme.Field end)
		resetBtn.Activated:Connect(function ()if cfg.OnReset then Safe(cfg.OnReset,modal)end end)
		modal.ResetBtn=resetBtn rightPad=rightPad+btnSz+4
		if cfg.ResetTooltip then Lib:AddTooltip(resetBtn,cfg.ResetTooltip)end
	end
	local headLeft=New("Frame",{Name="HeadLeft",Size=UDim2.new(1,-(rightPad+16),1,0),Position=UDim2.fromOffset(10,0),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=2,Parent=head})
	New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,10),SortOrder=Enum.SortOrder.LayoutOrder,Parent=headLeft})
	local titleLbl=New("TextLabel",{LayoutOrder=1,BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),Text=cfg.Title,Font=Lib.FontBold,TextSize=cfg.TitleSize,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="Text"},Parent=headLeft})
	modal.TitleLabel=titleLbl
	local statusWrap=New("Frame",{Name="StatusWrap",LayoutOrder=2,BackgroundTransparency=1,Size=UDim2.fromOffset(0,hh),AutomaticSize=Enum.AutomaticSize.X,Visible=false,Parent=headLeft})
	New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder,Parent=statusWrap})
	local statusDot=New("Frame",{Name="Dot",LayoutOrder=1,Size=UDim2.fromOffset(7,7),BorderSizePixel=0,BackgroundColor3=Lib.Theme.Dim,Parent=statusWrap})
	Corner(statusDot,4)
	local statusLbl=New("TextLabel",{Name="Text",LayoutOrder=2,BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),Text="",Font=Lib.Font,TextSize=10,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=statusWrap})
	modal.StatusDot=statusDot modal.StatusLabel=statusLbl
	local statusPulsing=false
	local statusPulseConn=nil
	local function ensureStatusPulse()
		if statusPulseConn then return end
		statusPulseConn=RunService.RenderStepped:Connect(function ()
			if not statusDot or not statusDot.Parent then
				if statusPulseConn then statusPulseConn:Disconnect()statusPulseConn=nil end
				return
			end
			if statusPulsing then
				local a=0.5+0.5*math.sin(os.clock()*4.2)
				statusDot.BackgroundTransparency=a*0.58
			else
				statusDot.BackgroundTransparency=0
			end
		end)
	end
	function modal:SetStatus(text,color,pulse,textColor)
		local s=tostring(text or "")
		if s==""then statusWrap.Visible=false statusPulsing=false return end
		statusWrap.Visible=true
		statusLbl.Text=s
		statusDot.BackgroundColor3=color or Lib.Theme.Dim
		if textColor then statusLbl.TextColor3=textColor
		elseif pulse then statusLbl.TextColor3=Lib.Theme.Text
		else statusLbl.TextColor3=Lib.Theme.SubText end
		statusPulsing=(pulse==true)
		if statusPulsing then ensureStatusPulse()else statusDot.BackgroundTransparency=0 end
	end
	local body=New("Frame",{Name="Body",Size=UDim2.new(1,0,1,-hh),Position=UDim2.fromOffset(0,hh),BackgroundTransparency=1,ClipsDescendants=true,Parent=root})
	modal.Body=body
	local modalButtons={} local modalTabs={} local modalDropdowns={} local modalScrollTitles={}
	function modal:AddHeaderButton(opts)
		opts=Merge({Name="HdrBtn",Text="",Icon=nil,IconSize=11,Width=nil,TextSize=10,Tooltip=nil,Variant="default"},opts)
		local bw=opts.Width or (opts.Text~=""and 60 or btnSz)
		local api=self:AddButton(head,{Name=opts.Name,Text=opts.Text,Icon=opts.Icon,IconSize=opts.IconSize,Size=UDim2.fromOffset(bw,btnSz),Variant=opts.Variant,TextSize=opts.TextSize,Radius=5,Tooltip=opts.Tooltip,Callback=opts.Callback})
		api.Button.AnchorPoint=Vector2.new(1,0.5)
		api.Button.Position=UDim2.new(1,-rightPad,0.5,0)
		api.Button.ZIndex=3
		rightPad=rightPad+bw+4
		headLeft.Size=UDim2.new(1,-(rightPad+16),1,0)
		return api
	end
	function modal:RefreshTheme()
		local p=self.Pinned==true
		if pinBtn then
			pinBtn.BackgroundColor3=p and Lib.Theme.Accent or Lib.Theme.Field
			if pinIcon then
				if pinIcon:IsA("ImageLabel")then pinIcon.ImageColor3=p and Lib.Theme.OnAccent or Lib.Theme.SubText
				elseif pinIcon:IsA("TextLabel")then pinIcon.TextColor3=p and Lib.Theme.OnAccent or Lib.Theme.SubText end
			end
		end
		stroke.Color=p and Lib.Theme.Accent or Lib.Theme.Stroke
		for i=#modalButtons,1,-1 do
			local b=modalButtons[i]
			if not b.Button or not b.Button.Parent then table.remove(modalButtons,i)
			else b:RefreshTheme()end
		end
		for i=#modalTabs,1,-1 do
			local t=modalTabs[i]
			if not t.Rail or not t.Rail.Parent then table.remove(modalTabs,i)
			else t:RefreshTheme()end
		end
		for i=#modalDropdowns,1,-1 do
			local d=modalDropdowns[i]
			if not d.Button or not d.Button.Parent then table.remove(modalDropdowns,i)
			else d:RefreshTheme()end
		end
		for i=#modalScrollTitles,1,-1 do
			local lbl=modalScrollTitles[i]
			if not lbl or not lbl.Parent then table.remove(modalScrollTitles,i)
			else lbl.TextColor3=Lib.Theme.SubText end
		end
	end
	function modal:SetPinned(v)
		self.Pinned=(v==true)self:RefreshTheme()
		if cfg.OnPinChanged then Safe(cfg.OnPinChanged,self.Pinned,self)end
	end
	function modal:IsPinned()return self.Pinned==true end
	function modal:SetTitle(t)titleLbl.Text=tostring(t or "")end
	function modal:SetSize(sz)root.Size=sz end
	function modal:ResetPosition(animate)
		local st=_ActiveSmoothDrags[root]
		if st then
			if st.conn then pcall(function ()st.conn:Disconnect()end)end
			if st.mc then pcall(function ()st.mc:Disconnect()end)end
			if st.ec then pcall(function ()st.ec:Disconnect()end)end
			_ActiveSmoothDrags[root]=nil
		end
		root.AnchorPoint=self.DefaultAnchor
		if animate~=false then
			TweenService:Create(root,TweenInfo.new(0.24,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=self.DefaultPos}):Play()
		else
			root.Position=self.DefaultPos
		end
	end
	-- Native themed, animated modal components (reusable across all Lib:CreateModal windows)
	local function ResolveModalVariant(v)
		local T=Lib.Theme
		-- Dusk-inspired restrained tint for primary/danger (calm dark tinted surface + crisp colored text & border)
		if v=="primary"then return T.Bg:Lerp(T.Good,0.16),T.Good,true,T.Good
		elseif v=="danger"then return T.Bg:Lerp(T.Bad,0.16),T.Bad,true,T.Bad
		elseif v=="accent"then return T.Accent,T.OnAccent,false,nil
		elseif v=="warn"then return T.Bg:Lerp(T.Warn,0.16),T.Warn,true,T.Warn
		elseif v=="info"then return T.Bg:Lerp(T.Accent,0.22),T.Accent:Lerp(Color3.new(1,1,1),0.25),true,T.Accent
		elseif v=="ghost"then return T.Field,T.SubText,false,nil
		end
		return T.Field,T.Text,true,nil
	end
	local function VariantKey(v)
		if v=="primary"then return "Good","OnAccent"
		elseif v=="danger"then return "Bad","OnAccent"
		elseif v=="accent"then return "Accent","OnAccent"
		elseif v=="warn"then return "Warn","OnAccent"
		elseif v=="info"then return "Accent","OnAccent"
		elseif v=="ghost"then return "Field","SubText"
		end
		return "Field","Text"
	end
	local function TintIcon(iconInst,col,dur)
		if not iconInst then return end
		if iconInst:IsA("ImageLabel")then Tween(iconInst,{ImageColor3=col},dur or 0.12)
		elseif iconInst:IsA("TextLabel")then Tween(iconInst,{TextColor3=col},dur or 0.12)end
		local sub=iconInst:FindFirstChildOfClass("TextLabel")
		if sub then Tween(sub,{TextColor3=col},dur or 0.12)end
	end

	-- Shared in-modal animated dropdown overlay (avoids overflow clipping inside modal body)
	local activePickerClose=nil
	function modal:ClosePicker()
		if activePickerClose then local fn=activePickerClose activePickerClose=nil fn()end
	end
	local pickerShade=New("TextButton",{Name="ModalPickerShade",Text="",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=40,Visible=false,Parent=body})
	local pickerFrame=New("Frame",{Name="ModalPickerFrame",ZIndex=41,ClipsDescendants=true,BackgroundTransparency=0,Theme={BackgroundColor3="Bg"},Parent=pickerShade})
	Corner(pickerFrame,6)local pickerStroke=Stroke(pickerFrame,"Stroke",1,0.15)
	self:_Glass(pickerFrame,0.8)AddShadow(pickerFrame,6)
	local pickerScroll=New("ScrollingFrame",{Name="List",ZIndex=42,BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(4,4),Size=UDim2.new(1,-8,1,-8),ScrollBarThickness=3,CanvasSize=UDim2.fromOffset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,Theme={ScrollBarImageColor3="Dim"},Parent=pickerFrame})
	New("UIListLayout",{Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder,Parent=pickerScroll})
	pickerShade.Activated:Connect(function ()modal:ClosePicker()end)
	local function ShowModalPicker(anchorBtn,options,selectedVal,onSelect,onCloseCb,menuWidth,holdInput)
		modal:ClosePicker()
		for _,c in ipairs(pickerScroll:GetChildren())do if c:IsA("TextButton")then c:Destroy()end end
		if not options or #options==0 then return end
		local aSz=anchorBtn.AbsoluteSize
		local pw=menuWidth or aSz.X
		local rowH=22
		local txtSz=(pw<120)and 10 or 11
		local optButtons={} local selIdx=nil
		for i,opt in ipairs(options)do
			local lbl=type(opt)=="table"and tostring(opt.label or opt.value)or tostring(opt)
			local val=nil if type(opt)=="table"then val=opt.value else val=opt end
			local optIcon=type(opt)=="table"and opt.icon or nil
			local optIconCol=type(opt)=="table"and opt.iconColor or nil
			local isSel=(selectedVal~=nil and val==selectedVal)
			if isSel then selIdx=i end
			local b=New("TextButton",{Name="Opt"..i,LayoutOrder=i,Size=UDim2.new(1,-4,0,rowH),Text="",AutoButtonColor=false,ZIndex=43,BackgroundTransparency=isSel and 0.15 or 1,Theme={BackgroundColor3=isSel and "Accent"or "Field"},Parent=pickerScroll})
			Corner(b,4)
			local xOff=6
			if optIcon and Lib.Icon then
				Lib.Icon(optIcon,12,isSel and "OnAccent"or (optIconCol or "Warn"),{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,6,0.5,0),ZIndex=44,Parent=b},"")
				xOff=22
			end
			local t=New("TextLabel",{Text=lbl,RichText=true,Font=isSel and Lib.FontBold or Lib.Font,TextSize=txtSz,Size=UDim2.new(1,-(xOff+6),1,0),Position=UDim2.fromOffset(xOff,0),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=44,Theme={TextColor3=isSel and "OnAccent"or "Text"},Parent=b})
			b.MouseEnter:Connect(function ()if not isSel then Tween(b,{BackgroundTransparency=0.2},0.08)end end)
			b.MouseLeave:Connect(function ()if not isSel then Tween(b,{BackgroundTransparency=1},0.08)end end)
			b.Activated:Connect(function ()
				modal:ClosePicker()
				Safe(onSelect,opt)
			end)
			table.insert(optButtons,{btn=b,opt=opt,isSel=isSel})
		end
		local sc=root:FindFirstChildOfClass("UIScale")
		local scVal=(sc and sc.Scale>0)and sc.Scale or 1
		local bAbs=body.AbsolutePosition local aAbs=anchorBtn.AbsolutePosition
		local bSz=body.AbsoluteSize/scVal
		local aSzU=aSz/scVal
		pw=Clamp(pw,math.min(aSzU.X,bSz.X-8),math.max(40,bSz.X-8))
		local targetH=math.min(#options*(rowH+2)+8,184)
		local px=Clamp((aAbs.X-bAbs.X)/scVal,4,math.max(4,bSz.X-pw-4))
		local py=((aAbs.Y-bAbs.Y)/scVal)+aSzU.Y+3
		if py+targetH>bSz.Y-4 then py=math.max(4,((aAbs.Y-bAbs.Y)/scVal)-targetH-3)end
		pickerFrame.Position=UDim2.fromOffset(px,py)
		pickerFrame.Size=UDim2.fromOffset(pw,0)
		pickerShade.Visible=true
		TweenService:Create(pickerFrame,TweenInfo.new(AnimDur(0.15),Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(pw,targetH)}):Play()
		if selIdx and selIdx>4 then
			task.defer(function ()
				if pickerScroll and pickerScroll.Parent then
					local wantY=math.max(0,(selIdx-3)*(rowH+2))
					pickerScroll.CanvasPosition=Vector2.new(0,wantY)
				end
			end)
		end
		-- Dusk-style "hold & slide to pick" (drag straight from trigger button onto an option and release)
		local mc,ec
		if holdInput then
			local lastHov=nil
			local isTouch=holdInput.UserInputType==Enum.UserInputType.Touch
			local function FindAt(pos)
				for _,entry in ipairs(optButtons)do
					local p,s=entry.btn.AbsolutePosition,entry.btn.AbsoluteSize
					if pos.X>=p.X and pos.X<=p.X+s.X and pos.Y>=p.Y and pos.Y<=p.Y+s.Y then
						return entry
					end
				end
				return nil
			end
			mc=UIS.InputChanged:Connect(function (i)
				if isTouch then if i~=holdInput then return end elseif i.UserInputType~=Enum.UserInputType.MouseMovement then return end
				local cur=FindAt(Lib.Pointer(i))
				if cur~=lastHov then
					if lastHov and not lastHov.isSel and lastHov.btn.Parent then Tween(lastHov.btn,{BackgroundTransparency=1},0.06)end
					lastHov=cur
					if lastHov and not lastHov.isSel and lastHov.btn.Parent then Tween(lastHov.btn,{BackgroundTransparency=0.2},0.06)end
				end
			end)
			ec=UIS.InputEnded:Connect(function (i)
				local fin=isTouch and (i==holdInput)or (not isTouch and i.UserInputType==Enum.UserInputType.MouseButton1)
				if fin then
					if mc then mc:Disconnect()mc=nil end
					if ec then ec:Disconnect()ec=nil end
					local chosen=lastHov
					if chosen then
						modal:ClosePicker()
						Safe(onSelect,chosen.opt)
					end
				end
			end)
		end
		activePickerClose=function ()
			if mc then mc:Disconnect()mc=nil end
			if ec then ec:Disconnect()ec=nil end
			pickerShade.Visible=false
			if onCloseCb then Safe(onCloseCb)end
		end
	end

	function modal:AddCard(parent,opts)
		opts=Merge({Name="Card",Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,0,100),Tone="Card",Radius=8,Border=true,Glass=0},opts)
		local f=New("Frame",{Name=opts.Name,Position=opts.Position,Size=opts.Size,BackgroundTransparency=0,Theme={BackgroundColor3=opts.Tone},Parent=parent or body})
		Corner(f,opts.Radius)
		local st=opts.Border and Stroke(f,"Stroke",1,opts.StrokeTransparency or 0.25)or nil
		if opts.Glass and opts.Glass>0 then self:_Glass(f,opts.Glass)end
		return f,st
	end

	function modal:AddMicroLabel(parent,text,opts)
		opts=Merge({Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,0,12),Align=LEFT,Upper=true,RichText=false},opts)
		local s=tostring(text or "")if opts.Upper then s=s:upper()end
		return New("TextLabel",{BackgroundTransparency=1,Position=opts.Position,Size=opts.Size,Text=s,RichText=opts.RichText,Font=Lib.FontBold,TextSize=9,TextXAlignment=opts.Align or LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="Dim"},Parent=parent or body})
	end

	function modal:AddButton(parent,opts)
		opts=Merge({Name="Btn",Text="",Position=UDim2.fromOffset(0,0),Size=UDim2.fromOffset(72,26),Variant="default",Icon=nil,IconSize=11,Radius=5,TextSize=11,Font=Lib.FontBold,Tooltip=nil,Border=nil},opts)
		local bg,tc,defBorder,borderCol=ResolveModalVariant(opts.Variant)
		local useBorder=opts.Border~=nil and opts.Border or defBorder
		local b=New("TextButton",{Name=opts.Name,Position=opts.Position,Size=opts.Size,Text=opts.Text,Font=opts.Font,TextSize=opts.TextSize,TextTruncate=Enum.TextTruncate.AtEnd,AutoButtonColor=false,BackgroundColor3=bg,TextColor3=tc,BackgroundTransparency=0,Parent=parent or body})
		Corner(b,opts.Radius)
		local st=useBorder and Stroke(b,"Stroke",1,borderCol and 0.45 or 0.3)or nil
		if st and borderCol then st.Color=borderCol end
		local iconObj=nil
		local textLbl=nil
		local scale=New("UIScale",{Scale=1,Parent=b})
		if opts.Icon then
			local _,fgKey=VariantKey(opts.Variant)
			if opts.Text==""then
				iconObj=Lib.Icon(opts.Icon,opts.IconSize,fgKey,{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Parent=b},"")
			else
				b.Text=""
				local content=New("Frame",{Name="Content",Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ClipsDescendants=true,Parent=b})
				New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder,Parent=content})
				iconObj=Lib.Icon(opts.Icon,opts.IconSize,fgKey,{LayoutOrder=1,Parent=content},"")
				textLbl=New("TextLabel",{Name="Label",LayoutOrder=2,BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.fromOffset(0,opts.TextSize+3),Text=opts.Text,Font=opts.Font,TextSize=opts.TextSize,TextColor3=tc,TextTruncate=Enum.TextTruncate.AtEnd,Parent=content})
			end
			if iconObj then TintIcon(iconObj,tc,0)end
		end
		local curBg=bg local curTc=tc local curBdr=borderCol local hovered=false
		local function ApplyVisual(d)
			local targetBg=hovered and curBg:Lerp(Color3.new(1,1,1),0.09)or curBg
			Tween(b,{BackgroundColor3=targetBg,TextColor3=curTc},d or 0.10)
			if textLbl then Tween(textLbl,{TextColor3=curTc},d or 0.10)end
			if iconObj then TintIcon(iconObj,curTc,d or 0.10)end
			if st then Tween(st,{Color=curBdr and (hovered and curBdr:Lerp(Color3.new(1,1,1),0.2)or curBdr)or (hovered and Lib.Theme.Accent or Lib.Theme.Stroke),Transparency=curBdr and (hovered and 0.15 or 0.45)or 0.3},d or 0.12)end
		end
		b.MouseEnter:Connect(function ()hovered=true ApplyVisual(0.09)end)
		b.MouseLeave:Connect(function ()hovered=false ApplyVisual(0.11)end)
		b.InputBegan:Connect(function (i)
			if i.UserInputType==Enum.UserInputType.MouseButton1 then
				TweenService:Create(scale,TweenInfo.new(0.06,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=0.96}):Play()
			end
		end)
		b.InputEnded:Connect(function (i)
			if i.UserInputType==Enum.UserInputType.MouseButton1 then
				TweenService:Create(scale,TweenInfo.new(0.12,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
			end
		end)
		if opts.Callback then b.Activated:Connect(function ()Safe(opts.Callback)end)end
		AttachRipple(b,(opts.Variant=="primary"or opts.Variant=="danger"or opts.Variant=="accent"or opts.Variant=="info"or opts.Variant=="warn")and "OnAccent"or "Text")
		if opts.Tooltip then Lib:AddTooltip(b,opts.Tooltip)end
		local api={Button=b,Stroke=st,Icon=iconObj,Variant=opts.Variant}
		function api:SetText(t)if textLbl then textLbl.Text=tostring(t or "")else b.Text=tostring(t or "")end end
		function api:SetVariant(v)
			self.Variant=v local nbg,ntc,_,nbdr=ResolveModalVariant(v)
			curBg=nbg curTc=ntc curBdr=nbdr ApplyVisual(0.14)
		end
		function api:SetColors(nbg,ntc)curBg=nbg curTc=ntc or curTc ApplyVisual(0.14)end
		function api:RefreshTheme()local nbg,ntc,_,nbdr=ResolveModalVariant(self.Variant)curBg=nbg curTc=ntc curBdr=nbdr ApplyVisual(0)end
		table.insert(modalButtons,api)
		return api
	end

	function modal:AddDropdown(parent,opts)
		opts=Merge({Name="Dropdown",Position=UDim2.fromOffset(0,0),Size=UDim2.fromOffset(120,26),Values={},Value=nil,Placeholder="Select...",Radius=5,TextSize=11,Tooltip=nil},opts)
		local b=New("TextButton",{Name=opts.Name,Position=opts.Position,Size=opts.Size,Text="",AutoButtonColor=false,BackgroundTransparency=0,Theme={BackgroundColor3="Field"},Parent=parent or body})
		Corner(b,opts.Radius)local st=Stroke(b,"Stroke",1,0.28)
		local leadIcon=nil local curIconName=nil
		local lbl=New("TextLabel",{Size=UDim2.new(1,-28,1,0),Position=UDim2.fromOffset(8,0),Text=tostring(opts.Value or opts.Placeholder),RichText=(opts.RichText~=false),Font=Lib.Font,TextSize=opts.TextSize,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3=opts.Value and "Text"or "Dim"},Parent=b})
		local chev=Lib.Icon("chevron-down",13,"Dim",{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-6,0.5,0),Parent=b},"v")
		local values=opts.Values or {} local curVal=opts.Value local isOpen=false
		local api={Button=b,Label=lbl,Value=curVal,Values=values}
		local function ApplyLeadIcon(iconName,iconColor)
			if not iconName or iconName==""then
				if leadIcon then leadIcon:Destroy()leadIcon=nil end
				curIconName=nil
				lbl.Position=UDim2.fromOffset(8,0)
				lbl.Size=UDim2.new(1,-28,1,0)
				return
			end
			if curIconName~=iconName or not leadIcon or not leadIcon.Parent then
				if leadIcon then leadIcon:Destroy()leadIcon=nil end
				curIconName=iconName
				leadIcon=Lib.Icon(iconName,12,iconColor or "Warn",{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,7,0.5,0),Parent=b},"")
			elseif iconColor and Lib.Theme[iconColor]then
				Tint(leadIcon,Lib.Theme[iconColor],0.05)
			end
			lbl.Position=UDim2.fromOffset(23,0)
			lbl.Size=UDim2.new(1,-43,1,0)
		end
		local function SetChev(open)
			isOpen=open
			TweenService:Create(chev,TweenInfo.new(0.16,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Rotation=open and 180 or 0}):Play()
			Tween(st,{Color=open and Lib.Theme.Accent or Lib.Theme.Stroke},0.12)
			Tween(b,{BackgroundColor3=open and Lib.Theme.FieldHover or Lib.Theme.Field},0.10)
		end
		b.MouseEnter:Connect(function ()if not isOpen then Tween(b,{BackgroundColor3=Lib.Theme.FieldHover},0.09)end end)
		b.MouseLeave:Connect(function ()if not isOpen then Tween(b,{BackgroundColor3=Lib.Theme.Field},0.10)end end)
		function api:SetValues(vals)self.Values=vals or {}values=self.Values end
		function api:SetValue(v,displayText,iconName,iconColor)
			curVal=v self.Value=v
			lbl.Text=tostring(displayText or v or opts.Placeholder)
			lbl.TextColor3=(v~=nil or displayText~=nil)and Lib.Theme.Text or Lib.Theme.Dim
			if iconName~=nil or curIconName~=nil then ApplyLeadIcon(iconName,iconColor)end
		end
		function api:GetValue()return curVal end
		function api:RefreshTheme()
			b.BackgroundColor3=isOpen and Lib.Theme.FieldHover or Lib.Theme.Field
			st.Color=isOpen and Lib.Theme.Accent or Lib.Theme.Stroke
			lbl.TextColor3=(curVal~=nil or lbl.Text~=opts.Placeholder)and Lib.Theme.Text or Lib.Theme.Dim
		end
		table.insert(modalDropdowns,api)
		local openedByPress=false
		local function OpenDD(holdInput)
			local list=type(opts.GetOptions)=="function"and opts.GetOptions()or values
			SetChev(true)
			ShowModalPicker(b,list,curVal,function (opt)
				local v,d=nil,nil if type(opt)=="table"then v=opt.value d=opt.label or opt.value else v=opt d=opt end
				local ic=type(opt)=="table"and opt.icon or nil
				local icCol=type(opt)=="table"and opt.iconColor or nil
				api:SetValue(v,d,ic,icCol)
				if opts.Callback then Safe(opts.Callback,v,opt)end
			end,function ()SetChev(false)end,opts.MenuWidth,holdInput)
		end
		b.InputBegan:Connect(function (input)
			if not IsPress(input)then return end
			if isOpen then openedByPress=false modal:ClosePicker()return end
			openedByPress=true
			OpenDD(input)
		end)
		b.Activated:Connect(function ()
			if openedByPress then openedByPress=false return end
			if isOpen then modal:ClosePicker()return end
			OpenDD(nil)
		end)
		if opts.Tooltip then Lib:AddTooltip(b,opts.Tooltip)end
		return api
	end

	function modal:AddInput(parent,opts)
		opts=Merge({Name="Input",Position=UDim2.fromOffset(0,0),Size=UDim2.fromOffset(64,26),Text="0",Placeholder="",Numeric=false,Radius=5,TextSize=11},opts)
		local tb=New("TextBox",{Name=opts.Name,Position=opts.Position,Size=opts.Size,Text=tostring(opts.Text or ""),PlaceholderText=opts.Placeholder,Font=Lib.Font,TextSize=opts.TextSize,ClearTextOnFocus=false,BackgroundTransparency=0,Theme={BackgroundColor3="Bg",TextColor3="Text",PlaceholderColor3="Dim"},Parent=parent or body})
		Corner(tb,opts.Radius)local st=Stroke(tb,"Stroke",1,0.28)
		tb.Focused:Connect(function ()Tween(st,{Color=Lib.Theme.Accent},0.12)end)
		tb.FocusLost:Connect(function (enter)
			Tween(st,{Color=Lib.Theme.Stroke},0.14)
			local val=tb.Text
			if opts.Numeric then
				val=tostring(math.max(0,math.floor(tonumber(val)or 0)))
				tb.Text=val
			end
			if opts.Callback then Safe(opts.Callback,val,enter)end
		end)
		local api={Box=tb}
		function api:GetValue()return tb.Text end
		function api:SetValue(v)if not tb:IsFocused()then tb.Text=tostring(v or "")end end
		function api:IsFocused()return tb:IsFocused()end
		return api
	end

	-- Native animated pill badge (RichText + optional Lucide icon)
	function modal:AddBadge(parent,opts)
		opts=Merge({Name="Badge",Text="",Icon=nil,IconSize=10,TextSize=10,Color=nil,TextColor=nil,LayoutOrder=0,Radius=4,FillAlpha=0.80,StrokeAlpha=0.38,RichText=true,Bold=false},opts)
		local col=opts.Color or Lib.Theme.Stroke
		local tc=opts.TextColor or Lib.Theme.SubText
		local f=New("Frame",{Name=opts.Name,LayoutOrder=opts.LayoutOrder,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,0,19),BackgroundColor3=col,BackgroundTransparency=opts.FillAlpha,Parent=parent or body})
		Corner(f,opts.Radius)
		local st=Stroke(f,"Stroke",1,opts.StrokeAlpha)st.Color=col
		Pad(f,6,0,6,0)
		New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder,Parent=f})
		local ico=nil
		if opts.Icon and Lib.Icon then
			ico=Lib.Icon(opts.Icon,opts.IconSize,nil,{LayoutOrder=1,Parent=f},"")
			if ico then TintIcon(ico,tc,0)end
		end
		local tl=New("TextLabel",{Name="Label",LayoutOrder=2,BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),Text=tostring(opts.Text or ""),RichText=opts.RichText,Font=opts.Bold and Lib.FontBold or Lib.Font,TextSize=opts.TextSize,TextColor3=tc,TextXAlignment=LEFT,Parent=f})
		local api={Frame=f,Label=tl,Icon=ico,Stroke=st}
		function api:Update(text,newCol,newTc,fillA,strokeA)
			tl.Text=tostring(text or "")
			if newCol then Tween(f,{BackgroundColor3=newCol,BackgroundTransparency=fillA or opts.FillAlpha},0.16)Tween(st,{Color=newCol,Transparency=strokeA or opts.StrokeAlpha},0.16)end
			if newTc then Tween(tl,{TextColor3=newTc},0.16)if ico then TintIcon(ico,newTc,0.16)end end
		end
		return api
	end

	-- Native animated horizontal progress bar
	function modal:AddProgressBar(parent,opts)
		opts=Merge({Name="ProgressBar",Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,0,3),Progress=0,Color=nil,TrackColor=nil},opts)
		local bg=New("Frame",{Name=opts.Name,Position=opts.Position,Size=opts.Size,BackgroundColor3=opts.TrackColor or Lib.Theme.Field,BorderSizePixel=0,Parent=parent or body})
		Corner(bg,2)
		local pct=Clamp(tonumber(opts.Progress)or 0,0,1)
		local fill=New("Frame",{Name="Fill",Size=UDim2.new(pct,0,1,0),BackgroundColor3=opts.Color or Lib.Theme.Accent,BorderSizePixel=0,Parent=bg})
		Corner(fill,2)
		local api={Track=bg,Fill=fill}
		function api:SetProgress(p,newColor,instant)
			local np=Clamp(tonumber(p)or 0,0,1)
			local props={Size=UDim2.new(np,0,1,0)}
			if newColor then props.BackgroundColor3=newColor end
			if instant then fill.Size=props.Size if newColor then fill.BackgroundColor3=newColor end
			else Tween(fill,props,0.28,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end
		end
		return api
	end

	-- Native horizontal multi-select chip bar with smooth scale/color animations
	function modal:AddChipBar(parent,opts)
		opts=Merge({Name="ChipBar",Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,0,24),Padding=5},opts)
		local sf=New("ScrollingFrame",{Name=opts.Name,Position=opts.Position,Size=opts.Size,BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new(),ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,Parent=parent or body})
		New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,opts.Padding),VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=sf})
		local chips={}
		local api={Frame=sf}
		function api:SetItems(items,selectedMap,accentColor)
			for _,c in ipairs(chips)do c:Destroy()end
			table.clear(chips)
			local acc=accentColor or Lib.Theme.Accent
			for i,it in ipairs(items or {})do
				local key=type(it)=="table"and it.key or tostring(it)
				local label=type(it)=="table"and (it.label or key)or key
				local isSel=(selectedMap and selectedMap[key]==true)or false
				local b=New("TextButton",{Name="Chip_"..key,LayoutOrder=i,AutoButtonColor=false,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,0,22),Text="",BackgroundColor3=isSel and acc or Lib.Theme.Field,BackgroundTransparency=isSel and 0.14 or 0.08,Parent=sf})
				Corner(b,5)
				local st=Stroke(b,"Stroke",1,isSel and 0.15 or 0.45)st.Color=isSel and acc or Lib.Theme.Stroke
				local sc=New("UIScale",{Scale=1,Parent=b})
				Pad(b,isSel and 6 or 9,0,9,0)
				New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder,Parent=b})
				if isSel and Lib.Icon then
					local ck=Lib.Icon("check",10,nil,{LayoutOrder=1,Parent=b},"")
					if ck then TintIcon(ck,Lib.Theme.OnAccent,0)end
				end
				local tl=New("TextLabel",{LayoutOrder=2,BackgroundTransparency=1,AutomaticSize=Enum.AutomaticSize.X,Size=UDim2.new(0,0,1,0),Text=tostring(label),Font=isSel and Lib.FontBold or Lib.Font,TextSize=10,TextColor3=isSel and Lib.Theme.OnAccent or Lib.Theme.SubText,Parent=b})
				b.MouseEnter:Connect(function ()
					if not isSel then
						Tween(b,{BackgroundColor3=Lib.Theme.FieldHover},0.10)
						Tween(tl,{TextColor3=Lib.Theme.Text},0.10)
						Tween(st,{Color=acc,Transparency=0.35},0.12)
					end
				end)
				b.MouseLeave:Connect(function ()
					if not isSel then
						Tween(b,{BackgroundColor3=Lib.Theme.Field},0.12)
						Tween(tl,{TextColor3=Lib.Theme.SubText},0.12)
						Tween(st,{Color=Lib.Theme.Stroke,Transparency=0.45},0.14)
					end
				end)
				b.InputBegan:Connect(function (inp)
					if inp.UserInputType==Enum.UserInputType.MouseButton1 then
						TweenService:Create(sc,TweenInfo.new(0.06,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=0.93}):Play()
					end
				end)
				b.InputEnded:Connect(function (inp)
					if inp.UserInputType==Enum.UserInputType.MouseButton1 then
						TweenService:Create(sc,TweenInfo.new(0.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
					end
				end)
				b.Activated:Connect(function ()
					if opts.OnToggle then Safe(opts.OnToggle,key,not isSel)end
				end)
				table.insert(chips,b)
			end
		end
		return api
	end

	-- Native horizontal target dropdown strip (every mode gets a labeled RichText dropdown matching real game symbols!)
	function modal:AddTargetStrip(parent,opts)
		opts=Merge({Name="TargetStrip",Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,0,26),Padding=6},opts)
		local sf=New("ScrollingFrame",{Name=opts.Name,Position=opts.Position,Size=opts.Size,BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new(),ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,Parent=parent or body})
		New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,opts.Padding),VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=sf})
		local items={}
		local api={Frame=sf}
		function api:SetTargets(list,accentColor)
			for _,f in ipairs(items)do f:Destroy()end
			table.clear(items)
			local acc=accentColor or Lib.Theme.Accent
			for i,entry in ipairs(list or {})do
				local ddW=entry.menuWidth or 168
				local lblW=math.clamp(#tostring(entry.label or "")*6+10,42,74)
				local boxW=entry.width or (lblW+94)
				local wrap=New("Frame",{Name="Tgt_"..tostring(entry.key),LayoutOrder=i,Size=UDim2.fromOffset(boxW,24),BackgroundTransparency=0.06,Theme={BackgroundColor3="Surface"},Parent=sf})
				Corner(wrap,5)local st=Stroke(wrap,"Stroke",1,0.45)
				local sc=New("UIScale",{Scale=0.92,Parent=wrap})
				TweenService:Create(sc,TweenInfo.new(0.18,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
				New("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(7,0),Size=UDim2.fromOffset(lblW-4,24),Text=tostring(entry.label or entry.key),Font=Lib.FontBold,TextSize=10,TextColor3=acc,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Parent=wrap})
				local dd=modal:AddDropdown(wrap,{
					Name="DD_"..tostring(entry.key),
					Position=UDim2.fromOffset(lblW,2),
					Size=UDim2.new(1,-(lblW+2),1,-4),
					Value=entry.value,
					Placeholder="Select...",
					RichText=true,
					TextSize=10,
					MenuWidth=ddW,
					GetOptions=entry.getOptions,
					Callback=function (v,opt)
						if entry.onChange then Safe(entry.onChange,v,opt)end
					end,
				})
				dd:SetValue(entry.value,entry.displayText)
				wrap.MouseEnter:Connect(function ()Tween(st,{Color=acc,Transparency=0.25},0.12)end)
				wrap.MouseLeave:Connect(function ()Tween(st,{Color=Lib.Theme.Stroke,Transparency=0.45},0.14)end)
				table.insert(items,wrap)
			end
		end
		return api
	end

	-- Native smooth drag-to-reorder order list (grip-vertical left handle, live sibling reflow tween, zero arrow buttons!)
	function modal:AddDragOrderList(parent,opts)
		opts=Merge({Name="DragOrderList",Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,1,0),Padding=5,EmptyTitle="No items",EmptySub=""},opts)
		local outer=New("Frame",{Name=opts.Name,Position=opts.Position,Size=opts.Size,BackgroundTransparency=0.05,Theme={BackgroundColor3="Bg"},Parent=parent or body})
		Corner(outer,7)Stroke(outer,"Stroke",1,0.45)
		local scroll=New("ScrollingFrame",{Name="Scroll",Size=UDim2.new(1,-4,1,-4),Position=UDim2.fromOffset(2,2),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageTransparency=0.55,CanvasSize=UDim2.new(),Theme={ScrollBarImageColor3="Stroke"},Parent=outer})
		local rows={} local dragging=nil local emptyWrap=nil
		local api={Frame=outer,Scroll=scroll,Rows=rows}

		local function ComputeY(idxList,overrideDrag)
			local y=4
			for pos,r in ipairs(idxList)do
				if overrideDrag and r==overrideDrag then
					-- drag row follows pointer
				else
					r._targetY=y
				end
				y=y+r._height+opts.Padding
			end
			return y+4
		end

		local function LayoutRows(ordered,instant,dragRow)
			local totalH=ComputeY(ordered,dragRow)
			scroll.CanvasSize=UDim2.fromOffset(0,totalH)
			for _,r in ipairs(ordered)do
				if r~=dragRow and r.Card and r.Card.Parent then
					local tgt=UDim2.fromOffset(4,r._targetY)
					if instant then r.Card.Position=tgt
					else Tween(r.Card,{Position=tgt},0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end
				end
			end
		end

		function api:IsDragging()return dragging~=nil end

		function api:SetItems(list)
			if dragging then return end
			for _,r in ipairs(rows)do if r.Card then r.Card:Destroy()end end
			table.clear(rows)
			if emptyWrap then emptyWrap:Destroy()emptyWrap=nil end
			if not list or #list==0 then
				scroll.CanvasSize=UDim2.fromOffset(0,110)
				emptyWrap=New("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,0,104),Parent=scroll})
				New("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(0,28),Size=UDim2.new(1,0,0,20),Font=Lib.FontBold,TextSize=13,Text=opts.EmptyTitle,Theme={TextColor3="SubText"},Parent=emptyWrap})
				New("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(0,50),Size=UDim2.new(1,0,0,18),Font=Lib.Font,TextSize=11,Text=opts.EmptySub,Theme={TextColor3="Dim"},Parent=emptyWrap})
				return
			end
			for i,item in ipairs(list)do
				local idx=i
				local rh=item.Height or 58
				local card=New("Frame",{Name="Row"..i,Size=UDim2.new(1,-10,0,rh),Position=UDim2.fromOffset(4,0),BackgroundTransparency=0,ZIndex=2,Theme={BackgroundColor3=(i%2==0)and "Surface"or "Card"},Parent=scroll})
				Corner(card,6)
				local st=Stroke(card,"Stroke",1,item.StrokeAlpha or 0.42)
				if item.StrokeColor then st.Color=item.StrokeColor end
				local sc=New("UIScale",{Scale=1,Parent=card})
				-- Subtle smooth hover highlight
				card.MouseEnter:Connect(function ()
					if not dragging then Tween(st,{Transparency=math.max(0.08,(item.StrokeAlpha or 0.42)-0.22)},0.12)end
				end)
				card.MouseLeave:Connect(function ()
					if not dragging then Tween(st,{Transparency=item.StrokeAlpha or 0.42},0.14)end
				end)
				-- Left drag handle (grip-vertical)
				local handle=New("TextButton",{Name="DragHandle",Text="",AutoButtonColor=false,BackgroundTransparency=1,Position=UDim2.fromOffset(0,0),Size=UDim2.new(0,22,1,0),ZIndex=4,Parent=card})
				local gIco=Lib.Icon and Lib.Icon("grip-vertical",13,"Dim",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=5,Parent=handle},"::")or nil
				handle.MouseEnter:Connect(function ()if gIco then TintIcon(gIco,item.Accent or Lib.Theme.Accent,0.10)end end)
				handle.MouseLeave:Connect(function ()if gIco and not dragging then TintIcon(gIco,Lib.Theme.Dim,0.12)end end)

				-- Column 1: # + dot + machine + sword (shifted right of drag handle)
				local col1X=24
				New("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(col1X,7),Size=UDim2.fromOffset(22,16),Font=Lib.FontBold,TextSize=11,TextXAlignment=LEFT,Text="#"..tostring(i),Theme={TextColor3="Dim"},Parent=card})
				local dot=New("Frame",{Position=UDim2.fromOffset(col1X+22,12),Size=UDim2.fromOffset(6,6),BorderSizePixel=0,BackgroundColor3=item.Accent or Lib.Theme.Accent,Parent=card})
				Corner(dot,3)
				New("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(col1X+32,7),Size=UDim2.fromOffset(112,16),Font=Lib.FontBold,TextSize=11,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Text=tostring(item.Title or ""),TextColor3=item.Accent or Lib.Theme.Text,Parent=card})
				local subX=col1X
				if item.TitleIcon and Lib.Icon then
					Lib.Icon(item.TitleIcon,11,item.TitleIconColor or "Warn",{Position=UDim2.fromOffset(col1X,28),Parent=card},"")
					subX=col1X+14
				end
				New("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(subX,25),Size=UDim2.fromOffset(156-subX+20,18),Font=Lib.Font,TextSize=10,RichText=true,TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Text=tostring(item.Subtitle or ""),TextColor3=item.SubtitleColor or Lib.Theme.SubText,Parent=card})

				-- Column 2: Animated step badges + progress bar
				local stepsX=178
				local stepsW=-(stepsX+148)
				local stepsWrap=New("Frame",{BackgroundTransparency=1,Position=UDim2.fromOffset(stepsX,6),Size=UDim2.new(1,stepsW,0,rh-18),ClipsDescendants=true,Parent=card})
				New("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Wraps=true,Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder,Parent=stepsWrap})
				for si,bd in ipairs(item.Badges or {})do
					modal:AddBadge(stepsWrap,{LayoutOrder=si,Text=bd.text,Icon=bd.icon,IconSize=9,TextSize=10,Color=bd.color,TextColor=bd.textColor,FillAlpha=bd.fillAlpha or 0.80,StrokeAlpha=bd.strokeAlpha or 0.35,Bold=bd.bold,RichText=true})
				end
				modal:AddProgressBar(card,{Position=UDim2.new(0,stepsX,1,-9),Size=UDim2.new(1,stepsW,0,3),Progress=item.Progress or 0,Color=item.ProgressColor or item.Accent or Lib.Theme.Accent})

				-- Column 3: Status label
				New("TextLabel",{BackgroundTransparency=1,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-92,0.5,0),Size=UDim2.fromOffset(48,20),Font=Lib.FontBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Center,Text=tostring(item.StatusText or ""),TextColor3=item.StatusColor or Lib.Theme.SubText,Parent=card})

				-- Column 4: Compact icon actions (NO up/down arrows!)
				local ay=math.floor((rh-22)/2)
				local ax=8
				local acts=item.Actions or {}
				for ai=#acts,1,-1 do
					local act=acts[ai]
					modal:AddButton(card,{Name=act.Name or ("Act"..ai),Text="",Position=UDim2.new(1,-(ax+22),0,ay),Size=UDim2.fromOffset(22,22),Variant=act.Variant or "default",Icon=act.Icon,IconSize=10,Tooltip=act.Tooltip,Callback=act.Callback})
					ax=ax+26
				end

				local rec={Card=card,Stroke=st,Scale=sc,Index=idx,_height=rh,_targetY=0}
				table.insert(rows,rec)

				-- Drag-to-reorder handling on left grip handle
				handle.InputBegan:Connect(function (inp)
					if not IsPress(inp)or dragging or #rows<=1 then return end
					dragging=rec
					local startMouseY=inp.Position.Y
					local startCardY=rec.Card.Position.Y.Offset
					local origOrder={}
					for _,rr in ipairs(rows)do table.insert(origOrder,rr)end
					local liveOrder={}
					for _,rr in ipairs(rows)do table.insert(liveOrder,rr)end
					local scF=(Lib.Scale and Lib.Scale>0)and Lib.Scale or 1
					rec.Card.ZIndex=20
					TweenService:Create(rec.Scale,TweenInfo.new(0.12,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.018}):Play()
					Tween(rec.Stroke,{Color=item.Accent or Lib.Theme.Accent,Transparency=0.05},0.10)
					if gIco then TintIcon(gIco,item.Accent or Lib.Theme.Accent,0.08)end

					local moveConn,endConn
					local function Finish()
						if moveConn then moveConn:Disconnect()moveConn=nil end
						if endConn then endConn:Disconnect()endConn=nil end
						local fromIdx=rec.Index
						local toIdx=table.find(liveOrder,rec)or fromIdx
						rec.Card.ZIndex=2
						TweenService:Create(rec.Scale,TweenInfo.new(0.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1}):Play()
						Tween(rec.Stroke,{Color=item.StrokeColor or Lib.Theme.Stroke,Transparency=item.StrokeAlpha or 0.42},0.16)
						if gIco then TintIcon(gIco,Lib.Theme.Dim,0.14)end
						dragging=nil
						rows=liveOrder
						LayoutRows(liveOrder,false,nil)
						if fromIdx~=toIdx and opts.OnReorder then
							Safe(opts.OnReorder,fromIdx,toIdx)
						end
					end
					moveConn=UIS.InputChanged:Connect(function (m)
						if m.UserInputType~=Enum.UserInputType.MouseMovement and m.UserInputType~=Enum.UserInputType.Touch then return end
						local dy=(m.Position.Y-startMouseY)/scF
						local newY=Clamp(startCardY+dy,0,math.max(0,scroll.CanvasSize.Y.Offset-rec._height))
						rec.Card.Position=UDim2.fromOffset(4,newY)
						-- Find new slot by comparing midY against live neighbors
						local midY=newY+rec._height*0.5
						local curPos=table.find(liveOrder,rec)or 1
						local targetPos=curPos
						for p,rr in ipairs(liveOrder)do
							if rr~=rec then
								local rMid=rr._targetY+rr._height*0.5
								if p<curPos and midY<rMid then targetPos=math.min(targetPos,p)
								elseif p>curPos and midY>rMid then targetPos=math.max(targetPos,p)end
							end
						end
						if targetPos~=curPos then
							table.remove(liveOrder,curPos)
							table.insert(liveOrder,targetPos,rec)
							LayoutRows(liveOrder,false,rec)
						end
					end)
					endConn=UIS.InputEnded:Connect(function (e)
						if e.UserInputType==Enum.UserInputType.MouseButton1 or e.UserInputType==Enum.UserInputType.Touch then
							Finish()
						end
					end)
				end)
			end
			LayoutRows(rows,true,nil)
		end
		return api
	end

	function modal:AddSegmentedTabs(parent,items,opts)
		opts=Merge({Name="Tabs",Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,0,30),Default=items[1]and items[1].Key or nil,Radius=7},opts)
		local rail=New("Frame",{Name=opts.Name,Position=opts.Position,Size=opts.Size,BackgroundTransparency=0,Theme={BackgroundColor3="Bg"},Parent=parent or body})
		Corner(rail,opts.Radius)Stroke(rail,"Stroke",1,0.4)
		local count=math.max(#items,1)
		local indicator=New("Frame",{Name="Indicator",ZIndex=1,Size=UDim2.new(1/count,-6,1,-6),Position=UDim2.new(0,3,0,3),BackgroundTransparency=0.05,Theme={BackgroundColor3="Accent"},Parent=rail})
		Corner(indicator,math.max(opts.Radius-2,3))
		local activeKey=opts.Default local btns={} local dots={} local dotPulse={} local metaMap={}
		local dotPulseConn=nil
		local function ensureTabDotPulse()
			if dotPulseConn then return end
			dotPulseConn=RunService.RenderStepped:Connect(function ()
				if not rail or not rail.Parent then
					if dotPulseConn then dotPulseConn:Disconnect()dotPulseConn=nil end
					return
				end
				local a=0.5+0.5*math.sin(os.clock()*4.2)
				for k,d in pairs(dots)do
					if d and d.Parent and d.Visible then
						d.BackgroundTransparency=dotPulse[k]and (a*0.58)or 0
					end
				end
			end)
		end
		for i,it in ipairs(items)do
			metaMap[it.Key]={idx=i,accent=it.Accent,label=it.Label}
			local b=New("TextButton",{Name=it.Key,ZIndex=2,Position=UDim2.new((i-1)/count,3,0,3),Size=UDim2.new(1/count,-6,1,-6),Text=it.Label,Font=Lib.FontBold,TextSize=11,AutoButtonColor=false,BackgroundTransparency=1,Theme={TextColor3="SubText"},Parent=rail})
			local d=New("Frame",{Name="Dot",ZIndex=3,AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0),Size=UDim2.fromOffset(6,6),BorderSizePixel=0,BackgroundColor3=Lib.Theme.Good,Visible=false,Parent=b})
			Corner(d,3)Stroke(d,"Bg",1,0.35)
			dots[it.Key]=d dotPulse[it.Key]=false
			b.Activated:Connect(function ()
				modal:ClosePicker()
				if activeKey~=it.Key then
					activeKey=it.Key
					TweenService:Create(indicator,TweenInfo.new(0.20,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new((i-1)/count,3,0,3),BackgroundColor3=it.Accent or Lib.Theme.Accent}):Play()
					for k,ob in pairs(btns)do
						local isA=(k==activeKey)
						Tween(ob,{TextColor3=isA and Lib.Theme.OnAccent or Lib.Theme.SubText},0.14)
					end
					if opts.OnChange then Safe(opts.OnChange,it.Key)end
				end
			end)
			b.MouseEnter:Connect(function ()if activeKey~=it.Key then Tween(b,{TextColor3=Lib.Theme.Text},0.10)end end)
			b.MouseLeave:Connect(function ()if activeKey~=it.Key then Tween(b,{TextColor3=Lib.Theme.SubText},0.10)end end)
			btns[it.Key]=b
		end
		local api={Rail=rail,Indicator=indicator,Buttons=btns,Dots=dots}
		function api:SetActive(key,silent)
			local m=metaMap[key]if not m then return end
			activeKey=key
			TweenService:Create(indicator,TweenInfo.new(silent and 0.01 or 0.20,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Position=UDim2.new((m.idx-1)/count,3,0,3),BackgroundColor3=m.accent or Lib.Theme.Accent}):Play()
			for k,ob in pairs(btns)do
				ob.TextColor3=(k==key)and Lib.Theme.OnAccent or Lib.Theme.SubText
			end
			if not silent and opts.OnChange then Safe(opts.OnChange,key)end
		end
		function api:SetTabText(key,text)if btns[key]then btns[key].Text=tostring(text or "")end end
		function api:SetTabDot(key,visible,color,pulse)
			local d=dots[key]if not d then return end
			d.Visible=(visible==true)
			if color then d.BackgroundColor3=color end
			dotPulse[key]=(visible==true and pulse==true)
			if dotPulse[key]then ensureTabDotPulse()else d.BackgroundTransparency=0 end
		end
		function api:GetActive()return activeKey end
		function api:RefreshTheme()
			local m=activeKey and metaMap[activeKey]
			indicator.BackgroundColor3=(m and m.accent)or Lib.Theme.Accent
			for k,ob in pairs(btns)do
				ob.TextColor3=(k==activeKey)and Lib.Theme.OnAccent or Lib.Theme.SubText
			end
		end
		if activeKey then api:SetActive(activeKey,true)end
		table.insert(modalTabs,api)
		return api
	end

	function modal:AddScrollCard(parent,opts)
		opts=Merge({Name="ScrollCard",Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,0,120),Title=nil,TitleColor=nil,Padding=2,Tone="Bg"},opts)
		local box=self:AddCard(parent,opts)
		local top=6
		if opts.Title then
			local hdr=New("TextLabel",{BackgroundTransparency=1,Position=UDim2.fromOffset(10,6),Size=UDim2.new(1,-20,0,14),Text=tostring(opts.Title):upper(),Font=Lib.FontBold,TextSize=10,TextXAlignment=LEFT,TextColor3=opts.TitleColor or Lib.Theme.SubText,Parent=box})
			if not opts.TitleColor then table.insert(modalScrollTitles,hdr)end
			top=24
		end
		local scroll=New("ScrollingFrame",{Name="List",BackgroundTransparency=1,BorderSizePixel=0,Position=UDim2.fromOffset(4,top),Size=UDim2.new(1,-8,1,-(top+4)),ScrollBarThickness=3,CanvasSize=UDim2.fromOffset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,Theme={ScrollBarImageColor3="Dim"},Parent=box})
		New("UIListLayout",{Padding=UDim.new(0,opts.Padding),SortOrder=Enum.SortOrder.LayoutOrder,Parent=scroll})
		AttachOverscroll(scroll)
		return box,scroll
	end

	-- Smooth Pop + Slide + Fade animation on open & close (synced with Lib.Scale)
	local rootScale=New("UIScale",{Scale=Lib.Scale or 1,Parent=root})
	modal._rootScale=rootScale
	local mVisGen=0 local mShown=gui.Enabled local mAnimating=false local mTweens={}
	local mRestPos,mRestBg,mRestSt,mRestBlur=nil,nil,nil,nil
	function modal:ApplyScale(s)
		local target=Clamp(tonumber(s)or Lib.Scale or 1,0.5,1.5)
		if not mAnimating then
			rootScale.Scale=target
		end
	end
	local function GetModalBlur()
		local sh=root.Parent and root.Parent:FindFirstChild(root.Name.."_Shadow")
		return sh and sh:FindFirstChild("Blur")or nil
	end
	local function CancelModalTweens()
		for _,tw in ipairs(mTweens)do pcall(function ()tw:Cancel()end)end
		mTweens={}
	end
	local function MTrack(inst,props,dur,style,dir)
		local d=AnimDur(dur)
		if d<=0 then
			for k,v in pairs(props)do pcall(function ()inst[k]=v end)end
			return nil
		end
		local tw=TweenService:Create(inst,TweenInfo.new(d,style,dir or Enum.EasingDirection.Out),props)
		table.insert(mTweens,tw)tw:Play()return tw
	end
	local function RestoreModalVisuals(blur)
		if mRestPos then root.Position=mRestPos end
		rootScale.Scale=Lib.Scale or 1
		root.BackgroundTransparency=mRestBg or Clamp(Lib.GlassT,0,1)
		if stroke and mRestSt~=nil then stroke.Transparency=mRestSt end
		if blur and mRestBlur~=nil then blur.ImageTransparency=mRestBlur end
		mAnimating=false
	end
	function modal:SetVisible(v,instant)
		local on=(v==true)
		if on==mShown and gui.Enabled==on and not mAnimating then return end
		if on==mShown and mAnimating then return end
		mShown=on mVisGen=mVisGen+1 local gen=mVisGen
		local base=Lib.Scale or 1
		local blur=GetModalBlur()
		if not mAnimating then
			mRestPos=root.Position
			mRestBg=Clamp(Lib.GlassT,0,1)
			mRestSt=stroke and stroke.Transparency or 0
			mRestBlur=blur and blur.ImageTransparency or 0.22
		end
		CancelModalTweens()
		if instant or AnimDur(0.2)<=0 then
			if not on then self:ClosePicker()end
			gui.Enabled=on RestoreModalVisuals(blur)return
		end
		local restPos=mRestPos or root.Position
		local slidePos=UDim2.new(restPos.X.Scale,restPos.X.Offset,restPos.Y.Scale,restPos.Y.Offset+14)
		local restBg=mRestBg or 0
		local restSt=mRestSt or 0
		local restBlur=mRestBlur or 0.22
		mAnimating=true
		if on then
			if not gui.Enabled then
				gui.Enabled=true
				if self.Fit then pcall(self.Fit,self)end
				rootScale.Scale=base*0.92
				root.Position=slidePos
				root.BackgroundTransparency=math.min(restBg+0.35,0.95)
				if stroke then stroke.Transparency=math.min(restSt+0.55,0.95)end
				if blur then blur.ImageTransparency=0.95 end
			end
			MTrack(rootScale,{Scale=base},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
			MTrack(root,{Position=restPos,BackgroundTransparency=restBg},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
			if stroke then MTrack(stroke,{Transparency=restSt},0.20,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end
			if blur then MTrack(blur,{ImageTransparency=restBlur},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)end
			task.delay(AnimDur(0.22)+0.02,function ()if mVisGen==gen then RestoreModalVisuals(blur)end end)
		else
			self:ClosePicker()
			MTrack(rootScale,{Scale=base*0.90},0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
			MTrack(root,{Position=slidePos,BackgroundTransparency=math.min(restBg+0.45,1)},0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
			if stroke then MTrack(stroke,{Transparency=1},0.13,Enum.EasingStyle.Quad,Enum.EasingDirection.In)end
			if blur then MTrack(blur,{ImageTransparency=1},0.14,Enum.EasingStyle.Quad,Enum.EasingDirection.In)end
			task.delay(AnimDur(0.15)+0.02,function ()if mVisGen==gen then gui.Enabled=false RestoreModalVisuals(blur)end end)
		end
	end

	-- Default bottom-right drag-resize grip (parity with main Aether window: scale-aware, Clamp, Fit, LockScroll)
	local defMin=cfg.MinSize or Vector2.new(math.min(cfg.Size.X.Offset,200),math.min(cfg.Size.Y.Offset,110))
	modal.W=cfg.Size.X.Offset modal.H=cfg.Size.Y.Offset
	modal.BaseW=modal.W modal.BaseH=modal.H modal.UserSized=false modal.MinSize=defMin
	function modal:Clamp(strict)
		local vp=GetViewport()
		local sc=(rootScale and rootScale.Scale>0)and rootScale.Scale or 1
		local abs,sz=root.AbsolutePosition,root.AbsoluteSize
		local nx,ny
		if strict then
			nx=Clamp(abs.X,4,math.max(4,vp.X-sz.X-4))
			ny=Clamp(abs.Y,4,math.max(4,vp.Y-sz.Y-4))
		else
			nx=Clamp(abs.X,44-sz.X,vp.X-44)
			ny=Clamp(abs.Y,12-hh,vp.Y-24)
		end
		if math.abs(nx-abs.X)>0.5 or math.abs(ny-abs.Y)>0.5 then
			local p=root.Position
			root.Position=UDim2.new(p.X.Scale,p.X.Offset+(nx-abs.X)/sc,p.Y.Scale,p.Y.Offset+(ny-abs.Y)/sc)
		end
	end
	function modal:Fit()
		if not gui.Enabled then return end
		local vp=GetViewport()
		local sc=(rootScale and rootScale.Scale>0)and rootScale.Scale or 1
		local maxW=math.max(200,(vp.X-16)/sc)
		local maxH=math.max(140,(vp.Y-16)/sc)
		local targetW=math.min(self.W,maxW)
		local targetH=math.min(self.H,maxH)
		if math.abs(targetW-root.Size.X.Offset)>0.5 or math.abs(targetH-root.Size.Y.Offset)>0.5 then
			self.W=targetW self.H=targetH
			root.Size=UDim2.fromOffset(targetW,targetH)
			if cfg.OnResize then Safe(cfg.OnResize,targetW,targetH)end
		end
		self:Clamp(true)
	end
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function ()
		if gui.Enabled then modal:Fit()end
	end)
	if cfg.Resizable~=false then
		local grip,gripStroke,SetGripActive=CreateCornerGrip(root,cfg.CornerRadius or 8,50)
		local resizing=false
		grip.MouseEnter:Connect(function ()SetGripActive(true)end)
		grip.MouseLeave:Connect(function ()if not resizing then SetGripActive(false)end end)
		grip.InputBegan:Connect(function (input)
			if not IsPress(input)then return end
			modal:ClosePicker()
			local isTouch=input.UserInputType==Enum.UserInputType.Touch
			local function Raw(i)
				if isTouch then return Vector2.new(i.Position.X,i.Position.Y)end
				return UIS:GetMouseLocation()
			end
			local sc=(rootScale and rootScale.Scale>0)and rootScale.Scale or 1
			local start=Raw(input)
			local size0=root.AbsoluteSize/sc
			local pos0=root.Position
			local ap=root.AnchorPoint
			local st=_ActiveSmoothDrags[root]
			if st then
				if st.conn then pcall(function ()st.conn:Disconnect()end)end
				if st.mc then pcall(function ()st.mc:Disconnect()end)end
				if st.ec then pcall(function ()st.ec:Disconnect()end)end
				_ActiveSmoothDrags[root]=nil
			end
			resizing=true
			SetGripActive(true)
			LockScroll(grip,true)
			local mc,ec
			mc=UIS.InputChanged:Connect(function (i)
				if isTouch then if i~=input then return end elseif i.UserInputType~=Enum.UserInputType.MouseMovement then return end
				local d=(Raw(i)-start)/sc
				local vp=GetViewport()
				local maxW=math.max(defMin.X,(vp.X-16)/sc)
				local maxH=math.max(defMin.Y,(vp.Y-16)/sc)
				local nw=Clamp(size0.X+d.X,math.min(defMin.X,maxW),maxW)
				local nh=Clamp(size0.Y+d.Y,math.min(defMin.Y,maxH),maxH)
				local dx=nw-size0.X local dy=nh-size0.Y
				modal.W,modal.H,modal.BaseW,modal.BaseH,modal.UserSized=nw,nh,nw,nh,true
				root.Size=UDim2.fromOffset(nw,nh)
				root.Position=UDim2.new(pos0.X.Scale,pos0.X.Offset+dx*ap.X,pos0.Y.Scale,pos0.Y.Offset+dy*ap.Y)
				if cfg.OnResize then Safe(cfg.OnResize,nw,nh)end
			end)
			ec=UIS.InputEnded:Connect(function (i)
				local fin=isTouch and (i==input)or (not isTouch and i.UserInputType==Enum.UserInputType.MouseButton1)
				if fin then
					resizing=false
					mc:Disconnect()ec:Disconnect()LockScroll(grip,false)
					SetGripActive(false)
					modal:Clamp(false)
					modal:SaveLayout()
				end
			end)
		end)
		modal.Grip=grip
	end

	-- Auto-dock onto MainWindow left/right edges + persistent position/size/dock JSON
	modal.DockedSide=nil
	local function SaveModalLayout()
		if not cfg.Name or cfg.PersistLayout==false then return end
		local l=Lib:_GetUiLayout()
		l.modals=l.modals or {}
		local gAbs=gui.AbsolutePosition
		local abs=root.AbsolutePosition-gAbs
		l.modals[cfg.Name]={
			x=math.floor(abs.X+0.5),
			y=math.floor(abs.Y+0.5),
			w=math.floor((modal.W or root.Size.X.Offset)+0.5),
			h=math.floor((modal.H or root.Size.Y.Offset)+0.5),
			dock=modal.DockedSide,
		}
		Lib:_SaveUiLayout()
	end
	modal.SaveLayout=SaveModalLayout
	function modal:PlaceDocked(side,animate)
		local win=Lib.MainWindow
		if not win or not win.Main or not win.Main.Parent then return false end
		local gAbs=gui.AbsolutePosition
		local gSz=(gui.AbsoluteSize.X>0)and gui.AbsoluteSize or GetViewport()
		local mAbs,mSz=win.Main.AbsolutePosition-gAbs,win.Main.AbsoluteSize
		local sc=Lib.Scale or 1
		local rSz=root.AbsoluteSize
		-- Guard against (0,0) AbsoluteSize when ScreenGui.Enabled is false during initial layout restore
		if rSz.X<=1 or rSz.Y<=1 then
			local lw=modal.W or root.Size.X.Offset
			local lh=modal.H or root.Size.Y.Offset
			rSz=Vector2.new(lw*sc,lh*sc)
		end
		if mSz.X<=1 or mSz.Y<=1 then
			mSz=Vector2.new((win.W or 600)*sc,(win.Minimized and 46 or (win.H or 400))*sc)
			mAbs=Vector2.new(win.Main.Position.X.Offset,win.Main.Position.Y.Offset)
		end
		local gap=10
		local tx=(side=="left")and (mAbs.X-gap-rSz.X)or (mAbs.X+mSz.X+gap)
		local ty=Clamp(mAbs.Y,10,math.max(10,gSz.Y-rSz.Y-10))
		tx=Clamp(tx,4,math.max(4,gSz.X-rSz.X-4))
		local ap=root.AnchorPoint
		local goal=UDim2.fromOffset(tx+rSz.X*ap.X,ty+rSz.Y*ap.Y)
		self.DockedSide=side
		if animate and AnimDur(0.1)>0 then
			Tween(root,{Position=goal},0.18,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		else
			root.Position=goal
		end
		return true
	end
	local function TryAutoDock()
		local win=Lib.MainWindow
		if not win or not win.Main or not win.Main.Parent or not win.Main.Visible then return false end
		local mAbs,mSz=win.Main.AbsolutePosition,win.Main.AbsoluteSize
		local rAbs,rSz=root.AbsolutePosition,root.AbsoluteSize
		local vOverlap=(rAbs.Y<mAbs.Y+mSz.Y)and (rAbs.Y+rSz.Y>mAbs.Y)
		if not vOverlap then return false end
		local gap=10 local snap=28
		local leftDist=math.abs((rAbs.X+rSz.X)-(mAbs.X-gap))
		local rightDist=math.abs(rAbs.X-(mAbs.X+mSz.X+gap))
		if leftDist<=snap then return modal:PlaceDocked("left",true)
		elseif rightDist<=snap then return modal:PlaceDocked("right",true)end
		return false
	end

	-- Restore persisted size / position / dock state if present
	do
		local saved=cfg.Name and cfg.PersistLayout~=false and Lib:_GetUiLayout().modals and Lib:_GetUiLayout().modals[cfg.Name]
		if type(saved)=="table" then
			if cfg.Resizable~=false and tonumber(saved.w) and tonumber(saved.h) then
				local nw=math.max(defMin.X,tonumber(saved.w))
				local nh=math.max(defMin.Y,tonumber(saved.h))
				modal.W,modal.H,modal.BaseW,modal.BaseH,modal.UserSized=nw,nh,nw,nh,true
				root.Size=UDim2.fromOffset(nw,nh)
			end
			if saved.dock=="left"or saved.dock=="right" then
				modal.DockedSide=saved.dock
				task.defer(function ()if gui.Parent then modal:PlaceDocked(saved.dock,false)end end)
			elseif tonumber(saved.x) and tonumber(saved.y) then
				local ap=root.AnchorPoint
				local sc=Lib.Scale or 1
				local sw=(modal.W or cfg.Size.X.Offset)*sc
				local sh=(modal.H or cfg.Size.Y.Offset)*sc
				local vp=GetViewport()
				local cx=Clamp(tonumber(saved.x),4,math.max(4,vp.X-sw-4))
				local cy=Clamp(tonumber(saved.y),4,math.max(4,vp.Y-sh-4))
				root.Position=UDim2.fromOffset(cx+sw*ap.X,cy+sh*ap.Y)
			end
		end
	end

	function modal:Destroy()pcall(function ()gui:Destroy()end)end
	if pinBtn then
		pinBtn.MouseEnter:Connect(function ()if not modal.Pinned then pinBtn.BackgroundColor3=Lib.Theme.FieldHover end end)
		pinBtn.MouseLeave:Connect(function ()modal:RefreshTheme()end)
		pinBtn.Activated:Connect(function ()modal:SetPinned(not modal.Pinned)end)
	end
	modal:RefreshTheme()
	self:MakeDraggable(head,root,{
		OnMove=function ()modal.DockedSide=nil end,
		OnEnd=function ()
			TryAutoDock()
			SaveModalLayout()
		end,
	})
	table.insert(self._Modals,modal)
	return modal
end
function Lib:_Metrics()
	local vp = GetViewport()
	local scale, w, h
	if self.Touch then
		scale = Clamp(math.min(vp.X / 820, vp.Y / 470), 0.65, 1)
		w = Clamp(vp.X * 0.82 / scale, 440, 780)
		h = Clamp(vp.Y * 0.86 / scale, 270, 500)
	else
		scale = Clamp(math.min(vp.X / 1920, vp.Y / 1080), 0.8, 1.4)
		w = Clamp(vp.X * 0.42 / scale, 560, 800)
		h = Clamp(vp.Y * 0.60 / scale, 380, 540)
	end
	return scale, w, h
end
function Lib:_SetFsScale(key, on)
	self._fsUsers = self._fsUsers or {}
	local had = next(self._fsUsers) ~= nil
	if on then
		if not had then self._fsBase = self.Scale end
		self._fsUsers[key] = true
		local vp = GetViewport()
		local want = Clamp(math.min(vp.X / 1280, vp.Y / 720), self._fsBase or self.Scale, 1.25)
		if math.abs(want - self.Scale) > 0.001 then self:_ApplyScale(want) end
	else
		self._fsUsers[key] = nil
		if next(self._fsUsers) == nil and self._fsBase then
			local b = self._fsBase
			self._fsBase = nil
			if math.abs(b - self.Scale) > 0.001 then self:_ApplyScale(b) end
		end
	end
end
Lib.HasFS=type(writefile)=="function"and type(readfile)=="function"and type(isfile)=="function"
		and type(listfiles)=="function"and type(makefolder)=="function"and type(isfolder)=="function"
local function Sanitize(n)return (tostring(n):gsub("[^%w%-_ ]",""):gsub("^%s+",""):gsub("%s+$",""))end local function Ensure()
		if not Lib.HasFS then return false end
		pcall(function ()local cur="" for seg in tostring(Lib.ConfigFolder):gmatch("[^/\\]+")do cur=(cur=="")and seg or (cur.."/"..seg) if not isfolder(cur)then makefolder(cur)end end if not isfolder(Lib.ConfigFolder.."/configs")then makefolder(Lib.ConfigFolder.."/configs")end end)
		return true
end local function CPath(n)return Lib.ConfigFolder.."/configs/"..n..".json"end function Lib:SerializeConfig()
		local data={}for idx,obj in pairs(self.Options)do
				if not (obj.Info and obj.Info.IgnoreConfig)and not tostring(idx):find("^__")then
						local t=obj.Type if t=="Toggle"or t=="Slider"or t=="Input"or t=="Segmented"then
								data[idx]={Type=t,Value=obj.Value}
						elseif t=="Range"then
								data[idx]={Type=t,Min=obj.Value.Min,Max=obj.Value.Max}
						elseif t=="Dropdown"then
								local v=obj.Value if obj.Info.Multi then
										local l={}for _,n in ipairs(obj.Values)do if v[n]then table.insert(l,n)end end v=l
								end data[idx]={Type=t,Value=v}
						elseif t=="ColorPicker"then
								data[idx]={Type=t,R=obj.Value.R,G=obj.Value.G,B=obj.Value.B,Transparency=obj.Transparency,Rainbow=obj.RainbowOn}
						elseif t=="KeyPicker"then
								data[idx]={Type=t,Key=KeyName(obj.Key),Mode=obj.Mode}
						end
				end
		end
		local win=self.MainWindow
		if win and win.BaseW and win.BaseH then
			data._WindowSize={Type="WindowSize",W=win.BaseW,H=win.BaseH,UserSized=win.UserSized==true}
		end
		return data
end function Lib:ApplyConfig(data)
		local prevApplying=self._applyingConfig
		self._applyingConfig=true
		local okErr,errMsg=pcall(function ()
		local function applyOne(idx,saved)
			if type(saved)~="table"then return end
			local obj=self.Options[idx]if obj and obj.Type==saved.Type then
				pcall(function ()local t=obj.Type if t=="Dropdown"then if saved.Value==nil and not obj.Info.AllowNull then return end obj:SetValue(saved.Value)elseif t=="Toggle"or t=="Slider"or t
				=="Input"or t=="Segmented"then obj:SetValue(saved.Value)elseif t=="Range"then obj:SetValue({Min=saved.Min,Max=saved.Max})elseif t=="ColorPicker"then obj:SetValue(Color3.
				new(saved.R,saved.G,saved.B),saved.Transparency)obj:SetRainbow(saved.Rainbow)elseif t=="KeyPicker"then obj:SetValue({Key=saved.Key,Mode=saved.Mode})end end)
			end
		end
		-- 1. Apply Theme FIRST so it doesn't overwrite custom AccentColor
		if data.Theme then applyOne("Theme",data.Theme)end
		-- 2. Apply AccentColor AFTER Theme
		if data.AccentColor then applyOne("AccentColor",data.AccentColor)end
		-- 3. Apply UiScale immediately (bypass 0.12s slider debounce)
		if data.UiScale and type(data.UiScale)=="table"and type(data.UiScale.Value)=="number"then
			applyOne("UiScale",data.UiScale)
			pcall(function ()self:SetScale(data.UiScale.Value/100)end)
		end
		-- 4. Apply Window size AFTER UiScale
		if data._WindowSize and type(data._WindowSize)=="table"then
			local saved=data._WindowSize
			local win=self.MainWindow
			if win and type(saved.W)=="number"and type(saved.H)=="number"then
				win.BaseW,win.BaseH,win.UserSized=saved.W,saved.H,saved.UserSized==true
				pcall(function ()win:_Fit()end)
			end
		end
		-- 5. Apply remaining options
		for idx,saved in pairs(data)do
			if idx~="Theme"and idx~="AccentColor"and idx~="UiScale"and idx~="_WindowSize"then
				applyOne(idx,saved)
			end
		end
		end)
		self._applyingConfig=prevApplying
		if not okErr then warn("[Aether] ApplyConfig error:",errMsg)end
end function Lib:ResetAll()
		for idx,obj in pairs(self.Options)do
				if obj._def~=nil and not (obj.Info and obj.Info.IgnoreConfig)and not tostring(idx):find("^__")then
						pcall(function ()if obj.Type=="ColorPicker"then obj:SetRainbow(false)obj:SetValue(obj._def)else obj:SetValue(obj._def)end end)
				end
		end
-- SECTION 7 - PERSISTENCE: CONFIGS, AUTOLOAD, PINS
end function Lib:SaveConfig(name)
		if not self.HasFS then return false,"Your executor has no file functions."end name=Sanitize(name or "")if name==""then return false,"Config name is empty."end Ensure()
		local ok,err=pcall(function ()writefile(CPath(name),HttpService:JSONEncode(self:SerializeConfig()))end)if not ok then return false,tostring(err)end return true
end function Lib:LoadConfig(name)
		if not self.HasFS then return false,"Your executor has no file functions."end name=Sanitize(name or "")
		local ok,content=pcall(function ()if isfile(CPath(name))then return readfile(CPath(name))end end)if not ok or not content then return false,"Config not found."end
		local dec,data=pcall(HttpService.JSONDecode,HttpService,content)if not dec or type(data)~="table"then return false,"Config file is corrupted."end self:ApplyConfig(data)return true
end function Lib:DeleteConfig(name)
		if not self.HasFS or type(delfile)~="function"then return false end name=Sanitize(name or "")return pcall(function ()if isfile(CPath(name))then delfile(CPath(name))end end)
end function Lib:ListConfigs()
		local out={}if not self.HasFS then return out end Ensure()local ok,files=pcall(listfiles,self.ConfigFolder.."/configs")if ok and files then
				for _,p in ipairs(files)do
						local n=tostring(p):match("([^/\\]+)%.json$")if n then table.insert(out,n)end
				end
		end table.sort(out)return out
end Lib.Pins={}do
		local PinCfg={Show=true,Lock=false,Size=40,Opacity=0.45}local PinPos={}local loaded,saveQueued=false,false local function PinFile()return Lib.ConfigFolder.."/pins.json"end
		local function ReadPins()
				if loaded then return end loaded=true if not Lib.HasFS then return end
				pcall(function ()if not isfile(PinFile())then return end local d=HttpService:JSONDecode(readfile(PinFile()))if type(d.cfg)=="table"then for k,v in pairs(PinCfg)do if type(d.
				cfg[k])==type(v)then PinCfg[k]=d.cfg[k]end end PinCfg.Size=math.clamp(PinCfg.Size,28,72)PinCfg.Opacity=math.clamp(PinCfg.Opacity,0.1,1)end if type(d.pins)==
				"table"then for id,p in pairs(d.pins)do if type(p)=="table"and tonumber(p.x)and tonumber(p.y)then PinPos[id]={x=tonumber(p.x),y=tonumber(p.y)}end end end end)
		end function Lib:_SavePins()
				if not self.HasFS or saveQueued then return end saveQueued=true
				task.delay(0.4,function ()saveQueued=false pcall(function ()Ensure()writefile(PinFile(),HttpService:JSONEncode({v=1,cfg=PinCfg,pins=PinPos}))end)end)
		end local function PinLabel(obj)
				return tostring((obj.Type=="KeyPicker"and obj.Title)or (obj.Info and obj.Info.Text)or obj.Index or "?")
		end local function PinOn(obj)
				if obj.Type=="KeyPicker"then return obj:GetState()end return obj.Value
		end local function PinFire(obj,down)
				if obj.Type=="KeyPicker"then
						if obj.Mode=="Hold"then obj:SetState(down)elseif obj.Mode=="Toggle"and down then obj:SetState(not obj.State)end
				elseif down then
						obj:SetValue(not obj.Value)
				end
		end function Lib:IsPinned(id)return id~=nil and PinPos[id]~=nil end function Lib:_BuildPin(id)
				local obj,pos=self.Options[id],PinPos[id]if not obj or not pos or self.Pins[id]then return end if obj.Type~="Toggle"and obj.Type~="KeyPicker"then return end
				local btn=New("TextButton",{Name="Pin_"..tostring(id),Text="",AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(pos.x,pos.y),
				Size=UDim2.fromOffset(PinCfg.Size,PinCfg.Size),BackgroundTransparency=0,BackgroundColor3=Lib.Theme.Surface,ZIndex=18,Visible=PinCfg.Show,Parent=self.Gui})
				Corner(btn,12)local st=Stroke(btn,"Accent",1.5,0.6)
				local lbl=New("TextLabel",{Text=Short(PinLabel(obj),14),TextSize=9,TextWrapped=true,TextTruncate=Enum.TextTruncate.AtEnd,Size=UDim2.new(1,-6,1,-6),
				Position=UDim2.fromOffset(3,3),ZIndex=19,TextColor3=Lib.Theme.SubText,Font=Lib.FontBold,Parent=btn})
				local dot=New("Frame",{Size=UDim2.fromOffset(6,6),Position=UDim2.new(1,-9,0,3),ZIndex=20,BackgroundColor3=Lib.Theme.Dim,Parent=btn})Corner(dot,3)
				self.Pins[id]={Obj=obj,Btn=btn,Stroke=st,Label=lbl,Dot=dot}local function Dragging()return Lib.Visible and not PinCfg.Lock end
				self:MakeDraggable(btn,btn,{Check=Dragging,OnTap=function ()Safe(PinFire,obj,true)Safe(PinFire,obj,false)end,OnEnd=function ()local g=Lib.Gui local c=btn.
				AbsolutePosition+btn.AbsoluteSize/2 local x=math.clamp((c.X-g.AbsolutePosition.X)/g.AbsoluteSize.X,0.02,0.98)local y=math.clamp((c.Y-g.AbsolutePosition.Y)/g.
				AbsoluteSize.Y,0.02,0.98)btn.Position=UDim2.fromScale(x,y)PinPos[id]={x=x,y=y}Lib:_SavePins()end,})
				btn.InputBegan:Connect(function (input)if Dragging()or not IsPress(input)then return end Safe(PinFire,obj,true)local c c=UIS.InputEnded:Connect(function (i)local fin=(i==input
				)or (input.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseButton1)if fin then c:Disconnect()Safe(PinFire,obj,false)end end)end)
		end function Lib:Pin(obj,silent)
				local id=obj and obj.Index if not id or (obj.Type~="Toggle"and obj.Type~="KeyPicker")then return false end ReadPins()if PinPos[id]then return true end local n=0
				for _ in pairs(PinPos)do n=n+1 end PinPos[id]={x=0.9,y=math.min(0.25+0.1*n,0.9)}self:_BuildPin(id)self:_SavePins()
				if not silent then self:Notify({Title="Pinned",Text=PinLabel(obj)..". Drag it while the menu is open.",Type="success",Duration=3})end return true
		end function Lib:Unpin(id)
				local p=self.Pins[id]if p then p.Btn:Destroy()self.Pins[id]=nil end PinPos[id]=nil self:_SavePins()
		end function Lib:_ApplyPins()
				for _,p in pairs(self.Pins)do
						p.Btn.Visible=PinCfg.Show p.Btn.Size=UDim2.fromOffset(PinCfg.Size,PinCfg.Size)p.Label.TextSize=math.max(8,math.floor(PinCfg.Size/4.4))
				end
		end function Lib:LoadPins()
				ReadPins()for id in pairs(PinPos)do self:_BuildPin(id)end self:_ApplyPins()
		end local acc=0
		Lib:Connect(RunService.RenderStepped,function (dt)acc=acc+dt if acc<0.1 then return end acc=0 local T=Lib.Theme for _,p in pairs(Lib.Pins)do local on=PinOn(p.Obj)and true or false
		local a=on and math.min(1,PinCfg.Opacity+0.35)or PinCfg.Opacity p.Btn.BackgroundTransparency=1-a p.Btn.BackgroundColor3=on and T.Accent or T.Surface p.Label.TextColor3=on and T.
		OnAccent or T.SubText p.Label.TextTransparency=1-math.min(1,a+0.3)p.Stroke.Transparency=on and 0.2 or 0.6 p.Dot.BackgroundColor3=on and T.Good or T.Dim end end)
		local pinMenu local function PinMenu()
				if pinMenu and pinMenu.Frame.Parent then return pinMenu end
				local f=Sink(New("Frame",{Visible=false,Size=UDim2.fromOffset(120,H(26)+6),BackgroundTransparency=0,ZIndex=80,Theme={BackgroundColor3="Surface"},Parent=Lib.Overlay}))
				Corner(f,6)Stroke(f,"Stroke",1,0)Pad(f,3,3,3,3)New("UIScale",{Scale=Lib.Scale,Parent=f})
				local b=New("TextButton",{Text="",TextSize=12,Size=UDim2.new(1,0,0,H(26)),ZIndex=81,Theme={TextColor3="SubText"},Parent=f})pinMenu={Frame=f,Btn=b}
				Press(b,function ()if pinMenu.Fn then pinMenu.Fn()end Lib:ClosePopup()end)return pinMenu
		end function Lib:_AttachPinMenu(btn,obj)
				local function Open(input)
						if not obj.Index then return end local m=PinMenu()local pinned=Lib:IsPinned(obj.Index)m.Btn.Text=pinned and "Unpin from screen"or "Pin to screen"
						m.Btn.TextColor3=pinned and Lib.Theme.Accent or Lib.Theme.SubText m.Fn=function ()if Lib:IsPinned(obj.Index)then Lib:Unpin(obj.Index)else Lib:Pin(obj)end end
						local pos=PlaceBelow(btn,120*Lib.Scale,(H(26)+6)*Lib.Scale,4,true,WinBounds())m.Frame.Position=UDim2.fromOffset(pos.X,pos.Y)m.Frame.UIScale.Scale=Lib.Scale m.Frame.Visible=true
						Lib:OpenPopup(m.Frame,function ()m.Frame.Visible=false end,btn)
				end btn.MouseButton2Click:Connect(function ()Open()end)
				btn.InputBegan:Connect(function (input)if input.UserInputType~=Enum.UserInputType.Touch then return end local held,c=true,nil c=UIS.InputEnded:Connect(function (i)if i==input then
				held=false c:Disconnect()end end)task.delay(0.45,function ()if not held then return end held=false Lib._PinHold=input UIS.InputEnded:Once(function ()task.delay(0.15,
				function ()Lib._PinHold=nil end)end)Open()end)end)
		end function Lib:BuildPinSettings(g)
				ReadPins()task.defer(function ()Lib:LoadPins()end)local function Changed()Lib:_ApplyPins()Lib:_SavePins()end
				g:AddToggle("__PinShow",{Text="Show pinned buttons",Default=PinCfg.Show,IgnoreConfig=true,Callback=function (v)PinCfg.Show=v Changed()end})
				g:AddToggle("__PinLock",{Text="Lock positions",Default=PinCfg.Lock,IgnoreConfig=true,Callback=function (v)PinCfg.Lock=v Changed()end})
				g:AddSlider("__PinSize",{Text="Button size",Min=28,Max=72,Default=PinCfg.Size,Rounding=0,IgnoreConfig=true,Callback=function (v)PinCfg.Size=v Changed()end})
				g:AddSlider("__PinOpacity",{Text="Idle opacity",Min=0.1,Max=1,Default=PinCfg.Opacity,Rounding=2,IgnoreConfig=true,Callback=function (v)PinCfg.Opacity=v Changed()end})
				g:AddButton({Text="Unpin all",DoubleClick=true,Func=function ()local ids={}for id in pairs(PinPos)do table.insert(ids,id)end for _,id in ipairs(ids)do Lib:Unpin(id)end end})
				g:AddLabel("Right-click (or long-press on mobile) a toggle or keybind to pin it. Drag pins while this menu is open.")
		end
end function Lib:ImportConfig(name,data)
		if not self.HasFS then return false,"Your executor has no file functions."end if type(data)~="table"then return false,"That isn't a valid config."end local clean,count={},0
		for k,v in pairs(data)do
				if type(k)=="string"and not k:find("^__")and type(v)=="table"and type(v.Type)=="string"then
						clean[k]=v count=count+1
				end
		end if count==0 then return false,"That config is empty."end name=Sanitize(name or ""):sub(1,40)if name==""then name="Imported"end local taken={}
		for _,n in ipairs(self:ListConfigs())do taken[n:lower()]=true end local final,i=name,2 while taken[final:lower()]do final=name.." "..i i=i+1 end Ensure()
		local ok,err=pcall(function ()writefile(CPath(final),HttpService:JSONEncode(clean))end)if not ok then return false,tostring(err)end
		pcall(function ()local dd=Lib.Options.__ConfigList if dd then dd:SetValues(Lib:ListConfigs())end end)return final
end STAGE.Lib__BuildConfigCard_1=function (self,chat,parent,cfg,order)
		local id=tostring(cfg.id or "")
		local card=New("Frame",{Name="ConfigCard",Size=UDim2.new(1,0,0,50),LayoutOrder=order,BackgroundTransparency=0.35,Theme={BackgroundColor3="Bg"},Parent=parent})Corner(card,6)
		New("Frame",{Size=UDim2.new(0,2,1,-10),Position=UDim2.fromOffset(5,5),Theme={BackgroundColor3="Accent"},Parent=card})
		New("TextLabel",{Text="CONFIG",TextSize=10,Size=UDim2.new(1,-86,0,13),Position=UDim2.fromOffset(14,5),TextXAlignment=LEFT,Theme={TextColor3="Dim"},Parent=card})
		New("TextLabel",{Text=Short(cfg.name or "Config",28),Font=Lib.FontBold,TextSize=12,Size=UDim2.new(1,-86,0,16),Position=UDim2.fromOffset(14,18),
		TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="Text"},Parent=card})
		local sub=New("TextLabel",{Text=tonumber(cfg.n)and (math.floor(cfg.n).." settings")or "Shared config",TextSize=10,Size=UDim2.new(1,-86,0,13),
		Position=UDim2.fromOffset(14,34),TextXAlignment=LEFT,TextTruncate=Enum.TextTruncate.AtEnd,Theme={TextColor3="SubText"},Parent=card})
		local btn=New("TextButton",{Text="Copy",Font=Lib.FontBold,TextSize=12,AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),Size=UDim2.fromOffset(58,
		28),BackgroundTransparency=0,Theme={BackgroundColor3="Accent",TextColor3="OnAccent"},Parent=card})
		Corner(btn,6)local busy,done=false,false
		Press(btn,function ()if busy or done then return end busy=true btn.Text="..."task.spawn(function ()local d=Decode(chat:_Do("/cfg",{id=id}))local data if d and d.ok and type(d.
		data)=="string"and #d.data<=60000 then local dec,t=pcall(HttpService.JSONDecode,HttpService,d.data)if dec and type(t)=="table"then data=t end end if not btn.Parent then return end if
		not data then busy=false btn.Text=(d and d.error=="expired")and "Expired"or "Retry"Lib:Notify({Title="Config",Text=(d and d.error=="expired")and "That config has expired."or ((d and
		d.error)or "Couldn't fetch that config."),Type="error"})return end if Lib.HasFS then local saved,err=Lib:ImportConfig(d.name or cfg.name,data)if saved then done=true btn.Text="Saved"
		sub.Text="Saved as "..saved Lib:Notify({Title="Config",Text="Added «"..saved.."» to your configs.",Type="success"})else busy=false btn.Text="Retry"Lib:Notify({Title="Config",
		Text=err or "Couldn't save it.",Type="error"})end elseif type(setclipboard)=="function"then setclipboard(HttpService:JSONEncode(data))done=true btn.Text="Copied"Lib:Notify({Title=
		"Config",Text="No file access, so it was copied as text. Paste it under Configs > Import.",Type="info",Duration=5})else busy=false btn.Text="Retry"Lib:Notify({Title="Config",
		Text="Your executor can neither save files nor copy text.",Type="error"})end end)end)
		Lib:AddTooltip(card,"Copy adds it to your saved configs. It doesn't apply it.")
end Lib._BuildConfigCard=STAGE.Lib__BuildConfigCard_1 function Lib:SetAutoload(name)
		if not self.HasFS then return false end Ensure()return pcall(function ()writefile(self.ConfigFolder.."/autoload.txt",Sanitize(name or ""))end)
end function Lib:GetAutoload()
		if not self.HasFS then return nil end local ok,c=pcall(function ()local p=self.ConfigFolder.."/autoload.txt"if isfile(p)then return readfile(p)end end)
		if ok and c and c~=""then return c end
end STAGE.Lib_LoadAutoload_1=function (self)
		local name=self:GetAutoload()if not name then return false end local ok=self:LoadConfig(name)if ok then self:Notify({Title="Config",Text="Autoloaded "..name,Type="success"})end return ok
end Lib.LoadAutoload=STAGE.Lib_LoadAutoload_1
-- SECTION 8 - SETTINGS TAB BUILDER (base) + UNLOAD
Lib.Presets={Blue=Color3.fromRGB(116,148,242),Teal=Color3.fromRGB(86,182,170),Violet=Color3.fromRGB(139,92,246),Rose=Color3.fromRGB(232,110,140),
Amber=Color3.fromRGB(226,170,80),Red=Color3.fromRGB(224,96,104),Green=Color3.fromRGB(92,184,128),Mono=Color3.fromRGB(200,202,210),}
STAGE.Lib_BuildSettingsTab_1=function (self,window)
		local tab=window:AddTab("Settings","settings")local ui=tab:AddSubTab("Interface")local menu=ui:AddLeftGroupbox("Menu",{Icon="layout-panel-left"})
		menu:AddLabel("Menu keybind"):AddKeyPicker("MenuKey",{Default=Lib.ToggleKey.Name,Mode="Always",ChangedCallback=function (k)Lib.ToggleKey=(typeof(k)==
		"EnumItem"and k.EnumType==Enum.KeyCode)and k or Enum.KeyCode.Unknown end})
		menu:AddLabel("Minimize keybind"):AddKeyPicker("MinimizeKey",{Default=(Lib.MinimizeKey and Lib.MinimizeKey~=Enum.KeyCode.Unknown)and Lib.MinimizeKey.Name or "None",Mode="Always",ChangedCallback=function (k)Lib.MinimizeKey=(typeof(k)==
		"EnumItem"and k.EnumType==Enum.KeyCode)and k or Enum.KeyCode.Unknown end})
		menu:AddToggle("NotifyOn",{Text="Notifications",Default=true,Callback=function (v)Lib.NotifyEnabled=v end})
		menu:AddSlider("NotifyScale",{Text="Notification size",Min=60,Max=150,Default=math.floor((tonumber(Lib.NotifyScale)or 1)*100+0.5),Suffix="%",Tooltip="Adjusts the size of pop-up notifications",Callback=function (v)
			Lib.NotifyScale=Clamp((tonumber(v)or 100)/100,0.6,1.5)
			if Lib._LayoutToasts then pcall(Lib._LayoutToasts)end
		end})
		menu:AddToggle("HideName",{Text="Hide my name",Default=false,Callback=function (v)window:SetNameHidden(v)end})
		menu:AddToggle("SmoothDrag",{Text="Smooth drag",Tooltip="Adds gentle glide when dragging (turn off for zero-latency 1:1 dragging)",Default=false,Callback=function (v)Lib.SmoothDrag=(v==true)end})
		local function applyPillVisibility(on)
			Lib.ShowPill=(on==true)
			local useMobile=(Lib.Touch or Lib.ForceMobileToggle)==true
			if on then
				if useMobile then
					local mb=Lib:CreateMobileButton()
					if mb then mb.Visible=true end
					if Lib.FloatingPill then Lib.FloatingPill.Visible=false end
				else
					local p=Lib:CreateFloatingPill()
					if p then p.Visible=true end
					if Lib.MobileButton then Lib.MobileButton.Visible=false end
				end
			else
				if Lib.FloatingPill then Lib.FloatingPill.Visible=false end
				if Lib.MobileButton then Lib.MobileButton.Visible=false end
			end
		end
		menu:AddToggle("ShowFloatingPill",{Text="Minimize pill",Tooltip="Shows the draggable button to reopen or minimize the menu. Keep this ON on mobile so you can reopen the menu.",Default=Lib.ShowPill~=false,Callback=function (v)
			if v then
				applyPillVisibility(true)
				return
			end
			local isMobileSide=(Lib.Touch or Lib.ForceMobileToggle)==true
			if isMobileSide and not Lib._applyingConfig and not Lib._pillWarnConfirmed then
				applyPillVisibility(true)
				Lib:Dialog({
					Title="Hide Minimize Pill?",
					Text="On mobile (or with Force mobile toggle ON), you don't have a keyboard shortcut. If you hide this button and close the menu, you won't be able to reopen it without re-running the script.",
					Buttons={
						{Text="Keep ON",Primary=true},
						{Text="Hide anyway",Callback=function ()
							Lib._pillWarnConfirmed=true
							applyPillVisibility(false)
							local opt=Lib.Options and Lib.Options.ShowFloatingPill
							if opt and opt.SetValue then pcall(opt.SetValue,opt,false)end
							Lib._pillWarnConfirmed=false
							Lib:Notify({Title="Minimize Pill Hidden",Text="Re-run the script if you close the menu without a keybind.",Type="warning",Duration=4})
						end},
					},
				})
				local opt=Lib.Options and Lib.Options.ShowFloatingPill
				if opt and opt.SetValue then
					Lib._pillWarnConfirmed=true
					pcall(opt.SetValue,opt,true)
					Lib._pillWarnConfirmed=false
				end
				return
			end
			applyPillVisibility(false)
		end})
		menu:AddToggle("ForceMobileToggle",{Text="Force mobile toggle",Tooltip="Always shows the draggable icon button instead of the desktop pill (useful on tablets with keyboards)",Default=false,Callback=function (v)
			Lib.ForceMobileToggle=(v==true)
			applyPillVisibility(Lib.ShowPill~=false)
		end})
		menu:AddSlider("PillSize",{Text="Pill size",Min=28,Max=64,Default=38,Suffix="px",Tooltip="Diameter of the floating pill when minimized/closed",Callback=function (v)Lib:SetPillSize(v)end})
		menu:AddDropdown("AnimMode",{Text="Animations",Values={"Full","Fast","Off"},Default=1,Callback=function (v)Lib.AnimMode=v or "Full"end})
		menu:AddSlider("AnimSpeed",{Text="Animation speed",Min=50,Max=200,Default=100,Suffix="%",Tooltip="Global speed multiplier for all UI animations",Callback=function (v)Lib.AnimSpeed=Clamp((tonumber(v)or 100)/100,0.5,2)end})
		menu:AddButton({Text="Replay intro",Icon="play",Tooltip="Replays the opening loader animation",Func=function ()Lib.Visible=true if window.PlayIntro then window:PlayIntro()end end})
		menu:AddButton({Text="Minimize window",Icon="minus",Func=function ()window:SetMinimized(true)end})
		menu:AddButtonRow({{Text="Re-dock panels",Func=function ()
			for _,p in pairs(Lib.Panels)do if p.Dock then p:Dock(true)end end
			for i=#Lib._Modals,1,-1 do
				local m=Lib._Modals[i]
				if not m or not m.Gui or not m.Gui.Parent then table.remove(Lib._Modals,i)
				elseif m.ResetPosition then pcall(m.ResetPosition,m,true)end
			end
			Lib:Notify({Title="Panels",Text="All panels and modals re-docked.",Type="success",Duration=2})
		end},{Text="Reset position",
		Func=function ()window:ResetPosition()end},})
		menu:AddDivider()
		menu:AddButton({Text="Reset all options",DoubleClick=true,Icon="rotate-ccw",Func=function ()Lib:ResetAll()Lib:Notify({Title="Options",Text="Everything is back to its default.",
		Type="success"})end})
		menu:AddButton({Text="Unload",Icon="power",Func=function ()Lib:Dialog({Title="Unload "..Lib.Name,Text="This removes the UI and stops everything it started.",
		Buttons={{Text="Cancel"},{Text="Unload",Primary=true,Callback=function ()Lib:Unload()end}}})end})
		local look=ui:AddRightGroupbox("Appearance",{Icon="palette"})
		look:AddDropdown("Theme",{Text="Theme",Values={"Dark","Midnight","Graphite","Mocha","Forest","Light","Glass"},Default=1,Callback=function (n)Lib:SetTheme(n)end})
		look:AddDropdown("__Preset",{Text="Accent preset",Values={"Blue","Teal","Violet","Rose","Amber","Red","Green","Mono"},Default=2,IgnoreConfig=true,
		Callback=function (n)if Lib.Presets[n]and Lib.Options.AccentColor then Lib.Options.AccentColor:SetValue(Lib.Presets[n])end end})
		look:AddLabel("Accent color"):AddColorPicker("AccentColor",{Default=Lib.Theme.Accent,Rainbow=false})Lib.Options.AccentColor:OnChanged(function (c)Lib:SetAccent(c)end)
		local pendingScale,pendingAt
		look:AddSlider("UiScale",{Text="UI size (applies on release)",Min=50,Max=150,Default=math.floor(Lib.Scale*100+0.5),Suffix="%",
		Tooltip="Sized automatically for your screen. Drag, then let go to apply.",Callback=function (v)pendingScale,pendingAt=v,os.clock()end})
		Lib:Connect(RunService.Heartbeat,function ()local sl=Lib.Options.UiScale if pendingScale and os.clock()-pendingAt>0.12 and not (sl and sl._drag)then local v=pendingScale pendingScale=
		nil Lib:SetScale(v/100)end end)
		look:AddButton({Text="Auto fit to my screen",Icon="maximize",Func=function ()Lib.UserScaled,window.UserSized=false,false window:AutoFit(true)end})
		look:AddSlider("WinOpacity",{Text="UI transparency",Min=0,Max=60,Default=0,Suffix="%",Callback=function (v)window:SetTransparency(v/100)end})
		look:AddToggle("LockWindow",{Text="Lock window position",Default=false,Callback=function (v)window:SetLocked(v)end})
		look:AddSlider("PtrOffset",{Text="Cursor offset (Y)",Min=-80,Max=80,Default=0,Suffix="px",IgnoreConfig=true,
		Tooltip="Only if clicks land away from your cursor. It auto-calibrates, this is a manual override.",Callback=function (v)Lib.PtrShift=Vector2.new(0,v)end})
	local cfgTab=tab:AddSubTab("Configs")
		local share=cfgTab:AddRightGroupbox("Share",{Icon="clipboard"})share:AddInput("__ImportText",{Text="Paste a config here",Placeholder="{...}",IgnoreConfig=true,MaxLength=100000})
		share:AddButton({Text="Import from text",Func=function ()local ok,data=pcall(HttpService.JSONDecode,HttpService,Lib.Options.__ImportText.Value)if ok and type(data)=="table"then
		Lib:ApplyConfig(data)Lib:Notify({Title="Config",Text="Imported.",Type="success"})else Lib:Notify({Title="Config",Text="That isn't a valid config.",Type="error"})end end})
		share:AddButton({Text="Copy current config",Func=function ()Copy(HttpService:JSONEncode(Lib:SerializeConfig()),"Config copied to clipboard")end})
		Lib:BuildPinSettings(cfgTab:AddRightGroupbox("Pinned buttons",{Icon="pin"}))local cfg=cfgTab:AddLeftGroupbox("Configuration",{Icon="save"})if not Lib.HasFS then
				cfg:AddCallout("Your executor doesn't expose file functions, so saving configs is disabled. Copy/paste still works.","warn")
				return tab
		end cfg:AddInput("__ConfigName",{Text="Config name",Placeholder="my config",IgnoreConfig=true})
		cfg:AddDropdown("__ConfigList",{Text="Saved configs",Values=Lib:ListConfigs(),AllowNull=true,Placeholder="Pick a config",IgnoreConfig=true})local function Picked()
				local n=Lib.Options.__ConfigList.Value if not n then Lib:Notify({Text="Pick a config from the list first.",Type="warn"})end return n
		end local function Refresh()Lib.Options.__ConfigList:SetValues(Lib:ListConfigs())end
		cfg:AddButton({Text="Create config",Icon="plus",Func=function ()local n=Sanitize(Lib.Options.__ConfigName.Value)local ok,err=Lib:SaveConfig(n)if ok then Lib:Notify({Title=
		"Config",Text="Saved "..n,Type="success"})Refresh()Lib.Options.__ConfigList:SetValue(n,true)else Lib:Notify({Title="Config",Text=err or "Could not save.",
		Type="error"})end end})
		local act=cfgTab:AddRightGroupbox("Actions",{Icon="folder-open"})
		act:AddButton({Text="Load selected",Func=function ()local n=Picked()if not n then return end local ok,err=Lib:LoadConfig(n)Lib:Notify({Title="Config",
		Text=ok and ("Loaded "..n)or err,Type=ok and "success"or "error"})end})
		act:AddButton({Text="Overwrite selected",DoubleClick=true,Func=function ()local n=Picked()if not n then return end local ok,err=Lib:SaveConfig(n)Lib:Notify({Title="Config",
		Text=ok and ("Overwrote "..n)or err,Type=ok and "success"or "error"})end})
		act:AddButton({Text="Delete selected",DoubleClick=true,Func=function ()local n=Picked()if not n then return end Lib:DeleteConfig(n)Refresh()Lib.Options.__ConfigList:SetValue(nil,true)end})
		act:AddButton({Text="Refresh list",Func=Refresh})act:AddDivider()local autoLabel=act:AddLabel("Autoload: "..(Lib:GetAutoload()or "none"))
		act:AddButton({Text="Set selected as autoload",Func=function ()local n=Picked()if not n then return end Lib:SetAutoload(n)autoLabel:SetText("Autoload: "..n)Lib:Notify({Title=
		"Config",Text="Autoload set to "..n,Type="success"})end})
		act:AddButton({Text="Clear autoload",Func=function ()Lib:SetAutoload("")autoLabel:SetText("Autoload: none")Lib:Notify({Title="Config",Text="Autoload cleared.",Type="success"})end})
		return tab
end Lib.BuildSettingsTab=STAGE.Lib_BuildSettingsTab_1 local function ExecutorName()
		local ok,n,v=pcall(function ()if identifyexecutor then return identifyexecutor()end end)if ok and n then return tostring(n)..(v and (" "..tostring(v))or "")end return "Unknown"
end local function PlatformName()
		if Lib.Touch then return "Mobile"end if UIS.GamepadEnabled and not UIS.KeyboardEnabled then return "Console"end return "PC"
end local function HopServer(small)
		Lib:Notify({Title="Server",Text="Looking for a server...",Type="info",Duration=2.5})
		task.spawn(function ()local url=string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100",game.PlaceId,small and "Asc"or "Desc")local body=Fetch(url)local ok
		,data=pcall(function ()return HttpService:JSONDecode(body or "")end)if not ok or type(data)~="table"or type(data.data)~="table"then Lib:Notify({Title="Server",
		Text="Couldn't read the server list.",Type="error"})return end local pool={}for _,s in ipairs(data.data)do if s.id~=game.JobId and s.playing and s.maxPlayers and s.playing<s.
		maxPlayers-1 and (not small or s.playing>0)then table.insert(pool,s)end end if #pool==0 then Lib:Notify({Title="Server",Text="No other servers found.",
		Type="warn"})return end local pick=pool[math.random(1,math.min(#pool,10))]Lib:JoinServer(game.PlaceId,pick.id,"a server with "..pick.playing.." players")end)
end function Lib:_BuildProfile(window)
		local tab=window:AddTab("Profile","user",true)local acc=tab:AddSubTab("Account")local me=acc:AddLeftGroupbox("Account",{Icon="user"})me:AddAvatar3D(160)
		local stDisp=me:AddStat(nil,{Text="Display name",Default=window.NameHidden and "Hidden"or LocalPlayer.DisplayName})
		local stUser=me:AddStat(nil,{Text="Username",Default=window.NameHidden and "@hidden"or ("@"..LocalPlayer.Name)})
		local stId=me:AddStat(nil,{Text="User ID",Default=window.NameHidden and "Hidden"or tostring(LocalPlayer.UserId)})
		window._ProfileStats={Display=stDisp,User=stUser,Id=stId}me:AddStat(nil,{Text="Account age",Default=LocalPlayer.AccountAge.." days"})
		me:AddStat(nil,{Text="Membership",Default=LocalPlayer.MembershipType.Name})local teamStat=me:AddStat(nil,{Text="Team",Default=LocalPlayer.Team and LocalPlayer.Team.Name or "None"})
		me:AddButtonRow({{Text="Copy username",Func=function ()Copy(LocalPlayer.Name,"Username")end},{Text="Copy user ID",Func=function ()Copy(tostring(LocalPlayer.UserId),"User ID")end},})
		local ses=acc:AddRightGroupbox("Session",{Icon="activity"})ses:AddStat(nil,{Text="Executor",Default=ExecutorName()})ses:AddStat(nil,{Text="Platform",Default=PlatformName()})
		local sTime=ses:AddStat(nil,{Text="Session",Default="0m 00s"})local sFps=ses:AddStat(nil,{Text="FPS",Default="-"})local sPing=ses:AddStat(nil,{Text="Ping",Default="-"})ses:AddDivider()
		ses:AddToggle("BuiltInAntiAFK",{Text="Anti AFK",Default=false,Tooltip="Stops Roblox from kicking you for idling."})do
				local ok,VU=pcall(function ()return Svc("VirtualUser")end)if ok and VU then
						Lib:Connect(LocalPlayer.Idled,function ()if Lib.Flags.BuiltInAntiAFK then pcall(function ()VU:CaptureController()VU:ClickButton2(Vector2.new())end)end end)
				end
		end if type(setfpscap)=="function"then
				ses:AddSlider("FpsCap",{Text="FPS cap (0 = unlimited)",Min=0,Max=240,Default=0,Callback=function (v)pcall(setfpscap,v)end})
		end
		local lic=acc:AddRightGroupbox("License",{Icon="key-round"})
		local function readKeyInfo()
			local ki=getgenv and getgenv().ZENTH_KEY_INFO
			if type(ki)=="table" then return ki end
			return nil
		end
		local function maskKey(k)
			k=tostring(k or "")
			if #k<=8 then return (k=="" and "-" or "••••") end
			local pfx=k:match("^([^%-]+)")or k:sub(1,4)
			local sfx=k:sub(-4)
			return pfx.."-••••-"..sfx
		end
		local function formatKeyStatus(ki)
			if not ki then return "Local / Dev",Lib.Theme.SubText end
			if ki.expiresAt==nil then return "Lifetime",Lib.Theme.Good end
			local rem=tonumber(ki.expiresAt)-os.time()
			if rem<=0 then return "Expired",Lib.Theme.Bad end
			if rem>=86400 then
				local d=math.floor(rem/86400)
				local h=math.floor((rem%86400)/3600)
				return string.format("%dd %dh left",d,h),Lib.Theme.Good
			elseif rem>=3600 then
				local h=math.floor(rem/3600)
				local m=math.floor((rem%3600)/60)
				return string.format("%dh %dm left",h,m),rem<7200 and Lib.Theme.Warn or Lib.Theme.Good
			else
				return string.format("%dm %ds left",math.floor(rem/60),rem%60),Lib.Theme.Warn
			end
		end
		local kInit=readKeyInfo()
		local kTierTxt=(kInit and kInit.tier=="premium" and "Premium")or (kInit and "Free")or "Unverified"
		local kTierCol=(kInit and kInit.tier=="premium" and Lib.Theme.Accent)or (kInit and Lib.Theme.Warn)or Lib.Theme.Dim
		local kStatTxt,kStatCol=formatKeyStatus(kInit)
		local licTier=lic:AddStat(nil,{Text="Tier",Default=kTierTxt})
		local licStat=lic:AddStat(nil,{Text="Status",Default=kStatTxt})
		local licCode=lic:AddStat(nil,{Text="Key",Default=kInit and maskKey(kInit.code)or "-"})
		pcall(function ()licTier:SetValue(kTierTxt,kTierCol)licStat:SetValue(kStatTxt,kStatCol)end)
		lic:AddButton({Text="Change Key",Icon="key-round",Tooltip="Clears your saved key (Zenth/key.txt) and closes Zenth so you can enter a new key",Func=function ()
			Lib:Dialog({
				Title="Change Key",
				Text="This removes your saved key (Zenth/key.txt) and closes Zenth. Re-run the loader afterwards to enter a new key.",
				Buttons={
					{Text="Cancel"},
					{Text="Change Key",Primary=true,Callback=function ()
						if delfile and isfile and isfile("Zenth/key.txt") then pcall(delfile,"Zenth/key.txt") end
						if getgenv then getgenv().ZENTH_KEY_INFO=nil end
						Lib:Notify({Title="Key Cleared",Text="Re-run the loader to enter a new key.",Type="info",Duration=3})
						task.delay(0.25,function ()if not Lib.Unloaded then Lib:Unload()end end)
					end},
				},
			})
		end})
		local srv=tab:AddSubTab("Server")local game_=srv:AddLeftGroupbox("Game",{Icon="gamepad-2"})local gName=game_:AddStat(nil,{Text="Game",Default="Loading..."})
		task.spawn(function ()local ok,r=pcall(function ()return Market:GetProductInfo(game.PlaceId).Name end)gName:SetValue(ok and Short(r,26)or "Unknown")end)
		game_:AddStat(nil,{Text="Place ID",Default=tostring(game.PlaceId)})game_:AddStat(nil,{Text="Job ID",Default=Short(game.JobId~=""and game.JobId or "Studio",14)})
		local gPlayers=game_:AddStat(nil,{Text="Players",Default="-"})local gUp=game_:AddStat(nil,{Text="Server uptime",Default="-"})
		game_:AddButtonRow({{Text="Copy PlaceId",Func=function ()Copy(tostring(game.PlaceId),"PlaceId")end},{Text="Copy JobId",Func=function ()Copy(tostring(game.JobId),"JobId")end},})
		game_:AddButton({Text="Copy join script",Icon="terminal",Func=function ()Copy(string.format("game:GetService('TeleportService'):TeleportToPlaceInstance(%d, '%s', game.Players.LocalPlayer)",
		game.PlaceId,game.JobId),"Join script")end})
		local act=srv:AddRightGroupbox("Server actions",{Icon="server"})
		act:AddButton({Text="Rejoin this server",Icon="refresh-cw",Func=function ()Lib:Dialog({Title="Rejoin",Text="Rejoin this server?",Buttons={{Text="Cancel"},{Text="Rejoin",
		Primary=true,Callback=function ()pcall(function ()if #Players:GetPlayers()<=1 then Teleport:Teleport(game.PlaceId,LocalPlayer)else Teleport:TeleportToPlaceInstance(game.PlaceId,
		game.JobId,LocalPlayer)end end)end}}})end})
		act:AddButton({Text="Join a new server",Icon="shuffle",Func=function ()pcall(function ()Teleport:Teleport(game.PlaceId,LocalPlayer)end)end})
		act:AddButton({Text="Join smallest server",Icon="users",Func=function ()HopServer(true)end})
		act:AddButton({Text="Join busiest server",Icon="users-round",Func=function ()HopServer(false)end})act:AddDivider()
		act:AddCallout("Server hopping reads the public server list, so it needs an executor with HTTP access.","info")local clock=0
		Lib:Connect(RunService.Heartbeat,function (dt)clock=clock+dt if clock<0.5 then return end clock=0 if window.ActiveTab~=tab then return end sTime:SetValue(Clock(os.clock()-Lib.
		StartTime))sFps:SetValue(tostring(Lib.FPS),Lib.FPS>=50 and Lib.Theme.Good or (Lib.FPS>=30 and Lib.Theme.Warn or Lib.Theme.Bad))local p=Lib:GetPing()sPing:SetValue(p..
		" ms",p<=80 and Lib.Theme.Good or (p<=160 and Lib.Theme.Warn or Lib.Theme.Bad))teamStat:SetValue(LocalPlayer.Team and LocalPlayer.Team.Name or "None")gPlayers:SetValue(#Players:
		GetPlayers().." / "..Players.MaxPlayers)gUp:SetValue(Clock(workspace.DistributedGameTime))
		local ki=readKeyInfo()
		local kt=(ki and ki.tier=="premium" and "Premium")or (ki and "Free")or "Unverified"
		local kc=(ki and ki.tier=="premium" and Lib.Theme.Accent)or (ki and Lib.Theme.Warn)or Lib.Theme.Dim
		local ks,ksc=formatKeyStatus(ki)
		licTier:SetValue(kt,kc)licStat:SetValue(ks,ksc)licCode:SetValue(ki and maskKey(ki.code)or "-")end)
		return tab
end
function Lib:CreateKeyGate(opts)
	opts=type(opts)=="table" and opts or {}
	local parent=self.Overlay or self.Gui
	if not parent or not parent.Parent then return nil end
	pcall(InitIcons)

	local Lighting=Svc("Lighting")
	pcall(function ()
		for _,c in ipairs(Lighting:GetChildren())do
			if c:IsA("BlurEffect") and c.Name=="ZenthKeyBlur" then c:Destroy() end
		end
	end)
	local blurFx=Instance.new("BlurEffect")
	blurFx.Name="ZenthKeyBlur"
	blurFx.Size=0
	blurFx.Enabled=true
	blurFx.Parent=Lighting
	self._KeyBlur=blurFx

	local rawTitle=tostring(opts.Title or (self.Name or "Zenth"))
	local brandName=rawTitle:gsub("%s*Key System%s*$",""):gsub("%s*Key Portal%s*$","")
	if brandName=="" then brandName="Zenth" end
	local logoUri=opts.Logo
	local defaultKey=tostring(opts.DefaultKey or "")
	local closed=false
	local busy=false
	local accepted=false
	local dotConn=nil
	local vpConn=nil
	local sheenAlive=true
	local keyState="idle" -- "idle" | "checking" | "error" | "accepted"

	local accent=Lib.Theme.Accent or Color3.fromRGB(86,182,170)
	local colGood=Lib.Theme.Good or Color3.fromRGB(79,209,139)
	local colBad=Lib.Theme.Bad or Color3.fromRGB(224,96,104)
	local colWarn=Lib.Theme.Warn or Color3.fromRGB(226,170,80)
	local colIdleA=Color3.fromRGB(232,236,242)
	local colIdleB=Color3.fromRGB(162,170,182)
	local colIdleC=Color3.fromRGB(108,116,128)
	local colBgTop=Color3.fromRGB(26,31,38)
	local colBgMid=Color3.fromRGB(13,16,21)
	local colBgBot=Color3.fromRGB(6,8,11)
	local colInput=Color3.fromRGB(7,9,12)
	local colBtnDark=Color3.fromRGB(18,21,26)
	local colBtnDarkH=Color3.fromRGB(28,32,40)
	local colToast=Color3.fromRGB(20,23,29)

	local function lerp3(cA,cB,cC,t)
		t=Clamp(t,0,1)
		if t<=0.5 then return cA:Lerp(cB,t*2) end
		return cB:Lerp(cC,(t-0.5)*2)
	end

	-- Temporarily hide noisy game ScreenGuis in PlayerGui so HUD text does not clutter
	-- behind the Key Gate (BlurEffect only blurs the 3D world, never 2D ScreenGuis).
	-- Watch Enabled so self-updating HUDs like TargetHud cannot pop back up while open.
	local hiddenGuis={}
	local hiddenConns={}
	local restoringGuis=false
	local function suppressGui(g)
		if not g:IsA("ScreenGui") or g==self.Gui or g==self.Overlay then return end
		if not g.Enabled then return end
		g.Enabled=false
		table.insert(hiddenGuis,g)
		local c=g:GetPropertyChangedSignal("Enabled"):Connect(function ()
			if not closed and not restoringGuis and g.Enabled then
				g.Enabled=false
			end
		end)
		table.insert(hiddenConns,c)
	end
	pcall(function ()
		local pg=LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
		if pg then
			for _,g in ipairs(pg:GetChildren())do suppressGui(g) end
		end
	end)
	self._KeyHiddenGuis=hiddenGuis
	self._KeyHiddenConns=hiddenConns
	local function restoreHiddenGuis()
		restoringGuis=true
		for _,c in ipairs(hiddenConns)do
			pcall(function ()c:Disconnect()end)
		end
		table.clear(hiddenConns)
		for _,g in ipairs(hiddenGuis)do
			if g and g.Parent then pcall(function ()g.Enabled=true end) end
		end
		table.clear(hiddenGuis)
		if self._KeyHiddenGuis==hiddenGuis then self._KeyHiddenGuis=nil end
		if self._KeyHiddenConns==hiddenConns then self._KeyHiddenConns=nil end
	end

	-- Detect low Roblox graphics (Quality 1-2 disables/weakens GPU BlurEffect)
	local lowGfx=false
	pcall(function ()
		local ql=UserSettings():GetService("UserGameSettings").SavedQualityLevel
		if ql==Enum.SavedQualitySetting.QualityLevel1 or ql==Enum.SavedQualitySetting.QualityLevel2 then
			lowGfx=true
		end
	end)

	-- Full-screen frosted backdrop using UIGradient + Transparency + Lighting.BlurEffect
	-- High graphics: translucent top lets creamy BlurEffect bokeh shine through.
	-- Quality 1-2 (no GPU blur in Roblox): richer velvety studio gradient hides blocky artifacts.
	local root=Sink(New("Frame",{
		Name="ZenthKeyGate",
		Size=UDim2.fromScale(1,1),
		BackgroundColor3=WHITE,
		BackgroundTransparency=1,
		BorderSizePixel=0,
		ZIndex=600,
		Parent=parent,
	}))
	local bgGrad=New("UIGradient",{
		Rotation=90,
		Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,Color3.fromRGB(32,37,46)),
			ColorSequenceKeypoint.new(0.46,Color3.fromRGB(16,19,25)),
			ColorSequenceKeypoint.new(1,Color3.fromRGB(8,10,13)),
		}),
		Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,lowGfx and 0.14 or 0.34),
			NumberSequenceKeypoint.new(0.48,lowGfx and 0.06 or 0.22),
			NumberSequenceKeypoint.new(1,lowGfx and 0.02 or 0.10),
		}),
		Parent=root,
	})

	-- Soft full-width top atmospheric tint (pure UIGradient + Transparency)
	local accentWash=New("Frame",{
		Name="AtmosphereWash",
		Size=UDim2.fromScale(1,1),
		BackgroundColor3=accent,
		BackgroundTransparency=1,
		BorderSizePixel=0,
		ZIndex=601,
		Parent=root,
	})
	New("UIGradient",{
		Rotation=90,
		Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,0.12),
			NumberSequenceKeypoint.new(0.36,0.62),
			NumberSequenceKeypoint.new(0.68,1),
			NumberSequenceKeypoint.new(1,1),
		}),
		Parent=accentWash,
	})

	-- Helper: springy press scale + optional hover scale
	local function wirePressScale(btn,scObj,pressS,hoverS)
		pressS=pressS or 0.95
		local hovering=false
		btn.MouseEnter:Connect(function ()
			hovering=true
			if hoverS and not closed then
				Tween(scObj,{Scale=hoverS},0.14,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
			end
		end)
		btn.MouseLeave:Connect(function ()
			hovering=false
			if not closed then
				Tween(scObj,{Scale=1},0.14,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
			end
		end)
		btn.MouseButton1Down:Connect(function ()
			if not closed then
				Tween(scObj,{Scale=pressS},0.07,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
			end
		end)
		btn.MouseButton1Up:Connect(function ()
			if not closed then
				Tween(scObj,{Scale=(hovering and hoverS) or 1},0.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
			end
		end)
	end

	-- Top-right minimal close button (hover rotate 90° + red tint + press scale)
	local closeBtn=New("TextButton",{
		Name="CloseKeyGate",
		Text="",
		AutoButtonColor=false,
		AnchorPoint=Vector2.new(1,0),
		Position=UDim2.new(1,-16,0,16),
		Size=UDim2.fromOffset(36,36),
		BackgroundColor3=colBtnDark,
		BackgroundTransparency=0.58,
		ZIndex=620,
		Parent=root,
	})
	Corner(closeBtn,18)
	local closeScale=New("UIScale",{Scale=1,Parent=closeBtn})
	local closeStroke=New("UIStroke",{
		Thickness=1,
		Color=WHITE,
		Transparency=0.86,
		ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
		Parent=closeBtn,
	})
	local closeIco=Lib.Icon("x",16,"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=621,Parent=closeBtn},"×")
	closeBtn.MouseEnter:Connect(function ()
		Tween(closeBtn,{BackgroundTransparency=0.22},0.12)
		Tween(closeStroke,{Color=colBad,Transparency=0.45},0.12)
		Tween(closeIco,{Rotation=90},0.22,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
		Tint(closeIco,colBad,0.12)
	end)
	closeBtn.MouseLeave:Connect(function ()
		Tween(closeBtn,{BackgroundTransparency=0.58},0.14)
		Tween(closeStroke,{Color=WHITE,Transparency=0.86},0.14)
		Tween(closeIco,{Rotation=0},0.20,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		Tint(closeIco,Lib.Theme.SubText,0.14)
	end)
	wirePressScale(closeBtn,closeScale,0.88,1.06)

	-- =========================================================================
	-- TOP FLOATING TOAST PILL (fixed padding + dynamic Lucide icons per kind!)
	-- =========================================================================
	local toastPill=New("Frame",{
		Name="KeyToastPill",
		AnchorPoint=Vector2.new(0.5,0),
		Position=UDim2.new(0.5,0,0,-52),
		Size=UDim2.new(0,0,0,32),
		AutomaticSize=Enum.AutomaticSize.X,
		BackgroundColor3=colToast,
		BackgroundTransparency=0.06,
		ZIndex=630,
		Parent=root,
	})
	Corner(toastPill,16)
	local toastScale=New("UIScale",{Scale=0.90,Parent=toastPill})
	local toastStroke=New("UIStroke",{
		Thickness=1,
		Color=WHITE,
		Transparency=0.82,
		ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
		Parent=toastPill,
	})
	-- Fixed symmetric horizontal padding (Pad signature is l, t, r, b!)
	Pad(toastPill,13,0,14,0)
	List(toastPill,7,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Center,Enum.VerticalAlignment.Center)
	local toastIcoSlot=New("Frame",{
		Name="ToastIconSlot",
		Size=UDim2.fromOffset(14,14),
		BackgroundTransparency=1,
		LayoutOrder=1,
		ZIndex=631,
		Parent=toastPill,
	})
	local toastIcons={
		success=Lib.Icon("circle-check",14,"Good",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=632,Visible=true,Parent=toastIcoSlot},"✓"),
		error=Lib.Icon("circle-x",14,"Bad",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=632,Visible=false,Parent=toastIcoSlot},"!"),
		warn=Lib.Icon("triangle-alert",14,"Warn",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=632,Visible=false,Parent=toastIcoSlot},"!"),
		info=Lib.Icon("info",14,"Accent",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=632,Visible=false,Parent=toastIcoSlot},"i"),
	}
	local toastLbl=New("TextLabel",{
		Text="Link copied",
		Font=Lib.FontBold,
		TextSize=12,
		AutomaticSize=Enum.AutomaticSize.X,
		Size=UDim2.new(0,0,1,0),
		TextYAlignment=Enum.TextYAlignment.Center,
		LayoutOrder=2,
		ZIndex=631,
		Theme={TextColor3="Text"},
		Parent=toastPill,
	})
	local toastGen=0
	local function showToast(msg,kind)
		if closed or not toastPill.Parent then return end
		toastGen=toastGen+1
		local g=toastGen
		local k=(kind=="error" or kind=="warn" or kind=="info" or kind=="success") and kind or "success"
		local tc=(k=="error" and colBad)or (k=="warn" and colWarn)or (k=="info" and accent)or colGood
		for nm,ic in pairs(toastIcons)do
			ic.Visible=(nm==k)
			if nm==k then Tint(ic,tc,0.05) end
		end
		toastLbl.Text=tostring(msg or "")
		toastScale.Scale=0.86
		Tween(toastStroke,{Color=tc:Lerp(WHITE,0.55),Transparency=0.68},0.16)
		Tween(toastPill,{Position=UDim2.new(0.5,0,0,22)},0.30,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
		Tween(toastScale,{Scale=1},0.28,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
		task.delay(2.0,function ()
			if toastGen==g and not closed and toastPill.Parent then
				Tween(toastScale,{Scale=0.92},0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
				Tween(toastPill,{Position=UDim2.new(0.5,0,0,-52)},0.22,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
			end
		end)
	end

	-- Responsive centered stage (scales cleanly on phones & tablets)
	local stage=New("Frame",{
		Name="Stage",
		AnchorPoint=Vector2.new(0.5,0.5),
		Position=UDim2.new(0.5,0,0.5,20),
		Size=UDim2.fromOffset(440,400),
		BackgroundTransparency=1,
		ZIndex=602,
		Parent=root,
	})
	local stageScale=New("UIScale",{Scale=1,Parent=stage})
	local function fitStage()
		local vp=GetViewport()
		local s=Clamp(math.min((vp.X-28)/468,(vp.Y-28)/420,1),0.56,1)
		stageScale.Scale=s
		return s
	end
	fitStage()
	vpConn=parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(function ()
		if not closed then fitStage() end
	end)

	-- =========================================================================
	-- PROCEDURAL FORGED KEY GRAPHIC (wide flush contiguous teeth + blade fade)
	-- =========================================================================
	local keyArt=New("Frame",{
		Name="KeyGraphic",
		AnchorPoint=Vector2.new(0.5,0),
		Position=UDim2.new(0.5,0,0,8),
		Size=UDim2.fromOffset(308,76),
		BackgroundTransparency=1,
		ZIndex=604,
		Parent=stage,
	})
	local keyScale=New("UIScale",{Scale=0.90,Parent=keyArt})

	-- Blade (horizontal machined shaft behind bow)
	local blade=New("Frame",{
		Name="Blade",
		Position=UDim2.fromOffset(64,19),
		Size=UDim2.fromOffset(238,25),
		BackgroundColor3=WHITE,
		BackgroundTransparency=0,
		BorderSizePixel=0,
		ZIndex=604,
		Parent=keyArt,
	})
	Corner(blade,4)
	local bladeGrad=New("UIGradient",{
		Rotation=0,
		Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,colIdleA),
			ColorSequenceKeypoint.new(0.52,colIdleB),
			ColorSequenceKeypoint.new(1,colIdleC),
		}),
		Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,0.02),
			NumberSequenceKeypoint.new(0.58,0.10),
			NumberSequenceKeypoint.new(0.84,0.34),
			NumberSequenceKeypoint.new(1,0.68),
		}),
		Parent=blade,
	})
	-- Subtle top bevel & horizontal groove along blade
	New("Frame",{
		Position=UDim2.fromOffset(4,1),
		Size=UDim2.new(1,-14,0,2),
		BackgroundColor3=WHITE,
		BackgroundTransparency=0.68,
		BorderSizePixel=0,
		ZIndex=605,
		Parent=blade,
	})
	New("Frame",{
		Position=UDim2.fromOffset(6,12),
		Size=UDim2.new(1,-18,0,1),
		BackgroundColor3=Color3.new(0,0,0),
		BackgroundTransparency=0.80,
		BorderSizePixel=0,
		ZIndex=605,
		Parent=blade,
	})

	-- Wide, flush, contiguous teeth (14 touching 15px blocks, 0px gap!)
	local TOOTH_COUNT=14
	local TOOTH_W=15
	local TOOTH_X0=76
	local TOOTH_Y0=42 -- 2px overlap into blade (bottom of blade is 44) = seamless join
	local DEFAULT_CUTS={14,18,16,8,19,14,12,17,15,20,16,13,9,6}
	local teeth={}
	local toothColorPair={colIdleA,colIdleB,colIdleC}
	for i=1,TOOTH_COUNT do
		local tx=TOOTH_X0+(i-1)*TOOTH_W
		local u=(i-0.5)/TOOTH_COUNT
		local tooth=New("Frame",{
			Name="Tooth"..i,
			AnchorPoint=Vector2.new(0,0),
			Position=UDim2.fromOffset(tx,TOOTH_Y0),
			Size=UDim2.fromOffset(TOOTH_W,0),
			BackgroundColor3=lerp3(colIdleA,colIdleB,colIdleC,u),
			BackgroundTransparency=Clamp(0.06+u*0.42,0,0.85),
			BorderSizePixel=0,
			ZIndex=604,
			Parent=keyArt,
		})
		Corner(tooth,2)
		teeth[i]=tooth
	end

	-- One-shot sheen sweep across blade
	local bladeSheen=New("Frame",{
		Size=UDim2.fromScale(1,1),
		BackgroundColor3=WHITE,
		BackgroundTransparency=0,
		BorderSizePixel=0,
		ZIndex=606,
		Parent=blade,
	})
	Corner(bladeSheen,4)
	local bsGrad=New("UIGradient",{
		Rotation=22,
		Offset=Vector2.new(-1.1,0),
		Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,1),
			NumberSequenceKeypoint.new(0.40,1),
			NumberSequenceKeypoint.new(0.50,0.30),
			NumberSequenceKeypoint.new(0.60,1),
			NumberSequenceKeypoint.new(1,1),
		}),
		Parent=bladeSheen,
	})
	local function sweepKeySheen()
		if closed or not bsGrad.Parent then return end
		bsGrad.Offset=Vector2.new(-1.1,0)
		TweenService:Create(bsGrad,TweenInfo.new(0.78,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Offset=Vector2.new(1.1,0)}):Play()
	end

	-- Key Bow (chunky rounded head on the left holding the clean Zenth emblem)
	local bow=New("Frame",{
		Name="Bow",
		Position=UDim2.fromOffset(4,1),
		Size=UDim2.fromOffset(72,72),
		BackgroundColor3=WHITE,
		BackgroundTransparency=0,
		BorderSizePixel=0,
		ZIndex=607,
		Parent=keyArt,
	})
	Corner(bow,18)
	local bowGrad=New("UIGradient",{
		Rotation=135,
		Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,colIdleA),
			ColorSequenceKeypoint.new(1,colIdleB),
		}),
		Parent=bow,
	})
	New("UIStroke",{
		Thickness=1,
		Color=WHITE,
		Transparency=0.55,
		ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
		Parent=bow,
	}):SetAttribute("curvedRim",true)
	do
		local rim=bow:FindFirstChildOfClass("UIStroke")
		if rim then
			New("UIGradient",{
				Rotation=90,
				Transparency=NumberSequence.new({
					NumberSequenceKeypoint.new(0,0.18),
					NumberSequenceKeypoint.new(0.45,0.68),
					NumberSequenceKeypoint.new(1,0.92),
				}),
				Parent=rim,
			})
		end
	end
	local hasLogo=type(logoUri)=="string" and logoUri~=""
	if hasLogo then
		local li=New("ImageLabel",{
			Name="Logo",
			AnchorPoint=Vector2.new(0.5,0.5),
			Position=UDim2.fromScale(0.5,0.5),
			Size=UDim2.fromOffset(44,44),
			BackgroundTransparency=1,
			Image=logoUri,
			ZIndex=608,
			Parent=bow,
		})
		Corner(li,11)
	else
		New("TextLabel",{
			Text=brandName:sub(1,1):upper(),
			Font=Lib.FontBold,
			TextSize=32,
			Size=UDim2.fromScale(1,1),
			TextXAlignment=CENTER,
			TextColor3=Color3.fromRGB(16,20,24),
			ZIndex=608,
			Parent=bow,
		})
	end

	local function applyKeyVisualState(stateName)
		keyState=stateName
		local cA,cB,cC,washCol,washTr
		if stateName=="checking" then
			cA=accent:Lerp(WHITE,0.34)
			cB=accent
			cC=accent:Lerp(Color3.fromRGB(18,38,40),0.48)
			washCol=accent
			washTr=0.80
			sweepKeySheen()
		elseif stateName=="error" then
			cA=colBad:Lerp(WHITE,0.22)
			cB=colBad
			cC=Color3.fromRGB(108,36,42)
			washCol=colBad
			washTr=0.82
		elseif stateName=="accepted" then
			cA=colGood:Lerp(WHITE,0.32)
			cB=colGood
			cC=Color3.fromRGB(32,102,64)
			washCol=colGood
			washTr=0.78
			sweepKeySheen()
		else
			cA=colIdleA
			cB=colIdleB
			cC=colIdleC
			washCol=accent
			washTr=0.89
		end
		toothColorPair={cA,cB,cC}
		bowGrad.Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,cA),
			ColorSequenceKeypoint.new(1,cB),
		})
		bladeGrad.Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,cA),
			ColorSequenceKeypoint.new(0.52,cB),
			ColorSequenceKeypoint.new(1,cC),
		})
		for i=1,TOOTH_COUNT do
			local u=(i-0.5)/TOOTH_COUNT
			Tween(teeth[i],{BackgroundColor3=lerp3(cA,cB,cC,u)},0.20,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
		end
		Tween(accentWash,{BackgroundColor3=washCol,BackgroundTransparency=washTr},0.32)
	end

	local function updateTeeth(txt,stagger)
		local clean=tostring(txt or ""):gsub("%s+","")
		local n=#clean
		for i=1,TOOTH_COUNT do
			local u=(i-0.5)/TOOTH_COUNT
			local h
			if n>0 then
				-- Blend deterministic character-driven silhouette with full solid tooth width
				local b=string.byte(clean,((i-1)%n)+1)
				local b2=string.byte(clean,((i*3-1)%n)+1)
				h=7+((b*7+b2*13+i*11)%16) -- 7..22px deep solid block
				if i==TOOTH_COUNT then h=math.min(h,10) end
				if i==TOOTH_COUNT-1 then h=math.min(h,14) end
			else
				h=DEFAULT_CUTS[i] or 12
			end
			local tr=Clamp((n>0 and 0.04 or 0.14)+u*0.42,0,0.82)
			local function applyOne()
				if closed or not teeth[i] or not teeth[i].Parent then return end
				Tween(teeth[i],{
					Size=UDim2.fromOffset(TOOTH_W,h),
					BackgroundTransparency=tr,
				},stagger and 0.24 or 0.18,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
			end
			if stagger then
				task.delay((i-1)*0.015,applyOne)
			else
				applyOne()
			end
		end
	end

	-- Centered brand title + dynamic subtitle
	local titleLbl=New("TextLabel",{
		Name="BrandTitle",
		Text=brandName,
		Font=Lib.FontBold,
		TextSize=29,
		Position=UDim2.fromOffset(0,104),
		Size=UDim2.new(1,0,0,34),
		TextXAlignment=CENTER,
		TextColor3=WHITE,
		TextTransparency=1,
		ZIndex=604,
		Parent=stage,
	})
	local subLbl=New("TextLabel",{
		Name="Subtitle",
		Text="Key required",
		Font=Lib.Font,
		TextSize=13,
		Position=UDim2.fromOffset(0,139),
		Size=UDim2.new(1,0,0,20),
		TextXAlignment=CENTER,
		TextTransparency=1,
		ZIndex=604,
		Theme={TextColor3="SubText"},
		Parent=stage,
	})

	-- =========================================================================
	-- FORM AREA (fades cleanly on "You're in")
	-- =========================================================================
	local formWrap=New("Frame",{
		Name="FormWrap",
		AnchorPoint=Vector2.new(0.5,0),
		Position=UDim2.new(0.5,0,0,188),
		Size=UDim2.fromOffset(378,200),
		BackgroundTransparency=1,
		ZIndex=604,
		Parent=stage,
	})

	-- Recessed obsidian input pill with animated focus stroke + inline Paste
	local boxWrap=New("Frame",{
		Name="InputBox",
		Position=UDim2.fromOffset(0,0),
		Size=UDim2.new(1,0,0,46),
		BackgroundColor3=colInput,
		BackgroundTransparency=0.06,
		ZIndex=604,
		Parent=formWrap,
	})
	Corner(boxWrap,12)
	local boxStroke=New("UIStroke",{
		Thickness=1,
		Color=WHITE,
		Transparency=0.80,
		ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
		Parent=boxWrap,
	})
	local keyBox=New("TextBox",{
		Text=defaultKey,
		PlaceholderText="Paste your key",
		PlaceholderColor3=Lib.Theme.Dim,
		Font=Lib.FontBold,
		TextSize=13,
		ClearTextOnFocus=false,
		Position=UDim2.fromOffset(16,0),
		Size=UDim2.new(1,-98,1,0),
		TextXAlignment=LEFT,
		ZIndex=605,
		Theme={TextColor3="Text"},
		Parent=boxWrap,
	})

	local pasteBtn=New("TextButton",{
		Text="",
		AutoButtonColor=false,
		AnchorPoint=Vector2.new(1,0.5),
		Position=UDim2.new(1,-7,0.5,0),
		Size=UDim2.fromOffset(70,32),
		BackgroundColor3=colBtnDark,
		BackgroundTransparency=0.14,
		ZIndex=606,
		Parent=boxWrap,
	})
	Corner(pasteBtn,8)
	local pasteScale=New("UIScale",{Scale=1,Parent=pasteBtn})
	local pasteStroke=New("UIStroke",{
		Thickness=1,
		Color=WHITE,
		Transparency=0.86,
		ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
		Parent=pasteBtn,
	})
	local pasteIcoSlot=New("Frame",{
		AnchorPoint=Vector2.new(0,0.5),
		Position=UDim2.new(0,9,0.5,0),
		Size=UDim2.fromOffset(13,13),
		BackgroundTransparency=1,
		ZIndex=607,
		Parent=pasteBtn,
	})
	local pasteIco=Lib.Icon("clipboard",13,"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=607,Parent=pasteIcoSlot})
	local pasteOkIco=Lib.Icon("clipboard-check",13,"Good",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Visible=false,ZIndex=607,Parent=pasteIcoSlot},"✓")
	local pasteClrIco=Lib.Icon("x",13,"SubText",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Visible=false,ZIndex=607,Parent=pasteIcoSlot},"×")
	local pasteTxt=New("TextLabel",{
		Text="Paste",
		Font=Lib.FontBold,
		TextSize=11,
		Position=UDim2.fromOffset(26,0),
		Size=UDim2.new(1,-30,1,0),
		TextXAlignment=LEFT,
		ZIndex=607,
		Theme={TextColor3="Text"},
		Parent=pasteBtn,
	})
	local pasteConfirming=false
	local function syncPasteMode()
		if pasteConfirming then return end
		local hasTxt=(keyBox.Text:gsub("%s+","")~="")
		pasteIco.Visible=not hasTxt
		pasteOkIco.Visible=false
		pasteClrIco.Visible=hasTxt
		pasteTxt.Text=hasTxt and "Clear" or "Paste"
		pasteTxt.TextColor3=hasTxt and Lib.Theme.SubText or Lib.Theme.Text
	end
	pasteBtn.MouseEnter:Connect(function ()
		local hasTxt=(keyBox.Text:gsub("%s+","")~="") and not pasteConfirming
		Tween(pasteBtn,{BackgroundColor3=colBtnDarkH,BackgroundTransparency=0.04},0.12)
		Tween(pasteStroke,{Color=hasTxt and colBad or WHITE,Transparency=hasTxt and 0.62 or 0.72},0.12)
		if hasTxt then
			Tint(pasteClrIco,colBad,0.12)
			Tween(pasteTxt,{TextColor3=colBad:Lerp(WHITE,0.25)},0.12)
		else
			Tint(pasteIco,WHITE,0.12)
		end
	end)
	pasteBtn.MouseLeave:Connect(function ()
		Tween(pasteBtn,{BackgroundColor3=colBtnDark,BackgroundTransparency=0.14},0.14)
		Tween(pasteStroke,{Color=WHITE,Transparency=0.86},0.14)
		Tint(pasteIco,Lib.Theme.SubText,0.14)
		Tint(pasteClrIco,Lib.Theme.SubText,0.14)
		syncPasteMode()
	end)
	wirePressScale(pasteBtn,pasteScale,0.92,1.03)

	-- =========================================================================
	-- FULL-PILL ACTION BUTTONS: Get key (glass)  |  Redeem (sheen + spinner)
	-- =========================================================================
	local btnRow=New("Frame",{Position=UDim2.fromOffset(0,60),Size=UDim2.new(1,0,0,44),BackgroundTransparency=1,ZIndex=604,Parent=formWrap})

	local getKeyBtn=New("TextButton",{
		Text="",
		AutoButtonColor=false,
		Size=UDim2.new(0.45,-6,1,0),
		BackgroundColor3=colBtnDark,
		BackgroundTransparency=0.36,
		ZIndex=604,
		Parent=btnRow,
	})
	Corner(getKeyBtn,22)
	local gkScale=New("UIScale",{Scale=1,Parent=getKeyBtn})
	local gkStroke=New("UIStroke",{
		Thickness=1,
		Color=WHITE,
		Transparency=0.68,
		ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
		Parent=getKeyBtn,
	})
	New("UIGradient",{
		Rotation=90,
		Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,0.22),
			NumberSequenceKeypoint.new(0.55,0.62),
			NumberSequenceKeypoint.new(1,0.88),
		}),
		Parent=gkStroke,
	})
	local gkWrap=New("Frame",{
		AnchorPoint=Vector2.new(0.5,0.5),
		Position=UDim2.fromScale(0.5,0.5),
		Size=UDim2.new(0,0,1,0),
		AutomaticSize=Enum.AutomaticSize.X,
		BackgroundTransparency=1,
		ZIndex=605,
		Parent=getKeyBtn,
	})
	List(gkWrap,6,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Center,Enum.VerticalAlignment.Center)
	local gkLbl=New("TextLabel",{
		Text="Get key",
		Font=Lib.FontBold,
		TextSize=13,
		AutomaticSize=Enum.AutomaticSize.X,
		Size=UDim2.new(0,0,1,0),
		TextColor3=WHITE,
		LayoutOrder=1,
		ZIndex=605,
		Parent=gkWrap,
	})
	local gkArrowSlot=New("Frame",{Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,LayoutOrder=2,ZIndex=605,Parent=gkWrap})
	local gkArrow=Lib.Icon("arrow-up-right",14,"Text",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=605,Parent=gkArrowSlot},"↗")
	local gkCheck=Lib.Icon("check",14,"Good",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Visible=false,ZIndex=605,Parent=gkArrowSlot},"✓")
	local gkCopied=false
	getKeyBtn.MouseEnter:Connect(function ()
		if gkCopied then return end
		Tween(getKeyBtn,{BackgroundColor3=colBtnDarkH,BackgroundTransparency=0.18},0.12)
		Tween(gkStroke,{Transparency=0.42},0.12)
		Tween(gkArrow,{Position=UDim2.new(0.5,2,0.5,-2)},0.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
		Tint(gkArrow,accent:Lerp(WHITE,0.35),0.12)
	end)
	getKeyBtn.MouseLeave:Connect(function ()
		if gkCopied then return end
		Tween(getKeyBtn,{BackgroundColor3=colBtnDark,BackgroundTransparency=0.36},0.14)
		Tween(gkStroke,{Transparency=0.68},0.14)
		Tween(gkArrow,{Position=UDim2.fromScale(0.5,0.5)},0.14,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		Tint(gkArrow,WHITE,0.14)
	end)
	if AttachRipple then pcall(AttachRipple,getKeyBtn) end
	wirePressScale(getKeyBtn,gkScale,0.95,1.02)

	-- Soft ambient shadow under Redeem when active
	local rdShadow=New("Frame",{
		Name="RedeemShadow",
		AnchorPoint=Vector2.new(1,0),
		Position=UDim2.new(1,0,0,4),
		Size=UDim2.new(0.55,-6,1,0),
		BackgroundColor3=accent,
		BackgroundTransparency=1,
		BorderSizePixel=0,
		ZIndex=603,
		Parent=btnRow,
	})
	Corner(rdShadow,22)

	local redeemBtn=New("TextButton",{
		Text="",
		AutoButtonColor=false,
		AnchorPoint=Vector2.new(1,0),
		Position=UDim2.fromScale(1,0),
		Size=UDim2.new(0.55,-6,1,0),
		BackgroundColor3=WHITE,
		BackgroundTransparency=0.04,
		ClipsDescendants=true,
		ZIndex=604,
		Parent=btnRow,
	})
	Corner(redeemBtn,22)
	local rdScale=New("UIScale",{Scale=1,Parent=redeemBtn})
	local rdGrad=New("UIGradient",{
		Rotation=0,
		Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,Color3.fromRGB(52,58,66)),
			ColorSequenceKeypoint.new(1,Color3.fromRGB(34,38,44)),
		}),
		Parent=redeemBtn,
	})
	local rdStroke=New("UIStroke",{
		Thickness=1,
		Color=WHITE,
		Transparency=0.72,
		ApplyStrokeMode=Enum.ApplyStrokeMode.Border,
		Parent=redeemBtn,
	})
	New("UIGradient",{
		Rotation=90,
		Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,0.18),
			NumberSequenceKeypoint.new(0.55,0.62),
			NumberSequenceKeypoint.new(1,0.90),
		}),
		Parent=rdStroke,
	})
	-- Diagonal sheen glint sweeping across Redeem on ready/hover
	local rdSheen=New("Frame",{
		Size=UDim2.fromScale(1,1),
		BackgroundColor3=WHITE,
		BackgroundTransparency=0,
		BorderSizePixel=0,
		ZIndex=605,
		Parent=redeemBtn,
	})
	Corner(rdSheen,22)
	local rdSheenGrad=New("UIGradient",{
		Rotation=22,
		Offset=Vector2.new(-1.2,0),
		Transparency=NumberSequence.new({
			NumberSequenceKeypoint.new(0,1),
			NumberSequenceKeypoint.new(0.38,1),
			NumberSequenceKeypoint.new(0.50,0.48),
			NumberSequenceKeypoint.new(0.62,1),
			NumberSequenceKeypoint.new(1,1),
		}),
		Parent=rdSheen,
	})
	local function sweepRedeemSheen()
		if closed or not rdSheenGrad.Parent then return end
		rdSheenGrad.Offset=Vector2.new(-1.2,0)
		TweenService:Create(rdSheenGrad,TweenInfo.new(0.62,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Offset=Vector2.new(1.2,0)}):Play()
	end

	local rdContent=New("Frame",{
		AnchorPoint=Vector2.new(0.5,0.5),
		Position=UDim2.fromScale(0.5,0.5),
		Size=UDim2.new(0,0,1,0),
		AutomaticSize=Enum.AutomaticSize.X,
		BackgroundTransparency=1,
		ZIndex=606,
		Parent=redeemBtn,
	})
	List(rdContent,7,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Center,Enum.VerticalAlignment.Center)
	local rdSpinSlot=New("Frame",{Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,Visible=false,LayoutOrder=1,ZIndex=606,Parent=rdContent})
	local rdSpinner=Lib.Icon("loader-circle",14,"OnAccent",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=606,Parent=rdSpinSlot},"↻")
	local redeemLbl=New("TextLabel",{
		Text="Redeem",
		Font=Lib.FontBold,
		TextSize=13,
		AutomaticSize=Enum.AutomaticSize.X,
		Size=UDim2.new(0,0,1,0),
		TextXAlignment=CENTER,
		TextColor3=WHITE,
		TextTransparency=0.45,
		LayoutOrder=2,
		ZIndex=606,
		Parent=rdContent,
	})
	local wasReady=false
	redeemBtn.MouseEnter:Connect(function ()
		if wasReady and not busy and not accepted then
			sweepRedeemSheen()
			Tween(rdShadow,{BackgroundTransparency=0.72},0.16)
		end
	end)
	redeemBtn.MouseLeave:Connect(function ()
		Tween(rdShadow,{BackgroundTransparency=wasReady and 0.84 or 1},0.18)
	end)
	if AttachRipple then pcall(AttachRipple,redeemBtn) end
	wirePressScale(redeemBtn,rdScale,0.95,1.02)

	local function setRedeemGrad(c1,c2)
		rdGrad.Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,c1),
			ColorSequenceKeypoint.new(1,c2),
		})
	end

	local function syncRedeemReady()
		if busy or accepted then return end
		local hasText=(keyBox.Text:gsub("%s+","")~="")
		if hasText then
			setRedeemGrad(accent:Lerp(WHITE,0.78),accent:Lerp(Color3.fromRGB(28,118,112),0.14))
			Tween(redeemBtn,{BackgroundTransparency=0},0.16)
			Tween(rdStroke,{Transparency=0.35},0.16)
			Tween(rdShadow,{BackgroundColor3=accent,BackgroundTransparency=0.84},0.20)
			Tween(redeemLbl,{TextColor3=Color3.fromRGB(10,16,18),TextTransparency=0},0.16)
			if not wasReady then
				wasReady=true
				sweepRedeemSheen()
			end
		else
			wasReady=false
			setRedeemGrad(Color3.fromRGB(52,58,66),Color3.fromRGB(34,38,44))
			Tween(redeemBtn,{BackgroundTransparency=0.22},0.16)
			Tween(rdStroke,{Transparency=0.72},0.16)
			Tween(rdShadow,{BackgroundTransparency=1},0.18)
			Tween(redeemLbl,{TextColor3=WHITE,TextTransparency=0.48},0.16)
		end
	end

	-- Centered helper/status line with vertical-centered Lucide icon
	local statusRow=New("Frame",{
		AnchorPoint=Vector2.new(0.5,0),
		Position=UDim2.new(0.5,0,0,120),
		Size=UDim2.new(0,0,0,18),
		AutomaticSize=Enum.AutomaticSize.X,
		BackgroundTransparency=1,
		ZIndex=604,
		Parent=formWrap,
	})
	List(statusRow,6,Enum.FillDirection.Horizontal,Enum.HorizontalAlignment.Center,Enum.VerticalAlignment.Center)
	local stIcoSlot=New("Frame",{Size=UDim2.fromOffset(13,13),BackgroundTransparency=1,LayoutOrder=1,ZIndex=604,Parent=statusRow})
	local stIcons={
		info=Lib.Icon("info",13,"Dim",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=604,Visible=true,Parent=stIcoSlot},"i"),
		success=Lib.Icon("circle-check",13,"Good",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=604,Visible=false,Parent=stIcoSlot},"✓"),
		error=Lib.Icon("circle-x",13,"Bad",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=604,Visible=false,Parent=stIcoSlot},"!"),
		warn=Lib.Icon("triangle-alert",13,"Warn",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),ZIndex=604,Visible=false,Parent=stIcoSlot},"!"),
	}
	local statusLbl=New("TextLabel",{
		Text="Get a key, paste it in, then redeem.",
		Font=Lib.Font,
		TextSize=11,
		AutomaticSize=Enum.AutomaticSize.X,
		Size=UDim2.new(0,0,1,0),
		TextXAlignment=CENTER,
		TextYAlignment=Enum.TextYAlignment.Center,
		LayoutOrder=2,
		ZIndex=604,
		Theme={TextColor3="Dim"},
		Parent=statusRow,
	})

	-- =========================================================================
	-- JOIN THE DISCORD (pure text link — NO pill box, NO border, NO icon!)
	-- Hover brightens + center-out animated Accent underline; press scales down.
	-- =========================================================================
	local discBtn=New("TextButton",{
		Name="JoinDiscordLink",
		Text="",
		AutoButtonColor=false,
		AnchorPoint=Vector2.new(0.5,0),
		Position=UDim2.new(0.5,0,0,154),
		Size=UDim2.new(0,0,0,28),
		AutomaticSize=Enum.AutomaticSize.X,
		BackgroundTransparency=1,
		ZIndex=604,
		Parent=formWrap,
	})
	Pad(discBtn,6,0,6,0)
	local discScale=New("UIScale",{Scale=1,Parent=discBtn})
	local discLbl=New("TextLabel",{
		Text="Join the Discord",
		Font=Lib.FontBold,
		TextSize=12,
		AutomaticSize=Enum.AutomaticSize.X,
		Size=UDim2.new(0,0,1,0),
		TextXAlignment=CENTER,
		TextYAlignment=Enum.TextYAlignment.Center,
		TextColor3=WHITE,
		ZIndex=605,
		Parent=discBtn,
	})
	local discGrad=New("UIGradient",{
		Rotation=0,
		Offset=Vector2.new(-1,0),
		Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,Lib.Theme.SubText),
			ColorSequenceKeypoint.new(0.42,Lib.Theme.SubText),
			ColorSequenceKeypoint.new(0.50,WHITE),
			ColorSequenceKeypoint.new(0.58,Lib.Theme.SubText),
			ColorSequenceKeypoint.new(1,Lib.Theme.SubText),
		}),
		Parent=discLbl,
	})
	local discLine=New("Frame",{
		Name="HoverUnderline",
		AnchorPoint=Vector2.new(0.5,1),
		Position=UDim2.new(0.5,0,1,-3),
		Size=UDim2.new(0,0,0,1.5),
		BackgroundColor3=accent,
		BackgroundTransparency=0.1,
		BorderSizePixel=0,
		ZIndex=605,
		Parent=discBtn,
	})
	Corner(discLine,1)
	discBtn.MouseEnter:Connect(function ()
		discGrad.Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,Lib.Theme.Text),
			ColorSequenceKeypoint.new(0.40,Lib.Theme.Text),
			ColorSequenceKeypoint.new(0.50,WHITE),
			ColorSequenceKeypoint.new(0.60,Lib.Theme.Text),
			ColorSequenceKeypoint.new(1,Lib.Theme.Text),
		})
		discGrad.Offset=Vector2.new(-1,0)
		TweenService:Create(discGrad,TweenInfo.new(0.55,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Offset=Vector2.new(1,0)}):Play()
		Tween(discLine,{Size=UDim2.new(1,0,0,1.5),BackgroundTransparency=0.05},0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
	end)
	discBtn.MouseLeave:Connect(function ()
		discGrad.Color=ColorSequence.new({
			ColorSequenceKeypoint.new(0,Lib.Theme.SubText),
			ColorSequenceKeypoint.new(1,Lib.Theme.SubText),
		})
		Tween(discLine,{Size=UDim2.new(0,0,0,1.5),BackgroundTransparency=0.4},0.16,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
	end)
	wirePressScale(discBtn,discScale,0.93,1.04)

	-- Keep keyboard clear on mobile!
	keyBox.Focused:Connect(function ()
		Tween(boxStroke,{Color=accent,Transparency=0.22,Thickness=1.25},0.14)
		if Lib.Touch then
			Tween(stage,{Position=UDim2.new(0.5,0,0.34,0)},0.24,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		end
	end)
	keyBox:GetPropertyChangedSignal("Text"):Connect(function ()
		updateTeeth(keyBox.Text,false)
		syncRedeemReady()
		syncPasteMode()
		if keyState=="error" and not busy then
			applyKeyVisualState("idle")
		end
	end)

	local function shakeError()
		task.spawn(function ()
			Tween(boxStroke,{Color=colBad,Transparency=0.12,Thickness=1.25},0.08)
			setRedeemGrad(colBad:Lerp(WHITE,0.32),colBad)
			Tween(rdShadow,{BackgroundColor3=colBad,BackgroundTransparency=0.80},0.10)
			for _,ox in ipairs({-9,9,-7,7,-4,4,0})do
				if closed or not keyArt.Parent then break end
				Tween(keyArt,{Position=UDim2.new(0.5,ox,0,8)},0.042,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
				Tween(boxWrap,{Position=UDim2.fromOffset(ox,0)},0.042,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
				Tween(btnRow,{Position=UDim2.fromOffset(ox*0.6,60)},0.042,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut)
				task.wait(0.042)
			end
			if keyArt.Parent then keyArt.Position=UDim2.new(0.5,0,0,8) end
			if boxWrap.Parent then boxWrap.Position=UDim2.fromOffset(0,0) end
			if btnRow.Parent then btnRow.Position=UDim2.fromOffset(0,60) end
			task.delay(0.75,function ()
				if not closed and boxStroke.Parent and keyState=="error" then
					Tween(boxStroke,{Color=WHITE,Transparency=0.80,Thickness=1},0.22)
					syncRedeemReady()
				end
			end)
		end)
	end

	local function stopDotAnim()
		if dotConn then dotConn:Disconnect() dotConn=nil end
	end

	local api={}
	function api:Toast(msg,kind)
		showToast(msg,kind)
	end
	function api:SetStatus(msg,kind)
		if not statusLbl or not statusLbl.Parent then return end
		local sMsg=tostring(msg or "")
		local k=(kind=="success" or kind=="error" or kind=="warn" or kind=="info") and kind or "info"
		local col=(k=="success" and colGood)or (k=="error" and colBad)or (k=="warn" and colWarn)or (kind=="info" and accent)or Lib.Theme.Dim
		for nm,ic in pairs(stIcons)do
			ic.Visible=(nm==k)
			if nm==k then Tint(ic,col,0.08) end
		end
		statusLbl.Text=sMsg
		statusLbl.TextColor3=col
		statusLbl.TextTransparency=0.55
		Tween(statusLbl,{TextTransparency=0},0.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
		if sMsg:lower():find("copied",1,true) then
			showToast(sMsg:gsub("!.*$",""),kind or "success")
		end
	end
	function api:SetBusy(state)
		busy=state==true
		stopDotAnim()
		redeemBtn.Active=not busy
		if busy then
			applyKeyVisualState("checking")
			setRedeemGrad(accent:Lerp(WHITE,0.52),accent)
			Tween(redeemBtn,{BackgroundTransparency=0.04},0.14)
			Tween(rdShadow,{BackgroundColor3=accent,BackgroundTransparency=0.78},0.16)
			Tween(redeemLbl,{TextColor3=Color3.fromRGB(10,16,18),TextTransparency=0},0.14)
			rdSpinSlot.Visible=true
			Tint(rdSpinner,Color3.fromRGB(10,16,18),0.05)
			redeemLbl.Text="Verifying"
			local t0=os.clock()
			dotConn=RunService.Heartbeat:Connect(function ()
				if closed or not busy or not rdSpinner.Parent then stopDotAnim() return end
				rdSpinner.Rotation=((os.clock()-t0)*290)%360
			end)
		else
			rdSpinSlot.Visible=false
			rdSpinner.Rotation=0
			redeemLbl.Text="Redeem"
			syncRedeemReady()
		end
	end
	function api:Destroy()
		if closed then return end
		closed=true
		sheenAlive=false
		stopDotAnim()
		restoreHiddenGuis()
		if vpConn then pcall(function ()vpConn:Disconnect()end) vpConn=nil end
		if blurFx and blurFx.Parent then
			TweenService:Create(blurFx,TweenInfo.new(0.24,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{Size=0}):Play()
			task.delay(0.26,function () pcall(function ()blurFx:Destroy()end) end)
		end
		if Lib._KeyBlur==blurFx then Lib._KeyBlur=nil end
		if root and root.Parent then
			Tween(stageScale,{Scale=stageScale.Scale*0.93},0.20,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
			Tween(accentWash,{BackgroundTransparency=1},0.18)
			Tween(root,{BackgroundTransparency=1},0.24,Enum.EasingStyle.Quad,Enum.EasingDirection.In)
			task.delay(0.26,function ()if root and root.Parent then pcall(function ()root:Destroy()end)end end)
		end
	end

	local function fadeFormAndShowSuccess(msg)
		accepted=true
		rdSpinSlot.Visible=false
		applyKeyVisualState("accepted")
		redeemLbl.Text="Key accepted"
		setRedeemGrad(colGood:Lerp(WHITE,0.45),colGood)
		Tween(rdShadow,{BackgroundColor3=colGood,BackgroundTransparency=0.72},0.16)
		Tween(redeemBtn,{BackgroundTransparency=0},0.15)
		Tween(redeemLbl,{TextColor3=Color3.fromRGB(8,18,14),TextTransparency=0},0.15)
		task.delay(0.28,function ()
			if closed or not stage.Parent then return end
			for _,d in ipairs(formWrap:GetDescendants())do
				if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
					Tween(d,{TextTransparency=1},0.22)
				end
				if d:IsA("ImageLabel") then Tween(d,{ImageTransparency=1},0.22) end
				if d:IsA("UIStroke") then Tween(d,{Transparency=1},0.18) end
				if d:IsA("Frame") or d:IsA("TextButton") then
					if d.BackgroundTransparency<1 then Tween(d,{BackgroundTransparency=1},0.20) end
				end
			end
			Tween(keyArt,{Position=UDim2.new(0.5,0,0,82)},0.44,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
			Tween(keyScale,{Scale=1.08},0.44,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
			Tween(titleLbl,{Position=UDim2.fromOffset(0,174)},0.44,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
			Tween(subLbl,{Position=UDim2.fromOffset(0,210)},0.44,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
			titleLbl.Text="You're in"
			local cleanSub=tostring(msg or "Loading the script")
				:gsub("%s*[—%-]+%s*Launching.*$","")
				:gsub("^Premium%s*·%s*","Premium · ")
				:gsub("^Free%s*·%s*","Free · ")
			subLbl.Text=cleanSub..". Loading the script"
			subLbl.TextColor3=colGood:Lerp(Lib.Theme.Text,0.35)
		end)
	end

	local function doVerify()
		if busy or closed or accepted then return end
		local key=tostring(keyBox.Text or ""):gsub("^%s+",""):gsub("%s+$","")
		if key=="" then
			applyKeyVisualState("error")
			api:SetStatus("Please paste your key first.","warn")
			shakeError()
			return
		end
		if type(opts.OnVerify)~="function" then
			api:SetStatus("No key server configured yet.","warn")
			return
		end
		api:SetBusy(true)
		api:SetStatus("Checking your key...","info")
		task.spawn(function ()
			local okCall,okRes,msg=pcall(opts.OnVerify,key)
			if closed then return end
			api:SetBusy(false)
			if okCall and okRes then
				fadeFormAndShowSuccess(msg)
				task.wait(1.05)
				api:Destroy()
				if type(opts.OnSuccess)=="function" then pcall(opts.OnSuccess,key,msg) end
			else
				applyKeyVisualState("error")
				shakeError()
				api:SetStatus(tostring(okCall and (msg or "That key doesn't exist. Check it or get a new one.") or okRes),"error")
			end
		end)
	end

	keyBox.FocusLost:Connect(function (enterPressed)
		if keyState~="error" then
			Tween(boxStroke,{Color=WHITE,Transparency=0.80,Thickness=1},0.16)
		end
		if Lib.Touch then
			Tween(stage,{Position=UDim2.new(0.5,0,0.5,0)},0.24,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
		end
		if enterPressed then doVerify() end
	end)
	pasteBtn.Activated:Connect(function ()
		local hasTxt=(keyBox.Text:gsub("%s+","")~="")
		if hasTxt and not pasteConfirming then
			keyBox.Text=""
			pasteScale.Scale=0.92
			Tween(pasteScale,{Scale=1},0.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
			syncPasteMode()
			return
		end
		local okC,clip=pcall(function ()if getclipboard then return getclipboard()end end)
		if okC and type(clip)=="string" and clip~="" then
			pasteConfirming=true
			keyBox.Text=clip:gsub("%s+","")
			pasteTxt.Text="Done"
			pasteTxt.TextColor3=colGood
			pasteIco.Visible=false
			pasteClrIco.Visible=false
			pasteOkIco.Visible=true
			Tint(pasteOkIco,colGood,0.06)
			Tween(pasteStroke,{Color=colGood,Transparency=0.50},0.14)
			pasteScale.Scale=1.06
			Tween(pasteScale,{Scale=1},0.22,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
			showToast("Pasted from clipboard","success")
			task.delay(1.15,function ()
				pasteConfirming=false
				if pasteTxt and pasteTxt.Parent then
					Tween(pasteStroke,{Color=WHITE,Transparency=0.86},0.18)
					syncPasteMode()
				end
			end)
		else
			showToast("Clipboard is empty","warn")
		end
	end)
	redeemBtn.Activated:Connect(doVerify)
	getKeyBtn.Activated:Connect(function ()
		if type(opts.OnGetFreeKey)=="function" then
			pcall(opts.OnGetFreeKey,api)
			if not closed and gkLbl.Parent then
				gkCopied=true
				gkArrow.Visible=false
				gkCheck.Visible=true
				gkLbl.Text="Copied"
				Tween(gkLbl,{TextColor3=colGood:Lerp(WHITE,0.22)},0.12)
				Tween(gkStroke,{Color=colGood,Transparency=0.45},0.14)
				Tween(getKeyBtn,{BackgroundTransparency=0.22},0.14)
				task.delay(1.35,function ()
					gkCopied=false
					if closed or not gkLbl.Parent then return end
					gkCheck.Visible=false
					gkArrow.Visible=true
					gkArrow.Position=UDim2.fromScale(0.5,0.5)
					Tint(gkArrow,WHITE,0.14)
					gkLbl.Text="Get key"
					Tween(gkLbl,{TextColor3=WHITE},0.14)
					Tween(gkStroke,{Color=WHITE,Transparency=0.68},0.16)
					Tween(getKeyBtn,{BackgroundColor3=colBtnDark,BackgroundTransparency=0.36},0.16)
				end)
			end
		else
			showToast("Free key URL not configured","warn")
		end
	end)
	discBtn.Activated:Connect(function ()
		Tween(discLine,{BackgroundColor3=WHITE},0.08)
		task.delay(0.18,function ()
			if discLine and discLine.Parent then Tween(discLine,{BackgroundColor3=accent},0.22) end
		end)
		if type(opts.OnBuyPremium)=="function" then
			pcall(opts.OnBuyPremium,api)
		else
			showToast("Discord link not configured","warn")
		end
	end)
	closeBtn.Activated:Connect(function ()
		api:Destroy()
		if type(opts.OnClose)=="function" then pcall(opts.OnClose) end
	end)

	-- Staggered entrance (stronger Lighting.BlurEffect + airy UIGradient scrim + teeth cascade)
	syncRedeemReady()
	syncPasteMode()
	TweenService:Create(blurFx,TweenInfo.new(0.45,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=38}):Play()
	Tween(root,{BackgroundTransparency=0},0.34,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
	Tween(accentWash,{BackgroundTransparency=0.84},0.48,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
	Tween(stage,{Position=UDim2.new(0.5,0,0.5,0)},0.40,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
	Tween(keyScale,{Scale=1},0.44,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
	task.delay(0.08,function ()
		if closed then return end
		updateTeeth(defaultKey,true)
		Tween(titleLbl,{TextTransparency=0},0.28,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
	end)
	task.delay(0.16,function ()
		if closed then return end
		Tween(subLbl,{TextTransparency=0},0.26,Enum.EasingStyle.Quad,Enum.EasingDirection.Out)
		Tween(formWrap,{Position=UDim2.new(0.5,0,0,174)},0.34,Enum.EasingStyle.Quint,Enum.EasingDirection.Out)
	end)
	task.delay(0.40,sweepKeySheen)

	-- Subtle periodic sheen sweep so the forged key stays alive while idle
	task.spawn(function ()
		while sheenAlive and not closed do
			task.wait(5.8)
			if sheenAlive and not closed and not busy then
				sweepKeySheen()
			end
		end
	end)

	if defaultKey~="" and opts.AutoVerify~=false and type(opts.OnVerify)=="function" then
		task.defer(doVerify)
	end
	return api
end
STAGE.Lib_Unload_1=function (self)
		if self.Unloaded then return end self.Unloaded=true
		pcall(function ()self:ClosePopup()end)
		if self.OnUnload then Safe(self.OnUnload)end
		if self.ChatObj then self.ChatObj.Alive=false end
		for t,st in pairs(_ActiveSmoothDrags)do
			if type(st)=="table" then
				if st.conn then pcall(function ()st.conn:Disconnect()end)end
				if st.mc then pcall(function ()st.mc:Disconnect()end)end
				if st.ec then pcall(function ()st.ec:Disconnect()end)end
			else pcall(function ()st:Disconnect()end)end
			_ActiveSmoothDrags[t]=nil
		end
		if type(self._Modals)=="table" then
			for _,m in ipairs(self._Modals)do if m and m.Destroy then pcall(m.Destroy,m)end end self._Modals={}
		end
		if self._KeyHiddenConns then for _,c in ipairs(self._KeyHiddenConns)do pcall(function ()c:Disconnect()end)end self._KeyHiddenConns=nil end
		if self._KeyHiddenGuis then for _,g in ipairs(self._KeyHiddenGuis)do if g and g.Parent then pcall(function ()g.Enabled=true end)end end self._KeyHiddenGuis=nil end
		if self._KeyBlur then pcall(function ()self._KeyBlur:Destroy()end)self._KeyBlur=nil end
		if self.Preview then self.Preview.Alive=false end
		if type(self.Connections)=="table" then
			for _,c in ipairs(self.Connections)do pcall(function ()c:Disconnect()end)end self.Connections={}
		end
		self.Rainbows={}
		local function _nukeGui(g)
			if not g then return end
			pcall(function ()g.Enabled=false end)
			pcall(function ()g.Parent=nil end)
			pcall(function ()g:Destroy()end)
		end
		_nukeGui(self.Gui)
		_nukeGui(self.Overlay)
		_nukeGui(self.ProbeGui)
		if getgenv and getgenv().__AetherUI==self then getgenv().__AetherUI=nil end
end
Lib.Unload = STAGE.Lib_Unload_1
return Lib
