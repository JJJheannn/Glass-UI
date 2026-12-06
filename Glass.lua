local Players = cloneref(game:GetService("Players"))
local TweenService = cloneref(game:GetService("TweenService"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local HttpService = cloneref(game:GetService("HttpService"))
local Lighting = cloneref(game:GetService("Lighting"))
local RunService = cloneref(game:GetService("RunService"))

local GlassUI = {
	Version = "1.0.67",
	Options = {},
	Windows = {},
}

local IconMap = {
	sparkles = "rbxassetid://10747376349",
	zap = "rbxassetid://10709752035",
	gauge = "rbxassetid://10723395708",
	monitor = "rbxassetid://10734896881",
	power = "rbxassetid://10734930466",
	["eye-off"] = "rbxassetid://10723346871",
	moon = "rbxassetid://10734897102",
	palette = "rbxassetid://10734910430",
	layers = "rbxassetid://10723424505",
	wind = "rbxassetid://10747382750",
	["app-window"] = "rbxassetid://10723424646",
	save = "rbxassetid://10734941499",
	["arrow-down-up"] = "rbxassetid://10709768538",
	["arrow-up-down"] = "rbxassetid://10709768538",
	["mouse-pointer"] = "rbxassetid://10734898476",
	["mouse-pointer-2"] = "rbxassetid://10734898194",
	cpu = "rbxassetid://10709813383",
	bell = "rbxassetid://10709775704",
	["volume-2"] = "rbxassetid://10747375679",
	["panel-bottom"] = "rbxassetid://10734963400",
	send = "rbxassetid://10734943902",
	["file-cog"] = "rbxassetid://10723356830",
	bug = "rbxassetid://10709782845",
	["rotate-ccw"] = "rbxassetid://10734940376",
	["layout-dashboard"] = "rbxassetid://10723424646",
	keyboard = "rbxassetid://10723416765",
	["sliders-horizontal"] = "rbxassetid://10734963191",
	sliders = "rbxassetid://10734963400",
	search = "rbxassetid://10734943674",
	["search-x"] = "rbxassetid://10747383819",
	user = "rbxassetid://10747373176",
	check = "rbxassetid://10709790644",
	["chevron-down"] = "rbxassetid://10709790948",
	["chevron-up"] = "rbxassetid://10709791523",
	minus = "rbxassetid://10734896206",
	x = "rbxassetid://10747384394",
	["circle-check"] = "rbxassetid://10709790387",
	["check-circle"] = "rbxassetid://10709790387",
	["circle-alert"] = "rbxassetid://10709752996",
	["alert-circle"] = "rbxassetid://10709752996",
	["refresh-cw"] = "rbxassetid://10734933222",
	home = "rbxassetid://10723407389",
	settings = "rbxassetid://10734950309",
	arrow_up = "rbxassetid://89385437396694",
	chevrons_up = "rbxassetid://111681831848531",
	circle_dot = "rbxassetid://122878673716704",
	clock = "rbxassetid://136533241128438",
	compass = "rbxassetid://73836660434977",
	crosshair = "rbxassetid://83752373575368",
	eye = "rbxassetid://127234874352422",
	flame = "rbxassetid://125012650497883",
	folder_open = "rbxassetid://112237915867403",
	git_branch = "rbxassetid://101518089376526",
	hand = "rbxassetid://83088528355903",
	minus_circle = "rbxassetid://103303552772654",
	repeat_icon = "rbxassetid://88751041821881",
	ruler = "rbxassetid://84633402845324",
	shield = "rbxassetid://106509993556171",
	["shield-check"] = "rbxassetid://71867984579031",
	swords = "rbxassetid://99199363807265",
	target = "rbxassetid://121091323240554",
	shuffle = "rbxassetid://103735725549548",
	timer = "rbxassetid://120164083411828",
		
}

local Themes = {
	Dark = {
		Window = Color3.fromRGB(19, 20, 23),
		Sidebar = Color3.fromRGB(0, 0, 0),
		SidebarAlpha = 0.16,
		Elevated = Color3.fromRGB(29, 30, 34),
	},
	Midnight = {
		Window = Color3.fromRGB(8, 8, 11),
		Sidebar = Color3.fromRGB(0, 0, 0),
		SidebarAlpha = 0.24,
		Elevated = Color3.fromRGB(18, 19, 24),
	},
}

local Palette = {
	Surface = Color3.fromRGB(255, 255, 255),
	SurfaceAlpha = 0.965,
	Hairline = Color3.fromRGB(255, 255, 255),
	HairlineTrans = 0.935,
	Control = Color3.fromRGB(255, 255, 255),
	ControlTrans = 0.93,
	ControlHovTrans = 0.90,
	Text = Color3.fromRGB(237, 238, 242),
	TextMuted = Color3.fromRGB(153, 156, 167),
	TextFaint = Color3.fromRGB(107, 110, 120),
	Success = Color3.fromRGB(77, 204, 143),
	Danger = Color3.fromRGB(245, 102, 107),
	Warning = Color3.fromRGB(250, 191, 97),
	White = Color3.fromRGB(255, 255, 255),
	Black = Color3.fromRGB(0, 0, 0),
}

local FontRegular = Enum.Font.Gotham
local FontMedium = Enum.Font.GothamMedium
local FontSemibold = Enum.Font.GothamBold

local BuilderRegular, BuilderMedium, BuilderSemibold
pcall(function()
	BuilderRegular = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular)
	BuilderMedium = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium)
	BuilderSemibold = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold)
end)

local function GetGuiParent()
	if typeof(gethui) == "function" then
		local Ok, Res = pcall(gethui)
		if Ok and Res then
			return Res
		end
	end
	local OkCore, CoreGui = pcall(function()
		local Service = game:GetService("CoreGui")
		local Probe = Instance.new("Folder")
		Probe.Parent = Service
		Probe:Destroy()
		return Service
	end)
	if OkCore and CoreGui then
		return CoreGui
	end
	local Lp = Players.LocalPlayer
	if Lp then
		return Lp:WaitForChild("PlayerGui")
	end
	return nil
end

local function Create(ClassName, Props, Children)
	local Inst = Instance.new(ClassName)
	if Props then
		local FontStyle = Props.Font
		for K, V in pairs(Props) do
			if K ~= "Parent" then
				Inst[K] = V
			end
		end
		if FontStyle and BuilderRegular and (Inst:IsA("TextLabel") or Inst:IsA("TextButton") or Inst:IsA("TextBox")) then
			if FontStyle == FontSemibold and BuilderSemibold then
				Inst.FontFace = BuilderSemibold
			elseif FontStyle == FontMedium and BuilderMedium then
				Inst.FontFace = BuilderMedium
			elseif BuilderRegular then
				Inst.FontFace = BuilderRegular
			end
		end
	end
	if Children then
		for _, Child in ipairs(Children) do
			Child.Parent = Inst
		end
	end
	if Props and Props.Parent then
		Inst.Parent = Props.Parent
	end
	return Inst
end

local function Corner(Radius, Parent)
	return Create("UICorner", { CornerRadius = UDim.new(0, Radius), Parent = Parent })
end

local function Stroke(Color, Transparency, Thickness, Parent)
	return Create("UIStroke", {
		Color = Color,
		Transparency = Transparency,
		Thickness = Thickness or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = Parent,
	})
end

local function Padding(L, R, T, B, Parent)
	return Create("UIPadding", {
		PaddingLeft = UDim.new(0, L or 0),
		PaddingRight = UDim.new(0, R or L or 0),
		PaddingTop = UDim.new(0, T or L or 0),
		PaddingBottom = UDim.new(0, B or T or L or 0),
		Parent = Parent,
	})
end

local function ResolveIcon(Icon)
	if not Icon or Icon == "" then
		return nil, false
	end
	if string.match(Icon, "^rbx%a+://") or string.match(Icon, "^https?://") then
		return Icon, true
	end
	local Key = string.lower(Icon)
	if string.sub(Key, 1, 7) == "lucide-" then
		Key = string.sub(Key, 8)
	end
	local Mapped = IconMap[Key] or IconMap[(string.gsub(Key, "_", "-"))] or IconMap[(string.gsub(Key, "-", "_"))]
	if Mapped then
		return Mapped, true
	end
	if string.match(Icon, "^[%w_%-]+$") and #Icon > 2 then
		warn("[GlassUI] unknown icon: " .. Icon)
		return nil, false
	end
	return Icon, false
end

local function MakeIconWidget(Parent, Icon, Size, Color, Zindex)
	local Resolved, IsImage = ResolveIcon(Icon)
	if not Resolved then
		return nil
	end
	if IsImage then
		return Create("ImageLabel", {
			Size = UDim2.fromOffset(Size, Size),
			BackgroundTransparency = 1,
			Image = Resolved,
			ImageColor3 = Color or Palette.TextMuted,
			ScaleType = Enum.ScaleType.Fit,
			ZIndex = Zindex or 2,
			Parent = Parent,
		})
	else
		return Create("TextLabel", {
			Size = UDim2.fromOffset(Size, Size),
			BackgroundTransparency = 1,
			Text = Resolved,
			TextColor3 = Color or Palette.TextMuted,
			Font = FontMedium,
			TextSize = Size,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			ZIndex = Zindex or 2,
			Parent = Parent,
		})
	end
end

local function SetIconColor(Widget, Color)
	if not Widget then
		return
	end
	if Widget:IsA("ImageLabel") then
		Widget.ImageColor3 = Color
	elseif Widget:IsA("TextLabel") then
		Widget.TextColor3 = Color
	end
end

local function ColorToTable(C)
	return { math.floor(C.R * 255 + 0.5), math.floor(C.G * 255 + 0.5), math.floor(C.B * 255 + 0.5) }
end

local function TableToColor(T)
	if typeof(T) == "Color3" then
		return T
	end
	if type(T) == "table" and #T >= 3 then
		return Color3.fromRGB(tonumber(T[1]) or 107, tonumber(T[2]) or 120, tonumber(T[3]) or 250)
	end
	return Color3.fromRGB(107, 120, 250)
end

local function KeyCodeToString(Kc)
	if not Kc or Kc == Enum.KeyCode.Unknown then
		return "None"
	end
	return Kc.Name
end

local function StringToKeyCode(Name)
	if not Name or Name == "" or Name == "None" then
		return Enum.KeyCode.Unknown
	end
	local Ok, Kc = pcall(function()
		return Enum.KeyCode[Name]
	end)
	if Ok and typeof(Kc) == "EnumItem" then
		return Kc
	end
	return Enum.KeyCode.Unknown
end

local function IsPress(Input)
	return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
end

local function IsDragMove(Input, Press)
	if Press.UserInputType == Enum.UserInputType.Touch then
		return Input == Press
	end
	return Input.UserInputType == Enum.UserInputType.MouseMovement
end

local function IsDragEnd(Input, Press)
	if Press.UserInputType == Enum.UserInputType.Touch then
		return Input == Press
	end
	return Input.UserInputType == Enum.UserInputType.MouseButton1
end

local function IsInside(Gui, Point)
	local Pos, Size = Gui.AbsolutePosition, Gui.AbsoluteSize
	return Point.X >= Pos.X and Point.X <= Pos.X + Size.X and Point.Y >= Pos.Y and Point.Y <= Pos.Y + Size.Y
end

local MemoryFiles = {}
local function FsWrite(Path, Content)
	if typeof(writefile) == "function" then
		local Folder = string.match(Path, "^(.*)/[^/]*$")
		if Folder and typeof(makefolder) == "function" then
			local Built = nil
			for Part in string.gmatch(Folder, "[^/]+") do
				Built = Built and (Built .. "/" .. Part) or Part
				pcall(makefolder, Built)
			end
		end
		local Ok = pcall(writefile, Path, Content)
		return Ok, Ok
	end
	MemoryFiles[Path] = Content
	return true, false
end

local function FsRead(Path)
	if typeof(readfile) == "function" and (typeof(isfile) ~= "function" or isfile(Path)) then
		local Ok, Content = pcall(readfile, Path)
		if Ok and type(Content) == "string" then
			return Content
		end
	end
	return MemoryFiles[Path]
end

local function FormatNumber(Val, Fmt, Prefix, Suffix, Rounding)
	local Rounded = Val
	if Rounding ~= nil then
		local Mult = 10 ^ Rounding
		Rounded = math.floor(Val * Mult + 0.5) / Mult
	end
	local NumStr
	if Fmt and Fmt ~= "" then
		local Ok, Res = pcall(string.format, Fmt, Rounded)
		NumStr = Ok and Res or tostring(Rounded)
	elseif Rounding == 0 then
		NumStr = string.format("%d", Rounded)
	elseif Rounding and Rounding > 0 then
		NumStr = string.format("%." .. tostring(Rounding) .. "f", Rounded)
	else
		NumStr = tostring(math.floor(Rounded * 100 + 0.5) / 100)
	end
	return (Prefix or "") .. NumStr .. (Suffix or "")
end

function GlassUI:CreateWindow(Cfg)
	Cfg = Cfg or {}
	local Title = Cfg.Title or "Glass"
	local SubTitle = Cfg.SubTitle or "Control center"
	local LogoIcon = Cfg.LogoIcon or "sparkles"
	local WinSize = Cfg.Size or UDim2.fromOffset(860, 560)
	local SidebarW = Cfg.TabWidth or 224
	local ThemeMode = Themes[Cfg.Theme] and Cfg.Theme or "Dark"
	local Accent = Cfg.Accent or Color3.fromRGB(107, 120, 250)
	local Opacity = Cfg.Opacity or 0.74
	if Opacity > 1 then
		Opacity = math.clamp(Opacity / 100, 0.35, 1.0)
	else
		Opacity = math.clamp(Opacity, 0.35, 1.0)
	end
	local ReduceMotion = Cfg.ReduceMotion == true
	local AcrylicEnabled = Cfg.Acrylic == true
	local MinimizeKey = Cfg.MinimizeKey or Enum.KeyCode.LeftControl
	local SaveKey = Cfg.SaveKey or Enum.KeyCode.F5
	local NextTabKey = Cfg.NextTabKey or Enum.KeyCode.PageDown
	local ConfigFile = Cfg.ConfigFile or "glass_settings.json"
	local LocalPlayer = Players.LocalPlayer
	local DefaultProfileName = LocalPlayer and string.format("%s(@%s)", LocalPlayer.DisplayName, LocalPlayer.Name) or "Unknown"
	local ProfileTitle = Cfg.ProfileTitle or DefaultProfileName
	local ShowProfileCard = Cfg.ShowProfileCard ~= false
	local ToastPosition = Cfg.ToastPosition == "Top" and "Top" or "Bottom"
	local WindowObj = {
		Theme = ThemeMode,
		Accent = Accent,
		Opacity = Opacity,
		ReduceMotion = ReduceMotion,
		MinimizeKey = MinimizeKey,
		SaveKey = SaveKey,
		NextTabKey = NextTabKey,
		ConfigFile = ConfigFile,
		ToastPosition = ToastPosition,
		Visible = true,
		Tabs = {},
		ActiveTab = nil,
		SearchQuery = "",
		_accentListeners = {},
		_themeListeners = {},
		_connections = {},
		_configBindings = {},
		_saved = {},
		_pending = {},
		_flags = {},
		_dirtyQueued = false,
		_toasts = {},
		_activePopupClose = nil,
		_listeningKeybind = nil,
		_blockDrag = false,
		_destroyed = false,
	}
	local function Tween(Inst, Duration, Props, Style, Dir)
		if not Inst or not Inst.Parent then
			return nil
		end
		if WindowObj.ReduceMotion or Duration <= 0 then
			for K, V in pairs(Props) do
				Inst[K] = V
			end
			return nil
		end
		local Ti = TweenInfo.new(Duration, Style or Enum.EasingStyle.Quint, Dir or Enum.EasingDirection.Out)
		local Tw = TweenService:Create(Inst, Ti, Props)
		Tw:Play()
		return Tw
	end
	local function TrackConn(Conn)
		table.insert(WindowObj._connections, Conn)
		return Conn
	end
	local function OnAccent(Fn)
		table.insert(WindowObj._accentListeners, Fn)
		Fn(WindowObj.Accent)
	end
	local function OnTheme(Fn)
		table.insert(WindowObj._themeListeners, Fn)
		Fn(Themes[WindowObj.Theme], WindowObj.Opacity)
	end
	local ParentGui = GetGuiParent()
	local Env = (typeof(getgenv) == "function" and getgenv()) or _G
	if Cfg.ReplaceExisting ~= false then
		local Prev = Env.__GlassUIActive
		Env.__GlassUIActive = nil
		if type(Prev) == "table" and type(Prev.Destroy) == "function" then
			pcall(Prev.Destroy, Prev)
		end
		if ParentGui then
			for _, Child in ipairs(ParentGui:GetChildren()) do
				if Child:IsA("ScreenGui") and string.sub(Child.Name, 1, 8) == "GlassUI_" then
					pcall(function()
						Child:Destroy()
					end)
				end
			end
		end
		for _, Child in ipairs(Lighting:GetChildren()) do
			if Child.Name == "GlassUI_Blur" then
				pcall(function()
					Child:Destroy()
				end)
			end
		end
	end
	local ScreenGui = Create("ScreenGui", {
		Name = "GlassUI_" .. Title,
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,
		DisplayOrder = 100,
		Parent = ParentGui,
	})
	Env.__GlassUIActive = WindowObj
	local BlurEffect = nil
	if AcrylicEnabled then
		BlurEffect = Create("BlurEffect", {
			Name = "GlassUI_Blur",
			Size = 14,
			Enabled = true,
			Parent = Lighting,
		})
	end
	local Root = Create("Frame", {
		Name = "Root",
		Size = WinSize,
		Position = UDim2.new(0.5, -WinSize.X.Offset / 2, 0.5, -WinSize.Y.Offset / 2),
		BackgroundColor3 = Themes[ThemeMode].Window,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = false,
		Parent = ScreenGui,
	})
	Corner(8, Root)
	local RootStroke = Stroke(Palette.Hairline, 1, 1, Root)
	local RootScale = Create("UIScale", {
		Scale = ReduceMotion and 1 or 0.94,
		Parent = Root,
	})
	local RootShadow = Create("ImageLabel", {
		Name = "Shadow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5) + UDim2.fromOffset(0, 6),
		Size = UDim2.new(1, 44, 1, 44),
		BackgroundTransparency = 1,
		Image = "rbxassetid://6014261993",
		ImageColor3 = Palette.Black,
		ImageTransparency = 1,
		ScaleType = Enum.ScaleType.Slice,
		SliceCenter = Rect.new(49, 49, 450, 450),
		ZIndex = 0,
		Parent = Root,
	})
	local Inner = Create("Frame", {
		Name = "Inner",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 1,
		Parent = Root,
	})
	Corner(8, Inner)
	OnTheme(function(T, Op)
		Root.BackgroundColor3 = T.Window
		Root.BackgroundTransparency = 1 - Op
	end)
	if not ReduceMotion then
		Root.BackgroundTransparency = 1
		Tween(RootScale, 0.28, { Scale = 1 })
		Tween(Root, 0.28, { BackgroundTransparency = 1 - Opacity })
		Tween(RootStroke, 0.28, { Transparency = Palette.HairlineTrans })
		Tween(RootShadow, 0.28, { ImageTransparency = 0.55 })
	else
		RootScale.Scale = 1
		Root.BackgroundTransparency = 1 - Opacity
		RootStroke.Transparency = Palette.HairlineTrans
		RootShadow.ImageTransparency = 0.55
	end
	local PopupLayer = Create("Frame", {
		Name = "PopupLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 50,
		Parent = ScreenGui,
	})
	local ToastLayer = Create("Frame", {
		Name = "ToastLayer",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 80,
		Parent = ScreenGui,
	})
	local function CloseActivePopup()
		local Fn = WindowObj._activePopupClose
		WindowObj._activePopupClose = nil
		WindowObj._popupFrame = nil
		WindowObj._popupAnchor = nil
		if Fn then
			Fn()
		end
	end
	local function SetActivePopup(Close, Frame, Anchor)
		WindowObj._activePopupClose = Close
		WindowObj._popupFrame = Frame
		WindowObj._popupAnchor = Anchor
	end
	local function LayerPosition(Gui)
		return Gui.AbsolutePosition - PopupLayer.AbsolutePosition
	end
	TrackConn(UserInputService.InputBegan:Connect(function(Input)
		local Frame, Anchor = WindowObj._popupFrame, WindowObj._popupAnchor
		if Frame and IsPress(Input) and not IsInside(Frame, Input.Position) and not IsInside(Anchor, Input.Position) then
			CloseActivePopup()
		end
	end))
	local Sidebar = Create("Frame", {
		Name = "Sidebar",
		Size = UDim2.new(0, SidebarW, 1, 0),
		BackgroundColor3 = Themes[ThemeMode].Sidebar,
		BackgroundTransparency = 1 - Themes[ThemeMode].SidebarAlpha,
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = Inner,
	})
	Corner(8, Sidebar)
	OnTheme(function(T)
		Sidebar.BackgroundColor3 = T.Sidebar
		Sidebar.BackgroundTransparency = 1 - T.SidebarAlpha
	end)
	Create("Frame", {
		Name = "SidebarDivider",
		Size = UDim2.new(0, 1, 1, 0),
		Position = UDim2.new(0, SidebarW, 0, 0),
		BackgroundColor3 = Palette.Hairline,
		BackgroundTransparency = Palette.HairlineTrans,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = Inner,
	})
	local SidebarPad = Create("Frame", {
		Name = "SidebarContent",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = Sidebar,
	})
	Padding(16, 16, 18, 18, SidebarPad)
	local BrandRow = Create("Frame", {
		Name = "Brand",
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = SidebarPad,
	})
	local BrandBadge = Create("Frame", {
		Size = UDim2.fromOffset(30, 30),
		Position = UDim2.fromOffset(0, 1),
		BackgroundColor3 = Accent,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = BrandRow,
	})
	Corner(9, BrandBadge)
	OnAccent(function(C)
		BrandBadge.BackgroundColor3 = C
	end)
	local BrandIconWidget = MakeIconWidget(BrandBadge, LogoIcon, 16, Palette.White, 4)
	if BrandIconWidget then
		BrandIconWidget.AnchorPoint = Vector2.new(0.5, 0.5)
		BrandIconWidget.Position = UDim2.fromScale(0.5, 0.5)
	end
	Create("TextLabel", {
		Position = UDim2.fromOffset(42, -1),
		Size = UDim2.new(1, -42, 0, 18),
		BackgroundTransparency = 1,
		Text = Title,
		TextColor3 = Palette.Text,
		Font = FontMedium,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3,
		Parent = BrandRow,
	})
	Create("TextLabel", {
		Position = UDim2.fromOffset(42, 16),
		Size = UDim2.new(1, -42, 0, 15),
		BackgroundTransparency = 1,
		Text = SubTitle,
		TextColor3 = Palette.TextMuted,
		Font = FontRegular,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3,
		Parent = BrandRow,
	})
	local SearchBoxFrame = Create("Frame", {
		Name = "SearchField",
		Position = UDim2.fromOffset(0, 42),
		Size = UDim2.new(1, 0, 0, 32),
		BackgroundColor3 = Palette.Control,
		BackgroundTransparency = Palette.ControlTrans,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = SidebarPad,
	})
	Corner(8, SearchBoxFrame)
	local SearchStroke = Stroke(Accent, 1, 1, SearchBoxFrame)
	OnAccent(function(C)
		SearchStroke.Color = C
	end)
	local SearchIcon = MakeIconWidget(SearchBoxFrame, "search", 14, Palette.TextMuted, 4)
	if SearchIcon then
		SearchIcon.Position = UDim2.new(0, 10, 0.5, -7)
	end
	local SearchInput = Create("TextBox", {
		Position = UDim2.new(0, 32, 0, 0),
		Size = UDim2.new(1, -78, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		PlaceholderText = "Search settings",
		PlaceholderColor3 = Palette.TextFaint,
		TextColor3 = Palette.Text,
		Font = FontRegular,
		TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClearTextOnFocus = false,
		ZIndex = 4,
		Parent = SearchBoxFrame,
	})
	local ShortcutBadge = Create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -6, 0.5, 0),
		Size = UDim2.fromOffset(42, 20),
		BackgroundColor3 = Palette.Text,
		BackgroundTransparency = 0.94,
		BorderSizePixel = 0,
		ZIndex = 4,
		Parent = SearchBoxFrame,
	})
	Corner(5, ShortcutBadge)
	Create("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "Ctrl+F",
		TextColor3 = Palette.TextFaint,
		Font = FontRegular,
		TextSize = 11,
		ZIndex = 5,
		Parent = ShortcutBadge,
	})
	Create("TextLabel", {
		Position = UDim2.fromOffset(10, 86),
		Size = UDim2.new(1, -10, 0, 16),
		BackgroundTransparency = 1,
		Text = "PAGES",
		TextColor3 = Palette.TextFaint,
		Font = FontRegular,
		TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3,
		Parent = SidebarPad,
	})
	local NavList = Create("ScrollingFrame", {
		Name = "NavList",
		Position = UDim2.fromOffset(0, 106),
		Size = UDim2.new(1, 0, 1, ShowProfileCard and -170 or -110),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ZIndex = 3,
		Parent = SidebarPad,
	})
	Create("UIListLayout", {
		Padding = UDim.new(0, 2),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = NavList,
	})
	local MarkerLayer = Create("Frame", {
		Name = "MarkerLayer",
		Position = NavList.Position,
		Size = NavList.Size,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		ZIndex = 6,
		Parent = SidebarPad,
	})
	local SlideMarker = Create("Frame", {
		Name = "Marker",
		AnchorPoint = Vector2.new(0, 0.5),
		Size = UDim2.fromOffset(3, 16),
		BackgroundColor3 = WindowObj.Accent,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 6,
		Parent = MarkerLayer,
	})
	Corner(2, SlideMarker)
	OnAccent(function(C)
		SlideMarker.BackgroundColor3 = C
	end)
	local MarkerTarget = nil
	local MarkerPlaced = false
	local MarkerX, MarkerY, MarkerA = 0, 0, 1
	local MarkerSliding = false
	function WindowObj:_setMarkerTarget(Btn, Indent, Tab)
		if not MarkerTarget or MarkerTarget.Btn ~= Btn then
			MarkerSliding = true
		end
		MarkerTarget = { Btn = Btn, Indent = Indent, Tab = Tab }
	end
	TrackConn(RunService.RenderStepped:Connect(function(Dt)
		local T = MarkerTarget
		if not T or WindowObj._destroyed or not WindowObj.Visible then
			return
		end
		local Btn = T.Btn
		if not Btn.Parent or Btn.AbsoluteSize.Y <= 0 then
			return
		end
		local Scale = math.max(RootScale.Scale, 0.01)
		local Hidden = false
		local Up = T.Tab.Parent
		while Up do
			if not Up.Expanded then
				Hidden = true
				break
			end
			Up = Up.Parent
		end
		local TargetX = (Btn.AbsolutePosition.X - MarkerLayer.AbsolutePosition.X) / Scale + T.Indent
		local TargetY = (Btn.AbsolutePosition.Y - MarkerLayer.AbsolutePosition.Y + Btn.AbsoluteSize.Y / 2) / Scale
		local TargetA = Hidden and 1 or 0
		if MarkerSliding and MarkerPlaced and math.abs(TargetX - MarkerX) < 0.5 and math.abs(TargetY - MarkerY) < 0.5 then
			MarkerSliding = false
		end
		local Instant = WindowObj.ReduceMotion or not MarkerPlaced
		local K = (Instant or not MarkerSliding) and 1 or (1 - math.exp(-Dt * 16))
		MarkerX = MarkerX + (TargetX - MarkerX) * K
		MarkerY = MarkerY + (TargetY - MarkerY) * K
		MarkerA = MarkerA + (TargetA - MarkerA) * (Instant and 1 or (1 - math.exp(-Dt * 14)))
		MarkerPlaced = true
		SlideMarker.Position = UDim2.fromOffset(MarkerX, MarkerY)
		SlideMarker.BackgroundTransparency = MarkerA
	end))
	local ProfileSubtitleLabel = nil
	if ShowProfileCard then
		local Card = Create("Frame", {
			Name = "ProfileCard",
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.new(0, 0, 1, 0),
			Size = UDim2.new(1, 0, 0, 52),
			BackgroundColor3 = Palette.Surface,
			BackgroundTransparency = Palette.SurfaceAlpha,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = SidebarPad,
		})
		Corner(10, Card)
		Stroke(Palette.Hairline, Palette.HairlineTrans, 1, Card)
		local AvatarCircle = Create("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 12, 0.5, 0),
			Size = UDim2.fromOffset(28, 28),
			BackgroundColor3 = Accent,
			BackgroundTransparency = 0.78,
			BorderSizePixel = 0,
			ClipsDescendants = true,
			ZIndex = 4,
			Parent = Card,
		})
		Corner(14, AvatarCircle)
		local AvatarIcon = MakeIconWidget(AvatarCircle, "user", 14, Accent, 5)
		if AvatarIcon then
			AvatarIcon.AnchorPoint = Vector2.new(0.5, 0.5)
			AvatarIcon.Position = UDim2.fromScale(0.5, 0.5)
		end
		local AvatarImg = Create("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = "",
			ImageColor3 = Palette.White,
			ScaleType = Enum.ScaleType.Crop,
			Visible = false,
			ZIndex = 6,
			Parent = AvatarCircle,
		})
		Corner(14, AvatarImg)
		OnAccent(function(C)
			AvatarCircle.BackgroundColor3 = C
			SetIconColor(AvatarIcon, C)
		end)
		if Cfg.ProfileIcon then
			local Resolved, IsImage = ResolveIcon(Cfg.ProfileIcon)
			if Resolved and IsImage then
				AvatarImg.Image = Resolved
				AvatarImg.Visible = true
				if AvatarIcon then
					AvatarIcon.Visible = false
				end
			end
		elseif LocalPlayer then
			task.spawn(function()
				local Ok, Thumb, IsReady = pcall(Players.GetUserThumbnailAsync, Players, LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
				if Ok and IsReady and Thumb and Thumb ~= "" and AvatarImg.Parent then
					AvatarImg.Image = Thumb
					AvatarImg.Visible = true
					if AvatarIcon then
						AvatarIcon.Visible = false
					end
				end
			end)
		end
		Create("TextLabel", {
			Position = UDim2.fromOffset(48, 9),
			Size = UDim2.new(1, -86, 0, 17),
			BackgroundTransparency = 1,
			Text = ProfileTitle,
			TextColor3 = Palette.Text,
			Font = FontMedium,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 4,
			Parent = Card,
		})
		ProfileSubtitleLabel = Create("TextLabel", {
			Position = UDim2.fromOffset(48, 28),
			Size = UDim2.new(1, -86, 0, 15),
			BackgroundTransparency = 1,
			Text = "All changes saved",
			TextColor3 = Palette.TextMuted,
			Font = FontRegular,
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 4,
			Parent = Card,
		})
		local SaveBtn = Create("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -8, 0.5, 0),
			Size = UDim2.fromOffset(30, 30),
			BackgroundColor3 = Palette.Text,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 4,
			Parent = Card,
		})
		Corner(8, SaveBtn)
		local SaveIcon = MakeIconWidget(SaveBtn, "save", 15, Palette.TextMuted, 5)
		if SaveIcon then
			SaveIcon.AnchorPoint = Vector2.new(0.5, 0.5)
			SaveIcon.Position = UDim2.fromScale(0.5, 0.5)
		end
		TrackConn(SaveBtn.MouseEnter:Connect(function()
			Tween(SaveBtn, 0.12, { BackgroundTransparency = 0.93 })
			SetIconColor(SaveIcon, Palette.Text)
		end))
		TrackConn(SaveBtn.MouseLeave:Connect(function()
			Tween(SaveBtn, 0.12, { BackgroundTransparency = 1 })
			SetIconColor(SaveIcon, Palette.TextMuted)
		end))
		TrackConn(SaveBtn.MouseButton1Click:Connect(function()
			WindowObj:SaveConfig()
		end))
	end
	local MainArea = Create("Frame", {
		Name = "MainArea",
		Position = UDim2.fromOffset(SidebarW + 1, 0),
		Size = UDim2.new(1, -(SidebarW + 1), 1, 0),
		BackgroundTransparency = 1,
		ZIndex = 2,
		Parent = Inner,
	})
	local HeaderTitle = Create("TextLabel", {
		Position = UDim2.fromOffset(28, 22),
		Size = UDim2.new(1, -110, 0, 24),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Palette.Text,
		Font = FontSemibold,
		TextSize = 20,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3,
		Parent = MainArea,
	})
	local HeaderSub = Create("TextLabel", {
		Position = UDim2.fromOffset(28, 48),
		Size = UDim2.new(1, -110, 0, 16),
		BackgroundTransparency = 1,
		Text = "",
		TextColor3 = Palette.TextMuted,
		Font = FontRegular,
		TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 3,
		Parent = MainArea,
	})
	local function MakeHeaderIconBtn(IconName, RightOffset, IsDanger, OnClick)
		local Btn = Create("TextButton", {
			AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -RightOffset, 0, 12),
			Size = UDim2.fromOffset(30, 30),
			BackgroundColor3 = IsDanger and Palette.Danger or Palette.Text,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			ZIndex = 4,
			Parent = MainArea,
		})
		Corner(8, Btn)
		local Ic = MakeIconWidget(Btn, IconName, 14, Palette.TextMuted, 5)
		if Ic then
			Ic.AnchorPoint = Vector2.new(0.5, 0.5)
			Ic.Position = UDim2.fromScale(0.5, 0.5)
		end
		TrackConn(Btn.MouseEnter:Connect(function()
			Tween(Btn, 0.12, { BackgroundTransparency = IsDanger and 0.15 or 0.93 })
			SetIconColor(Ic, IsDanger and Palette.White or Palette.Text)
		end))
		TrackConn(Btn.MouseLeave:Connect(function()
			Tween(Btn, 0.12, { BackgroundTransparency = 1 })
			SetIconColor(Ic, Palette.TextMuted)
		end))
		TrackConn(Btn.MouseButton1Click:Connect(OnClick))
		return Btn
	end
	MakeHeaderIconBtn("minus", 46, false, function()
		WindowObj:SetVisible(false)
	end)
	MakeHeaderIconBtn("x", 12, true, function()
		WindowObj:Destroy()
	end)
	local ContentScroll = Create("ScrollingFrame", {
		Name = "ContentScroll",
		Position = UDim2.fromOffset(24, 84),
		Size = UDim2.new(1, -40, 1, -92),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 4,
		ScrollBarImageColor3 = Palette.Text,
		ScrollBarImageTransparency = 0.85,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ClipsDescendants = true,
		ZIndex = 2,
		Parent = MainArea,
	})
	Padding(4, 12, 4, 16, ContentScroll)
	TrackConn(ContentScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(CloseActivePopup))
	Create("UIListLayout", {
		Padding = UDim.new(0, 18),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = ContentScroll,
	})
	local ContentX, ContentY = 24, 84
	local TransitionGroup = Create("CanvasGroup", {
		Name = "TabTransition",
		Position = UDim2.fromOffset(ContentX, ContentY),
		Size = ContentScroll.Size,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Visible = false,
		ZIndex = 2,
		Parent = MainArea,
	})
	local TransitionId = 0
	local EmptyState = Create("Frame", {
		Name = "EmptyState",
		Position = UDim2.fromOffset(24, 84),
		Size = UDim2.new(1, -48, 1, -92),
		BackgroundTransparency = 1,
		Visible = false,
		ZIndex = 3,
		Parent = MainArea,
	})
	local EmptyCircle = Create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.34, 0),
		Size = UDim2.fromOffset(60, 60),
		BackgroundColor3 = Palette.Text,
		BackgroundTransparency = 0.95,
		BorderSizePixel = 0,
		ZIndex = 3,
		Parent = EmptyState,
	})
	Corner(30, EmptyCircle)
	local EmptyIcon = MakeIconWidget(EmptyCircle, "search-x", 24, Palette.TextMuted, 4)
	if EmptyIcon then
		EmptyIcon.AnchorPoint = Vector2.new(0.5, 0.5)
		EmptyIcon.Position = UDim2.fromScale(0.5, 0.5)
	end
	local EmptyTitle = Create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0.34, 46),
		Size = UDim2.new(1, -40, 0, 20),
		BackgroundTransparency = 1,
		Text = 'No settings match ""',
		TextColor3 = Palette.Text,
		Font = FontMedium,
		TextSize = 15,
		ZIndex = 3,
		Parent = EmptyState,
	})
	Create("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0.34, 70),
		Size = UDim2.new(1, -40, 0, 16),
		BackgroundTransparency = 1,
		Text = "Try a shorter or different word",
		TextColor3 = Palette.TextMuted,
		Font = FontRegular,
		TextSize = 12,
		ZIndex = 3,
		Parent = EmptyState,
	})
	do
		local Press = nil
		local DragStart = nil
		local StartOffset = nil
		local TargetOffset = Vector2.new(Root.Position.X.Offset, Root.Position.Y.Offset)
		local CurrentOffset = TargetOffset
		local function ClampOffset(Offset)
			local Screen, Size = ScreenGui.AbsoluteSize, Root.AbsoluteSize
			if Screen.X <= 0 or Screen.Y <= 0 then
				return Offset
			end
			local Keep = 80
			return Vector2.new(
				math.clamp(Offset.X, -Screen.X / 2 - Size.X + Keep, Screen.X / 2 - Keep),
				math.clamp(Offset.Y, -Screen.Y / 2, Screen.Y / 2 - Keep)
			)
		end
		TrackConn(Root.InputBegan:Connect(function(Input)
			if not IsPress(Input) or WindowObj._blockDrag then
				return
			end
			if WindowObj._popupFrame and IsInside(WindowObj._popupFrame, Input.Position) then
				return
			end
			Press = Input
			DragStart = Vector2.new(Input.Position.X, Input.Position.Y)
			StartOffset = TargetOffset
		end))
		TrackConn(UserInputService.InputChanged:Connect(function(Input)
			if not Press then
				return
			end
			if WindowObj._blockDrag then
				Press = nil
			elseif IsDragMove(Input, Press) then
				local Delta = Vector2.new(Input.Position.X, Input.Position.Y) - DragStart
				TargetOffset = ClampOffset(StartOffset + Delta)
			end
		end))
		TrackConn(UserInputService.InputEnded:Connect(function(Input)
			if Press and IsDragEnd(Input, Press) then
				Press = nil
			end
		end))
		TrackConn(RunService.RenderStepped:Connect(function(Dt)
			if not WindowObj.Visible or CurrentOffset == TargetOffset then
				return
			end
			if WindowObj.ReduceMotion or (TargetOffset - CurrentOffset).Magnitude <= 0.5 then
				CurrentOffset = TargetOffset
			else
				local Alpha = 1 - math.exp(-9 * math.min(Dt, 0.05))
				CurrentOffset = CurrentOffset:Lerp(TargetOffset, Alpha)
			end
			Root.Position = UDim2.new(0.5, math.round(CurrentOffset.X), 0.5, math.round(CurrentOffset.Y))
		end))
	end
	function WindowObj:_serializeConfig()
		local Data = table.clone(self._pending)
		for Flag, Entry in pairs(self._configBindings) do
			local Val = Entry.get()
			if typeof(Val) == "Color3" then
				Data[Flag] = { __type = "Color3", v = ColorToTable(Val) }
			elseif typeof(Val) == "EnumItem" then
				Data[Flag] = { __type = "KeyCode", v = KeyCodeToString(Val) }
			else
				Data[Flag] = Val
			end
		end
		local Ok, Encoded = pcall(HttpService.JSONEncode, HttpService, Data)
		return Ok and Encoded or "{}"
	end
	local function Token(Val)
		if typeof(Val) == "Color3" then
			return "#" .. Val:ToHex()
		end
		return typeof(Val) .. ":" .. tostring(Val)
	end
	function WindowObj:_updateDirtyUI()
		if not ProfileSubtitleLabel or self._dirtyQueued then
			return
		end
		self._dirtyQueued = true
		task.defer(function()
			self._dirtyQueued = false
			if self._destroyed then
				return
			end
			local Dirty = self:IsDirty()
			ProfileSubtitleLabel.Text = Dirty and "Unsaved changes" or "All changes saved"
			ProfileSubtitleLabel.TextColor3 = Dirty and Palette.Warning or Palette.TextMuted
		end)
	end
	function WindowObj:IsDirty()
		for Flag, Entry in pairs(self._configBindings) do
			if Token(Entry.get()) ~= self._saved[Flag] then
				return true
			end
		end
		return false
	end
	function WindowObj:MarkClean()
		table.clear(self._saved)
		for Flag, Entry in pairs(self._configBindings) do
			self._saved[Flag] = Token(Entry.get())
		end
		self:_updateDirtyUI()
	end
	local function DecodeValue(Raw)
		if type(Raw) == "table" and Raw.__type == "Color3" then
			return TableToColor(Raw.v)
		elseif type(Raw) == "table" and Raw.__type == "KeyCode" then
			return StringToKeyCode(Raw.v)
		end
		return Raw
	end
	local function ApplyStored(Flag, Entry, Raw)
		local Ok, Err = pcall(Entry.set, DecodeValue(Raw))
		if not Ok then
			warn(string.format("[GlassUI] could not load '%s': %s", Flag, tostring(Err)))
		end
	end
	WindowObj._applyStored = ApplyStored
	function WindowObj:SaveConfig()
		local Ok, Persisted = FsWrite(self.ConfigFile, self:_serializeConfig())
		if Ok then
			self:MarkClean()
			self:Notify({
				Title = Persisted and "Settings saved" or "Saved for this session only",
				Icon = "circle-check",
				Color = Persisted and Palette.Success or Palette.Warning,
			})
		else
			self:Notify({
				Title = "Could not write config file",
				Icon = "circle-alert",
				Color = Palette.Danger,
			})
		end
		return Ok
	end
	function WindowObj:LoadConfig()
		local Raw = FsRead(self.ConfigFile)
		if not Raw then
			self:MarkClean()
			return false
		end
		local Ok, Decoded = pcall(HttpService.JSONDecode, HttpService, Raw)
		if not Ok or type(Decoded) ~= "table" then
			self:Notify({
				Title = "Config file is corrupted",
				Icon = "circle-alert",
				Color = Palette.Danger,
			})
			return false
		end
		table.clear(self._pending)
		for Flag, Value in pairs(Decoded) do
			local Entry = self._configBindings[Flag]
			if Entry then
				ApplyStored(Flag, Entry, Value)
			else
				self._pending[Flag] = Value
			end
		end
		self:MarkClean()
		return true
	end
	function WindowObj:ResetConfig()
		for _, Tab in ipairs(self.Tabs) do
			for _, Sec in ipairs(Tab.Sections) do
				for _, Item in ipairs(Sec.Items) do
					if Item.Reset then
						Item:Reset()
					end
				end
			end
		end
		self:_updateDirtyUI()
	end
	local function LayoutToasts(Moving)
		local IsTop = WindowObj.ToastPosition == "Top"
		local YOffset = IsTop and 24 or -24
		for I = #WindowObj._toasts, 1, -1 do
			local Toast = WindowObj._toasts[I]
			if Toast.Frame and Toast.Frame.Parent then
				local TargetPos = IsTop
					and UDim2.new(1, -24, 0, YOffset)
					or UDim2.new(1, -24, 1, YOffset)
				local Anchor = IsTop and Vector2.new(1, 0) or Vector2.new(1, 1)
				local Shift = (Anchor.Y - Toast.Frame.AnchorPoint.Y) * Toast.Frame.Size.Y.Offset
				Toast.Frame.AnchorPoint = Anchor
				Toast.Frame.Position = Toast.Frame.Position + UDim2.fromOffset(0, Shift)
				if Moving then
					Tween(Toast.Frame, 0.7, { Position = TargetPos }, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
				else
					Tween(Toast.Frame, 0.4, { Position = TargetPos })
				end
				YOffset = YOffset + (IsTop and 50 or -50)
			end
		end
	end
	local function DismissToast(Entry)
		local Card = Entry.Frame
		if not Card or not Card.Parent then
			return
		end
		local ExitX = Card.AbsoluteSize.X + 40
		Tween(Card, 0.4, { Position = Card.Position + UDim2.fromOffset(ExitX, 0), BackgroundTransparency = 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
		task.delay(0.42, function()
			if Card.Parent then
				Card:Destroy()
			end
		end)
	end
	function WindowObj:Notify(Opt)
		if self._destroyed then
			return
		end
		Opt = Opt or {}
		local Text = Opt.Title or Opt.Content or "Notification"
		if Opt.Title and Opt.Content and Opt.Content ~= "" then
			Text = Opt.Title .. " — " .. Opt.Content
		end
		local IconName = Opt.Icon or "bell"
		local IconColor = Opt.Color or self.Accent
		local Duration = Opt.Duration or 3.2
		while #self._toasts >= 4 do
			DismissToast(table.remove(self._toasts, 1))
		end
		local IsTop = self.ToastPosition == "Top"
		local Card = Create("Frame", {
			Name = "Toast",
			AnchorPoint = IsTop and Vector2.new(1, 0) or Vector2.new(1, 1),
			Position = IsTop and UDim2.new(1, -24, 0, 10) or UDim2.new(1, -24, 1, -10),
			Size = UDim2.fromOffset(0, 42),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundColor3 = Themes[self.Theme].Elevated,
			BackgroundTransparency = 0.03,
			BorderSizePixel = 0,
			ZIndex = 81,
			Parent = ToastLayer,
		})
		Corner(12, Card)
		Stroke(Palette.Text, 0.92, 1, Card)
		Padding(16, 18, 0, 0, Card)
		local Ic = MakeIconWidget(Card, IconName, 15, IconColor, 82)
		if Ic then
			Ic.Position = UDim2.new(0, 0, 0.5, -7.5)
		end
		Create("TextLabel", {
			Position = UDim2.new(0, 26, 0, 0),
			Size = UDim2.new(0, 0, 1, 0),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			Text = Text,
			TextColor3 = Palette.Text,
			Font = FontMedium,
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = 82,
			Parent = Card,
		})
		local Entry = { Frame = Card }
		table.insert(self._toasts, Entry)
		LayoutToasts()
		task.delay(Duration, function()
			local Idx = table.find(self._toasts, Entry)
			if Idx then
				table.remove(self._toasts, Idx)
				DismissToast(Entry)
				LayoutToasts()
			end
		end)
	end
	function WindowObj:SetTheme(Mode)
		if Themes[Mode] then
			self.Theme = Mode
			for _, Fn in ipairs(self._themeListeners) do
				Fn(Themes[Mode], self.Opacity)
			end
		end
	end
	function WindowObj:SetAccent(Col)
		if typeof(Col) == "Color3" then
			self.Accent = Col
			for _, Fn in ipairs(self._accentListeners) do
				Fn(Col)
			end
		end
	end
	function WindowObj:SetOpacity(Val)
		Val = tonumber(Val)
		if not Val then
			return
		end
		local Op = Val > 1 and (Val / 100) or Val
		self.Opacity = math.clamp(Op, 0.35, 1.0)
		for _, Fn in ipairs(self._themeListeners) do
			Fn(Themes[self.Theme], self.Opacity)
		end
	end
	function WindowObj:SetReduceMotion(On)
		self.ReduceMotion = On == true
	end
	function WindowObj:SetToastPosition(Pos)
		local NewPos = (Pos == "Top") and "Top" or "Bottom"
		local Moving = NewPos ~= self.ToastPosition
		self.ToastPosition = NewPos
		LayoutToasts(Moving)
	end
	function WindowObj:SetToggleKey(Kc)
		if typeof(Kc) == "EnumItem" then
			self.MinimizeKey = Kc
		end
	end
	local ReopenBtn = nil
	if UserInputService.TouchEnabled then
		ReopenBtn = Create("TextButton", {
			Name = "Reopen",
			AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.new(0.5, 0, 0, 64),
			Size = UDim2.fromOffset(120, 36),
			BackgroundColor3 = Accent,
			Text = "Open " .. Title,
			TextColor3 = Palette.White,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Font = FontMedium,
			TextSize = 13,
			Visible = false,
			ZIndex = 90,
			Parent = ScreenGui,
		})
		Corner(10, ReopenBtn)
		OnAccent(function(C)
			ReopenBtn.BackgroundColor3 = C
		end)
		TrackConn(ReopenBtn.MouseButton1Click:Connect(function()
			WindowObj:SetVisible(true)
		end))
	end
	function WindowObj:SetVisible(Vis)
		if self._destroyed then
			return
		end
		local Show = (Vis == true)
		if self.Visible == Show then
			return
		end
		self.Visible = Show
		PopupLayer.Visible = Show
		if ReopenBtn then
			ReopenBtn.Visible = not Show
		end
		if not Show then
			CloseActivePopup()
		end
		if Show then
			RootScale.Scale = 1
			Root.BackgroundTransparency = 1 - self.Opacity
			RootStroke.Transparency = Palette.HairlineTrans
			RootShadow.ImageTransparency = 0.55
			Root.Visible = true
			if BlurEffect then
				BlurEffect.Size = 14
				BlurEffect.Enabled = true
			end
		else
			Root.Visible = false
			if BlurEffect then
				BlurEffect.Enabled = false
			end
		end
	end
	function WindowObj:Toggle()
		self:SetVisible(not self.Visible)
	end
	function WindowObj:Destroy()
		if self._destroyed then
			return
		end
		self._destroyed = true
		self.Visible = false
		CloseActivePopup()
		for _, C in ipairs(self._connections) do
			pcall(function()
				C:Disconnect()
			end)
		end
		table.clear(self._connections)
		self._blockDrag = false
		for Flag, Element in pairs(self._flags) do
			if GlassUI.Options[Flag] == Element then
				GlassUI.Options[Flag] = nil
			end
		end
		local Index = table.find(GlassUI.Windows, self)
		if Index then
			table.remove(GlassUI.Windows, Index)
		end
		if Env.__GlassUIActive == self then
			Env.__GlassUIActive = nil
		end
		if BlurEffect then
			BlurEffect:Destroy()
		end
		if ScreenGui and ScreenGui.Parent then
			ScreenGui:Destroy()
		end
	end
	TrackConn(ScreenGui.Destroying:Connect(function()
		WindowObj:Destroy()
	end))
	local function IsAncestor(Tab, Other)
		local Node = Other.Parent
		while Node do
			if Node == Tab then
				return true
			end
			Node = Node.Parent
		end
		return false
	end
	local function OrderedTabs()
		local Out = {}
		local function Walk(Tab)
			table.insert(Out, Tab)
			for _, Child in ipairs(Tab.Children) do
				Walk(Child)
			end
		end
		for _, Tab in ipairs(WindowObj.Tabs) do
			if not Tab.Parent then
				Walk(Tab)
			end
		end
		return Out
	end
	local function RefreshView()
		local Q = string.lower(WindowObj.SearchQuery or "")
		local Searching = Q ~= ""
		local VisibleRows = 0
		if Searching then
			HeaderTitle.Text = "Search"
			HeaderSub.Text = "Results across every page"
		elseif WindowObj.ActiveTab then
			HeaderTitle.Text = WindowObj.ActiveTab.Title
			local Active = WindowObj.ActiveTab
			local Sub = Active.Subtitle or ""
			if Sub == "" and Active.Parent then
				Sub = string.sub(Active.Path, 1, -(#Active.Title + 2))
			end
			HeaderSub.Text = Sub
		end
		for _, Tab in ipairs(WindowObj.Tabs) do
			local IsCurrent = (not Searching) and (Tab == WindowObj.ActiveTab)
			Tab:_setSelected(IsCurrent, not Searching and WindowObj.ActiveTab ~= nil and IsAncestor(Tab, WindowObj.ActiveTab))
			for _, Sec in ipairs(Tab.Sections) do
				local SecVisibleRows = 0
				for _, Item in ipairs(Sec.Items) do
					local Match = true
					if Searching then
						local Lt = string.lower(Item.Title or "")
						local Ld = string.lower(Item.Description or "")
						Match = (string.find(Lt, Q, 1, true) ~= nil) or (string.find(Ld, Q, 1, true) ~= nil)
					else
						Match = (Tab == WindowObj.ActiveTab)
					end
					Item.RowFrame.Visible = Match
					if Match then
						SecVisibleRows = SecVisibleRows + 1
						VisibleRows = VisibleRows + 1
					end
				end
				Sec.Container.Visible = SecVisibleRows > 0
				Sec:_layoutGroups(false)
				Sec:_refreshDividers()
			end
		end
		EmptyState.Visible = Searching and (VisibleRows == 0)
		if EmptyState.Visible then
			EmptyTitle.Text = string.format('No settings match "%s"', WindowObj.SearchQuery)
		end
		ContentScroll.Visible = not EmptyState.Visible
	end
	local function FinishTabTransition()
		TransitionId = TransitionId + 1
		ContentScroll.Position = UDim2.fromOffset(ContentX, ContentY)
		ContentScroll.Size = TransitionGroup.Size
		ContentScroll.Parent = MainArea
		TransitionGroup.Visible = false
		HeaderTitle.Position = UDim2.fromOffset(28, 22)
		HeaderSub.Position = UDim2.fromOffset(28, 48)
		HeaderTitle.TextTransparency = 0
		HeaderSub.TextTransparency = 0
	end
	local function PlayTabTransition(Direction)
		FinishTabTransition()
		if WindowObj.ReduceMotion or not WindowObj.Visible then
			return
		end
		local Id = TransitionId
		local Duration = 0.28
		TransitionGroup.Position = UDim2.fromOffset(ContentX, ContentY + 18 * Direction)
		TransitionGroup.GroupTransparency = 1
		TransitionGroup.Visible = true
		ContentScroll.Position = UDim2.fromOffset(0, 0)
		ContentScroll.Size = UDim2.fromScale(1, 1)
		ContentScroll.Parent = TransitionGroup
		HeaderTitle.Position = UDim2.fromOffset(28, 22 + 8 * Direction)
		HeaderSub.Position = UDim2.fromOffset(28, 48 + 8 * Direction)
		HeaderTitle.TextTransparency = 1
		HeaderSub.TextTransparency = 1
		Tween(TransitionGroup, Duration, {
			Position = UDim2.fromOffset(ContentX, ContentY),
			GroupTransparency = 0,
		})
		Tween(HeaderTitle, Duration, { Position = UDim2.fromOffset(28, 22), TextTransparency = 0 })
		Tween(HeaderSub, Duration, { Position = UDim2.fromOffset(28, 48), TextTransparency = 0 })
		task.delay(Duration, function()
			if Id == TransitionId and not WindowObj._destroyed then
				FinishTabTransition()
			end
		end)
	end
	function WindowObj:SelectTab(Target)
		local Chosen = nil
		if type(Target) == "number" then
			Chosen = self.Tabs[Target]
		elseif type(Target) == "string" then
			for _, Tab in ipairs(self.Tabs) do
				if Tab.Path == Target or Tab.Title == Target then
					Chosen = Tab
					break
				end
			end
		elseif type(Target) == "table" then
			Chosen = Target
		end
		if Chosen then
			local Previous = self.ActiveTab
			local WasSearching = self.SearchQuery ~= ""
			self.ActiveTab = Chosen
			local Node = Chosen.Parent
			while Node do
				Node:SetExpanded(true)
				Node = Node.Parent
			end
			if WasSearching then
				SearchInput.Text = ""
				self.SearchQuery = ""
			end
			CloseActivePopup()
			RefreshView()
			if Previous and (Previous ~= Chosen or WasSearching) then
				local Order = OrderedTabs()
				local From = table.find(Order, Previous) or 0
				local To = table.find(Order, Chosen) or 0
				ContentScroll.CanvasPosition = Vector2.new(0, 0)
				PlayTabTransition(To < From and -1 or 1)
			end
		end
	end
	function WindowObj:NextTab()
		local Pages = {}
		for _, Tab in ipairs(OrderedTabs()) do
			if #Tab.Children == 0 or #Tab.Sections > 0 then
				table.insert(Pages, Tab)
			end
		end
		if #Pages == 0 then
			return
		end
		local Idx = table.find(Pages, self.ActiveTab) or 0
		self:SelectTab(Pages[(Idx % #Pages) + 1])
	end
	TrackConn(SearchInput:GetPropertyChangedSignal("Text"):Connect(function()
		WindowObj.SearchQuery = SearchInput.Text
		if SearchInput.Text ~= "" then
			FinishTabTransition()
		end
		ShortcutBadge.Visible = (SearchInput.Text == "") and not SearchInput:IsFocused()
		RefreshView()
	end))
	TrackConn(SearchInput.Focused:Connect(function()
		ShortcutBadge.Visible = false
		Tween(SearchBoxFrame, 0.14, { BackgroundTransparency = Palette.ControlHovTrans })
		Tween(SearchStroke, 0.14, { Transparency = 0.35 })
	end))
	TrackConn(SearchInput.FocusLost:Connect(function()
		ShortcutBadge.Visible = (SearchInput.Text == "")
		Tween(SearchBoxFrame, 0.14, { BackgroundTransparency = Palette.ControlTrans })
		Tween(SearchStroke, 0.14, { Transparency = 1 })
	end))
	TrackConn(UserInputService.InputBegan:Connect(function(Input, GameProcessed)
		if WindowObj._listeningKeybind then
			return
		end
		if Input.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end
		if Input.KeyCode == Enum.KeyCode.Escape and SearchInput:IsFocused() then
			SearchInput.Text = ""
			SearchInput:ReleaseFocus()
			return
		end
		if Input.KeyCode == Enum.KeyCode.F
			and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl))
			and WindowObj.Visible then
			SearchInput:CaptureFocus()
			return
		end
		if GameProcessed or UserInputService:GetFocusedTextBox() then
			return
		end
		if WindowObj.MinimizeKey ~= Enum.KeyCode.Unknown and Input.KeyCode == WindowObj.MinimizeKey then
			WindowObj:Toggle()
		elseif WindowObj.SaveKey ~= Enum.KeyCode.Unknown and Input.KeyCode == WindowObj.SaveKey and WindowObj.Visible then
			WindowObj:SaveConfig()
		elseif WindowObj.NextTabKey ~= Enum.KeyCode.Unknown and Input.KeyCode == WindowObj.NextTabKey and WindowObj.Visible then
			WindowObj:NextTab()
		end
	end))
	local function ChildrenHeight(Tab)
		local H = 0
		for Index, Child in ipairs(Tab.Children) do
			H = H + 34
			if Index > 1 then
				H = H + 2
			end
			if Child.Expanded and #Child.Children > 0 then
				H = H + 2 + ChildrenHeight(Child)
			end
		end
		return H
	end
	local function MakeTab(self, TabCfg, ParentTab)
		TabCfg = TabCfg or {}
		local Depth = ParentTab and ParentTab.Depth + 1 or 0
		local Indent = Depth * 26
		local TabTitle = TabCfg.Title or ("Tab " .. tostring(#self.Tabs + 1))
		local TabSub = TabCfg.Subtitle or ""
		local TabIcon = TabCfg.Icon
		local TabBadge = TabCfg.Badge
		local TabObj = {
			Title = TabTitle,
			Subtitle = TabSub,
			Sections = {},
			Children = {},
			Parent = ParentTab,
			Depth = Depth,
			Path = ParentTab and (ParentTab.Path .. "/" .. TabTitle) or TabTitle,
			Expanded = TabCfg.Expanded ~= false,
		}
		local Siblings = ParentTab and ParentTab.Children or nil
		local Node = Create("Frame", {
			Name = "Node_" .. TabTitle,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = Siblings and (#Siblings + 1) or (#self.Tabs + 1),
			ZIndex = 3,
			Parent = ParentTab and ParentTab._childList or NavList,
		})
		Create("UIListLayout", {
			Padding = UDim.new(0, 2),
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = Node,
		})
		local NavBtn = Create("TextButton", {
			Name = "Nav_" .. TabTitle,
			Size = UDim2.new(1, 0, 0, 34),
			BackgroundColor3 = Palette.Text,
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
			LayoutOrder = 1,
			ZIndex = 3,
			Parent = Node,
		})
		Corner(8, NavBtn)
		local NavPill = Create("Frame", {
			Name = "Pill",
			Position = UDim2.fromOffset(Indent, 0),
			Size = UDim2.new(1, -Indent, 1, 0),
			BackgroundColor3 = Palette.Text,
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ZIndex = 3,
			Parent = NavBtn,
		})
		Corner(8, NavPill)
		local ChildList = Create("CanvasGroup", {
			Name = "Children",
			Size = UDim2.new(1, 0, 0, 0),
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			Visible = false,
			ZIndex = 3,
			Parent = Node,
		})
		Create("UIListLayout", {
			Padding = UDim.new(0, 2),
			SortOrder = Enum.SortOrder.LayoutOrder,
			Parent = ChildList,
		})
		TabObj._childList = ChildList
		if ParentTab then
			local X = Indent - 9
			local function Line(Position, Size)
				return Create("Frame", {
					Position = Position,
					Size = Size,
					BackgroundColor3 = Palette.Text,
					BackgroundTransparency = 0.6,
					BorderSizePixel = 0,
					ZIndex = 4,
					Parent = NavBtn,
				})
			end
			local StemTop = (#Siblings == 0) and 0 or -2
			TabObj._stem = Line(UDim2.fromOffset(X, StemTop), UDim2.fromOffset(1, 17 - StemTop))
			Line(UDim2.fromOffset(X, 17), UDim2.fromOffset(9, 1))
			local function FitStem()
				if TabObj._stemFull then
					local H = Node.AbsoluteSize.Y / math.max(RootScale.Scale, 0.01)
					TabObj._stem.Size = UDim2.fromOffset(1, math.ceil(H) - StemTop + 1)
				end
			end
			function TabObj:_extendStem()
				self._stemFull = true
				FitStem()
			end
			TrackConn(Node:GetPropertyChangedSignal("AbsoluteSize"):Connect(FitStem))
			local Previous = Siblings[#Siblings]
			if Previous then
				Previous:_extendStem()
			end
		end
		local NavIcon = MakeIconWidget(NavBtn, TabIcon, 15, Palette.TextMuted, 4)
		if NavIcon then
			NavIcon.Position = UDim2.new(0, 10 + Indent, 0.5, -7.5)
		end
		local NavLabel = Create("TextLabel", {
			Position = UDim2.new(0, (NavIcon and 36 or 12) + Indent, 0, 0),
			Size = UDim2.new(1, -((NavIcon and 70 or 46) + Indent), 1, 0),
			BackgroundTransparency = 1,
			Text = TabTitle,
			TextColor3 = Palette.TextMuted,
			Font = FontMedium,
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ZIndex = 4,
			Parent = NavBtn,
		})
		if TabBadge and TabBadge ~= "" then
			local BadgeFrame = Create("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -8, 0.5, 0),
				Size = UDim2.fromOffset(math.max(20, #tostring(TabBadge) * 7 + 12), 18),
				BackgroundColor3 = Accent,
				BackgroundTransparency = 0.78,
				BorderSizePixel = 0,
				ZIndex = 4,
				Parent = NavBtn,
			})
			Corner(9, BadgeFrame)
			OnAccent(function(C)
				BadgeFrame.BackgroundColor3 = C
			end)
			Create("TextLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = tostring(TabBadge),
				TextColor3 = Palette.Text,
				Font = FontRegular,
				TextSize = 11,
				ZIndex = 5,
				Parent = BadgeFrame,
			})
		end
		local NavChevron = nil
		function TabObj:_fit(Animate)
			local Open = self.Expanded and #self.Children > 0
			local Size = UDim2.new(1, 0, 0, Open and ChildrenHeight(self) or 0)
			self._fitId = (self._fitId or 0) + 1
			local Id = self._fitId
			if self._link then
				if Animate and not WindowObj.ReduceMotion then
					self._link.Visible = true
					Tween(self._link, 0.3, { BackgroundTransparency = Open and 0.6 or 1 })
				else
					self._link.Visible = Open
					self._link.BackgroundTransparency = Open and 0.6 or 1
				end
			end
			if not Animate or WindowObj.ReduceMotion then
				ChildList.Size = Size
				ChildList.GroupTransparency = 0
				ChildList.Visible = Open
				return
			end
			if Open and not ChildList.Visible then
				ChildList.Size = UDim2.new(1, 0, 0, 0)
				ChildList.GroupTransparency = 1
				ChildList.Visible = true
			end
			Tween(ChildList, Open and 0.34 or 0.26, {
				Size = Size,
				GroupTransparency = Open and 0 or 1,
			}, Enum.EasingStyle.Quint, Open and Enum.EasingDirection.Out or Enum.EasingDirection.InOut)
			if not Open then
				task.delay(0.28, function()
					if self._fitId == Id and not WindowObj._destroyed then
						ChildList.Visible = false
					end
				end)
			end
		end
		function TabObj:SetExpanded(On, Instant)
			self.Expanded = On == true
			self:_fit(not Instant)
			local Up = self.Parent
			while Up do
				Up:_fit(not Instant)
				Up = Up.Parent
			end
			if NavChevron then
				Tween(NavChevron, 0.2, { Rotation = self.Expanded and 0 or -90 })
			end
		end
		function TabObj:_addChevron()
			if not NavChevron then
				NavChevron = MakeIconWidget(NavBtn, "chevron-down", 12, Palette.TextMuted, 5)
				NavChevron.AnchorPoint = Vector2.new(1, 0.5)
				NavChevron.Position = UDim2.new(1, (TabBadge and TabBadge ~= "") and -40 or -10, 0.5, 0)
				self._link = Create("Frame", {
					Position = UDim2.fromOffset(Indent + 17, 27),
					Size = UDim2.fromOffset(1, 9),
					BackgroundColor3 = Palette.Text,
					BackgroundTransparency = 0.6,
					BorderSizePixel = 0,
					ZIndex = 4,
					Parent = NavBtn,
				})
			end
		end
		function TabObj:AddSubTab(SubCfg)
			return MakeTab(WindowObj, SubCfg, self)
		end
		local IsSelected = false
		function TabObj:_setSelected(Sel, HasActiveChild)
			if Sel then
				WindowObj:_setMarkerTarget(NavBtn, Indent, TabObj)
			end
			IsSelected = Sel
			Tween(NavPill, 0.14, { BackgroundTransparency = Sel and 0.925 or 1 })
			local Color = (Sel or HasActiveChild) and Palette.Text or Palette.TextMuted
			self._color = Color
			Tween(NavLabel, 0.14, { TextColor3 = Color })
			SetIconColor(NavIcon, Color)
		end
		TrackConn(NavBtn.MouseEnter:Connect(function()
			if not IsSelected then
				Tween(NavPill, 0.12, { BackgroundTransparency = 0.955 })
				Tween(NavLabel, 0.12, { TextColor3 = Palette.Text })
				SetIconColor(NavIcon, Palette.Text)
			end
		end))
		TrackConn(NavBtn.MouseLeave:Connect(function()
			if not IsSelected then
				Tween(NavPill, 0.12, { BackgroundTransparency = 1 })
				Tween(NavLabel, 0.12, { TextColor3 = TabObj._color or Palette.TextMuted })
				SetIconColor(NavIcon, TabObj._color or Palette.TextMuted)
			end
		end))
		TrackConn(NavBtn.MouseButton1Click:Connect(function()
			if #TabObj.Children == 0 then
				WindowObj:SelectTab(TabObj)
			elseif #TabObj.Sections > 0 and WindowObj.ActiveTab ~= TabObj then
				TabObj:SetExpanded(true)
				WindowObj:SelectTab(TabObj)
			else
				TabObj:SetExpanded(not TabObj.Expanded)
			end
		end))
		function TabObj:AddSection(SecTitle)
			local SecObj = {
				Title = SecTitle or "",
				Items = {},
			}
			local Container = Create("Frame", {
				Name = "Section_" .. (SecTitle or "Unnamed"),
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				LayoutOrder = #ContentScroll:GetChildren() + 1,
				Visible = false,
				ZIndex = 2,
				Parent = ContentScroll,
			})
			SecObj.Container = Container
			local NextOwner = nil
			Create("UIListLayout", {
				Padding = UDim.new(0, 8),
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = Container,
			})
			if SecTitle and SecTitle ~= "" then
				local TitleWrap = Create("Frame", {
					Size = UDim2.new(1, 0, 0, 16),
					BackgroundTransparency = 1,
					LayoutOrder = 1,
					ZIndex = 2,
					Parent = Container,
				})
				Create("TextLabel", {
					Position = UDim2.fromOffset(4, 0),
					Size = UDim2.new(1, -4, 1, 0),
					BackgroundTransparency = 1,
					Text = string.upper(SecTitle),
					TextColor3 = Palette.TextMuted,
					Font = FontRegular,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					ZIndex = 2,
					Parent = TitleWrap,
				})
			end
			local Panel = Create("Frame", {
				Name = "Panel",
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundColor3 = Palette.Surface,
				BackgroundTransparency = Palette.SurfaceAlpha,
				BorderSizePixel = 0,
				LayoutOrder = 2,
				ZIndex = 2,
				Parent = Container,
			})
			Corner(10, Panel)
			Stroke(Palette.Hairline, Palette.HairlineTrans, 1, Panel)
			Create("UIListLayout", {
				Padding = UDim.new(0, 0),
				SortOrder = Enum.SortOrder.LayoutOrder,
				Parent = Panel,
			})
			function SecObj:_refreshDividers()
				local FirstVisible = true
				for _, Item in ipairs(self.Items) do
					if Item.RowFrame.Visible then
						Item.Divider.Visible = not FirstVisible
						FirstVisible = false
					end
				end
			end
			local function GroupHeight(Owner)
				local Height = 0
				for _, Child in ipairs(Owner._children) do
					if Child.RowFrame.Visible then
						Height += Child.RowFrame.Size.Y.Offset
						if Child._group and (WindowObj.SearchQuery ~= "" or Child.Expanded) then
							Height += GroupHeight(Child)
						end
					end
				end
				return Height
			end
			local RowStems = setmetatable({}, { __mode = "k" })
			local function FitStems(Owner)
				local Searching = WindowObj.SearchQuery ~= ""
				local LastVisible = nil
				for _, Child in ipairs(Owner._children) do
					if Child.RowFrame.Visible then
						LastVisible = Child
					end
				end
				for _, Child in ipairs(Owner._children) do
					local Stem = RowStems[Child.RowFrame]
					if Stem then
						local H = Child.RowFrame.Size.Y.Offset
						if Child == LastVisible then
							Stem.Size = UDim2.fromOffset(1, math.floor(H / 2) + 1)
						else
							local Extra = 0
							if Child._group and (Searching or Child.Expanded) then
								Extra = GroupHeight(Child)
							end
							Stem.Size = UDim2.fromOffset(1, H + Extra)
						end
					end
					if Child._children then
						FitStems(Child)
					end
				end
			end
			function SecObj:_layoutGroups(Animate)
				local Searching = WindowObj.SearchQuery ~= ""
				for _, Item in ipairs(self.Items) do
					local Group = Item._group
					if Group then
						if Item._link then
							Item._link.Visible = Searching or Item.Expanded
						end
						if not Item.Owner then
							FitStems(Item)
						end
						local Height = (Searching or Item.Expanded) and GroupHeight(Item) or 0
						local Size = UDim2.new(1, 0, 0, Height)
						local Opening = Height > 0
						if Animate and not WindowObj.ReduceMotion then
							if Opening and not Group.Visible then
								Group.Size = UDim2.new(1, 0, 0, 0)
								Group.GroupTransparency = 1
							end
							Group.Visible = true
							Item._groupAnim = (Item._groupAnim or 0) + 1
							local AnimId = Item._groupAnim
							Tween(Group, Opening and 0.34 or 0.26, {
								Size = Size,
								GroupTransparency = Opening and 0 or 1,
							}, Enum.EasingStyle.Quint, Opening and Enum.EasingDirection.Out or Enum.EasingDirection.InOut)
							if not Opening then
								task.delay(0.28, function()
									if Item._groupAnim == AnimId and not Item.Expanded and WindowObj.SearchQuery == "" then
										Group.Visible = false
									end
								end)
							end
						else
							Group.Size = Size
							Group.GroupTransparency = 0
							Group.Visible = Opening
						end
					end
				end
			end
			local function AddItem(Element)
				local Owner = Element.Owner
				if not Owner then
					table.insert(SecObj.Items, Element)
					return
				end
				local Last = Owner
				while Last._children and #Last._children > 0 do
					Last = Last._children[#Last._children]
				end
				table.insert(SecObj.Items, table.find(SecObj.Items, Last) + 1, Element)
				table.insert(Owner._children, Element)
			end
			local RowOwners = setmetatable({}, { __mode = "k" })
			local HostCounts = setmetatable({}, { __mode = "k" })
			local function CreateRow(Opt)
				local Owner = NextOwner
				NextOwner = nil
				local Host = Owner and Owner._group or Panel
				local Depth = Owner and Owner.Depth + 1 or 0
				local Indent = Depth * 26
				HostCounts[Host] = (HostCounts[Host] or 0) + 1
				local HasDesc = Opt.Description and Opt.Description ~= ""
				local RowH = HasDesc and 56 or 46
				local RowFrame = Create("Frame", {
					Name = "Row_" .. (Opt.Title or "Item"),
					Size = UDim2.new(1, 0, 0, RowH),
					BackgroundTransparency = 1,
					LayoutOrder = HostCounts[Host] * 2,
					ZIndex = 3,
					Parent = Host,
				})
				RowOwners[RowFrame] = Owner
				if Owner then
					local StemX = Indent + 4
					local function TreeLine(Position, Size)
						return Create("Frame", {
							Position = Position,
							Size = Size,
							BackgroundColor3 = Palette.Text,
							BackgroundTransparency = 0.6,
							BorderSizePixel = 0,
							ZIndex = 4,
							Parent = RowFrame,
						})
					end
					RowStems[RowFrame] = TreeLine(UDim2.fromOffset(StemX, 0), UDim2.fromOffset(1, math.floor(RowH / 2) + 1))
					TreeLine(UDim2.fromOffset(StemX, math.floor(RowH / 2)), UDim2.fromOffset(8, 1))
				end
				local Divider = Create("Frame", {
					Name = "Divider",
					Position = UDim2.fromOffset(60 + Indent, 0),
					Size = UDim2.new(1, -(76 + Indent), 0, 1),
					BackgroundColor3 = Palette.Hairline,
					BackgroundTransparency = Palette.HairlineTrans,
					BorderSizePixel = 0,
					Visible = false,
					ZIndex = 3,
					Parent = RowFrame,
				})
				local TextX = 16 + Indent
				if Opt.Icon and Opt.Icon ~= "" then
					local IconBox = Create("Frame", {
						AnchorPoint = Vector2.new(0, 0.5),
						Position = UDim2.new(0, 14 + Indent, 0.5, 0),
						Size = UDim2.fromOffset(32, 32),
						BackgroundColor3 = Palette.Text,
						BackgroundTransparency = 0.94,
						BorderSizePixel = 0,
						ZIndex = 3,
						Parent = RowFrame,
					})
					Corner(8, IconBox)
					local Ic = MakeIconWidget(IconBox, Opt.Icon, 16, Palette.TextMuted, 4)
					if Ic then
						Ic.AnchorPoint = Vector2.new(0.5, 0.5)
						Ic.Position = UDim2.fromScale(0.5, 0.5)
					end
					TextX = 60 + Indent
				end
				if HasDesc then
					Create("TextLabel", {
						Position = UDim2.fromOffset(TextX, 10),
						Size = UDim2.new(1, -(TextX + 240), 0, 18),
						BackgroundTransparency = 1,
						Text = Opt.Title or "",
						TextColor3 = Palette.Text,
						Font = FontMedium,
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						ZIndex = 3,
						Parent = RowFrame,
					})
					Create("TextLabel", {
						Position = UDim2.fromOffset(TextX, 30),
						Size = UDim2.new(1, -(TextX + 240), 0, 15),
						BackgroundTransparency = 1,
						Text = Opt.Description,
						TextColor3 = Palette.TextMuted,
						Font = FontRegular,
						TextSize = 12,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						ZIndex = 3,
						Parent = RowFrame,
					})
				else
					Create("TextLabel", {
						Position = UDim2.fromOffset(TextX, 0),
						Size = UDim2.new(1, -(TextX + 240), 1, 0),
						BackgroundTransparency = 1,
						Text = Opt.Title or "",
						TextColor3 = Palette.Text,
						Font = FontMedium,
						TextSize = 14,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						ZIndex = 3,
						Parent = RowFrame,
					})
				end
				local ControlSlot = Create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, -16, 0.5, 0),
					Size = UDim2.new(0, 0, 1, 0),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					ZIndex = 4,
					Parent = RowFrame,
				})
				return RowFrame, Divider, ControlSlot
			end
			local function RegisterFlag(Flag, Element, DefaultVal)
				Element.Default = DefaultVal
				if not Flag or Flag == "" then
					return
				end
				if WindowObj._configBindings[Flag] then
					warn("[GlassUI] duplicate flag: " .. Flag)
				end
				GlassUI.Options[Flag] = Element
				WindowObj._flags[Flag] = Element
				local Entry = {
					get = function()
						return Element.Value
					end,
					set = function(V)
						if Element.Accepts and not Element:Accepts(V) then
							return
						end
						Element:SetValue(V, false)
					end,
				}
				WindowObj._configBindings[Flag] = Entry
				local Stored = WindowObj._pending[Flag]
				if Stored ~= nil then
					WindowObj._pending[Flag] = nil
					WindowObj._applyStored(Flag, Entry, Stored)
				end
				WindowObj._saved[Flag] = Token(Element.Value)
				WindowObj:_updateDirtyUI()
			end
			function SecObj:AddToggle(Flag, Opt)
				if type(Flag) == "table" then
					Opt = Flag
					Flag = nil
				end
				Opt = Opt or {}
				local RowFrame, Divider, Slot = CreateRow(Opt)
				local DefaultVal = Opt.Default == true
				local Element = {
					Title = Opt.Title,
					Description = Opt.Description,
					Value = DefaultVal,
					RowFrame = RowFrame,
					Divider = Divider,
					_callbacks = {},
				}
				if Opt.Callback then
					table.insert(Element._callbacks, Opt.Callback)
				end
				local TrackWrap = Create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(40, 22),
					BackgroundTransparency = 1,
					ZIndex = 4,
					Parent = Slot,
				})
				local GlowImg = Create("ImageLabel", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromOffset(58, 40),
					BackgroundTransparency = 1,
					Image = "rbxassetid://5028857084",
					ImageColor3 = WindowObj.Accent,
					ImageTransparency = Element.Value and 0.45 or 1,
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = Rect.new(24, 24, 276, 276),
					ZIndex = 3,
					Parent = TrackWrap,
				})
				local Track = Create("TextButton", {
					Size = UDim2.fromOffset(40, 22),
					BackgroundColor3 = Element.Value and WindowObj.Accent or Palette.Text,
					BackgroundTransparency = Element.Value and 0 or 0.88,
					Text = "",
					AutoButtonColor = false,
					ZIndex = 4,
					Parent = TrackWrap,
				})
				Corner(11, Track)
				local KnobShadow = Create("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = Element.Value and UDim2.new(0, 21, 0.5, 1) or UDim2.new(0, 3, 0.5, 1),
					Size = UDim2.fromOffset(16, 16),
					BackgroundColor3 = Palette.Black,
					BackgroundTransparency = 0.75,
					BorderSizePixel = 0,
					ZIndex = 4,
					Parent = Track,
				})
				Corner(8, KnobShadow)
				local Knob = Create("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = Element.Value and UDim2.new(0, 21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
					Size = UDim2.fromOffset(16, 16),
					BackgroundColor3 = Palette.White,
					BackgroundTransparency = Element.Value and 0 or 0.15,
					BorderSizePixel = 0,
					ZIndex = 5,
					Parent = Track,
				})
				Corner(8, Knob)
				OnAccent(function(C)
					GlowImg.ImageColor3 = C
					if Element.Value then
						Track.BackgroundColor3 = C
					end
				end)
				local function RenderToggle()
					local On = Element.Value
					Tween(Track, 0.32, {
						BackgroundColor3 = On and WindowObj.Accent or Palette.Text,
						BackgroundTransparency = On and 0 or 0.88,
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
					Tween(GlowImg, 0.4, { ImageTransparency = On and 0.45 or 1 }, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
					Tween(KnobShadow, 0.32, {
						Position = On and UDim2.new(0, 21, 0.5, 1) or UDim2.new(0, 3, 0.5, 1),
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
					Tween(Knob, 0.32, {
						Position = On and UDim2.new(0, 21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
						BackgroundTransparency = On and 0 or 0.15,
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
				end
				local ExpandBtn, ExpandIcon = nil, nil
				function Element:SetExpanded(On)
					if not self._group then
						return
					end
					self.Expanded = On == true
					CloseActivePopup()
					Tween(ExpandIcon, 0.2, { Rotation = self.Expanded and 180 or 0 })
					SecObj:_layoutGroups(true)
				end
				function Element:AddSubOptions()
					if self._sub then
						return self._sub
					end
					self._children = {}
					self.Expanded = self.Value
					self._group = Create("CanvasGroup", {
						Name = "SubOptions",
						Size = UDim2.new(1, 0, 0, 0),
						BackgroundColor3 = Palette.Black,
						BackgroundTransparency = 0.9,
						BorderSizePixel = 0,
						LayoutOrder = RowFrame.LayoutOrder + 1,
						Visible = false,
						ZIndex = 3,
						Parent = RowFrame.Parent,
					})
					Create("UIListLayout", {
						SortOrder = Enum.SortOrder.LayoutOrder,
						Parent = self._group,
					})
					ExpandBtn = Create("TextButton", {
						AnchorPoint = Vector2.new(1, 0.5),
						Position = UDim2.new(1, -64, 0.5, 0),
						Size = UDim2.fromOffset(26, 26),
						BackgroundTransparency = 1,
						Text = "",
						ZIndex = 5,
						Parent = RowFrame,
					})
					ExpandIcon = MakeIconWidget(ExpandBtn, "chevron-down", 13, Palette.TextMuted, 6)
					ExpandIcon.AnchorPoint = Vector2.new(0.5, 0.5)
					ExpandIcon.Position = UDim2.fromScale(0.5, 0.5)
					ExpandIcon.Rotation = self.Expanded and 180 or 0
					if Opt.Icon and Opt.Icon ~= "" then
						local RowH = RowFrame.Size.Y.Offset
						local Top = math.floor(RowH / 2) + 18
						self._link = Create("Frame", {
							Position = UDim2.fromOffset(30 + (self.Depth or 0) * 26, Top),
							Size = UDim2.fromOffset(1, RowH - Top),
							BackgroundColor3 = Palette.Text,
							BackgroundTransparency = 0.6,
							BorderSizePixel = 0,
							Visible = self.Expanded,
							ZIndex = 4,
							Parent = RowFrame,
						})
					end
					TrackConn(ExpandBtn.MouseButton1Click:Connect(function()
						self:SetExpanded(not self.Expanded)
					end))
					local Sub = {}
					for _, Name in ipairs({ "AddToggle", "AddSlider", "AddSegmented", "AddDropdown", "AddKeybind", "AddColorPicker", "AddButton" }) do
						Sub[Name] = function(_, A, B)
							NextOwner = self
							return SecObj[Name](SecObj, A, B)
						end
					end
					self._sub = Sub
					return Sub
				end
				function Element:SetValue(V, Silent)
					local B = (V == true)
					if self.Value == B then
						return
					end
					self.Value = B
					RenderToggle()
					self:SetExpanded(B)
					WindowObj:_updateDirtyUI()
					if not Silent then
						for _, Cb in ipairs(self._callbacks) do
							task.spawn(Cb, B)
						end
					end
				end
				function Element:GetValue()
					return self.Value
				end
				function Element:OnChanged(Cb)
					table.insert(self._callbacks, Cb)
				end
				function Element:Reset()
					self:SetValue(self.Default, false)
				end
				TrackConn(Track.MouseButton1Click:Connect(function()
					Element:SetValue(not Element.Value, false)
				end))
				RegisterFlag(Flag, Element, DefaultVal)
				Element.Owner = RowOwners[RowFrame]
				Element.Depth = Element.Owner and Element.Owner.Depth + 1 or 0
				AddItem(Element)
				RefreshView()
				return Element
			end
			function SecObj:AddSlider(Flag, Opt)
				if type(Flag) == "table" then
					Opt = Flag
					Flag = nil
				end
				Opt = Opt or {}
				local RowFrame, Divider, Slot = CreateRow(Opt)
				local Vmin = Opt.Min or 0
				local Vmax = Opt.Max or 100
				local Rounding = Opt.Rounding
				local DefaultVal = math.clamp(Opt.Default or Vmin, Vmin, Vmax)
				if Rounding ~= nil then
					local Mult = 10 ^ Rounding
					DefaultVal = math.floor(DefaultVal * Mult + 0.5) / Mult
				end
				local Width = Opt.Width or 220
				local ValueW = 48
				local TrackW = Width - ValueW
				local Element = {
					Title = Opt.Title,
					Description = Opt.Description,
					Value = DefaultVal,
					RowFrame = RowFrame,
					Divider = Divider,
					_callbacks = {},
				}
				if Opt.Callback then
					table.insert(Element._callbacks, Opt.Callback)
				end
				local Wrap = Create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(Width, 24),
					BackgroundTransparency = 1,
					ZIndex = 4,
					Parent = Slot,
				})
				local TrackHit = Create("TextButton", {
					Position = UDim2.fromOffset(0, 0),
					Size = UDim2.fromOffset(TrackW, 24),
					BackgroundTransparency = 1,
					Text = "",
					AutoButtonColor = false,
					ZIndex = 5,
					Parent = Wrap,
				})
				local TrackBg = Create("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 0, 0.5, 0),
					Size = UDim2.fromOffset(TrackW, 4),
					BackgroundColor3 = Palette.Text,
					BackgroundTransparency = 0.9,
					BorderSizePixel = 0,
					ZIndex = 4,
					Parent = TrackHit,
				})
				Corner(2, TrackBg)
				local Frac0 = (Vmax > Vmin) and math.clamp((DefaultVal - Vmin) / (Vmax - Vmin), 0, 1) or 0
				local TrackFill = Create("Frame", {
					Size = UDim2.new(Frac0, 0, 1, 0),
					BackgroundColor3 = WindowObj.Accent,
					BorderSizePixel = 0,
					ZIndex = 4,
					Parent = TrackBg,
				})
				Corner(2, TrackFill)
				local Knob = Create("Frame", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(Frac0, 0, 0.5, 0),
					Size = UDim2.fromOffset(14, 14),
					BackgroundColor3 = Palette.White,
					BorderSizePixel = 0,
					ZIndex = 5,
					Parent = TrackBg,
				})
				Corner(8, Knob)
				local Halo = Stroke(WindowObj.Accent, 1, 4, Knob)
				OnAccent(function(C)
					TrackFill.BackgroundColor3 = C
					Halo.Color = C
				end)
				local ValLabel = Create("TextLabel", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(ValueW - 4, 20),
					BackgroundTransparency = 1,
					Text = FormatNumber(DefaultVal, Opt.Format, Opt.Prefix, Opt.Suffix, Rounding),
					TextColor3 = Palette.TextMuted,
					Font = FontMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Right,
					ZIndex = 4,
					Parent = Wrap,
				})
				local ShownFrac = Frac0
				local TargetFrac = Frac0
				local DragFrac = nil
				local function DrawFrac(F)
					ShownFrac = F
					TrackFill.Size = UDim2.new(F, 0, 1, 0)
					Knob.Position = UDim2.new(F, 0, 0.5, 0)
				end
				local function MoveTo(F)
					TargetFrac = F
					if WindowObj.ReduceMotion then
						DrawFrac(F)
					end
				end
				TrackConn(RunService.RenderStepped:Connect(function(Dt)
					if ShownFrac == TargetFrac then
						return
					end
					local Alpha = 1 - math.exp(-12 * math.min(Dt, 0.05))
					local NextFrac = ShownFrac + (TargetFrac - ShownFrac) * Alpha
					if WindowObj.ReduceMotion or math.abs(TargetFrac - NextFrac) < 0.0005 then
						NextFrac = TargetFrac
					end
					DrawFrac(NextFrac)
				end))
				local function ValueFrac(V)
					return (Vmax > Vmin) and math.clamp((V - Vmin) / (Vmax - Vmin), 0, 1) or 0
				end
				local function ApplyVal(V, Silent)
					local Clamped = math.clamp(tonumber(V) or Vmin, Vmin, Vmax)
					if Rounding ~= nil then
						local Mult = 10 ^ Rounding
						Clamped = math.floor(Clamped * Mult + 0.5) / Mult
					end
					local Changed = (Clamped ~= Element.Value)
					Element.Value = Clamped
					ValLabel.Text = FormatNumber(Clamped, Opt.Format, Opt.Prefix, Opt.Suffix, Rounding)
					MoveTo(DragFrac or ValueFrac(Clamped))
					if Changed then
						WindowObj:_updateDirtyUI()
						if not Silent then
							for _, Cb in ipairs(Element._callbacks) do
								task.spawn(Cb, Clamped)
							end
						end
					end
				end
				function Element:SetValue(V, Silent)
					ApplyVal(V, Silent)
				end
				function Element:GetValue()
					return self.Value
				end
				function Element:OnChanged(Cb)
					table.insert(self._callbacks, Cb)
				end
				function Element:Reset()
					self:SetValue(self.Default, false)
				end
				local Press = nil
				local function UpdateFromX(MouseX)
					local AbsPos = TrackBg.AbsolutePosition.X
					local AbsSize = math.max(1, TrackBg.AbsoluteSize.X)
					local F = math.clamp((MouseX - AbsPos) / AbsSize, 0, 1)
					DragFrac = F
					ApplyVal(Vmin + F * (Vmax - Vmin), false)
				end
				TrackConn(TrackHit.InputBegan:Connect(function(Input)
					local Over = WindowObj._popupFrame
					if IsPress(Input) and not (Over and IsInside(Over, Input.Position)) then
						Press = Input
						WindowObj._blockDrag = true
						ContentScroll.ScrollingEnabled = false
						Tween(Knob, 0.26, { Size = UDim2.fromOffset(17, 17) }, Enum.EasingStyle.Back)
						Tween(Halo, 0.1, { Transparency = 0.75 })
						Tween(ValLabel, 0.1, { TextColor3 = Palette.Text })
						UpdateFromX(Input.Position.X)
					end
				end))
				TrackConn(UserInputService.InputChanged:Connect(function(Input)
					if Press and IsDragMove(Input, Press) then
						UpdateFromX(Input.Position.X)
					end
				end))
				TrackConn(UserInputService.InputEnded:Connect(function(Input)
					if Press and IsDragEnd(Input, Press) then
						Press = nil
						WindowObj._blockDrag = false
						ContentScroll.ScrollingEnabled = true
						DragFrac = nil
						MoveTo(ValueFrac(Element.Value))
						Tween(Knob, 0.26, { Size = UDim2.fromOffset(14, 14) })
						Tween(Halo, 0.1, { Transparency = 1 })
						Tween(ValLabel, 0.1, { TextColor3 = Palette.TextMuted })
					end
				end))
				RegisterFlag(Flag, Element, DefaultVal)
				Element.Owner = RowOwners[RowFrame]
				Element.Depth = Element.Owner and Element.Owner.Depth + 1 or 0
				AddItem(Element)
				RefreshView()
				return Element
			end
			function SecObj:AddSegmented(Flag, Opt)
				if type(Flag) == "table" then
					Opt = Flag
					Flag = nil
				end
				Opt = Opt or {}
				local RowFrame, Divider, Slot = CreateRow(Opt)
				local Items = Opt.Values or { "A", "B" }
				local Count = math.max(1, #Items)
				local DefaultVal = table.find(Items, Opt.Default) and Opt.Default or Items[1]
				local SegW = Opt.Width
				if not SegW then
					local MaxLen = 0
					for _, S in ipairs(Items) do
						MaxLen = math.max(MaxLen, #tostring(S))
					end
					SegW = math.max(120, (MaxLen * 7 + 28) * Count + 4)
				end
				local Element = {
					Title = Opt.Title,
					Description = Opt.Description,
					Value = DefaultVal,
					RowFrame = RowFrame,
					Divider = Divider,
					_callbacks = {},
				}
				if Opt.Callback then
					table.insert(Element._callbacks, Opt.Callback)
				end
				local Bg = Create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(SegW, 30),
					BackgroundColor3 = Palette.Control,
					BackgroundTransparency = Palette.ControlTrans,
					BorderSizePixel = 0,
					ZIndex = 4,
					Parent = Slot,
				})
				Corner(8, Bg)
				local PillW = (SegW - 4) / Count
				local ActivePill = Create("Frame", {
					Position = UDim2.fromOffset(2, 2),
					Size = UDim2.fromOffset(PillW, 26),
					BackgroundColor3 = Palette.White,
					BackgroundTransparency = 0.87,
					BorderSizePixel = 0,
					ZIndex = 4,
					Parent = Bg,
				})
				Corner(6, ActivePill)
				local BtnLabels = {}
				local function GetIndex(Val)
					for I, V in ipairs(Items) do
						if V == Val then
							return I
						end
					end
					return 1
				end
				local function RenderSeg(Instant)
					local Idx = GetIndex(Element.Value)
					local TargetPos = UDim2.fromOffset(2 + (Idx - 1) * PillW, 2)
					if Instant then
						ActivePill.Position = TargetPos
					else
						Tween(ActivePill, 0.38, { Position = TargetPos }, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
					end
					for I, Lbl in ipairs(BtnLabels) do
						local Col = (I == Idx) and Palette.Text or Palette.TextMuted
						if Instant then
							Lbl.TextColor3 = Col
						else
							Tween(Lbl, 0.3, { TextColor3 = Col }, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
						end
					end
				end
				for I, V in ipairs(Items) do
					local Btn = Create("TextButton", {
						Position = UDim2.fromOffset(2 + (I - 1) * PillW, 0),
						Size = UDim2.fromOffset(PillW, 30),
						BackgroundTransparency = 1,
						Text = tostring(V),
						TextColor3 = Palette.TextMuted,
						Font = FontMedium,
						TextSize = 13,
						AutoButtonColor = false,
						ZIndex = 5,
						Parent = Bg,
					})
					BtnLabels[I] = Btn
					TrackConn(Btn.MouseButton1Click:Connect(function()
						Element:SetValue(V, false)
					end))
				end
				function Element:Accepts(V)
					return table.find(Items, V) ~= nil
				end
				function Element:SetValue(V, Silent)
					if not table.find(Items, V) then
						return
					end
					local Idx = GetIndex(V)
					local Resolved = Items[Idx]
					if self.Value == Resolved then
						return
					end
					self.Value = Resolved
					RenderSeg(false)
					WindowObj:_updateDirtyUI()
					if not Silent then
						for _, Cb in ipairs(self._callbacks) do
							task.spawn(Cb, Resolved)
						end
					end
				end
				function Element:GetValue()
					return self.Value
				end
				function Element:OnChanged(Cb)
					table.insert(self._callbacks, Cb)
				end
				function Element:Reset()
					self:SetValue(self.Default, false)
				end
				RenderSeg(true)
				RegisterFlag(Flag, Element, DefaultVal)
				Element.Owner = RowOwners[RowFrame]
				Element.Depth = Element.Owner and Element.Owner.Depth + 1 or 0
				AddItem(Element)
				RefreshView()
				return Element
			end
			function SecObj:AddDropdown(Flag, Opt)
				if type(Flag) == "table" then
					Opt = Flag
					Flag = nil
				end
				Opt = Opt or {}
				local RowFrame, Divider, Slot = CreateRow(Opt)
				local Items = Opt.Values or {}
				local DefaultVal = Opt.Default or Items[1] or ""
				local DdW = Opt.Width or 180
				local Element = {
					Title = Opt.Title,
					Description = Opt.Description,
					Value = DefaultVal,
					RowFrame = RowFrame,
					Divider = Divider,
					_callbacks = {},
				}
				if Opt.Callback then
					table.insert(Element._callbacks, Opt.Callback)
				end
				local Btn = Create("TextButton", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(DdW, 30),
					BackgroundColor3 = Palette.Control,
					BackgroundTransparency = Palette.ControlTrans,
					Text = "",
					AutoButtonColor = false,
					ZIndex = 4,
					Parent = Slot,
				})
				Corner(7, Btn)
				local BtnStroke = Stroke(WindowObj.Accent, 1, 1, Btn)
				OnAccent(function(C)
					BtnStroke.Color = C
				end)
				local ValLabel = Create("TextLabel", {
					Position = UDim2.fromOffset(12, 0),
					Size = UDim2.new(1, -34, 1, 0),
					BackgroundTransparency = 1,
					Text = tostring(DefaultVal),
					TextColor3 = Palette.Text,
					Font = FontMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 5,
					Parent = Btn,
				})
				local Chevron = MakeIconWidget(Btn, "chevron-down", 13, Palette.TextMuted, 5)
				if Chevron then
					Chevron.AnchorPoint = Vector2.new(1, 0.5)
					Chevron.Position = UDim2.new(1, -10, 0.5, 0)
				end
				local PopupFrame = nil
				local PopupStroke = nil
				local function CloseDropdown()
					if PopupFrame then
						local Closing = PopupFrame
						local ClosingStroke = PopupStroke
						PopupFrame = nil
						PopupStroke = nil
						Tween(Closing, 0.24, {
							Size = UDim2.fromOffset(Closing.Size.X.Offset, 0),
							BackgroundTransparency = 1,
						}, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
						Tween(ClosingStroke, 0.2, { Transparency = 1 })
						task.delay(0.26, function()
							if Closing.Parent then
								Closing:Destroy()
							end
						end)
					end
					Tween(BtnStroke, 0.25, { Transparency = 1 })
					if Chevron then
						Tween(Chevron, 0.3, { Rotation = 0 }, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
					end
				end
				local function OpenDropdown()
					if PopupFrame then
						CloseActivePopup()
						return
					end
					CloseActivePopup()
					Tween(BtnStroke, 0.25, { Transparency = 0.45 })
					if Chevron then
						Tween(Chevron, 0.3, { Rotation = 180 }, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
					end
					local AbsPos = LayerPosition(Btn)
					local AbsSize = Btn.AbsoluteSize
					local PopH = math.min(#Items * 32 + 12, 240)
					local ScreenH = PopupLayer.AbsoluteSize.Y
					local ShowAbove = (AbsPos.Y + AbsSize.Y + 6 + PopH) > ScreenH
					local PopY = ShowAbove and (AbsPos.Y - 6 - PopH) or (AbsPos.Y + AbsSize.Y + 6)
					PopupFrame = Create("Frame", {
						AnchorPoint = Vector2.new(0, ShowAbove and 1 or 0),
						Position = UDim2.fromOffset(AbsPos.X, ShowAbove and (AbsPos.Y - 6) or PopY),
						Size = UDim2.fromOffset(DdW, 0),
						BackgroundColor3 = Themes[WindowObj.Theme].Elevated,
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ClipsDescendants = true,
						ZIndex = 51,
						Parent = PopupLayer,
					})
					SetActivePopup(CloseDropdown, PopupFrame, Btn)
					Corner(10, PopupFrame)
					PopupStroke = Stroke(Palette.Text, 1, 1, PopupFrame)
					Padding(6, 6, 6, 6, PopupFrame)
					Tween(PopupFrame, 0.34, {
						Size = UDim2.fromOffset(DdW, PopH),
						BackgroundTransparency = 0.03,
					}, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
					Tween(PopupStroke, 0.3, { Transparency = 0.92 })
					local List = Create("ScrollingFrame", {
						AnchorPoint = Vector2.new(0, ShowAbove and 1 or 0),
						Position = UDim2.fromScale(0, ShowAbove and 1 or 0),
						Size = UDim2.new(1, 0, 0, PopH - 12),
						BackgroundTransparency = 1,
						BorderSizePixel = 0,
						ScrollBarThickness = 3,
						CanvasSize = UDim2.new(0, 0, 0, 0),
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						ZIndex = 52,
						Parent = PopupFrame,
					})
					Create("UIListLayout", {
						Padding = UDim.new(0, 2),
						SortOrder = Enum.SortOrder.LayoutOrder,
						Parent = List,
					})
					for _, ItemVal in ipairs(Items) do
						local IsCurrent = (ItemVal == Element.Value)
						local RowBtn = Create("TextButton", {
							Size = UDim2.new(1, 0, 0, 30),
							BackgroundColor3 = Palette.Text,
							BackgroundTransparency = 1,
							Text = "",
							AutoButtonColor = false,
							ZIndex = 53,
							Parent = List,
						})
						Corner(6, RowBtn)
						local Lbl = Create("TextLabel", {
							Position = UDim2.fromOffset(10, 0),
							Size = UDim2.new(1, -34, 1, 0),
							BackgroundTransparency = 1,
							Text = tostring(ItemVal),
							TextColor3 = IsCurrent and Palette.Text or Palette.TextMuted,
							Font = FontMedium,
							TextSize = 13,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextTruncate = Enum.TextTruncate.AtEnd,
							ZIndex = 54,
							Parent = RowBtn,
						})
						if IsCurrent then
							local Chk = MakeIconWidget(RowBtn, "check", 13, WindowObj.Accent, 54)
							if Chk then
								Chk.AnchorPoint = Vector2.new(1, 0.5)
								Chk.Position = UDim2.new(1, -8, 0.5, 0)
							end
						end
						RowBtn.MouseEnter:Connect(function()
							Tween(RowBtn, 0.18, { BackgroundTransparency = 0.93 })
							Tween(Lbl, 0.18, { TextColor3 = Palette.Text })
						end)
						RowBtn.MouseLeave:Connect(function()
							Tween(RowBtn, 0.18, { BackgroundTransparency = 1 })
							Tween(Lbl, 0.18, { TextColor3 = IsCurrent and Palette.Text or Palette.TextMuted })
						end)
						RowBtn.MouseButton1Click:Connect(function()
							Element:SetValue(ItemVal, false)
							CloseActivePopup()
						end)
					end
				end
				TrackConn(Btn.MouseEnter:Connect(function()
					Tween(Btn, 0.12, { BackgroundTransparency = Palette.ControlHovTrans })
				end))
				TrackConn(Btn.MouseLeave:Connect(function()
					Tween(Btn, 0.12, { BackgroundTransparency = Palette.ControlTrans })
				end))
				TrackConn(Btn.MouseButton1Click:Connect(OpenDropdown))
				function Element:Accepts(V)
					return #Items == 0 or table.find(Items, V) ~= nil
				end
				function Element:SetValues(NewValues)
					CloseActivePopup()
					Items = NewValues or {}
					if #Items > 0 and not table.find(Items, self.Value) then
						self:SetValue(Items[1], false)
					end
				end
				function Element:SetValue(V, Silent)
					if self.Value == V then
						return
					end
					self.Value = V
					ValLabel.Text = tostring(V)
					WindowObj:_updateDirtyUI()
					if not Silent then
						for _, Cb in ipairs(self._callbacks) do
							task.spawn(Cb, V)
						end
					end
				end
				function Element:GetValue()
					return self.Value
				end
				function Element:OnChanged(Cb)
					table.insert(self._callbacks, Cb)
				end
				function Element:Reset()
					self:SetValue(self.Default, false)
				end
				RegisterFlag(Flag, Element, DefaultVal)
				Element.Owner = RowOwners[RowFrame]
				Element.Depth = Element.Owner and Element.Owner.Depth + 1 or 0
				AddItem(Element)
				RefreshView()
				return Element
			end
			function SecObj:AddKeybind(Flag, Opt)
				if type(Flag) == "table" then
					Opt = Flag
					Flag = nil
				end
				Opt = Opt or {}
				local RowFrame, Divider, Slot = CreateRow(Opt)
				local DefaultVal = Opt.Default or Enum.KeyCode.Unknown
				local Element = {
					Title = Opt.Title,
					Description = Opt.Description,
					Value = DefaultVal,
					RowFrame = RowFrame,
					Divider = Divider,
					_callbacks = {},
					_onPress = {},
				}
				if Opt.Callback then
					table.insert(Element._callbacks, Opt.Callback)
				end
				if Opt.OnPress then
					table.insert(Element._onPress, Opt.OnPress)
				end
				local Btn = Create("TextButton", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(106, 30),
					BackgroundColor3 = Palette.Control,
					BackgroundTransparency = Palette.ControlTrans,
					Text = "",
					AutoButtonColor = false,
					ZIndex = 4,
					Parent = Slot,
				})
				Corner(7, Btn)
				local KbStroke = Stroke(WindowObj.Accent, 1, 1, Btn)
				local KbIcon = MakeIconWidget(Btn, "keyboard", 14, Palette.TextMuted, 5)
				if KbIcon then
					KbIcon.Position = UDim2.new(0, 10, 0.5, -7)
				end
				local KbLabel = Create("TextLabel", {
					Position = UDim2.fromOffset(32, 0),
					Size = UDim2.new(1, -40, 1, 0),
					BackgroundTransparency = 1,
					Text = KeyCodeToString(DefaultVal),
					TextColor3 = Palette.Text,
					Font = FontMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 5,
					Parent = Btn,
				})
				OnAccent(function(C)
					KbStroke.Color = C
				end)
				local Listening = false
				local function SetListening(On)
					Listening = On
					if On then
						WindowObj._listeningKeybind = Element
					else
						task.defer(function()
							if not Listening and WindowObj._listeningKeybind == Element then
								WindowObj._listeningKeybind = nil
							end
						end)
					end
					if On then
						KbLabel.Text = "Press a key..."
						KbLabel.TextColor3 = WindowObj.Accent
						SetIconColor(KbIcon, WindowObj.Accent)
						Tween(Btn, 0.12, { BackgroundColor3 = WindowObj.Accent, BackgroundTransparency = 0.82 })
						Tween(KbStroke, 0.12, { Transparency = 0.3 })
					else
						KbLabel.Text = KeyCodeToString(Element.Value)
						KbLabel.TextColor3 = Palette.Text
						SetIconColor(KbIcon, Palette.TextMuted)
						Tween(Btn, 0.12, { BackgroundColor3 = Palette.Control, BackgroundTransparency = Palette.ControlTrans })
						Tween(KbStroke, 0.12, { Transparency = 1 })
					end
				end
				TrackConn(Btn.MouseButton1Click:Connect(function()
					SetListening(not Listening)
				end))
				TrackConn(UserInputService.InputBegan:Connect(function(Input, GameProcessed)
					if Listening then
						if IsPress(Input) then
							if not IsInside(Btn, Input.Position) then
								SetListening(false)
							end
							return
						end
						if Input.UserInputType == Enum.UserInputType.Keyboard then
							if Input.KeyCode == Enum.KeyCode.Escape then
								SetListening(false)
								return
							end
							local NewKey = (Input.KeyCode == Enum.KeyCode.Backspace) and Enum.KeyCode.Unknown or Input.KeyCode
							SetListening(false)
							Element:SetValue(NewKey, false)
						end
						return
					end
					if not WindowObj._listeningKeybind and not GameProcessed and not UserInputService:GetFocusedTextBox() then
						if Input.UserInputType == Enum.UserInputType.Keyboard and Element.Value ~= Enum.KeyCode.Unknown and Input.KeyCode == Element.Value then
							for _, Fn in ipairs(Element._onPress) do
								task.spawn(Fn)
							end
						end
					end
				end))
				function Element:SetValue(V, Silent)
					local Kc = typeof(V) == "EnumItem" and V or StringToKeyCode(tostring(V))
					if self.Value == Kc then
						return
					end
					self.Value = Kc
					if not Listening then
						KbLabel.Text = KeyCodeToString(Kc)
					end
					WindowObj:_updateDirtyUI()
					if not Silent then
						for _, Cb in ipairs(self._callbacks) do
							task.spawn(Cb, Kc)
						end
					end
				end
				function Element:GetValue()
					return self.Value
				end
				function Element:OnChanged(Cb)
					table.insert(self._callbacks, Cb)
				end
				function Element:OnPress(Cb)
					table.insert(self._onPress, Cb)
				end
				function Element:Reset()
					self:SetValue(self.Default, false)
				end
				RegisterFlag(Flag, Element, DefaultVal)
				Element.Owner = RowOwners[RowFrame]
				Element.Depth = Element.Owner and Element.Owner.Depth + 1 or 0
				AddItem(Element)
				RefreshView()
				return Element
			end
			function SecObj:AddColorPicker(Flag, Opt)
				if type(Flag) == "table" then
					Opt = Flag
					Flag = nil
				end
				Opt = Opt or {}
				local RowFrame, Divider, Slot = CreateRow(Opt)
				local DefaultVal = Opt.Default or Color3.fromRGB(107, 120, 250)
				local Element = {
					Title = Opt.Title,
					Description = Opt.Description,
					Value = DefaultVal,
					RowFrame = RowFrame,
					Divider = Divider,
					_callbacks = {},
				}
				if Opt.Callback then
					table.insert(Element._callbacks, Opt.Callback)
				end
				local Swatch = Create("TextButton", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(44, 26),
					BackgroundColor3 = DefaultVal,
					Text = "",
					AutoButtonColor = false,
					ZIndex = 4,
					Parent = Slot,
				})
				Corner(8, Swatch)
				Stroke(Palette.White, 0.82, 1, Swatch)
				local Popup = nil
				local PopupConns = {}
				local SyncPicker = nil
				local function ClosePicker()
					for _, Conn in ipairs(PopupConns) do
						Conn:Disconnect()
					end
					table.clear(PopupConns)
					SyncPicker = nil
					if Popup then
						Popup:Destroy()
						Popup = nil
						WindowObj._blockDrag = false
						ContentScroll.ScrollingEnabled = true
					end
				end
				local function OpenPicker()
					if Popup then
						CloseActivePopup()
						return
					end
					CloseActivePopup()
					local H, S, V = Color3.toHSV(Element.Value)
					local AbsPos = LayerPosition(Swatch)
					local AbsSize = Swatch.AbsoluteSize
					local PopY = AbsPos.Y + AbsSize.Y + 8
					if PopY + 210 > PopupLayer.AbsoluteSize.Y then
						PopY = math.max(0, AbsPos.Y - 218)
					end
					Popup = Create("Frame", {
						Position = UDim2.fromOffset(math.max(0, AbsPos.X + AbsSize.X - 220), PopY),
						Size = UDim2.fromOffset(220, 210),
						BackgroundColor3 = Themes[WindowObj.Theme].Elevated,
						BackgroundTransparency = 0.03,
						BorderSizePixel = 0,
						ZIndex = 51,
						Parent = PopupLayer,
					})
					SetActivePopup(ClosePicker, Popup, Swatch)
					Corner(10, Popup)
					Stroke(Palette.Text, 0.92, 1, Popup)
					Padding(10, 10, 10, 10, Popup)
					local SvBox = Create("TextButton", {
						Position = UDim2.fromOffset(0, 0),
						Size = UDim2.fromOffset(172, 152),
						BackgroundColor3 = Color3.fromHSV(H, 1, 1),
						Text = "",
						AutoButtonColor = false,
						ZIndex = 52,
						Parent = Popup,
					})
					Corner(6, SvBox)
					local SatGrad = Create("Frame", {
						Size = UDim2.fromScale(1, 1),
						BackgroundColor3 = Palette.White,
						BorderSizePixel = 0,
						ZIndex = 53,
						Parent = SvBox,
					})
					Corner(6, SatGrad)
					Create("UIGradient", {
						Transparency = NumberSequence.new(0, 1),
						Parent = SatGrad,
					})
					local ValGrad = Create("Frame", {
						Size = UDim2.fromScale(1, 1),
						BackgroundColor3 = Palette.Black,
						BorderSizePixel = 0,
						ZIndex = 54,
						Parent = SvBox,
					})
					Corner(6, ValGrad)
					Create("UIGradient", {
						Rotation = 90,
						Transparency = NumberSequence.new(1, 0),
						Parent = ValGrad,
					})
					local SvCursor = Create("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(S, 1 - V),
						Size = UDim2.fromOffset(10, 10),
						BackgroundColor3 = Palette.White,
						BorderSizePixel = 0,
						ZIndex = 55,
						Parent = SvBox,
					})
					Corner(5, SvCursor)
					Stroke(Palette.Black, 0.3, 1.5, SvCursor)
					local HueBar = Create("TextButton", {
						Position = UDim2.fromOffset(182, 0),
						Size = UDim2.fromOffset(18, 152),
						BackgroundColor3 = Palette.White,
						Text = "",
						AutoButtonColor = false,
						ZIndex = 52,
						Parent = Popup,
					})
					Corner(6, HueBar)
					Create("UIGradient", {
						Rotation = 90,
						Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
							ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
							ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
							ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
							ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
							ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
							ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
						}),
						Parent = HueBar,
					})
					local HueCursor = Create("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0.5, 0, H, 0),
						Size = UDim2.new(1, 4, 0, 4),
						BackgroundColor3 = Palette.White,
						BorderSizePixel = 0,
						ZIndex = 53,
						Parent = HueBar,
					})
					Corner(2, HueCursor)
					local HexLabel = Create("TextLabel", {
						Position = UDim2.fromOffset(0, 162),
						Size = UDim2.fromOffset(200, 26),
						BackgroundColor3 = Palette.Control,
						BackgroundTransparency = Palette.ControlTrans,
						Text = "#" .. Element.Value:ToHex():upper(),
						TextColor3 = Palette.Text,
						Font = FontMedium,
						TextSize = 12,
						ZIndex = 52,
						Parent = Popup,
					})
					Corner(6, HexLabel)
					local function Redraw(Col)
						SvBox.BackgroundColor3 = Color3.fromHSV(H, 1, 1)
						SvCursor.Position = UDim2.fromScale(S, 1 - V)
						HueCursor.Position = UDim2.new(0.5, 0, H, 0)
						HexLabel.Text = "#" .. Col:ToHex():upper()
					end
					local Picking = false
					local function UpdateColor()
						local Col = Color3.fromHSV(H, S, V)
						Redraw(Col)
						Picking = true
						Element:SetValue(Col, false)
						Picking = false
					end
					SyncPicker = function(Col)
						if not Picking then
							H, S, V = Color3.toHSV(Col)
							Redraw(Col)
						end
					end
					local Press, Mode = nil, nil
					local function Sample(Input)
						if Mode == "SV" then
							S = math.clamp((Input.Position.X - SvBox.AbsolutePosition.X) / SvBox.AbsoluteSize.X, 0, 1)
							V = 1 - math.clamp((Input.Position.Y - SvBox.AbsolutePosition.Y) / SvBox.AbsoluteSize.Y, 0, 1)
						else
							H = math.clamp((Input.Position.Y - HueBar.AbsolutePosition.Y) / HueBar.AbsoluteSize.Y, 0, 1)
						end
						UpdateColor()
					end
					local function Begin(NewMode)
						return function(Input)
							if IsPress(Input) then
								Press, Mode = Input, NewMode
								WindowObj._blockDrag = true
								ContentScroll.ScrollingEnabled = false
								Sample(Input)
							end
						end
					end
					table.insert(PopupConns, SvBox.InputBegan:Connect(Begin("SV")))
					table.insert(PopupConns, HueBar.InputBegan:Connect(Begin("Hue")))
					table.insert(PopupConns, UserInputService.InputChanged:Connect(function(Input)
						if Press and IsDragMove(Input, Press) then
							Sample(Input)
						end
					end))
					table.insert(PopupConns, UserInputService.InputEnded:Connect(function(Input)
						if Press and IsDragEnd(Input, Press) then
							Press = nil
							WindowObj._blockDrag = false
							ContentScroll.ScrollingEnabled = true
						end
					end))
				end
				TrackConn(Swatch.MouseButton1Click:Connect(OpenPicker))
				function Element:SetValue(Col, Silent)
					local C = typeof(Col) == "Color3" and Col or TableToColor(Col)
					if self.Value == C then
						return
					end
					self.Value = C
					Swatch.BackgroundColor3 = C
					if SyncPicker then
						SyncPicker(C)
					end
					WindowObj:_updateDirtyUI()
					if not Silent then
						for _, Cb in ipairs(self._callbacks) do
							task.spawn(Cb, C)
						end
					end
				end
				function Element:GetValue()
					return self.Value
				end
				function Element:OnChanged(Cb)
					table.insert(self._callbacks, Cb)
				end
				function Element:Reset()
					self:SetValue(self.Default, false)
				end
				RegisterFlag(Flag, Element, DefaultVal)
				Element.Owner = RowOwners[RowFrame]
				Element.Depth = Element.Owner and Element.Owner.Depth + 1 or 0
				AddItem(Element)
				RefreshView()
				return Element
			end
			function SecObj:AddInput(Flag, Opt)
				if type(Flag) == "table" then
					Opt = Flag
					Flag = nil
				end
				Opt = Opt or {}
				local RowFrame, Divider, Slot = CreateRow(Opt)
				local Numeric = Opt.Numeric == true
				local InputW = Opt.Width or 200
				local function Normalize(V)
					if Numeric then
						local Num = tonumber(V)
						if not Num then
							return nil
						end
						if Opt.Min then
							Num = math.max(Opt.Min, Num)
						end
						if Opt.Max then
							Num = math.min(Opt.Max, Num)
						end
						return Num
					end
					if V == nil then
						return ""
					end
					local Str = tostring(V)
					if Opt.MaxLength and #Str > Opt.MaxLength then
						Str = string.sub(Str, 1, Opt.MaxLength)
					end
					return Str
				end
				local DefaultVal = Normalize(Opt.Default)
				if DefaultVal == nil then
					DefaultVal = Numeric and (Opt.Min or 0) or ""
				end
				local Element = {
					Title = Opt.Title,
					Description = Opt.Description,
					Value = DefaultVal,
					RowFrame = RowFrame,
					Divider = Divider,
					_callbacks = {},
				}
				if Opt.Callback then
					table.insert(Element._callbacks, Opt.Callback)
				end
				local Field = Create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(InputW, 30),
					BackgroundColor3 = Palette.Control,
					BackgroundTransparency = Palette.ControlTrans,
					BorderSizePixel = 0,
					ClipsDescendants = true,
					ZIndex = 4,
					Parent = Slot,
				})
				Corner(7, Field)
				local FieldStroke = Stroke(WindowObj.Accent, 1, 1, Field)
				OnAccent(function(C)
					FieldStroke.Color = C
				end)
				local Box = Create("TextBox", {
					Position = UDim2.fromOffset(12, 0),
					Size = UDim2.new(1, -24, 1, 0),
					BackgroundTransparency = 1,
					Text = tostring(DefaultVal),
					PlaceholderText = Opt.Placeholder or "Type here...",
					PlaceholderColor3 = Palette.TextFaint,
					TextColor3 = Palette.Text,
					Font = FontMedium,
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					ClearTextOnFocus = Opt.ClearTextOnFocus == true,
					ClipsDescendants = true,
					ZIndex = 5,
					Parent = Field,
				})
				local Hovering = false
				local function Restyle()
					local Focused = Box:IsFocused()
					Tween(FieldStroke, 0.16, { Transparency = Focused and 0.35 or 1 })
					Tween(Field, 0.16, {
						BackgroundTransparency = (Focused or Hovering) and math.max(Palette.ControlTrans - 0.08, 0) or Palette.ControlTrans,
					})
				end
				TrackConn(Field.MouseEnter:Connect(function()
					Hovering = true
					Restyle()
				end))
				TrackConn(Field.MouseLeave:Connect(function()
					Hovering = false
					Restyle()
				end))
				TrackConn(Box.Focused:Connect(function()
					Restyle()
				end))
				TrackConn(Box:GetPropertyChangedSignal("Text"):Connect(function()
					local Text = Box.Text
					if Numeric then
						local Clean = string.gsub(Text, "[^%d%.%-]", "")
						if Clean ~= Text then
							Box.Text = Clean
							return
						end
					elseif Opt.MaxLength and #Text > Opt.MaxLength then
						Box.Text = string.sub(Text, 1, Opt.MaxLength)
						return
					end
					if Opt.Live then
						local V = Normalize(Text)
						if V ~= nil then
							Element:SetValue(V, false)
						end
					end
				end))
				TrackConn(Box.FocusLost:Connect(function(EnterPressed)
					local V = Normalize(Box.Text)
					if V ~= nil then
						Element:SetValue(V, false)
					end
					Box.Text = tostring(Element.Value)
					Restyle()
					if Opt.Finished then
						task.spawn(Opt.Finished, Element.Value, EnterPressed)
					end
				end))
				TrackConn(Box.InputBegan:Connect(function(Input)
					if Input.KeyCode == Enum.KeyCode.Escape and Box:IsFocused() then
						Box.Text = tostring(Element.Value)
						Box:ReleaseFocus()
					end
				end))
				function Element:Accepts(V)
					return (type(V) == "string" or type(V) == "number") and Normalize(V) ~= nil
				end
				function Element:SetValue(V, Silent)
					local Resolved = Normalize(V)
					if Resolved == nil then
						return
					end
					local Shown = tostring(Resolved)
					if self.Value == Resolved then
						if not Box:IsFocused() and Box.Text ~= Shown then
							Box.Text = Shown
						end
						return
					end
					self.Value = Resolved
					if Box.Text ~= Shown and (not Box:IsFocused() or not Opt.Live) then
						Box.Text = Shown
					end
					WindowObj:_updateDirtyUI()
					if not Silent then
						for _, Cb in ipairs(self._callbacks) do
							task.spawn(Cb, Resolved)
						end
					end
				end
				function Element:GetValue()
					return self.Value
				end
				function Element:OnChanged(Cb)
					table.insert(self._callbacks, Cb)
				end
				function Element:Reset()
					self:SetValue(self.Default, false)
				end
				function Element:Focus()
					Box:CaptureFocus()
				end
				RegisterFlag(Flag, Element, DefaultVal)
				Element.Owner = RowOwners[RowFrame]
				Element.Depth = Element.Owner and Element.Owner.Depth + 1 or 0
				AddItem(Element)
				RefreshView()
				return Element
			end
			function SecObj:AddButton(Opt)
				Opt = Opt or {}
				local RowFrame, Divider, Slot = CreateRow(Opt)
				local BtnText = Opt.ButtonText or Opt.Label or "Run"
				local Style = Opt.Style or "Default"
				local BtnW = math.max(76, #BtnText * 7 + 28)
				local Element = {
					Title = Opt.Title,
					Description = Opt.Description,
					RowFrame = RowFrame,
					Divider = Divider,
				}
				local BgCol = Palette.Control
				local BgTrans = Palette.ControlTrans
				local FgCol = Palette.Text
				if Style == "Primary" then
					BgCol = WindowObj.Accent
					BgTrans = 0
					FgCol = Palette.White
				elseif Style == "Danger" then
					BgCol = Palette.Danger
					BgTrans = 0.86
					FgCol = Palette.Danger
				end
				local Btn = Create("TextButton", {
					AnchorPoint = Vector2.new(1, 0.5),
					Position = UDim2.new(1, 0, 0.5, 0),
					Size = UDim2.fromOffset(BtnW, 30),
					BackgroundColor3 = BgCol,
					BackgroundTransparency = BgTrans,
					Text = BtnText,
					TextColor3 = FgCol,
					Font = FontMedium,
					TextSize = 13,
					AutoButtonColor = false,
					ZIndex = 4,
					Parent = Slot,
				})
				Corner(7, Btn)
				if Style == "Primary" then
					OnAccent(function(C)
						Btn.BackgroundColor3 = C
					end)
				end
				TrackConn(Btn.MouseEnter:Connect(function()
					if Style == "Primary" then
						Tween(Btn, 0.12, { BackgroundTransparency = 0.1 })
					elseif Style == "Danger" then
						Tween(Btn, 0.12, { BackgroundTransparency = 0.76 })
					else
						Tween(Btn, 0.12, { BackgroundTransparency = Palette.ControlHovTrans })
					end
				end))
				TrackConn(Btn.MouseLeave:Connect(function()
					Tween(Btn, 0.12, { BackgroundTransparency = BgTrans })
				end))
				TrackConn(Btn.MouseButton1Click:Connect(function()
					if Opt.Callback then
						task.spawn(Opt.Callback)
					end
				end))
				Element.Owner = RowOwners[RowFrame]
				Element.Depth = Element.Owner and Element.Owner.Depth + 1 or 0
				AddItem(Element)
				RefreshView()
				return Element
			end
			table.insert(TabObj.Sections, SecObj)
			return SecObj
		end
		table.insert(self.Tabs, TabObj)
		if ParentTab then
			table.insert(ParentTab.Children, TabObj)
			ParentTab:_addChevron()
			ParentTab:SetExpanded(ParentTab.Expanded, true)
			if self.ActiveTab == ParentTab and #ParentTab.Sections == 0 then
				local Keep = ParentTab.Expanded
				self:SelectTab(TabObj)
				ParentTab:SetExpanded(Keep, true)
			else
				RefreshView()
			end
		elseif not self.ActiveTab then
			self:SelectTab(TabObj)
		end
		return TabObj
	end
	function WindowObj:AddTab(TabCfg)
		return MakeTab(self, TabCfg, nil)
	end
	table.insert(GlassUI.Windows, WindowObj)
	return WindowObj
end

return GlassUI
