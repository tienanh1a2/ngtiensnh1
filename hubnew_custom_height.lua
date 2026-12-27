local _r0=gethui()
local _r1 = (function()
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local TextService = game:GetService("TextService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")

local LOCAL_PLAYER = Players.LocalPlayer
local INSTANT = TweenInfo.new(0)
local QUICK = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local FAST = TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local SMOOTH = TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local POP = TweenInfo.new(0.38, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local DRAG = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local WHITE = Color3.new(1, 1, 1)
local LOGO = "rbxassetid://112922268044582"

local DEFAULT_LINKS = {
	{ Name = "Discord", Url = "https://discord.gg/yxJ8aBCmxb", Primary = true },
	{ Name = "Website", Url = "https://aurorahub.dev" },
}
local TOPBAR, NAVBAR, HEADER = 56, 44, 58
local CHROME = TOPBAR + NAVBAR
local PAGES_Y = CHROME + HEADER
local CONFIG_VERSION = 2

local PALETTES = {
	Aurora = {
		Canvas = Color3.fromRGB(23, 24, 31), Surface = Color3.fromRGB(29, 30, 39),
		Raised = Color3.fromRGB(36, 38, 49), Soft = Color3.fromRGB(47, 50, 64),
		Stroke = Color3.fromRGB(58, 62, 80), Text = Color3.fromRGB(236, 238, 247),
		Muted = Color3.fromRGB(140, 146, 168), Accent = Color3.fromRGB(112, 122, 255),
		Accent2 = Color3.fromRGB(84, 214, 172), Danger = Color3.fromRGB(240, 92, 110),
		Warning = Color3.fromRGB(245, 190, 80),
	},
	Graphite = {
		Canvas = Color3.fromRGB(13, 17, 23), Surface = Color3.fromRGB(18, 23, 31),
		Raised = Color3.fromRGB(24, 30, 40), Soft = Color3.fromRGB(34, 42, 55),
		Stroke = Color3.fromRGB(45, 55, 70), Text = Color3.fromRGB(230, 237, 244),
		Muted = Color3.fromRGB(125, 139, 156), Accent = Color3.fromRGB(78, 160, 255),
		Accent2 = Color3.fromRGB(96, 214, 150), Danger = Color3.fromRGB(240, 96, 104),
		Warning = Color3.fromRGB(240, 184, 78),
	},
	Verdant = {
		Canvas = Color3.fromRGB(11, 12, 12), Surface = Color3.fromRGB(17, 19, 18),
		Raised = Color3.fromRGB(24, 27, 26), Soft = Color3.fromRGB(36, 40, 39),
		Stroke = Color3.fromRGB(48, 54, 52), Text = Color3.fromRGB(240, 246, 243),
		Muted = Color3.fromRGB(139, 152, 146), Accent = Color3.fromRGB(62, 216, 132),
		Accent2 = Color3.fromRGB(255, 200, 84), Danger = Color3.fromRGB(240, 92, 98),
		Warning = Color3.fromRGB(255, 200, 84),
	},
	Arctic = {
		Canvas = Color3.fromRGB(13, 21, 32), Surface = Color3.fromRGB(19, 30, 44),
		Raised = Color3.fromRGB(25, 39, 57), Soft = Color3.fromRGB(35, 53, 75),
		Stroke = Color3.fromRGB(44, 66, 91), Text = Color3.fromRGB(234, 243, 251),
		Muted = Color3.fromRGB(125, 150, 175), Accent = Color3.fromRGB(70, 176, 240),
		Accent2 = Color3.fromRGB(112, 224, 186), Danger = Color3.fromRGB(240, 96, 112),
		Warning = Color3.fromRGB(246, 194, 92),
	},
	Paper = {
		Canvas = Color3.fromRGB(238, 243, 248), Surface = Color3.fromRGB(255, 255, 255),
		Raised = Color3.fromRGB(247, 250, 253), Soft = Color3.fromRGB(228, 235, 243),
		Stroke = Color3.fromRGB(206, 217, 230), Text = Color3.fromRGB(24, 32, 44),
		Muted = Color3.fromRGB(96, 111, 130), Accent = Color3.fromRGB(28, 108, 222),
		Accent2 = Color3.fromRGB(14, 158, 128), Danger = Color3.fromRGB(210, 58, 74),
		Warning = Color3.fromRGB(200, 130, 16),
	},
	Linen = {
		Canvas = Color3.fromRGB(244, 240, 233), Surface = Color3.fromRGB(255, 253, 249),
		Raised = Color3.fromRGB(250, 246, 240), Soft = Color3.fromRGB(235, 229, 219),
		Stroke = Color3.fromRGB(218, 210, 197), Text = Color3.fromRGB(40, 35, 29),
		Muted = Color3.fromRGB(122, 113, 101), Accent = Color3.fromRGB(208, 98, 52),
		Accent2 = Color3.fromRGB(44, 138, 108), Danger = Color3.fromRGB(196, 56, 60),
		Warning = Color3.fromRGB(196, 132, 24),
	},
}

local function create(className, properties)
	local instance = Instance.new(className)
	for property, value in pairs(properties or {}) do
		if property ~= "Parent" then
			instance[property] = value
		end
	end
	if properties and properties.Parent then
		instance.Parent = properties.Parent
	end
	return instance
end

local function round(parent, radius)
	return create("UICorner", { CornerRadius = UDim.new(0, radius or 10), Parent = parent })
end

local function outline(parent, color, transparency, thickness)
	return create("UIStroke", {
		Color = color, Transparency = transparency or 0, Thickness = thickness or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = parent,
	})
end

local function padding(parent, x, y)
	return create("UIPadding", {
		PaddingLeft = UDim.new(0, x), PaddingRight = UDim.new(0, x),
		PaddingTop = UDim.new(0, y or x), PaddingBottom = UDim.new(0, y or x), Parent = parent,
	})
end

local function tween(instance, info, goal)
	local animation = TweenService:Create(instance, info or FAST, goal)
	animation:Play()
	return animation
end

local function makeShadow(parent, spread, radius, opacity, layers)
	layers = layers or spread
	local holder = create("Frame", { Name = "Shadow", BackgroundTransparency = 1, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), ZIndex = 0, Parent = parent })
	local previous = 0
	for i = 0, layers - 1 do
		local inset = spread * i / layers
		local cumulative = opacity * ((i + 1) / layers) ^ 2
		local alpha = 1 - (1 - cumulative) / (1 - previous)
		previous = cumulative
		local layer = create("Frame", {
			BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1 - alpha, BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.new(1, -inset * 2, 1, -inset * 2), Parent = holder,
		})
		layer:SetAttribute("Base", 1 - alpha)
		round(layer, radius + (spread - inset))
	end
	return holder
end

local function fadeShadow(holder, visible, info)
	for _, layer in ipairs(holder:GetChildren()) do
		if layer:IsA("Frame") then
			tween(layer, info or FAST, { BackgroundTransparency = visible and layer:GetAttribute("Base") or 1 })
		end
	end
end

local function isPointer(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function resolveParent(requested)
	if requested then return requested end
	if LOCAL_PLAYER then
		return LOCAL_PLAYER:WaitForChild("PlayerGui")
	end
	error("AuroraUI requires a client context or an explicit Parent")
end

local function textLabel(parent, text, size, color, bold)
	return create("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextColor3 = color, TextSize = size,
		Font = bold and Enum.Font.GothamBold or Enum.Font.GothamMedium,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = parent,
	})
end

local ICONS = {
	home = "rbxassetid://7733960981", settings = "rbxassetid://7734053495",
	["settings-2"] = "rbxassetid://8997386997", dashboard = "rbxassetid://7733970318",
	["layout-dashboard"] = "rbxassetid://7733970318", grid = "rbxassetid://7733955179",
	activity = "rbxassetid://7733655755", target = "rbxassetid://7743872758",
	crosshair = "rbxassetid://7733765307", eye = "rbxassetid://7733774602",
	user = "rbxassetid://7743875962", users = "rbxassetid://7743876054",
	shield = "rbxassetid://7734056608", ["shield-check"] = "rbxassetid://7734056411",
	gamepad = "rbxassetid://7733799901", terminal = "rbxassetid://7743872929",
	code = "rbxassetid://7733749837", sliders = "rbxassetid://7734058803",
	palette = "rbxassetid://7734021595", globe = "rbxassetid://7733954611",
	compass = "rbxassetid://7733924216", database = "rbxassetid://7743866778",
	search = "rbxassetid://7734052925", bell = "rbxassetid://7733911828",
	info = "rbxassetid://7733964719", key = "rbxassetid://7733965118",
	circle = "rbxassetid://7733919881",
	lock = "rbxassetid://7733992528", save = "rbxassetid://7734052335",
	check = "rbxassetid://7733715400", x = "rbxassetid://7743878857",
	plus = "rbxassetid://7734042071", minus = "rbxassetid://7734000129",
	["chevron-right"] = "rbxassetid://7733717755", ["chevron-down"] = "rbxassetid://7733717447",
	["arrow-right"] = "rbxassetid://7733673345", menu = "rbxassetid://7733993211",
	monitor = "rbxassetid://7734002839", wifi = "rbxassetid://7743878148",
	wrench = "rbxassetid://7743878358", star = "rbxassetid://7734068321",
}

local function resolveIcon(spec)
	if typeof(spec) == "number" then return "rbxassetid://" .. tostring(spec) end
	local value = tostring(spec or "layout-dashboard")
	if string.find(value, "rbxassetid://", 1, true) then return value end
	if tonumber(value) then return "rbxassetid://" .. value end
	return ICONS[string.lower(value)] or ICONS["layout-dashboard"]
end

local function iconLabel(parent, spec, color, size)
	local pixels = size or 18
	return create("ImageLabel", {
		BackgroundTransparency = 1, Image = resolveIcon(spec), ImageColor3 = color,
		ScaleType = Enum.ScaleType.Fit, Size = UDim2.fromOffset(pixels, pixels), Parent = parent,
	})
end

local function encodeValue(value)
	local kind = typeof(value)
	if kind == "Color3" then
		return { __t = "Color3", r = value.R, g = value.G, b = value.B }
	elseif kind == "EnumItem" then
		return { __t = "KeyCode", name = value.Name }
	end
	return value
end

local function decodeValue(value)
	if type(value) == "table" then
		if value.__t == "Color3" then return Color3.new(value.r, value.g, value.b) end
		if value.__t == "KeyCode" then return Enum.KeyCode[value.name] or Enum.KeyCode.Unknown end
	end
	return value
end

local function ensureFolder()
	if typeof(makefolder) == "function" and typeof(isfolder) == "function" and not isfolder("AuroraUI") then
		makefolder("AuroraUI")
	end
end

local function alive(window, instance)
	return window.Gui.Parent ~= nil and instance:IsDescendantOf(window.Gui)
end

local function shown(instance, root)
	local node = instance
	while node and node ~= root do
		if node:IsA("GuiObject") and not node.Visible then return false end
		node = node.Parent
	end
	return true
end

local function formatFor(increment)
	local decimals, scaled = 0, increment
	while math.abs(scaled - math.floor(scaled + 0.5)) > 1e-6 and decimals < 4 do
		scaled *= 10
		decimals += 1
	end
	return "%." .. decimals .. "f"
end

local Aurora = {}
Aurora.__index = Aurora
Aurora.Themes = PALETTES
Aurora.Icons = ICONS
Aurora.Logo = LOGO
Aurora.Version = "2.2.0"

local Window = {}
Window.__index = Window

local Tab = {}
Tab.__index = Tab

local Section = {}
Section.__index = Section

local ELEMENT_METHODS = {
	"AddLabel", "AddParagraph", "AddButton", "AddToggle", "AddSlider", "AddDropdown", "AddInput", "AddKeybind",
	"AddColorPicker", "AddProgressBar", "AddStat", "AddRadio", "AddLog", "AddImage", "AddProfile", "AddSpacer",
	"AddRangeSlider", "AddButtonRow", "AddList", "AddToggleGroup",
}

function Window:_connect(signal, callback)
	local connection = signal:Connect(callback)
	table.insert(self._tasks, connection)
	return connection
end

function Window:_bind(instance, property, role)
	table.insert(self._themeBindings, { instance = instance, property = property, role = role })
end

function Window:_onTheme(callback)
	table.insert(self._refreshers, callback)
end

function Window:_lockScroll(locked)
	local tab = self._selectedTab
	if tab then tab.Scroll.ScrollingEnabled = not locked end
end

function Window:_drag(handle, onStart, onMove, onEnd, temporary)
	local dragging = false
	local dragInput = nil
	local connections = {}
	local function connect(signal, callback)
		local connection = signal:Connect(callback)
		table.insert(connections, connection)
		if not temporary then table.insert(self._tasks, connection) end
	end
	connect(handle.InputBegan, function(input)
		if isPointer(input) then
			dragging = true
			dragInput = input
			self:_lockScroll(true)
			if onStart then onStart(input) end
		end
	end)
	connect(UserInputService.InputChanged, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input == dragInput) then
			onMove(input)
		end
	end)
	connect(UserInputService.InputEnded, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input == dragInput) then
			dragging = false
			dragInput = nil
			self:_lockScroll(false)
			if onEnd then onEnd() end
		end
	end)
	return function()
		for _, connection in ipairs(connections) do connection:Disconnect() end
		if dragging then
			dragging = false
			self:_lockScroll(false)
		end
	end
end

function Window:_hover(hit, target, normalRole, hoverColor)
	self:_connect(hit.MouseEnter, function()
		tween(target, FAST, { BackgroundColor3 = hoverColor and hoverColor() or self.Colors.Soft })
	end)
	self:_connect(hit.MouseLeave, function()
		tween(target, FAST, { BackgroundColor3 = self.Colors[normalRole] })
	end)
end

function Window:_press(hit, target)
	local scale = create("UIScale", { Parent = target })
	self:_connect(hit.InputBegan, function(input)
		if isPointer(input) then tween(scale, FAST, { Scale = 0.98 }) end
	end)
	self:_connect(hit.InputEnded, function(input)
		if isPointer(input) then tween(scale, POP, { Scale = 1 }) end
	end)
	self:_connect(hit.MouseLeave, function() tween(scale, FAST, { Scale = 1 }) end)
end

function Window:_iconButton(parent, icon)
	local button = create("TextButton", {
		AutoButtonColor = false, Text = "", BackgroundColor3 = self.Colors.Soft,
		BackgroundTransparency = 1, Size = UDim2.fromOffset(28, 28), Parent = parent,
	})
	round(button, 8)
	local glyph = iconLabel(button, icon, self.Colors.Muted, 16)
	glyph.AnchorPoint = Vector2.new(0.5, 0.5)
	glyph.Position = UDim2.fromScale(0.5, 0.5)
	self:_bind(button, "BackgroundColor3", "Soft")
	self:_bind(glyph, "ImageColor3", "Muted")
	self:_connect(button.MouseEnter, function()
		tween(button, FAST, { BackgroundTransparency = 0.2 })
		tween(glyph, FAST, { ImageColor3 = self.Colors.Text })
	end)
	self:_connect(button.MouseLeave, function()
		tween(button, FAST, { BackgroundTransparency = 1 })
		tween(glyph, FAST, { ImageColor3 = self.Colors.Muted })
	end)
	return button
end

function Window:_fitViewport()
	local viewport = self.Gui.AbsoluteSize
	if viewport.X <= 0 then return end
	local margin = viewport.X < 620 and 12 or 40
	local width = math.clamp(viewport.X - margin * 2, 300, self._maxSize.X)
	local height = math.clamp(viewport.Y - margin * 2 - 36, 320, self._maxSize.Y)
	self._size = Vector2.new(width, height)
	self.Main.Size = UDim2.fromOffset(width, self._minimized and TOPBAR or height)
end

function Window:_clampPosition(offsetX, offsetY)
	local viewport = self.Gui.AbsoluteSize
	local half = self.Main.AbsoluteSize / 2
	local x = math.clamp(offsetX, 80 - half.X - viewport.X / 2, viewport.X / 2 + half.X - 80)
	local y = math.clamp(offsetY, 44 + half.Y - viewport.Y / 2, viewport.Y / 2 + half.Y - 50)
	return x, y
end

function Window:_intro()
	local function quint(seconds) return TweenInfo.new(seconds, Enum.EasingStyle.Quint) end
	self.Scale.Scale = 0.94 * self._baseScale
	fadeShadow(self.Shadow, false, INSTANT)
	tween(self.Scale, POP, { Scale = self._baseScale })
	fadeShadow(self.Shadow, true, quint(0.7))
	self._chromeLine.Size = UDim2.new(0, 0, 0, 1)
	local function drawLine()
		tween(self._chromeLine, quint(0.9), { Size = UDim2.new(1, 0, 0, 1) })
	end
	if not self._splash then drawLine() return end

	local colors = self.Colors
	local width, height = self._size.X, self._size.Y
	self.Main.Size = UDim2.fromOffset(width * 0.86, height * 0.6)
	local overlay = create("Frame", {
		Name = "Splash", BackgroundColor3 = colors.Canvas, BorderSizePixel = 0, Active = true,
		Size = UDim2.fromScale(1, 1), ZIndex = 50, Parent = self.Main,
	})
	round(overlay, 14)
	local function line(text, size, color, bold, y, h)
		local label = textLabel(overlay, text, size, color, bold)
		label.AnchorPoint = Vector2.new(0.5, 0)
		label.Position = UDim2.new(0.5, 0, 0.5, y)
		label.Size = UDim2.new(1, -40, 0, h)
		label.TextXAlignment = Enum.TextXAlignment.Center
		label.TextTransparency = 1
		label.ZIndex = 51
		return label
	end
	local title = line(self._splash.Title, 22, colors.Text, true, -38, 28)
	local subtitle = line(self._splash.Subtitle, 12, colors.Muted, false, -6, 18)
	local version = line("AuroraUI v" .. Aurora.Version, 11, colors.Muted, false, 0, 16)
	version.AnchorPoint = Vector2.new(0.5, 1)
	version.Position = UDim2.new(0.5, 0, 1, -18)
	local track = create("Frame", {
		BackgroundColor3 = colors.Soft, BackgroundTransparency = 1, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0.5, 26), Size = UDim2.fromOffset(140, 3), ZIndex = 51, Parent = overlay,
	})
	round(track, 2)
	local fill = create("Frame", { BackgroundColor3 = colors.Accent, BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), ZIndex = 52, Parent = track })
	round(fill, 2)

	task.spawn(function()
		task.wait(0.1)
		tween(title, quint(0.7), { TextTransparency = 0 })
		task.wait(0.08)
		tween(subtitle, quint(0.7), { TextTransparency = 0.15 })
		task.wait(0.05)
		tween(version, quint(0.7), { TextTransparency = 0.4 })
		tween(track, quint(0.5), { BackgroundTransparency = 0 })
		tween(fill, quint(0.5), { BackgroundTransparency = 0 })
		tween(fill, TweenInfo.new(1.2, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut), { Size = UDim2.fromScale(1, 1) })
		task.wait(1.4)
		for _, item in ipairs({ title, subtitle, version }) do tween(item, quint(0.4), { TextTransparency = 1 }) end
		tween(track, quint(0.4), { BackgroundTransparency = 1 })
		tween(fill, quint(0.4), { BackgroundTransparency = 1 })
		task.wait(0.3)
		tween(self.Main, quint(0.8), { Size = UDim2.fromOffset(self._size.X, self._minimized and TOPBAR or self._size.Y) })
		tween(overlay, quint(0.7), { BackgroundTransparency = 1 })
		task.wait(0.5)
		drawLine()
		task.wait(0.4)
		overlay:Destroy()
	end)
end

function Window:_paintTabs(instant)
	local info = instant and INSTANT or FAST
	local function paint(item, active)
		tween(item.Button, info, { BackgroundColor3 = self.Colors.Soft, BackgroundTransparency = active and 0.55 or 1 })
		tween(item.Stroke, info, { Transparency = active and 1 or 0.55 })
		tween(item.Icon, info, { ImageColor3 = active and self.Colors.Accent or self.Colors.Muted })
		tween(item.Label, info, { TextColor3 = active and self.Colors.Text or self.Colors.Muted })
		tween(item.Indicator, info, {
			BackgroundColor3 = self.Colors.Accent,
			Size = UDim2.new(0, active and 22 or 0, 0, 2),
		})
	end
	local selected = self._selectedTab
	for _, tab in ipairs(self.Tabs) do
		if not tab.Group then paint(tab, tab == selected) end
	end
	for _, group in ipairs(self.Groups) do
		paint(group, selected ~= nil and selected.Group == group)
	end
end

function Window:_navButton(name, icon, isActive, extraWidth)
	local width = TextService:GetTextSize(name, 13, Enum.Font.GothamBold, Vector2.new(400, 30)).X + 46 + (extraWidth or 0)
	self._navOrder += 1
	local button = create("TextButton", {
		AutoButtonColor = false, BackgroundColor3 = self.Colors.Soft, BackgroundTransparency = 1,
		Text = "", Size = UDim2.fromOffset(width, 34), LayoutOrder = self._navOrder, Parent = self.Navigation,
	})
	round(button, 9)
	local stroke = outline(button, self.Colors.Stroke, 0.55)
	self:_bind(stroke, "Color", "Stroke")
	local glyph = iconLabel(button, icon, self.Colors.Muted, 16)
	glyph.AnchorPoint = Vector2.new(0, 0.5)
	glyph.Position = UDim2.new(0, 12, 0.5, 0)
	local label = textLabel(button, name, 13, self.Colors.Muted, true)
	label.Position = UDim2.fromOffset(34, 0)
	label.Size = UDim2.new(1, -40, 1, 0)
	local indicator = create("Frame", {
		BackgroundColor3 = self.Colors.Accent, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, 2), Size = UDim2.new(0, 0, 0, 2), Parent = button,
	})
	round(indicator, 1)
	self:_connect(button.MouseEnter, function()
		if not isActive() then tween(button, FAST, { BackgroundTransparency = 0.8 }) end
	end)
	self:_connect(button.MouseLeave, function()
		if not isActive() then tween(button, FAST, { BackgroundTransparency = 1 }) end
	end)
	return button, stroke, glyph, label, indicator
end

function Window:_openPopup(anchor, height, owner, onClose, minWidth)
	self:_closePopup()
	local scale = self._baseScale
	local position, size = anchor.AbsolutePosition, anchor.AbsoluteSize
	local viewport = self.Gui.AbsoluteSize
	local width = math.max(size.X, (minWidth or 0) * scale)
	local pixels = height * scale
	local x = math.clamp(position.X, 8, math.max(8, viewport.X - width - 8))
	local below = position.Y + size.Y + 4
	local flipped = below + pixels > viewport.Y - 8 and position.Y - 4 - pixels >= 8
	local y = flipped and position.Y - 4 - pixels or math.min(below, viewport.Y - pixels - 8)

	local catcher = create("TextButton", {
		Name = "PopupCatcher", AutoButtonColor = false, Text = "", BackgroundTransparency = 1, Selectable = false,
		Size = UDim2.fromScale(1, 1), ZIndex = 150, Parent = self.Gui,
	})
	local frame = create("Frame", {
		Name = "Popup", BackgroundTransparency = 1, Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(width, pixels), ZIndex = 151, Parent = self.Gui,
	})
	local card = create("CanvasGroup", {
		BackgroundColor3 = self.Colors.Raised, BorderSizePixel = 0, Active = true, GroupTransparency = 1,
		Position = UDim2.fromOffset(0, flipped and 6 or -6), Size = UDim2.fromOffset(width / scale, height), Parent = frame,
	})
	round(card, 10)
	outline(card, self.Colors.Stroke, 0.3)
	create("UIScale", { Scale = scale, Parent = card })
	catcher.Activated:Connect(function() self:_closePopup() end)
	tween(card, SMOOTH, { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) })

	self._popup = { owner = owner, catcher = catcher, frame = frame, card = card, onClose = onClose }
	return card
end

function Window:_closePopup(owner)
	local popup = self._popup
	if not popup or (owner ~= nil and popup.owner ~= owner) then return end
	self._popup = nil
	popup.catcher:Destroy()
	tween(popup.card, FAST, { GroupTransparency = 1 })
	task.delay(0.16, function() popup.frame:Destroy() end)
	if popup.onClose then popup.onClose() end
end

function Window:_selectFirst(root)
	if not self._usingGamepad then return end
	root = root or (self._selectedTab and self._selectedTab.Scroll)
	if not root then return end
	for _, descendant in ipairs(root:GetDescendants()) do
		if descendant:IsA("GuiButton") and descendant.Selectable and shown(descendant, root) then
			GuiService.SelectedObject = descendant
			return
		end
	end
end

function Window:_revealSelection()
	local selected = GuiService.SelectedObject
	local tab = self._selectedTab
	if not selected or not tab or not selected:IsDescendantOf(tab.Scroll) then return end
	local scroll = tab.Scroll
	local scale = self._baseScale
	local top = (selected.AbsolutePosition.Y - scroll.AbsolutePosition.Y) / scale
	local bottom = top + selected.AbsoluteSize.Y / scale
	local view = scroll.AbsoluteSize.Y / scale
	local current = scroll.CanvasPosition
	if top < 0 then
		scroll.CanvasPosition = Vector2.new(0, current.Y + top - 12)
	elseif bottom > view then
		scroll.CanvasPosition = Vector2.new(0, current.Y + bottom - view + 12)
	end
end

function Window:_revealNav(button)
	local nav = self.Navigation
	local scale = self.Scale.Scale
	local left = (button.AbsolutePosition.X - nav.AbsolutePosition.X) / scale
	local right = left + button.AbsoluteSize.X / scale
	local view = nav.AbsoluteWindowSize.X / scale
	local current = nav.CanvasPosition.X
	local target = current
	if left < 0 then
		target = current + left - 12
	elseif right > view then
		target = current + right - view + 12
	end
	if target ~= current then
		tween(nav, SMOOTH, { CanvasPosition = Vector2.new(math.max(target, 0), 0) })
	end
end

function Window:_cycleTab(step)
	local list = {}
	for _, tab in ipairs(self.Tabs) do
		if not tab.Hidden and (tab.Group or tab.Button.Visible) then table.insert(list, tab) end
	end
	if #list == 0 then return end
	local index = table.find(list, self._selectedTab) or 0
	local target = list[(index - 1 + step) % #list + 1]
	if target then
		self:SelectTab(target)
		self:_selectFirst()
	end
end

function Aurora:CreateWindow(config)
	config = config or {}
	local paletteName = config.Theme or "Aurora"
	local colors = PALETTES[paletteName] or PALETTES.Aurora
	local window = setmetatable({}, Window)

	window.ThemeName = paletteName
	window.Colors = table.clone(colors)
	window.Tabs = {}
	window.Groups = {}
	window.Flags = {}
	window._navOrder = 0
	window._setters = {}
	window._themeBindings = {}
	window._refreshers = {}
	window._tasks = {}
	window._visible = true
	window._minimized = false
	window._minShift = 0
	window._baseScale = 1
	if config.Splash ~= false then
		window._splash = {
			Title = config.LoadingTitle or config.Title or "Aurora",
			Subtitle = config.LoadingSubtitle or "loading interface",
		}
	end
	window._selectedTab = nil
	window._toggleKey = config.ToggleKey or Enum.KeyCode.RightShift
	window._gamepadKey = config.GamepadKey or Enum.KeyCode.ButtonSelect
	window._maxSize = Vector2.new(560, 520)
	if config.Size then
		window._maxSize = Vector2.new(config.Size.X.Offset, config.Size.Y.Offset)
	end
	window._size = window._maxSize

	local gui = create("ScreenGui", {
		Name = config.GuiName or "AuroraUI", ResetOnSpawn = false,
		IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = config.DisplayOrder or 90, Parent = resolveParent(config.Parent),
	})
	window.Gui = gui

	local selection = create("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1) })
	round(selection, 10)
	window:_bind(outline(selection, colors.Accent, 0, 2), "Color", "Accent")
	window:_connect(gui.DescendantAdded, function(descendant)
		if descendant:IsA("GuiButton") or descendant:IsA("TextBox") then
			descendant.SelectionImageObject = selection
		end
	end)

	local shade = create("Frame", {
		Name = "Shade", BackgroundTransparency = 1, BorderSizePixel = 0,
		Size = UDim2.fromScale(1, 1), Parent = gui,
	})
	window.Shade = shade

	local SHADOW_SPREAD = 26
	local shadow = makeShadow(shade, SHADOW_SPREAD, 14, 0.55, 26)
	window.Shadow = shadow

	local main = create("Frame", {
		Name = "Window", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(window._size.X, window._size.Y),
		BackgroundColor3 = colors.Canvas, BorderSizePixel = 0, ClipsDescendants = true, Parent = shade,
	})
	round(main, 14)
	window.Main = main
	window:_bind(main, "BackgroundColor3", "Canvas")
	window:_bind(outline(main, colors.Stroke, 0.15), "Color", "Stroke")
	window.Scale = create("UIScale", { Scale = 1, Parent = main })

	local function syncShadow()
		local size = main.AbsoluteSize
		local position = main.Position
		shadow.Position = UDim2.new(position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset + 6)
		shadow.Size = UDim2.fromOffset(size.X + SHADOW_SPREAD * 2, size.Y + SHADOW_SPREAD * 2)
	end
	syncShadow()
	window:_connect(main:GetPropertyChangedSignal("AbsoluteSize"), syncShadow)
	window:_connect(main:GetPropertyChangedSignal("Position"), syncShadow)

	local chrome = create("Frame", {
		Name = "Chrome", BackgroundColor3 = colors.Surface, BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, CHROME), Parent = main,
	})
	window:_bind(chrome, "BackgroundColor3", "Surface")
	round(chrome, 14)
	local chromeFiller = create("Frame", {
		BackgroundColor3 = colors.Surface, BorderSizePixel = 0, Position = UDim2.fromScale(0, 0.5),
		Size = UDim2.fromScale(1, 0.5), Parent = chrome,
	})
	window:_bind(chromeFiller, "BackgroundColor3", "Surface")
	local chromeLine = create("Frame", {
		BackgroundColor3 = colors.Stroke, BackgroundTransparency = 0.35, BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1), Parent = chrome,
	})
	window:_bind(chromeLine, "BackgroundColor3", "Stroke")
	window._chromeLine = chromeLine

	local topbar = create("Frame", {
		Name = "Topbar", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, TOPBAR), Parent = chrome,
	})
	window.Topbar = topbar

	local brandSpec = config.Icon or config.Logo
	local useLogo = brandSpec == nil
	local brandMark = create("Frame", {
		BackgroundColor3 = colors.Soft, BackgroundTransparency = useLogo and 1 or 0, BorderSizePixel = 0,
		Position = UDim2.fromOffset(14, 10), Size = UDim2.fromOffset(36, 36), Parent = topbar,
	})
	round(brandMark, 9)
	window:_bind(brandMark, "BackgroundColor3", "Soft")
	local glyph = iconLabel(brandMark, brandSpec or LOGO, useLogo and WHITE or colors.Accent, useLogo and 36 or 17)
	glyph.AnchorPoint = Vector2.new(0.5, 0.5)
	glyph.Position = UDim2.fromScale(0.5, 0.5)
	if not useLogo then window:_bind(glyph, "ImageColor3", "Accent") end

	local title = textLabel(topbar, config.Title or "Aurora", 16, colors.Text, true)
	title.Position = UDim2.fromOffset(58, 9)
	title.Size = UDim2.new(1, -140, 0, 22)
	local subtitle = textLabel(topbar, config.Subtitle or "control center", 11, colors.Muted)
	subtitle.Position = UDim2.fromOffset(58, 29)
	subtitle.Size = UDim2.new(1, -140, 0, 16)
	window.Title, window.Subtitle = title, subtitle
	window:_bind(title, "TextColor3", "Text")
	window:_bind(subtitle, "TextColor3", "Muted")

	local close = window:_iconButton(topbar, "x")
	close.AnchorPoint = Vector2.new(1, 0)
	close.Position = UDim2.new(1, -14, 0, 14)
	window:_connect(close.Activated, function() window:SetVisible(false) end)
	local minimize = window:_iconButton(topbar, "minus")
	minimize.AnchorPoint = Vector2.new(1, 0)
	minimize.Position = UDim2.new(1, -46, 0, 14)
	window:_connect(minimize.Activated, function() window:SetMinimized(not window._minimized) end)

	local nav = create("ScrollingFrame", {
		Name = "Navigation", BackgroundTransparency = 1, BorderSizePixel = 0,
		Position = UDim2.fromOffset(10, TOPBAR), Size = UDim2.new(1, -20, 0, NAVBAR - 2),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X,
		ScrollingDirection = Enum.ScrollingDirection.X, ScrollBarThickness = 3, ScrollBarImageColor3 = colors.Muted,
		ScrollBarImageTransparency = 0.45, HorizontalScrollBarInset = Enum.ScrollBarInset.None, Parent = chrome,
	})
	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4),
		SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Top, Parent = nav,
	})
	create("UIPadding", { PaddingTop = UDim.new(0, 2), Parent = nav })
	window.Navigation = nav
	window:_bind(nav, "ScrollBarImageColor3", "Muted")

	local function edgeFade(rightSide)
		local fade = create("Frame", {
			BackgroundColor3 = colors.Surface, BorderSizePixel = 0, AnchorPoint = Vector2.new(rightSide and 1 or 0, 0),
			Position = UDim2.new(rightSide and 1 or 0, rightSide and -10 or 10, 0, TOPBAR),
			Size = UDim2.fromOffset(32, NAVBAR - 2), Visible = false, ZIndex = 5, Parent = chrome,
		})
		window:_bind(fade, "BackgroundColor3", "Surface")
		create("UIGradient", {
			Transparency = rightSide
				and NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
				or NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
			Parent = fade,
		})
		return fade
	end
	local leftFade, rightFade = edgeFade(false), edgeFade(true)
	local function updateFades()
		local overflow = nav.AbsoluteCanvasSize.X - nav.AbsoluteWindowSize.X
		local offset = nav.CanvasPosition.X * window.Scale.Scale
		leftFade.Visible = overflow > 1 and offset > 2
		rightFade.Visible = overflow > 1 and offset < overflow - 2
	end
	window:_connect(nav:GetPropertyChangedSignal("CanvasPosition"), updateFades)
	window:_connect(nav:GetPropertyChangedSignal("AbsoluteCanvasSize"), updateFades)
	window:_connect(nav:GetPropertyChangedSignal("AbsoluteWindowSize"), updateFades)
	window:_connect(nav.InputChanged, function(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			nav.CanvasPosition -= Vector2.new(input.Position.Z * 70, 0)
		end
	end)
	task.defer(updateFades)

	local header = create("Frame", {
		Name = "Header", BackgroundTransparency = 1, Position = UDim2.fromOffset(0, CHROME),
		Size = UDim2.new(1, 0, 0, HEADER), Parent = main,
	})
	local pageTitle = textLabel(header, "Overview", 19, colors.Text, true)
	pageTitle.Position = UDim2.fromOffset(18, 11)
	pageTitle.Size = UDim2.new(1, -140, 0, 24)
	local pageSubtitle = textLabel(header, "", 11, colors.Muted)
	pageSubtitle.Position = UDim2.fromOffset(18, 35)
	pageSubtitle.Size = UDim2.new(1, -140, 0, 16)
	window.PageTitle, window.PageSubtitle = pageTitle, pageSubtitle
	window:_bind(pageTitle, "TextColor3", "Text")
	window:_bind(pageSubtitle, "TextColor3", "Muted")

	local keyHint = create("TextLabel", {
		BackgroundColor3 = colors.Soft, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -18, 0, 17), Size = UDim2.fromOffset(0, 22), AutomaticSize = Enum.AutomaticSize.X,
		Text = "", TextColor3 = colors.Muted, TextSize = 11, Font = Enum.Font.GothamBold,
		Visible = UserInputService.KeyboardEnabled, Parent = header,
	})
	round(keyHint, 6)
	padding(keyHint, 8, 0)
	window.KeyHint = keyHint
	window:_bind(keyHint, "BackgroundColor3", "Soft")
	window:_bind(keyHint, "TextColor3", "Muted")

	if config.Search then
		keyHint.Visible = false
		local searchFrame = create("Frame", {
			BackgroundColor3 = colors.Soft, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -18, 0, 15), Size = UDim2.fromOffset(150, 28), Parent = header,
		})
		round(searchFrame, 8)
		window:_bind(searchFrame, "BackgroundColor3", "Soft")
		local searchStroke = outline(searchFrame, colors.Stroke, 0.5)
		window:_bind(searchStroke, "Color", "Stroke")
		local searchIcon = iconLabel(searchFrame, "search", colors.Muted, 13)
		searchIcon.AnchorPoint = Vector2.new(0, 0.5)
		searchIcon.Position = UDim2.new(0, 9, 0.5, 0)
		window:_bind(searchIcon, "ImageColor3", "Muted")
		local searchBox = create("TextBox", {
			BackgroundTransparency = 1, Text = "", PlaceholderText = "Search…", PlaceholderColor3 = colors.Muted,
			TextColor3 = colors.Text, TextSize = 12, Font = Enum.Font.GothamMedium, ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(29, 0), Size = UDim2.new(1, -36, 1, 0), Parent = searchFrame,
		})
		window:_bind(searchBox, "TextColor3", "Text")
		window:_bind(searchBox, "PlaceholderColor3", "Muted")
		window:_connect(searchBox.Focused, function() tween(searchStroke, FAST, { Color = window.Colors.Accent, Transparency = 0 }) end)
		window:_connect(searchBox.FocusLost, function() tween(searchStroke, FAST, { Color = window.Colors.Stroke, Transparency = 0.5 }) end)
		window:_connect(searchBox:GetPropertyChangedSignal("Text"), function() window:_applySearch(searchBox.Text) end)
		window.SearchBox = searchBox
	end

	local pages = create("Frame", {
		Name = "Pages", BackgroundTransparency = 1, Position = UDim2.fromOffset(0, PAGES_Y),
		Size = UDim2.new(1, 0, 1, -PAGES_Y), ClipsDescendants = true, Parent = main,
	})
	window.Pages = pages

	local reopen = create("Frame", {
		Name = "Reopen", Visible = false, BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(1, -40, 0.5, 0), Size = UDim2.fromOffset(48, 48), Parent = gui,
	})
	local reopenScale = create("UIScale", { Parent = reopen })
	local reopenShadow = makeShadow(reopen, 14, 24, 0.5, 14)
	reopenShadow.Position = UDim2.new(0.5, 0, 0.5, 3)
	reopenShadow.Size = UDim2.new(1, 28, 1, 28)
	local reopenButton = create("TextButton", {
		AutoButtonColor = false, Text = "", BackgroundColor3 = colors.Surface, BorderSizePixel = 0,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Parent = reopen,
	})
	round(reopenButton, 24)
	local reopenStroke = outline(reopenButton, colors.Stroke, 0.1, 1.5)
	local reopenIcon = iconLabel(reopenButton, brandSpec or LOGO, useLogo and WHITE or colors.Accent, useLogo and 30 or 22)
	reopenIcon.AnchorPoint = Vector2.new(0.5, 0.5)
	reopenIcon.Position = UDim2.fromScale(0.5, 0.5)
	local hoverScale = create("UIScale", { Parent = reopenButton })
	window.Reopen = reopen
	window._reopenScale = reopenScale
	window:_bind(reopenButton, "BackgroundColor3", "Surface")
	if not useLogo then window:_bind(reopenIcon, "ImageColor3", "Accent") end
	window:_connect(reopenButton.MouseEnter, function()
		tween(hoverScale, POP, { Scale = 1.1 })
		tween(reopenStroke, FAST, { Color = window.Colors.Accent, Transparency = 0 })
	end)
	window:_connect(reopenButton.MouseLeave, function()
		tween(hoverScale, FAST, { Scale = 1 })
		tween(reopenStroke, FAST, { Color = window.Colors.Stroke, Transparency = 0.1 })
	end)
	local reopenStart, reopenOrigin, reopenMoved = Vector2.zero, Vector2.zero, false
	window:_drag(reopenButton, function(input)
		reopenStart = Vector2.new(input.Position.X, input.Position.Y)
		reopenOrigin = reopen.AbsolutePosition + reopen.AbsoluteSize / 2
		reopenMoved = false
		tween(hoverScale, FAST, { Scale = 0.94 })
	end, function(input)
		local delta = Vector2.new(input.Position.X, input.Position.Y) - reopenStart
		if delta.Magnitude > 6 then reopenMoved = true end
		if reopenMoved then
			local viewport = gui.AbsoluteSize
			local center = reopenOrigin + delta
			reopen.Position = UDim2.fromOffset(math.clamp(center.X, 30, viewport.X - 30), math.clamp(center.Y, 60, viewport.Y - 30))
		end
	end, function()
		tween(hoverScale, POP, { Scale = 1 })
		if reopenMoved then
			local viewport = gui.AbsoluteSize
			local center = reopen.AbsolutePosition + reopen.AbsoluteSize / 2
			local x = center.X < viewport.X / 2 and 40 or viewport.X - 40
			tween(reopen, TweenInfo.new(0.45, Enum.EasingStyle.Quint), { Position = UDim2.fromOffset(x, center.Y) })
		else
			window:SetVisible(true)
		end
	end)

	local startPointer, startPosition = Vector2.zero, main.Position
	window:_drag(topbar, function(input)
		startPointer = Vector2.new(input.Position.X, input.Position.Y)
		startPosition = main.Position
	end, function(input)
		local delta = Vector2.new(input.Position.X, input.Position.Y) - startPointer
		local x, y = window:_clampPosition(startPosition.X.Offset + delta.X, startPosition.Y.Offset + delta.Y)
		tween(main, DRAG, { Position = UDim2.new(0.5, x, 0.5, y) })
	end)

	window._usingGamepad = string.find(UserInputService:GetLastInputType().Name, "Gamepad", 1, true) ~= nil
	window._stick = 0
	window:_connect(UserInputService.LastInputTypeChanged, function(kind)
		window._usingGamepad = string.find(kind.Name, "Gamepad", 1, true) ~= nil
	end)
	window:_connect(UserInputService.InputBegan, function(input, processed)
		local code = input.KeyCode
		if not processed and (code == window._toggleKey or code == window._gamepadKey) then
			window:Toggle()
		elseif window._visible and not window._minimized then
			if code == Enum.KeyCode.ButtonL1 then
				window:_cycleTab(-1)
			elseif code == Enum.KeyCode.ButtonR1 then
				window:_cycleTab(1)
			elseif code == Enum.KeyCode.ButtonB then
				window:_closePopup()
			end
		end
	end)
	window:_connect(UserInputService.InputChanged, function(input)
		if input.KeyCode == Enum.KeyCode.Thumbstick2 then window._stick = input.Position.Y end
	end)
	window:_connect(RunService.Heartbeat, function(delta)
		local tab = window._selectedTab
		if tab and window._visible and not window._popup and math.abs(window._stick) > 0.2 then
			tab.Scroll.CanvasPosition -= Vector2.new(0, window._stick * 900 * delta)
		end
	end)
	window:_connect(GuiService:GetPropertyChangedSignal("SelectedObject"), function() window:_revealSelection() end)
	window:_connect(gui:GetPropertyChangedSignal("AbsoluteSize"), function()
		window:_closePopup()
		window:_fitViewport()
	end)
	window:SetToggleKey(window._toggleKey)
	window:_fitViewport()
	task.defer(function() window:_intro() end)
	return window
end

function Window:SetVisible(visible)
	if self._visible == visible then return end
	self._visible = visible
	if visible then
		self.Shade.Visible = true
		self.Reopen.Visible = false
		self.Scale.Scale = 0.95 * self._baseScale
		tween(self.Scale, POP, { Scale = self._baseScale })
		fadeShadow(self.Shadow, true, SMOOTH)
		task.defer(function() self:_selectFirst() end)
	else
		self:_closePopup()
		local selected = GuiService.SelectedObject
		if selected and selected:IsDescendantOf(self.Gui) then GuiService.SelectedObject = nil end
		tween(self.Scale, FAST, { Scale = 0.95 * self._baseScale })
		fadeShadow(self.Shadow, false, FAST)
		task.delay(0.16, function()
			if not self._visible and self.Gui.Parent then
				self.Shade.Visible = false
				self.Reopen.Visible = true
				self._reopenScale.Scale = 0.6
				tween(self._reopenScale, POP, { Scale = 1 })
			end
		end)
	end
end

function Window:Toggle() self:SetVisible(not self._visible) end
function Window:Show() self:SetVisible(true) end
function Window:Hide() self:SetVisible(false) end
function Window:IsVisible() return self._visible end

function Window:SetMinimized(minimized)
	if self._minimized == minimized then return end
	self._minimized = minimized
	self:_closePopup()
	local position = self.Main.Position
	if minimized then
		self._minShift = (self._size.Y - TOPBAR) / 2
		tween(self.Main, SMOOTH, {
			Size = UDim2.fromOffset(self._size.X, TOPBAR),
			Position = UDim2.new(position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset - self._minShift),
		})
	else
		tween(self.Main, SMOOTH, {
			Size = UDim2.fromOffset(self._size.X, self._size.Y),
			Position = UDim2.new(position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset + self._minShift),
		})
	end
end

function Window:SetScale(scale)
	self._baseScale = math.clamp(scale, 0.6, 1.6)
	if self._visible then tween(self.Scale, SMOOTH, { Scale = self._baseScale }) end
end

function Window:SetToggleKey(key)
	self._toggleKey = key
	self.KeyHint.Text = key.Name
end

function Window:SetTitle(title, subtitle)
	self.Title.Text = title
	if subtitle then self.Subtitle.Text = subtitle end
end

function Window:SetTheme(theme)
	local source = typeof(theme) == "table" and theme or PALETTES[theme]
	if not source then return false end
	for key, value in pairs(source) do self.Colors[key] = value end
	if typeof(theme) == "string" then self.ThemeName = theme end
	for i = #self._themeBindings, 1, -1 do
		local binding = self._themeBindings[i]
		if binding.instance.Parent and self.Colors[binding.role] then
			tween(binding.instance, SMOOTH, { [binding.property] = self.Colors[binding.role] })
		else
			table.remove(self._themeBindings, i)
		end
	end
	for _, refresh in ipairs(self._refreshers) do refresh() end
	self:_paintTabs()
	return true
end

function Window:SetAccent(color)
	return self:SetTheme({ Accent = color })
end

function Window:GetFlag(name) return self.Flags[name] end
function Window:GetFlags() return table.clone(self.Flags) end

function Window:_register(flag, api)
	if flag then self._setters[flag] = api end
end

function Window:_flagChanged(flag, value, silent)
	self.Flags[flag] = value
	if silent then return end
	local listeners = self._flagListeners and self._flagListeners[flag]
	if listeners then
		for _, callback in ipairs(listeners) do task.spawn(callback, value) end
	end
	self:_scheduleSave()
end

function Window:OnFlagChanged(flag, callback)
	self._flagListeners = self._flagListeners or {}
	local list = self._flagListeners[flag] or {}
	self._flagListeners[flag] = list
	table.insert(list, callback)
	return {
		Disconnect = function()
			local index = table.find(list, callback)
			if index then table.remove(list, index) end
		end,
	}
end

function Window:SetFlag(flag, value)
	local api = self._setters[flag]
	if api then api:Set(value) return true end
	return false
end

function Window:ExportConfig()
	local flags = {}
	for flag, value in pairs(self.Flags) do flags[flag] = encodeValue(value) end
	return HttpService:JSONEncode({ version = CONFIG_VERSION, flags = flags })
end

function Window:ImportConfig(json)
	local ok, data = pcall(function() return HttpService:JSONDecode(json) end)
	if not ok or type(data) ~= "table" then return false, { Error = "invalid config data" } end
	local version, flags = 1, data
	if type(data.version) == "number" and type(data.flags) == "table" then
		version, flags = data.version, data.flags
	end
	if version > CONFIG_VERSION then
		return false, { Error = string.format("config version %d is newer than supported version %d", version, CONFIG_VERSION), Version = version }
	end
	local report = { Version = version, Applied = 0, Skipped = 0, Unknown = {}, Failed = {} }
	for flag, value in pairs(flags) do
		local api = self._setters[flag]
		if not api then
			report.Skipped += 1
			table.insert(report.Unknown, flag)
		elseif pcall(api.Set, api, decodeValue(value)) then
			report.Applied += 1
		else
			report.Skipped += 1
			table.insert(report.Failed, flag)
		end
	end
	return true, report
end

function Window:SaveConfig(name)
	if typeof(writefile) ~= "function" then return false end
	local ok = pcall(function()
		ensureFolder()
		writefile("AuroraUI/" .. name .. ".json", self:ExportConfig())
	end)
	return ok
end

function Window:LoadConfig(name)
	if typeof(readfile) ~= "function" then return false, { Error = "file access is unavailable" } end
	local ok, json = pcall(readfile, "AuroraUI/" .. name .. ".json")
	if not ok then return false, { Error = "could not read " .. name } end
	return self:ImportConfig(json)
end

function Window:ListConfigs()
	local names = {}
	if typeof(listfiles) == "function" then
		pcall(function()
			for _, path in ipairs(listfiles("AuroraUI")) do
				local file = string.match(path, "([^/\\]+)%.json$")
				if file then table.insert(names, file) end
			end
		end)
	end
	return names
end

function Window:_scheduleSave()
	if not self._autoSave then return end
	self._saveToken = (self._saveToken or 0) + 1
	local token = self._saveToken
	task.delay(1, function()
		if token == self._saveToken and self._autoSave then self:SaveConfig(self._autoSave) end
	end)
end

function Window:SetAutoSave(name) self._autoSave = name or nil end

function Window:SetAutoLoad(name)
	if typeof(writefile) ~= "function" then return false end
	local ok = pcall(function()
		ensureFolder()
		if name then
			writefile("AuroraUI/autoload.txt", name)
		elseif typeof(isfile) == "function" and typeof(delfile) == "function" and isfile("AuroraUI/autoload.txt") then
			delfile("AuroraUI/autoload.txt")
		end
	end)
	return ok
end

function Window:RunAutoLoad()
	if typeof(readfile) ~= "function" or typeof(isfile) ~= "function" then return false end
	local ok, name = pcall(function()
		if isfile("AuroraUI/autoload.txt") then return readfile("AuroraUI/autoload.txt") end
		return nil
	end)
	if ok and name and name ~= "" then return self:LoadConfig(name) end
	return false
end

function Window:BindKey(key, callback)
	return self:_connect(UserInputService.InputBegan, function(input, processed)
		if not processed and input.KeyCode == key then task.spawn(callback) end
	end)
end

function Window:OnDestroy(callback)
	self._destroyCallbacks = self._destroyCallbacks or {}
	table.insert(self._destroyCallbacks, callback)
end

function Window:GetTab(name)
	for _, tab in ipairs(self.Tabs) do
		if tab.Name == name then return tab end
	end
	return nil
end

function Window:Notify(config)
	if type(config) == "string" then config = { Text = config } end
	config = config or {}
	if self._notificationsMuted and not config.Force then
		return { Instance = nil, Dismiss = function() end }
	end
	local kinds = {
		info = { self.Colors.Accent, "info" },
		success = { self.Colors.Accent2, "check" },
		warning = { self.Colors.Warning, "bell" },
		error = { self.Colors.Danger, "x" },
	}
	local kind = kinds[string.lower(config.Type or "info")] or kinds.info
	local tint = config.Color or kind[1]
	local duration = config.Duration or 4
	local WIDTH, TEXT_WIDTH = 300, 300 - 26 - 28

	local holder = self.Gui:FindFirstChild("Notifications")
	if not holder then
		holder = create("Frame", {
			Name = "Notifications", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1),
			Position = UDim2.new(1, -16, 1, -16), Size = UDim2.new(0, WIDTH, 1, -32), Parent = self.Gui,
		})
		create("UIListLayout", {
			VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Right,
			Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = holder,
		})
	end

	local text = config.Text or ""
	local bodyHeight = 0
	if text ~= "" then
		bodyHeight = TextService:GetTextSize(text, 12, Enum.Font.GothamMedium, Vector2.new(TEXT_WIDTH, 10000)).Y
	end
	local contentEnd = 12 + 18 + (bodyHeight > 0 and (3 + bodyHeight) or 0)
	local actions = config.Actions
	local height = contentEnd + (actions and 44 or 0) + 12 + 3

	local slot = create("Frame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0),
		LayoutOrder = math.floor(os.clock() * 1000), Parent = holder,
	})
	local shadow = makeShadow(slot, 14, 12, 0.5, 14)
	shadow.Position = UDim2.new(0.5, 0, 0.5, 3)
	shadow.Size = UDim2.new(1, 28, 0, height + 28)
	fadeShadow(shadow, false, INSTANT)
	local card = create("CanvasGroup", {
		BackgroundColor3 = self.Colors.Surface, BorderSizePixel = 0, GroupTransparency = 1,
		Position = UDim2.fromOffset(70, 0), Size = UDim2.new(1, 0, 0, height), ZIndex = 1, Parent = slot,
	})
	round(card, 12)
	outline(card, self.Colors.Stroke, 0.25)

	local icon = iconLabel(card, config.Icon or kind[2], tint, 18)
	icon.Position = UDim2.fromOffset(13, 13)
	local iconScale = create("UIScale", { Scale = 0.4, Parent = icon })
	local heading = textLabel(card, config.Title or "Aurora", 13, self.Colors.Text, true)
	heading.Position = UDim2.fromOffset(41, 12)
	heading.Size = UDim2.new(1, -54, 0, 18)
	local body = textLabel(card, text, 12, self.Colors.Muted)
	body.Position = UDim2.fromOffset(41, 33)
	body.Size = UDim2.new(1, -54, 0, bodyHeight)
	body.TextWrapped = true
	body.TextTruncate = Enum.TextTruncate.None
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.TextTransparency = 1
	heading.TextTransparency = 1

	local track = create("Frame", {
		BackgroundColor3 = self.Colors.Soft, BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 1, -3), Size = UDim2.new(1, 0, 0, 3), Parent = card,
	})
	local fill = create("Frame", { BackgroundColor3 = tint, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), Parent = track })
	track.Visible = not actions

	local dismissed = false
	local function dismiss()
		if dismissed then return end
		dismissed = true
		tween(card, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { GroupTransparency = 1, Position = UDim2.fromOffset(70, 0) })
		fadeShadow(shadow, false, FAST)
		task.wait(0.24)
		tween(slot, SMOOTH, { Size = UDim2.new(1, 0, 0, 0) })
		task.wait(0.3)
		if slot.Parent then slot:Destroy() end
	end

	tween(slot, SMOOTH, { Size = UDim2.new(1, 0, 0, height) })
	tween(card, TweenInfo.new(0.55, Enum.EasingStyle.Quint), { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) })
	fadeShadow(shadow, true, SMOOTH)
	task.delay(0.12, function()
		tween(iconScale, POP, { Scale = 1 })
		tween(heading, SMOOTH, { TextTransparency = 0 })
	end)
	task.delay(0.22, function() tween(body, SMOOTH, { TextTransparency = 0.05 }) end)
	if not actions then tween(fill, TweenInfo.new(duration, Enum.EasingStyle.Linear), { Size = UDim2.fromScale(0, 1) }) end

	local click = create("TextButton", {
		BackgroundTransparency = 1, Text = "", Selectable = false,
		Size = UDim2.new(1, 0, 0, actions and contentEnd or height), ZIndex = 5, Parent = card,
	})
	click.Activated:Connect(function() task.spawn(dismiss) end)
	if actions then
		local x = 41
		for _, action in ipairs(actions) do
			local buttonWidth = TextService:GetTextSize(action.Name, 12, Enum.Font.GothamBold, Vector2.new(300, 20)).X + 26
			local button = create("TextButton", {
				AutoButtonColor = false, BackgroundColor3 = self.Colors.Soft, Text = action.Name, TextColor3 = self.Colors.Text,
				TextSize = 12, Font = Enum.Font.GothamBold, Position = UDim2.fromOffset(x, contentEnd + 10),
				Size = UDim2.fromOffset(buttonWidth, 28), ZIndex = 6, Parent = card,
			})
			round(button, 8)
			x += buttonWidth + 6
			button.MouseEnter:Connect(function() tween(button, FAST, { BackgroundColor3 = tint }) end)
			button.MouseLeave:Connect(function() tween(button, FAST, { BackgroundColor3 = self.Colors.Soft }) end)
			button.Activated:Connect(function()
				if action.Callback then task.spawn(action.Callback) end
				task.spawn(dismiss)
			end)
		end
		if config.Duration then task.delay(config.Duration, function() task.spawn(dismiss) end) end
	else
		task.delay(duration, function() task.spawn(dismiss) end)
	end
	return { Instance = card, Dismiss = function() task.spawn(dismiss) end }
end

function Window:Destroy()
	for _, callback in ipairs(self._destroyCallbacks or {}) do task.spawn(callback) end
	for _, item in ipairs(self._tasks) do
		if typeof(item) == "RBXScriptConnection" then item:Disconnect() end
	end
	table.clear(self._tasks)
	self.Gui:Destroy()
end

local function applyItems(items, query, sectionHit)
	local any = false
	for _, item in ipairs(items) do
		local childMatch = item.children ~= nil and applyItems(item.children, query, sectionHit)
		item.matched = query == "" or sectionHit or childMatch or string.find(item.name, query, 1, true) ~= nil
		local visible = item.matched and not item.hidden
		if item.instance.Parent then item.instance.Visible = visible end
		if visible then any = true end
	end
	return any
end

function Window:_applySearch(query)
	if query ~= nil then self._searchQuery = query end
	local q = string.lower(self._searchQuery or "")
	for _, tab in ipairs(self.Tabs) do
		for _, section in ipairs(tab.Sections) do
			local sectionHit = q ~= "" and string.find(string.lower(section.Name or ""), q, 1, true) ~= nil
			local any = applyItems(section._items, q, sectionHit)
			section.Frame.Visible = not section._hidden and (q == "" or any)
		end
	end
end

function Window:_initTooltips()
	local colors = self.Colors
	local tip = create("TextLabel", {
		Name = "Tooltip", Visible = false, BackgroundColor3 = colors.Raised, BorderSizePixel = 0, Text = "",
		TextColor3 = colors.Text, TextSize = 12, Font = Enum.Font.GothamMedium, Size = UDim2.fromOffset(0, 26),
		AutomaticSize = Enum.AutomaticSize.X, ZIndex = 500, Parent = self.Gui,
	})
	round(tip, 7)
	padding(tip, 9, 0)
	self:_bind(tip, "BackgroundColor3", "Raised")
	self:_bind(tip, "TextColor3", "Text")
	self:_bind(outline(tip, colors.Stroke, 0.2), "Color", "Stroke")

	local current, token = nil, 0
	local function hovered(position)
		if not self._visible or self._minimized then return nil end
		local pagePosition, pageSize = self.Pages.AbsolutePosition, self.Pages.AbsoluteSize
		if position.X < pagePosition.X or position.Y < pagePosition.Y
			or position.X > pagePosition.X + pageSize.X or position.Y > pagePosition.Y + pageSize.Y then
			return nil
		end
		for _, entry in ipairs(self._tooltips) do
			local instance = entry.instance
			if instance.Parent and instance:IsDescendantOf(self.Gui) then
				local p, size = instance.AbsolutePosition, instance.AbsoluteSize
				if position.X >= p.X and position.X <= p.X + size.X and position.Y >= p.Y and position.Y <= p.Y + size.Y then
					local visible = true
					local node = instance
					while node and node ~= self.Gui do
						if node:IsA("GuiObject") and not node.Visible then visible = false break end
						node = node.Parent
					end
					if visible then return entry end
				end
			end
		end
		return nil
	end
	self:_connect(UserInputService.InputChanged, function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local position = UserInputService:GetMouseLocation()
		local viewport = self.Gui.AbsoluteSize
		tip.Position = UDim2.fromOffset(
			math.min(position.X + 14, viewport.X - tip.AbsoluteSize.X - 8), math.min(position.Y + 18, viewport.Y - 34)
		)
		local entry = hovered(position)
		if entry ~= current then
			current = entry
			token += 1
			tip.Visible = false
			if entry then
				local mine = token
				task.delay(0.45, function()
					if token == mine and current == entry then
						tip.Text = entry.text
						tip.Visible = true
					end
				end)
			end
		end
	end)
end

function Window:_addTooltip(instance, text)
	self._tooltips = self._tooltips or {}
	local entry = { instance = instance, text = text }
	table.insert(self._tooltips, entry)
	if not self._tooltipsReady then
		self._tooltipsReady = true
		self:_initTooltips()
	end
	return entry
end

function Window:Dialog(config)
	config = config or {}
	local colors = self.Colors
	local buttons = config.Buttons or { { Name = "OK", Primary = true } }
	local WIDTH = 340
	local text = config.Text or ""
	local textHeight = 0
	if text ~= "" then
		textHeight = TextService:GetTextSize(text, 12, Enum.Font.GothamMedium, Vector2.new(WIDTH - 40, 10000)).Y
	end
	local y = 18 + 22
	local textY = y + 6
	if textHeight > 0 then y = textY + textHeight end
	local inputY = y + 12
	if config.Input then y = inputY + 34 end
	local buttonsY = y + 18
	local height = buttonsY + 34 + 18

	local dim = create("TextButton", {
		Name = "Dialog", AutoButtonColor = false, Selectable = false, Text = "", BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1,
		BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 200, Parent = self.Gui,
	})
	local shadow = makeShadow(dim, 22, 16, 0.55, 20)
	shadow.Position = UDim2.new(0.5, 0, 0.5, 6)
	shadow.Size = UDim2.fromOffset(WIDTH + 44, height + 44)
	fadeShadow(shadow, false, INSTANT)
	local card = create("CanvasGroup", {
		BackgroundColor3 = colors.Surface, BorderSizePixel = 0, Active = true, GroupTransparency = 1,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(WIDTH, height),
		ZIndex = 1, Parent = dim,
	})
	round(card, 14)
	outline(card, colors.Stroke, 0.2)
	local scale = create("UIScale", { Scale = 0.92, Parent = card })

	local heading = textLabel(card, config.Title or "Notice", 15, colors.Text, true)
	heading.Position = UDim2.fromOffset(20, 18)
	heading.Size = UDim2.new(1, -40, 0, 22)
	if textHeight > 0 then
		local body = textLabel(card, text, 12, colors.Muted)
		body.Position = UDim2.fromOffset(20, textY)
		body.Size = UDim2.new(1, -40, 0, textHeight)
		body.TextWrapped = true
		body.TextTruncate = Enum.TextTruncate.None
		body.TextYAlignment = Enum.TextYAlignment.Top
	end

	local inputBox
	if config.Input then
		local frame = create("Frame", {
			BackgroundColor3 = colors.Soft, BorderSizePixel = 0, Position = UDim2.fromOffset(20, inputY),
			Size = UDim2.new(1, -40, 0, 34), Parent = card,
		})
		round(frame, 8)
		local stroke = outline(frame, colors.Stroke, 0.4)
		inputBox = create("TextBox", {
			BackgroundTransparency = 1, Text = config.Input.Default or "", PlaceholderText = config.Input.Placeholder or "Type here…",
			PlaceholderColor3 = colors.Muted, TextColor3 = colors.Text, TextSize = 13, Font = Enum.Font.GothamMedium,
			ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.fromScale(1, 1), Parent = frame,
		})
		padding(inputBox, 11, 0)
		inputBox.Focused:Connect(function() tween(stroke, FAST, { Color = self.Colors.Accent, Transparency = 0 }) end)
		inputBox.FocusLost:Connect(function() tween(stroke, FAST, { Color = self.Colors.Stroke, Transparency = 0.4 }) end)
	end

	local closed = false
	local function close()
		if closed then return end
		closed = true
		tween(card, FAST, { GroupTransparency = 1 })
		tween(scale, FAST, { Scale = 0.95 })
		tween(dim, FAST, { BackgroundTransparency = 1 })
		fadeShadow(shadow, false, FAST)
		task.delay(0.2, function() if dim.Parent then dim:Destroy() end end)
	end

	local function run(button)
		local value = inputBox and inputBox.Text or nil
		close()
		if button.Callback then task.spawn(button.Callback, value) end
	end

	local x = WIDTH - 20
	local primaryButton, primaryInstance
	for index = #buttons, 1, -1 do
		local spec = buttons[index]
		local buttonWidth = math.max(78, TextService:GetTextSize(spec.Name, 13, Enum.Font.GothamBold, Vector2.new(300, 20)).X + 32)
		x -= buttonWidth
		local baseRole = spec.Primary and "Accent" or "Soft"
		local button = create("TextButton", {
			AutoButtonColor = false, BackgroundColor3 = colors[baseRole], Text = spec.Name,
			TextColor3 = spec.Primary and WHITE or colors.Text, TextSize = 13, Font = Enum.Font.GothamBold,
			Position = UDim2.fromOffset(x, buttonsY), Size = UDim2.fromOffset(buttonWidth, 34), Parent = card,
		})
		round(button, 9)
		x -= 8
		if spec.Primary and not primaryButton then
			primaryButton, primaryInstance = spec, button
		end
		button.MouseEnter:Connect(function()
			tween(button, FAST, { BackgroundColor3 = spec.Primary and self.Colors.Accent:Lerp(WHITE, 0.14) or self.Colors.Stroke })
		end)
		button.MouseLeave:Connect(function() tween(button, FAST, { BackgroundColor3 = self.Colors[baseRole] }) end)
		button.Activated:Connect(function() run(spec) end)
	end
	if inputBox and primaryButton then
		inputBox.FocusLost:Connect(function(enterPressed) if enterPressed then run(primaryButton) end end)
	end
	if config.Dismissable ~= false then dim.Activated:Connect(close) end

	tween(dim, SMOOTH, { BackgroundTransparency = 0.55 })
	tween(card, SMOOTH, { GroupTransparency = 0 })
	tween(scale, POP, { Scale = 1 })
	fadeShadow(shadow, true, SMOOTH)
	if inputBox then task.delay(0.25, function() if inputBox.Parent then inputBox:CaptureFocus() end end) end
	if self._usingGamepad and primaryInstance then GuiService.SelectedObject = primaryInstance end
	return { Close = close, Instance = dim }
end

function Window:Confirm(title, text, onConfirm, onCancel)
	return self:Dialog({
		Title = title, Text = text,
		Buttons = {
			{ Name = "Cancel", Callback = onCancel },
			{ Name = "Confirm", Primary = true, Callback = onConfirm },
		},
	})
end

function Window:Prompt(title, text, callback, placeholder)
	return self:Dialog({
		Title = title, Text = text, Input = { Placeholder = placeholder },
		Buttons = {
			{ Name = "Cancel" },
			{ Name = "OK", Primary = true, Callback = callback },
		},
	})
end

function Window:CreateWatermark(config)
	config = config or {}
	local colors = self.Colors
	local showFps = config.ShowFPS ~= false
	local showPing = config.ShowPing == true
	local showTime = config.ShowTime == true
	local title = config.Text or "Aurora"

	local pill = create("Frame", {
		Name = "Watermark", BackgroundColor3 = colors.Surface, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 64), Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, Parent = self.Gui,
	})
	round(pill, 10)
	self:_bind(pill, "BackgroundColor3", "Surface")
	self:_bind(outline(pill, colors.Stroke, 0.2), "Color", "Stroke")
	local dot = create("Frame", {
		BackgroundColor3 = colors.Accent2, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 11, 0.5, 0), Size = UDim2.fromOffset(6, 6), Parent = pill,
	})
	round(dot, 3)
	self:_bind(dot, "BackgroundColor3", "Accent2")
	local label = create("TextLabel", {
		BackgroundTransparency = 1, Text = title, TextColor3 = colors.Text, TextSize = 12, Font = Enum.Font.GothamBold,
		Position = UDim2.fromOffset(24, 0), Size = UDim2.fromOffset(0, 30), AutomaticSize = Enum.AutomaticSize.X, Parent = pill,
	})
	create("UIPadding", { PaddingRight = UDim.new(0, 13), Parent = label })
	self:_bind(label, "TextColor3", "Text")

	local fps, ping = 60, 0
	local function refresh()
		local segments = { title }
		if showFps then table.insert(segments, string.format("%d fps", fps)) end
		if showPing then table.insert(segments, string.format("%d ms", ping)) end
		if showTime then table.insert(segments, os.date("%H:%M")) end
		label.Text = table.concat(segments, "  •  ")
	end
	refresh()

	local frames, elapsed = 0, 0
	self:_connect(RunService.Heartbeat, function(delta)
		frames += 1
		elapsed += delta
		if elapsed >= 0.5 then
			fps = math.floor(frames / elapsed + 0.5)
			frames, elapsed = 0, 0
			if showPing and LOCAL_PLAYER then
				local ok, value = pcall(function() return LOCAL_PLAYER:GetNetworkPing() * 1000 end)
				if ok then ping = math.floor(value + 0.5) end
			end
			refresh()
		end
	end)

	local origin, start = Vector2.zero, Vector2.zero
	self:_drag(pill, function(input)
		start = Vector2.new(input.Position.X, input.Position.Y)
		origin = Vector2.new(pill.AbsolutePosition.X + pill.AbsoluteSize.X / 2, pill.AbsolutePosition.Y)
	end, function(input)
		local viewport = self.Gui.AbsoluteSize
		local target = origin + Vector2.new(input.Position.X, input.Position.Y) - start
		tween(pill, DRAG, { Position = UDim2.fromOffset(math.clamp(target.X, 60, viewport.X - 60), math.clamp(target.Y, 40, viewport.Y - 40)) })
	end)

	local api = { Instance = pill }
	function api:SetText(text) title = text refresh() end
	function api:SetVisible(visible) pill.Visible = visible end
	function api:Destroy() pill:Destroy() end
	self.Watermark = api
	return api
end

local function copyToClipboard(text)
	local copy = typeof(setclipboard) == "function" and setclipboard or typeof(toclipboard) == "function" and toclipboard or nil
	if not copy then return false end
	return (pcall(copy, text))
end

local function formatDuration(seconds)
	seconds = math.floor(seconds)
	local hours, minutes, remainder = seconds // 3600, seconds % 3600 // 60, seconds % 60
	if hours > 0 then return string.format("%dh %02dm %02ds", hours, minutes, remainder) end
	return string.format("%dm %02ds", minutes, remainder)
end

function Window:Copy(text, label)
	if copyToClipboard(text) then
		self:Notify({ Title = "Copied", Text = label or text, Type = "success", Duration = 2 })
		return true
	end
	self:Notify({ Title = "Clipboard unavailable", Text = text, Type = "warning", Duration = 6 })
	return false
end

function Window:ResetPosition()
	tween(self.Main, SMOOTH, { Position = UDim2.new(0.5, 0, 0.5, self._minimized and -self._minShift or 0) })
end

function Window:SetNotificationsEnabled(enabled)
	self._notificationsMuted = not enabled
end

function Window:CreateHomeTab(config)
	config = config or {}
	local window = self
	local started = os.clock()
	local fps = 60
	local frames, elapsed = 0, 0
	self:_connect(RunService.Heartbeat, function(delta)
		frames += 1
		elapsed += delta
		if elapsed >= 0.5 then
			fps = math.floor(frames / elapsed + 0.5)
			frames, elapsed = 0, 0
		end
	end)

	local tab = self:CreateTab({
		Name = config.Name or "Home", Icon = config.Icon or "home",
		Description = config.Description or "Overview of you and this server.",
	})
	if config.Select then self:SelectTab(tab) end

	local welcome = tab:CreateSection({ Name = "Welcome", Collapsible = false })
	welcome:AddProfile({ Subtitle = config.Subtitle })
	welcome:AddParagraph({
		Title = config.Title or ("Welcome to " .. self.Title.Text),
		Content = config.Welcome or (
			"Everything is organised into the tabs above. Drag the title bar to move the window, use the minus to collapse it, "
			.. "and press " .. self._toggleKey.Name .. " to hide or show it at any time."
		),
	})

	local links = config.Links or DEFAULT_LINKS
	if #links > 0 then
		local section = tab:CreateSection({ Name = "Links", Description = "Tap a link to copy it." })
		for first = 1, #links, 3 do
			local buttons = {}
			for index = first, math.min(first + 2, #links) do
				local link = links[index]
				table.insert(buttons, {
					Name = link.Name, Primary = link.Primary,
					Callback = function() window:Copy(link.Url, (link.Name or "Link") .. " copied") end,
				})
			end
			section:AddButtonRow({ Buttons = buttons })
		end
	end

	local server = tab:CreateSection({ Name = "Server" })
	local gameStat = server:AddStat({ Name = "Game", Value = game.Name ~= "" and game.Name or "Unknown" })
	task.spawn(function()
		local ok, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
		if ok and info and info.Name then gameStat:Set(info.Name) end
	end)
	server:AddStat({
		Name = "Players", Interval = 3,
		Update = function() return string.format("%d / %d", #Players:GetPlayers(), Players.MaxPlayers) end,
	})
	server:AddStat({
		Name = "Performance", Interval = 1,
		Update = function()
			local ping = 0
			if LOCAL_PLAYER then
				local ok, value = pcall(function() return LOCAL_PLAYER:GetNetworkPing() * 1000 end)
				if ok then ping = math.floor(value + 0.5) end
			end
			return string.format("%d fps  •  %d ms", fps, ping)
		end,
	})
	server:AddStat({ Name = "Session time", Interval = 1, Update = function() return formatDuration(os.clock() - started) end })
	server:AddButtonRow({
		Buttons = {
			{ Name = "Copy Job ID", Callback = function() window:Copy(game.JobId ~= "" and game.JobId or "(studio)", "Job ID copied") end },
			{ Name = "Copy Place ID", Callback = function() window:Copy(tostring(game.PlaceId), "Place ID copied") end },
			{
				Name = "Rejoin",
				Callback = function()
					window:Confirm("Rejoin this server?", "You will be teleported back into the same server.", function()
						local service = game:GetService("TeleportService")
						local ok = pcall(function()
							if game.JobId ~= "" then
								service:TeleportToPlaceInstance(game.PlaceId, game.JobId, LOCAL_PLAYER)
							else
								service:Teleport(game.PlaceId, LOCAL_PLAYER)
							end
						end)
						if not ok then window:Notify({ Title = "Rejoin failed", Type = "error" }) end
					end)
				end,
			},
		},
	})

	local changelog = config.Changelog or {}
	if #changelog > 0 then
		local section = tab:CreateSection({ Name = "What's new" })
		for _, entry in ipairs(changelog) do
			local lines = {}
			for _, note in ipairs(entry.Notes or {}) do table.insert(lines, "•  " .. note) end
			section:AddParagraph({ Title = entry.Version or "Update", Content = table.concat(lines, "\n") })
		end
	end

	if config.Controls ~= false then
		local section = tab:CreateSection({ Name = "Controls", Collapsed = true })
		section:AddParagraph({
			Title = "Keyboard & mouse",
			Content = self._toggleKey.Name .. " toggles the window. Hover an option for a tooltip, click a slider's value to type an exact number.",
		})
		section:AddParagraph({
			Title = "Gamepad",
			Content = "D-pad moves the selection and A activates it. LB and RB change tabs, the right stick scrolls, B closes a menu, "
				.. "and D-pad left or right adjusts a selected slider.",
		})
	end
	return tab
end

function Window:CreateSettingsTab(config)
	config = config or {}
	local window = self
	local tab = self:CreateTab({
		Name = config.Name or "Settings", Icon = config.Icon or "settings",
		Description = "Appearance, hotkeys and configuration.",
	})

	local look = tab:CreateSection({ Name = "Appearance" })
	local themeNames = {}
	for name in pairs(PALETTES) do table.insert(themeNames, name) end
	table.sort(themeNames)
	local accent
	look:AddDropdown({
		Name = "Theme", Options = themeNames, Default = self.ThemeName, Flag = "aurora_theme",
		Callback = function(name)
			window:SetTheme(name)
			if accent then accent:Set(window.Colors.Accent, true) end
		end,
	})
	accent = look:AddColorPicker({
		Name = "Accent color", Default = self.Colors.Accent, Flag = "aurora_accent",
		Callback = function(color) window:SetAccent(color) end,
	})
	look:AddButton({
		Name = "Reset accent", Description = "Back to the theme's own accent",
		Callback = function()
			window:SetTheme(window.ThemeName)
			accent:Set(window.Colors.Accent, true)
		end,
	})
	look:AddSlider({
		Name = "UI scale", Min = 70, Max = 130, Default = 100, Increment = 5, Suffix = "%", Flag = "aurora_scale",
		Callback = function(value) window:SetScale(value / 100) end,
	})

	local behaviour = tab:CreateSection({ Name = "Behaviour" })
	behaviour:AddKeybind({
		Name = "Toggle key", Default = self._toggleKey, ShowMode = false, Flag = "aurora_togglekey",
		Callback = function(key) if key ~= Enum.KeyCode.Unknown then window:SetToggleKey(key) end end,
	})
	behaviour:AddToggle({
		Name = "Notifications", Description = "Show toast messages", Default = true, Flag = "aurora_notifications",
		Callback = function(on) window:SetNotificationsEnabled(on) end,
	})
	behaviour:AddToggle({
		Name = "Watermark", Description = "FPS and ping overlay", Default = self.Watermark ~= nil, Flag = "aurora_watermark",
		Callback = function(on)
			if on then
				if not window.Watermark or not window.Watermark.Instance.Parent then window:CreateWatermark({ ShowPing = true }) end
				window.Watermark:SetVisible(true)
			elseif window.Watermark then
				window.Watermark:SetVisible(false)
			end
		end,
	})
	behaviour:AddButton({ Name = "Reset window position", Callback = function() window:ResetPosition() end })

	tab:CreateSection({ Name = "Configuration", Description = "Save, load and auto-load your settings." }):AddConfigManager()

	local about = tab:CreateSection({ Name = "About" })
	about:AddStat({ Name = "Library", Value = "AuroraUI v" .. Aurora.Version })
	about:AddButton({
		Name = "Unload interface", Description = "Removes the UI completely",
		Callback = function()
			window:Confirm("Unload interface?", "The window and all of its settings will be removed until you run the script again.", function()
				window:Destroy()
			end)
		end,
	})
	return tab
end

function Window:CreateTab(config)
	if type(config) == "string" then config = { Name = config } end
	config = config or {}
	local name = config.Name or "Tab"
	local tab
	local button, tabStroke, icon, label, indicator = self:_navButton(
		name, config.Icon or "circle", function() return self._selectedTab == tab end
	)
	if config.Group then button.Visible = false end

	local holder = create("CanvasGroup", {
		Name = name, Visible = false, BackgroundTransparency = 1, GroupTransparency = 1,
		Size = UDim2.fromScale(1, 1), Parent = self.Pages,
	})
	local scroll = create("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 3,
		ScrollBarImageColor3 = self.Colors.Stroke, ScrollBarImageTransparency = 0.3,
		VerticalScrollBarInset = Enum.ScrollBarInset.None, Parent = holder,
	})
	self:_bind(scroll, "ScrollBarImageColor3", "Stroke")
	create("UIListLayout", { Padding = UDim.new(0, 16), SortOrder = Enum.SortOrder.LayoutOrder, Parent = scroll })
	create("UIPadding", {
		PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18),
		PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 18), Parent = scroll,
	})
	self:_connect(scroll:GetPropertyChangedSignal("CanvasPosition"), function() self:_closePopup() end)

	tab = setmetatable({
		Window = self, Name = name, Group = config.Group, Hidden = false, IconName = config.Icon or "circle",
		Description = config.Description or ("Configure " .. string.lower(name) .. "."),
		Button = button, Icon = icon, Label = label, Indicator = indicator, Stroke = tabStroke,
		Holder = holder, Scroll = scroll, Sections = {},
	}, Tab)
	table.insert(self.Tabs, tab)

	self:_connect(button.Activated, function() self:SelectTab(tab) end)

	if #self.Tabs == 1 then self:SelectTab(tab, true) end
	return tab
end

function Window:CreateTabGroup(config)
	if type(config) == "string" then config = { Name = config } end
	config = config or {}
	local window = self
	local group = { Window = self, Name = config.Name or "Group", Tabs = {} }
	local function isActive()
		local selected = window._selectedTab
		return selected ~= nil and selected.Group == group
	end
	local button, stroke, icon, label, indicator = self:_navButton(group.Name, config.Icon or "grid", isActive, 20)
	group.Button, group.Stroke, group.Icon, group.Label, group.Indicator = button, stroke, icon, label, indicator
	local chevron = iconLabel(button, "chevron-down", self.Colors.Muted, 12)
	chevron.AnchorPoint = Vector2.new(1, 0.5)
	chevron.Position = UDim2.new(1, -10, 0.5, 0)
	self:_bind(chevron, "ImageColor3", "Muted")
	table.insert(self.Groups, group)

	function group:CreateTab(tabConfig)
		if type(tabConfig) == "string" then tabConfig = { Name = tabConfig } end
		tabConfig = table.clone(tabConfig or {})
		tabConfig.Group = group
		local tab = window:CreateTab(tabConfig)
		table.insert(group.Tabs, tab)
		return tab
	end

	self:_connect(button.Activated, function()
		if window._popup and window._popup.owner == group then
			window:_closePopup(group)
			return
		end
		local available = {}
		for _, tab in ipairs(group.Tabs) do
			if not tab.Hidden then table.insert(available, tab) end
		end
		if #available == 0 then return end
		local colors = window.Colors
		local card = window:_openPopup(button, #available * 34 + 10, group, nil, 180)
		local list = create("Frame", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(4, 5), Size = UDim2.new(1, -8, 1, -10), Parent = card,
		})
		create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = list })
		for index, tab in ipairs(available) do
			local active = tab == window._selectedTab
			local item = create("TextButton", {
				AutoButtonColor = false, BackgroundColor3 = colors.Soft, BackgroundTransparency = active and 0.55 or 1,
				Text = "", Size = UDim2.new(1, 0, 0, 32), LayoutOrder = index, Parent = list,
			})
			round(item, 7)
			local glyph = iconLabel(item, tab.IconName, active and colors.Accent or colors.Muted, 16)
			glyph.AnchorPoint = Vector2.new(0, 0.5)
			glyph.Position = UDim2.new(0, 10, 0.5, 0)
			local text = textLabel(item, tab.Name, 13, active and colors.Text or colors.Muted, true)
			text.Position = UDim2.fromOffset(34, 0)
			text.Size = UDim2.new(1, -40, 1, 0)
			item.MouseEnter:Connect(function() if not active then tween(item, FAST, { BackgroundTransparency = 0.8 }) end end)
			item.MouseLeave:Connect(function() if not active then tween(item, FAST, { BackgroundTransparency = 1 }) end end)
			item.Activated:Connect(function()
				window:_closePopup(group)
				window:SelectTab(tab)
			end)
		end
		if window._usingGamepad then window:_selectFirst(card) end
	end)
	return group
end

function Window:SelectTab(tab, instant)
	if type(tab) == "string" then
		for _, candidate in ipairs(self.Tabs) do
			if candidate.Name == tab then tab = candidate break end
		end
	end
	if type(tab) ~= "table" or tab == self._selectedTab then return false end

	self:_closePopup()
	local previous = self._selectedTab
	self._selectedTab = tab
	if previous then
		previous.Holder.Visible = false
		previous.Scroll.ScrollingEnabled = true
	end
	tab.Holder.Visible = true
	tab.Scroll.CanvasPosition = Vector2.zero
	if instant then
		tab.Holder.GroupTransparency = 0
		tab.Holder.Position = UDim2.new()
	else
		tab.Holder.GroupTransparency = 1
		tab.Holder.Position = UDim2.fromOffset(0, 12)
		tween(tab.Holder, SMOOTH, { GroupTransparency = 0, Position = UDim2.new() })
	end
	self.PageTitle.Text = tab.Name
	self.PageSubtitle.Text = tab.Description
	self:_paintTabs(instant)
	local navButton = tab.Group and tab.Group.Button or tab.Button
	task.defer(function() self:_revealNav(navButton) end)
	return true
end

function Tab:CreateSection(config)
	if type(config) == "string" then config = { Name = config } end
	config = config or {}
	local window = self.Window
	local colors = window.Colors

	local frame = create("Frame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = #self.Sections + 1, Parent = self.Scroll,
	})
	create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, Parent = frame })

	local head = create("TextButton", {
		BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = 0, Parent = frame,
	})
	local heading = textLabel(head, string.upper(config.Name or "Section"), 11, colors.Muted, true)
	heading.Size = UDim2.new(1, -24, 1, 0)
	window:_bind(heading, "TextColor3", "Muted")
	local chevron = iconLabel(head, "chevron-down", colors.Muted, 14)
	chevron.AnchorPoint = Vector2.new(1, 0.5)
	chevron.Position = UDim2.new(1, 0, 0.5, 0)
	window:_bind(chevron, "ImageColor3", "Muted")

	if config.Description then
		local description = textLabel(frame, config.Description, 11, colors.Muted)
		description.LayoutOrder = 1
		description.Size = UDim2.new(1, 0, 0, 16)
		window:_bind(description, "TextColor3", "Muted")
	end

	local body = create("Frame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 2, Parent = frame,
	})
	create("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder, Parent = body })

	local collapsed = false
	local function setCollapsed(value)
		collapsed = value
		body.Visible = not collapsed
		tween(chevron, FAST, { Rotation = collapsed and -90 or 0 })
	end
	if config.Collapsible ~= false then
		window:_connect(head.Activated, function() setCollapsed(not collapsed) end)
	end

	local section = setmetatable({
		Window = window, Tab = self, Frame = frame, Body = body, Name = config.Name or "", _n = 0, _items = {},
		_setCollapsed = setCollapsed,
	}, Section)
	table.insert(self.Sections, section)
	if config.Collapsed then setCollapsed(true) end
	return section
end

Tab.Section = Tab.CreateSection

function Tab:Select() return self.Window:SelectTab(self) end

function Tab:SetBadge(text)
	if not self._badge then
		local badge = create("TextLabel", {
			BackgroundColor3 = self.Window.Colors.Accent, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0),
			Position = UDim2.new(1, -3, 0, -1), Size = UDim2.fromOffset(0, 14), AutomaticSize = Enum.AutomaticSize.X, Text = "",
			TextColor3 = WHITE, TextSize = 9, Font = Enum.Font.GothamBold, ZIndex = 3, Parent = self.Button,
		})
		round(badge, 7)
		padding(badge, 5, 0)
		self.Window:_bind(badge, "BackgroundColor3", "Accent")
		self._badge = badge
	end
	self._badge.Visible = text ~= nil and tostring(text) ~= ""
	self._badge.Text = tostring(text or "")
end

function Tab:SetVisible(visible)
	self.Hidden = not visible
	if not self.Group then self.Button.Visible = visible end
	local window = self.Window
	if not visible and window._selectedTab == self then
		for _, other in ipairs(window.Tabs) do
			if other ~= self and not other.Hidden and (other.Group or other.Button.Visible) then
				window:SelectTab(other)
				break
			end
		end
	end
end

function Section:_next()
	self._n += 1
	return self._n
end

function Section:_emit(flag, value, callback, silent)
	if flag then self.Window:_flagChanged(flag, value, silent) end
	if callback and not silent then task.spawn(callback, value) end
end

function Section:_guard(row, label, name, callback, ...)
	local args = table.pack(...)
	task.spawn(function()
		local base = row.BackgroundColor3
		local ok, err = pcall(callback, table.unpack(args, 1, args.n))
		if not ok then
			warn("[AuroraUI] " .. name .. " callback error: " .. tostring(err))
			local original = label.Text
			label.Text = "Callback Error"
			tween(row, FAST, { BackgroundColor3 = self.Window.Colors.Danger:Lerp(self.Window.Colors.Raised, 0.55) })
			task.wait(0.9)
			label.Text = original
			tween(row, SMOOTH, { BackgroundColor3 = base })
		end
	end)
end

function Section:_row(height, interactive, primary)
	local window = self.Window
	local role = primary and "Accent" or "Raised"
	local row = create("Frame", {
		BackgroundColor3 = window.Colors[role], BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, height or 42), LayoutOrder = self:_next(), Parent = self.Body,
	})
	round(row, 10)
	if not primary then
		window:_bind(outline(row, window.Colors.Stroke, 0.5), "Color", "Stroke")
	end
	padding(row, 12, 0)
	window:_bind(row, "BackgroundColor3", role)

	local hit
	if interactive then
		hit = create("TextButton", {
			BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 2,
			Position = UDim2.fromOffset(-12, 0), Size = UDim2.new(1, 24, 1, 0), Parent = row,
		})
		window:_hover(hit, row, role, primary and function() return window.Colors.Accent:Lerp(WHITE, 0.14) end or nil)
		window:_press(hit, row)
	end
	return row, hit
end

function Section:SetCollapsed(collapsed) self._setCollapsed(collapsed) end
function Section:Collapse() self._setCollapsed(true) end
function Section:Expand() self._setCollapsed(false) end

function Section:SetVisible(visible)
	self._hidden = not visible
	self.Window:_applySearch()
end

function Section:AddLabel(text)
	local window = self.Window
	local label = textLabel(self.Body, text or "", 12, window.Colors.Muted)
	label.LayoutOrder = self:_next()
	label.TextWrapped = true
	label.TextTruncate = Enum.TextTruncate.None
	label.AutomaticSize = Enum.AutomaticSize.Y
	label.Size = UDim2.new(1, 0, 0, 16)
	window:_bind(label, "TextColor3", "Muted")
	return { Instance = label, Set = function(_, nextText) label.Text = tostring(nextText) end }
end

function Section:AddParagraph(config)
	config = config or {}
	local window = self.Window
	local row = self:_row(0)
	row.AutomaticSize = Enum.AutomaticSize.Y
	local rowPadding = row:FindFirstChildOfClass("UIPadding")
	rowPadding.PaddingTop = UDim.new(0, 11)
	rowPadding.PaddingBottom = UDim.new(0, 11)
	create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = row })
	local heading = textLabel(row, config.Title or "Note", 13, window.Colors.Text, true)
	heading.Size = UDim2.new(1, 0, 0, 18)
	window:_bind(heading, "TextColor3", "Text")
	local body = textLabel(row, config.Content or config.Text or "", 12, window.Colors.Muted)
	body.LayoutOrder = 1
	body.Size = UDim2.new(1, 0, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.TextWrapped = true
	body.TextTruncate = Enum.TextTruncate.None
	body.TextYAlignment = Enum.TextYAlignment.Top
	window:_bind(body, "TextColor3", "Muted")
	return {
		Instance = row,
		Set = function(_, title, content) heading.Text = title or heading.Text; body.Text = content or body.Text end,
	}
end

function Section:AddDivider()
	local window = self.Window
	local line = create("Frame", {
		BackgroundColor3 = window.Colors.Stroke, BackgroundTransparency = 0.5, BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 1), LayoutOrder = self:_next(), Parent = self.Body,
	})
	window:_bind(line, "BackgroundColor3", "Stroke")
	return line
end

function Section:AddSpacer(height)
	local spacer = create("Frame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, height or 8), LayoutOrder = self:_next(), Parent = self.Body,
	})
	return { Instance = spacer }
end

function Section:AddButton(config)
	if type(config) == "string" then config = { Name = config } end
	config = config or {}
	local section = self
	local window = self.Window
	local primary = config.Primary == true or config.Variant == "Primary"
	local row, hit = self:_row(config.Description and 56 or 40, true, primary)

	local label = textLabel(row, config.Name or "Button", 13, primary and WHITE or window.Colors.Text, true)
	if not primary then window:_bind(label, "TextColor3", "Text") end
	if primary then
		label.TextXAlignment = Enum.TextXAlignment.Center
		label.Size = UDim2.fromScale(1, 1)
	elseif config.Description then
		label.Position = UDim2.fromOffset(0, 9)
		label.Size = UDim2.new(1, -24, 0, 18)
		local description = textLabel(row, config.Description, 11, window.Colors.Muted)
		description.Position = UDim2.fromOffset(0, 28)
		description.Size = UDim2.new(1, -24, 0, 16)
		window:_bind(description, "TextColor3", "Muted")
	else
		label.Size = UDim2.new(1, -24, 1, 0)
	end
	if not primary then
		local arrow = iconLabel(row, "chevron-right", window.Colors.Muted, 15)
		arrow.AnchorPoint = Vector2.new(1, 0.5)
		arrow.Position = UDim2.new(1, 0, 0.5, 0)
		window:_bind(arrow, "ImageColor3", "Muted")
	end

	local api = { Instance = row }
	function api:SetText(text) label.Text = text end
	function api:Fire()
		local stroke = row:FindFirstChildOfClass("UIStroke")
		if stroke then tween(stroke, FAST, { Transparency = 1 }) end
		tween(row, FAST, { BackgroundColor3 = primary and window.Colors.Accent:Lerp(WHITE, 0.3) or window.Colors.Soft })
		task.delay(0.18, function()
			if not row.Parent then return end
			tween(row, SMOOTH, { BackgroundColor3 = window.Colors[primary and "Accent" or "Raised"] })
			if stroke then tween(stroke, SMOOTH, { Transparency = 0.5 }) end
		end)
		if config.Callback then section:_guard(row, label, config.Name or "Button", config.Callback) end
	end
	window:_connect(hit.Activated, function() api:Fire() end)
	return api
end

function Section:AddToggle(config)
	config = config or {}
	local section = self
	local window = self.Window
	local state = config.Default == true
	local row, hit = self:_row(config.Description and 56 or 44, true)

	local label = textLabel(row, config.Name or "Toggle", 13, window.Colors.Text, true)
	window:_bind(label, "TextColor3", "Text")
	if config.Description then
		label.Position = UDim2.fromOffset(0, 10)
		label.Size = UDim2.new(1, -60, 0, 18)
		local description = textLabel(row, config.Description, 11, window.Colors.Muted)
		description.Position = UDim2.fromOffset(0, 29)
		description.Size = UDim2.new(1, -60, 0, 16)
		window:_bind(description, "TextColor3", "Muted")
	else
		label.Size = UDim2.new(1, -60, 1, 0)
	end

	local switch = create("Frame", {
		BackgroundColor3 = state and window.Colors.Accent or window.Colors.Soft,
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(42, 24), Parent = row,
	})
	round(switch, 12)
	local knob = create("Frame", {
		BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5),
		Position = state and UDim2.new(0, 21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0), Size = UDim2.fromOffset(18, 18), Parent = switch,
	})
	round(knob, 9)

	local api = { Value = state, Instance = row }
	local function restPosition()
		return state and UDim2.new(0, 21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
	end
	local function paint()
		tween(switch, SMOOTH, { BackgroundColor3 = state and window.Colors.Accent or window.Colors.Soft })
		tween(knob, FAST, {
			Size = UDim2.fromOffset(24, 18),
			Position = state and UDim2.new(0, 15, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
		})
		task.delay(0.12, function()
			if knob.Parent then tween(knob, SMOOTH, { Size = UDim2.fromOffset(18, 18), Position = restPosition() }) end
		end)
	end
	function api:Set(value, silent)
		state = value == true
		api.Value = state
		paint()
		if config._onState then config._onState(state) end
		if config.Flag then window:_flagChanged(config.Flag, state, silent) end
		if config.Callback and not silent then section:_guard(row, label, config.Name or "Toggle", config.Callback, state) end
	end
	function api:Get() return state end
	function api:Destroy() row:Destroy() end
	window:_onTheme(paint)
	window:_connect(hit.Activated, function() api:Set(not state) end)
	if config.Bind then
		local chip = create("TextLabel", {
			BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0, Text = config.Bind.Name, TextColor3 = window.Colors.Muted,
			TextSize = 10, Font = Enum.Font.GothamBold, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -52, 0.5, 0),
			Size = UDim2.fromOffset(0, 20), AutomaticSize = Enum.AutomaticSize.X, Parent = row,
		})
		round(chip, 6)
		padding(chip, 7, 0)
		window:_bind(chip, "BackgroundColor3", "Soft")
		window:_bind(chip, "TextColor3", "Muted")
		label.Size = UDim2.new(1, -110, label.Size.Y.Scale, label.Size.Y.Offset)
		window:BindKey(config.Bind, function() api:Set(not state) end)
	end
	if config._onState then config._onState(state) end
	window:_register(config.Flag, api)
	section:_emit(config.Flag, state, config.Callback, config.FireOnInit ~= true)
	return api
end

function Section:AddSlider(config)
	config = config or {}
	local section = self
	local window = self.Window
	local min, max = config.Min or 0, config.Max or 100
	assert(max > min, "Slider Max must be greater than Min")
	local increment = config.Increment or 1
	local format = formatFor(increment)
	local value = math.clamp(config.Default or min, min, max)

	local row = self:_row(58)
	local label = textLabel(row, config.Name or "Slider", 13, window.Colors.Text, true)
	label.Position = UDim2.fromOffset(0, 9)
	label.Size = UDim2.new(0.65, 0, 0, 20)
	window:_bind(label, "TextColor3", "Text")
	local valueLabel = create("TextBox", {
		BackgroundTransparency = 1, Text = "", TextColor3 = window.Colors.Accent, TextSize = 12, Font = Enum.Font.GothamBold,
		TextXAlignment = Enum.TextXAlignment.Right, ClearTextOnFocus = false, TextEditable = config.Editable ~= false,
		Position = UDim2.new(0.65, 0, 0, 9), Size = UDim2.new(0.35, 0, 0, 20), Parent = row,
	})
	window:_bind(valueLabel, "TextColor3", "Accent")

	local track = create("Frame", {
		BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 1, -17), Size = UDim2.new(1, 0, 0, 5), Parent = row,
	})
	round(track, 3)
	window:_bind(track, "BackgroundColor3", "Soft")
	local fill = create("Frame", { BackgroundColor3 = window.Colors.Accent, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = track })
	round(fill, 3)
	window:_bind(fill, "BackgroundColor3", "Accent")
	local knob = create("Frame", {
		BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(15, 15), Parent = track,
	})
	round(knob, 8)
	window:_bind(outline(knob, window.Colors.Accent, 0.1, 2), "Color", "Accent")
	local hit = create("TextButton", {
		AutoButtonColor = false, BackgroundTransparency = 1, Text = "",
		Position = UDim2.new(0, -8, 0, -14), Size = UDim2.new(1, 16, 0, 33), Parent = track,
	})

	local api = { Value = value, Instance = row }
	function api:Set(nextValue, silent)
		nextValue = math.clamp(math.floor((nextValue - min) / increment + 0.5) * increment + min, min, max)
		nextValue = tonumber(string.format(format, nextValue))
		value = nextValue
		api.Value = value
		local alpha = (value - min) / (max - min)
		tween(fill, QUICK, { Size = UDim2.fromScale(alpha, 1) })
		tween(knob, QUICK, { Position = UDim2.fromScale(alpha, 0.5) })
		if not valueLabel:IsFocused() then
			valueLabel.Text = string.format(format, value) .. (config.Suffix or "")
		end
		section:_emit(config.Flag, value, config.Callback, silent)
	end
	function api:Get() return value end
	window:_connect(valueLabel.Focused, function()
		valueLabel.Text = string.format(format, value)
		valueLabel.CursorPosition = #valueLabel.Text + 1
		valueLabel.SelectionStart = 1
	end)
	window:_connect(valueLabel.FocusLost, function()
		local typed = tonumber(valueLabel.Text)
		if typed then api:Set(typed) else api:Set(value, true) end
	end)
	hit.SelectionBehaviorLeft = Enum.SelectionBehavior.Stop
	hit.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
	window:_connect(UserInputService.InputBegan, function(input)
		if GuiService.SelectedObject ~= hit then return end
		if input.KeyCode == Enum.KeyCode.DPadLeft then
			api:Set(value - increment)
		elseif input.KeyCode == Enum.KeyCode.DPadRight then
			api:Set(value + increment)
		end
	end)
	local function update(input)
		local alpha = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
		api:Set(min + (max - min) * alpha)
	end
	window:_drag(hit, function(input)
		tween(knob, FAST, { Size = UDim2.fromOffset(19, 19) })
		update(input)
	end, update, function()
		tween(knob, FAST, { Size = UDim2.fromOffset(15, 15) })
	end)
	window:_register(config.Flag, api)
	api:Set(value, config.FireOnInit ~= true)
	return api
end

function Section:AddDropdown(config)
	config = config or {}
	local section = self
	local window = self.Window
	local multi = config.Multi == true
	local options = config.Options or {}
	local single = nil
	local chosen = {}
	local items = {}
	local isOpen = false

	local function normalize(value)
		if multi then
			chosen = {}
			for _, item in ipairs(type(value) == "table" and value or {}) do chosen[item] = true end
		else
			single = value
		end
	end
	if config.Default ~= nil then
		normalize(config.Default)
	elseif not multi then
		normalize(options[1])
	end

	local box = create("Frame", {
		BackgroundColor3 = window.Colors.Raised, BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 42), LayoutOrder = self:_next(), Parent = self.Body,
	})
	round(box, 10)
	window:_bind(box, "BackgroundColor3", "Raised")
	window:_bind(outline(box, window.Colors.Stroke, 0.5), "Color", "Stroke")

	local head = create("TextButton", { AutoButtonColor = false, BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), Parent = box })
	window:_hover(head, box, "Raised")
	local label = textLabel(head, config.Name or "Dropdown", 13, window.Colors.Text, true)
	label.Position = UDim2.fromOffset(12, 0)
	label.Size = UDim2.new(0.45, -12, 1, 0)
	window:_bind(label, "TextColor3", "Text")
	local valueLabel = textLabel(head, "", 12, window.Colors.Muted)
	valueLabel.Position = UDim2.new(0.45, 0, 0, 0)
	valueLabel.Size = UDim2.new(0.55, -36, 1, 0)
	valueLabel.TextXAlignment = Enum.TextXAlignment.Right
	window:_bind(valueLabel, "TextColor3", "Muted")
	local arrow = iconLabel(head, "chevron-down", window.Colors.Muted, 15)
	arrow.AnchorPoint = Vector2.new(1, 0.5)
	arrow.Position = UDim2.new(1, -12, 0.5, 0)
	window:_bind(arrow, "ImageColor3", "Muted")

	local api = { Instance = box }

	local function isChosen(option)
		if multi then return chosen[option] == true end
		return single == option
	end
	local function currentValue()
		if not multi then return single end
		local result = {}
		for _, option in ipairs(options) do
			if chosen[option] then table.insert(result, option) end
		end
		return result
	end
	local function paint()
		for option, item in pairs(items) do
			local on = isChosen(option)
			tween(item.Label, FAST, { TextColor3 = on and window.Colors.Accent or window.Colors.Text })
			tween(item.Check, FAST, { ImageTransparency = on and 0 or 1 })
		end
		local value = currentValue()
		if multi then
			valueLabel.Text = #value == 0 and "None" or table.concat(value, ", ")
		else
			valueLabel.Text = value ~= nil and tostring(value) or "Select…"
		end
		api.Value = value
	end

	local function open()
		if isOpen then
			window:_closePopup(api)
			return
		end
		local searchable = config.Searchable
		if searchable == nil then searchable = #options > 7 end
		local listHeight = math.max(1, math.min(#options, 6)) * 32
		local top = searchable and 42 or 6
		local card = window:_openPopup(box, top + listHeight + 6, api, function()
			isOpen = false
			items = {}
			tween(arrow, FAST, { Rotation = 0 })
		end)
		isOpen = true
		tween(arrow, FAST, { Rotation = 180 })

		local list = create("ScrollingFrame", {
			BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(4, top),
			Size = UDim2.new(1, -8, 0, listHeight), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollBarThickness = 2, ScrollBarImageColor3 = window.Colors.Stroke, Parent = card,
		})
		create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = list })
		for index, option in ipairs(options) do
			local item = create("TextButton", {
				AutoButtonColor = false, BackgroundColor3 = window.Colors.Soft, BackgroundTransparency = 1,
				Text = "", Size = UDim2.new(1, 0, 0, 30), LayoutOrder = index, Parent = list,
			})
			round(item, 7)
			local text = textLabel(item, tostring(option), 12, window.Colors.Text, false)
			text.Position = UDim2.fromOffset(10, 0)
			text.Size = UDim2.new(1, -36, 1, 0)
			local check = iconLabel(item, "check", window.Colors.Accent, 14)
			check.AnchorPoint = Vector2.new(1, 0.5)
			check.Position = UDim2.new(1, -8, 0.5, 0)
			check.ImageTransparency = 1
			items[option] = { Label = text, Check = check, Button = item, Text = string.lower(tostring(option)) }
			item.MouseEnter:Connect(function() tween(item, FAST, { BackgroundTransparency = 0.45 }) end)
			item.MouseLeave:Connect(function() tween(item, FAST, { BackgroundTransparency = 1 }) end)
			item.Activated:Connect(function()
				if multi then
					chosen[option] = not chosen[option] or nil
					paint()
					section:_emit(config.Flag, currentValue(), config.Callback)
				else
					api:Set(option)
					window:_closePopup(api)
				end
			end)
		end

		if searchable then
			local frame = create("Frame", {
				BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0,
				Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 0, 30), Parent = card,
			})
			round(frame, 8)
			local search = create("TextBox", {
				BackgroundTransparency = 1, Text = "", PlaceholderText = "Search…", PlaceholderColor3 = window.Colors.Muted,
				TextColor3 = window.Colors.Text, TextSize = 12, Font = Enum.Font.GothamMedium, ClearTextOnFocus = false,
				TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.fromScale(1, 1), Parent = frame,
			})
			padding(search, 10, 0)
			search:GetPropertyChangedSignal("Text"):Connect(function()
				local query = string.lower(search.Text)
				for _, item in pairs(items) do
					item.Button.Visible = query == "" or string.find(item.Text, query, 1, true) ~= nil
				end
			end)
		end

		paint()
		if window._usingGamepad then window:_selectFirst(card) end
	end

	function api:Set(value, silent)
		normalize(value)
		paint()
		section:_emit(config.Flag, currentValue(), config.Callback, silent)
	end
	function api:Get() return currentValue() end
	function api:SetOptions(nextOptions, keepValue)
		options = nextOptions
		if not keepValue then normalize(multi and {} or options[1]) end
		window:_closePopup(api)
		paint()
	end
	function api:Open() if not isOpen then open() end end
	function api:Close() window:_closePopup(api) end
	window:_onTheme(paint)
	window:_connect(head.Activated, open)
	window:_register(config.Flag, api)
	paint()
	section:_emit(config.Flag, currentValue(), config.Callback, config.FireOnInit ~= true)
	return api
end

function Section:AddInput(config)
	config = config or {}
	local section = self
	local window = self.Window
	local multi = config.Multiline == true
	local row = self:_row(multi and 122 or 66)
	local label = textLabel(row, config.Name or "Input", 12, window.Colors.Muted, true)
	label.Position = UDim2.fromOffset(0, 8)
	label.Size = UDim2.new(1, 0, 0, 16)
	window:_bind(label, "TextColor3", "Muted")
	local boxFrame = create("Frame", {
		BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0,
		Position = UDim2.fromOffset(0, 27), Size = UDim2.new(1, 0, 0, multi and 86 or 30), Parent = row,
	})
	round(boxFrame, 8)
	window:_bind(boxFrame, "BackgroundColor3", "Soft")
	local stroke = outline(boxFrame, window.Colors.Stroke, 0.5)
	local box = create("TextBox", {
		BackgroundTransparency = 1, Text = config.Default or "", PlaceholderText = config.Placeholder or "Type here…",
		PlaceholderColor3 = window.Colors.Muted, TextColor3 = window.Colors.Text, TextSize = 12,
		Font = Enum.Font.GothamMedium, ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, Size = UDim2.fromScale(1, 1), Parent = boxFrame,
	})
	padding(box, 10, multi and 8 or 0)
	if multi then
		box.MultiLine = true
		box.TextWrapped = true
		box.TextTruncate = Enum.TextTruncate.None
		box.TextYAlignment = Enum.TextYAlignment.Top
	end
	window:_bind(box, "TextColor3", "Text")
	window:_bind(box, "PlaceholderColor3", "Muted")

	local api = { Value = box.Text, Instance = row }
	function api:Set(nextValue, silent)
		box.Text = tostring(nextValue or "")
		api.Value = box.Text
		section:_emit(config.Flag, box.Text, config.Callback, silent)
	end
	function api:Get() return box.Text end
	if config.Numeric then
		window:_connect(box:GetPropertyChangedSignal("Text"), function()
			local cleaned = string.gsub(box.Text, "[^%d%.%-]", "")
			if cleaned ~= box.Text then box.Text = cleaned end
		end)
	end
	window:_connect(box.Focused, function() tween(stroke, FAST, { Color = window.Colors.Accent, Transparency = 0 }) end)
	window:_connect(box.FocusLost, function(enterPressed)
		tween(stroke, FAST, { Color = window.Colors.Stroke, Transparency = 0.5 })
		if not config.EnterOnly or enterPressed then api:Set(box.Text) end
	end)
	window:_register(config.Flag, api)
	section:_emit(config.Flag, box.Text, config.Callback, config.FireOnInit ~= true)
	return api
end

function Section:AddKeybind(config)
	config = config or {}
	local section = self
	local window = self.Window
	local MODES = { "Press", "Hold", "Toggle" }
	local key = config.Default or Enum.KeyCode.Unknown
	local mode = table.find(MODES, config.Mode) and config.Mode or "Press"
	local showMode = config.ShowMode ~= false
	local modeFlag = config.Flag and (config.Flag .. "_mode") or nil
	local state = false
	local listening = false

	local row = self:_row(44)
	local label = textLabel(row, config.Name or "Keybind", 13, window.Colors.Text, true)
	label.Size = UDim2.new(1, showMode and -176 or -110, 1, 0)
	window:_bind(label, "TextColor3", "Text")
	local button = create("TextButton", {
		AutoButtonColor = false, BackgroundColor3 = window.Colors.Soft, Text = "", AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(96, 28), Parent = row,
	})
	round(button, 8)
	window:_bind(button, "BackgroundColor3", "Soft")
	local stroke = outline(button, window.Colors.Stroke, 0.5)
	local caption = textLabel(button, "", 11, window.Colors.Muted, true)
	caption.Size = UDim2.fromScale(1, 1)
	caption.TextXAlignment = Enum.TextXAlignment.Center

	local modeCaption
	local modeButton
	if showMode then
		modeButton = create("TextButton", {
			AutoButtonColor = false, BackgroundColor3 = window.Colors.Soft, Text = "", AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -104, 0.5, 0), Size = UDim2.fromOffset(62, 28), Parent = row,
		})
		round(modeButton, 8)
		window:_bind(modeButton, "BackgroundColor3", "Soft")
		modeCaption = textLabel(modeButton, mode, 11, window.Colors.Muted, true)
		modeCaption.Size = UDim2.fromScale(1, 1)
		modeCaption.TextXAlignment = Enum.TextXAlignment.Center
		window:_bind(modeCaption, "TextColor3", "Muted")
	end

	local api = { Value = key, State = false, Mode = mode, Instance = row }

	local function notify()
		api.State = state
		if config.Activated then task.spawn(config.Activated, state) end
	end
	local function trigger(pressed)
		if mode == "Press" then
			if pressed then
				if config.Pressed then task.spawn(config.Pressed) end
				if config.Activated then task.spawn(config.Activated, true) end
			end
		elseif mode == "Hold" then
			if state ~= pressed then
				state = pressed
				notify()
			end
		elseif pressed then
			state = not state
			notify()
		end
	end
	local function paint()
		caption.Text = listening and "press a key…" or (key == Enum.KeyCode.Unknown and "None" or key.Name)
		tween(caption, FAST, { TextColor3 = listening and window.Colors.Accent or window.Colors.Muted })
		tween(stroke, FAST, {
			Color = listening and window.Colors.Accent or window.Colors.Stroke,
			Transparency = listening and 0 or 0.5,
		})
		if modeCaption then modeCaption.Text = mode end
	end

	function api:Set(nextKey, silent)
		if state and mode == "Hold" then
			state = false
			notify()
		end
		key = nextKey
		api.Value = key
		paint()
		section:_emit(config.Flag, key, config.Callback, silent)
	end
	function api:SetMode(nextMode, silent)
		if not table.find(MODES, nextMode) or nextMode == mode then return end
		local wasActive = state
		mode = nextMode
		api.Mode = mode
		state = false
		if wasActive then notify() end
		paint()
		if modeFlag then window:_flagChanged(modeFlag, mode, silent) end
	end
	function api:Get() return key end
	function api:GetMode() return mode end
	function api:GetState() return state end

	window:_connect(button.Activated, function() listening = true paint() end)
	if modeButton then
		window:_connect(modeButton.Activated, function()
			api:SetMode(MODES[(table.find(MODES, mode) % #MODES) + 1])
		end)
	end
	window:_connect(UserInputService.InputBegan, function(input, processed)
		if listening and input.UserInputType == Enum.UserInputType.Keyboard then
			listening = false
			api:Set(input.KeyCode == Enum.KeyCode.Escape and Enum.KeyCode.Unknown or input.KeyCode)
		elseif not processed and not listening and key ~= Enum.KeyCode.Unknown and input.KeyCode == key then
			trigger(true)
		end
	end)
	window:_connect(UserInputService.InputEnded, function(input)
		if mode == "Hold" and state and input.KeyCode == key then trigger(false) end
	end)
	window:_onTheme(paint)
	window:_register(config.Flag, api)
	if modeFlag then
		window:_register(modeFlag, { Set = function(_, value, silent) api:SetMode(value, silent) end })
		window:_flagChanged(modeFlag, mode, true)
	end
	paint()
	section:_emit(config.Flag, key, config.Callback, config.FireOnInit ~= true)
	return api
end

function Section:AddColorPicker(config)
	config = config or {}
	local section = self
	local window = self.Window
	local color = config.Default or window.Colors.Accent
	local hue, sat, val = color:ToHSV()
	local svBox, svCursor, hueMarker

	local box = create("Frame", {
		BackgroundColor3 = window.Colors.Raised, BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 42), LayoutOrder = self:_next(), Parent = self.Body,
	})
	round(box, 10)
	window:_bind(box, "BackgroundColor3", "Raised")
	window:_bind(outline(box, window.Colors.Stroke, 0.5), "Color", "Stroke")
	local head = create("TextButton", { AutoButtonColor = false, BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), Parent = box })
	window:_hover(head, box, "Raised")
	local label = textLabel(head, config.Name or "Color", 13, window.Colors.Text, true)
	label.Position = UDim2.fromOffset(12, 0)
	label.Size = UDim2.new(1, -120, 1, 0)
	window:_bind(label, "TextColor3", "Text")
	local hexLabel = textLabel(head, "", 11, window.Colors.Muted, true)
	hexLabel.AnchorPoint = Vector2.new(1, 0.5)
	hexLabel.Position = UDim2.new(1, -52, 0.5, 0)
	hexLabel.Size = UDim2.fromOffset(70, 20)
	hexLabel.TextXAlignment = Enum.TextXAlignment.Right
	window:_bind(hexLabel, "TextColor3", "Muted")
	local swatch = create("Frame", {
		BackgroundColor3 = color, BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(30, 20), Parent = head,
	})
	round(swatch, 6)
	outline(swatch, WHITE, 0.75)

	local api = { Instance = box }
	local function paint()
		color = Color3.fromHSV(hue, sat, val)
		api.Value = color
		swatch.BackgroundColor3 = color
		hexLabel.Text = string.format("#%02X%02X%02X", math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5))
		if svBox then
			svBox.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
			svCursor.Position = UDim2.fromScale(sat, 1 - val)
			hueMarker.Position = UDim2.fromScale(0.5, hue)
		end
	end
	function api:Set(nextColor, silent)
		hue, sat, val = nextColor:ToHSV()
		paint()
		section:_emit(config.Flag, color, config.Callback, silent)
	end
	function api:Get() return color end

	local function open()
		if window._popup and window._popup.owner == api then
			window:_closePopup(api)
			return
		end
		local cleanups = {}
		local card = window:_openPopup(box, 134, api, function()
			for _, cleanup in ipairs(cleanups) do cleanup() end
			svBox, svCursor, hueMarker = nil, nil, nil
		end)

		svBox = create("Frame", {
			BackgroundColor3 = Color3.fromHSV(hue, 1, 1), BorderSizePixel = 0,
			Position = UDim2.fromOffset(12, 12), Size = UDim2.new(1, -56, 0, 110), Parent = card,
		})
		round(svBox, 8)
		local whiteLayer = create("Frame", { BackgroundColor3 = WHITE, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), Parent = svBox })
		round(whiteLayer, 8)
		create("UIGradient", {
			Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
			Parent = whiteLayer,
		})
		local blackLayer = create("Frame", { BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), Parent = svBox })
		round(blackLayer, 8)
		create("UIGradient", {
			Rotation = 90,
			Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }),
			Parent = blackLayer,
		})
		svCursor = create("Frame", {
			BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(14, 14), ZIndex = 3, Parent = svBox,
		})
		round(svCursor, 7)
		outline(svCursor, WHITE, 0, 2)
		local svHit = create("TextButton", { AutoButtonColor = false, BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 4, Parent = svBox })

		local hueBar = create("Frame", {
			BackgroundColor3 = WHITE, BorderSizePixel = 0, Position = UDim2.new(1, -32, 0, 12), Size = UDim2.fromOffset(20, 110), Parent = card,
		})
		round(hueBar, 8)
		local keypoints = {}
		for i = 0, 5 do table.insert(keypoints, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1))) end
		table.insert(keypoints, ColorSequenceKeypoint.new(1, Color3.fromHSV(0, 1, 1)))
		create("UIGradient", { Rotation = 90, Color = ColorSequence.new(keypoints), Parent = hueBar })
		hueMarker = create("Frame", {
			BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(1, 6, 0, 6), ZIndex = 3, Parent = hueBar,
		})
		round(hueMarker, 3)
		outline(hueMarker, Color3.new(0, 0, 0), 0.6)
		local hueHit = create("TextButton", { AutoButtonColor = false, BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 4, Parent = hueBar })

		local function updateSaturation(input)
			sat = math.clamp((input.Position.X - svBox.AbsolutePosition.X) / svBox.AbsoluteSize.X, 0, 1)
			val = 1 - math.clamp((input.Position.Y - svBox.AbsolutePosition.Y) / svBox.AbsoluteSize.Y, 0, 1)
			paint()
			section:_emit(config.Flag, color, config.Callback)
		end
		local function updateHue(input)
			hue = math.clamp((input.Position.Y - hueBar.AbsolutePosition.Y) / hueBar.AbsoluteSize.Y, 0, 0.999)
			paint()
			section:_emit(config.Flag, color, config.Callback)
		end
		table.insert(cleanups, window:_drag(svHit, updateSaturation, updateSaturation, nil, true))
		table.insert(cleanups, window:_drag(hueHit, updateHue, updateHue, nil, true))
		paint()
		if window._usingGamepad then window:_selectFirst(card) end
	end

	window:_connect(head.Activated, open)
	window:_register(config.Flag, api)
	paint()
	section:_emit(config.Flag, color, config.Callback, config.FireOnInit ~= true)
	return api
end

function Section:AddProgressBar(config)
	config = config or {}
	local window = self.Window
	local min, max = config.Min or 0, config.Max or 100
	local value = math.clamp(config.Default or min, min, max)
	local row = self:_row(52)
	local label = textLabel(row, config.Name or "Progress", 13, window.Colors.Text, true)
	label.Position = UDim2.fromOffset(0, 9)
	label.Size = UDim2.new(0.65, 0, 0, 20)
	window:_bind(label, "TextColor3", "Text")
	local valueLabel = textLabel(row, "", 12, window.Colors.Accent, true)
	valueLabel.Position = UDim2.new(0.65, 0, 0, 9)
	valueLabel.Size = UDim2.new(0.35, 0, 0, 20)
	valueLabel.TextXAlignment = Enum.TextXAlignment.Right
	window:_bind(valueLabel, "TextColor3", "Accent")
	local track = create("Frame", {
		BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 1, -16), Size = UDim2.new(1, 0, 0, 6), Parent = row,
	})
	round(track, 3)
	window:_bind(track, "BackgroundColor3", "Soft")
	local fill = create("Frame", { BackgroundColor3 = window.Colors.Accent, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = track })
	round(fill, 3)
	window:_bind(fill, "BackgroundColor3", "Accent")

	local api = { Instance = row, Value = value }
	function api:Set(nextValue)
		value = math.clamp(nextValue, min, max)
		api.Value = value
		local alpha = (value - min) / (max - min)
		tween(fill, SMOOTH, { Size = UDim2.fromScale(alpha, 1) })
		valueLabel.Text = config.Format and config.Format(value, min, max) or (tostring(math.floor(alpha * 100 + 0.5)) .. "%")
	end
	function api:Get() return value end
	function api:SetColor(color) fill.BackgroundColor3 = color end
	api:Set(value)
	return api
end

function Section:AddStat(config)
	config = config or {}
	local window = self.Window
	local row = self:_row(38)
	local label = textLabel(row, config.Name or "Stat", 13, window.Colors.Muted, true)
	label.Size = UDim2.new(0.5, 0, 1, 0)
	window:_bind(label, "TextColor3", "Muted")
	local valueLabel = textLabel(row, tostring(config.Value or "-"), 13, window.Colors.Text, true)
	valueLabel.Position = UDim2.fromScale(0.5, 0)
	valueLabel.Size = UDim2.fromScale(0.5, 1)
	valueLabel.TextXAlignment = Enum.TextXAlignment.Right
	window:_bind(valueLabel, "TextColor3", "Text")
	local api = { Instance = row, Value = config.Value }
	function api:Set(value)
		api.Value = value
		valueLabel.Text = tostring(value)
	end
	function api:Get() return api.Value end
	if config.Update then
		task.spawn(function()
			while alive(window, row) do
				local ok, value = pcall(config.Update)
				if ok then api:Set(value) end
				task.wait(config.Interval or 1)
			end
		end)
	end
	return api
end

function Section:AddRadio(config)
	config = config or {}
	local section = self
	local window = self.Window
	local options = config.Options or {}
	local value = config.Default or options[1]
	local row = self:_row(66)
	local label = textLabel(row, config.Name or "Choice", 12, window.Colors.Muted, true)
	label.Position = UDim2.fromOffset(0, 8)
	label.Size = UDim2.new(1, 0, 0, 16)
	window:_bind(label, "TextColor3", "Muted")
	local bar = create("Frame", { BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 27), Size = UDim2.new(1, 0, 0, 30), Parent = row })
	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = bar,
	})
	local count = math.max(#options, 1)
	local buttons = {}
	local api = { Instance = row, Value = value }
	local function paint()
		for option, button in pairs(buttons) do
			local on = option == value
			tween(button, FAST, {
				BackgroundColor3 = on and window.Colors.Accent or window.Colors.Soft,
				TextColor3 = on and WHITE or window.Colors.Muted,
			})
		end
	end
	for index, option in ipairs(options) do
		local button = create("TextButton", {
			AutoButtonColor = false, BackgroundColor3 = window.Colors.Soft, Text = tostring(option), TextColor3 = window.Colors.Muted,
			TextSize = 12, Font = Enum.Font.GothamBold, LayoutOrder = index,
			Size = UDim2.new(1 / count, -(4 * (count - 1)) / count, 1, 0), Parent = bar,
		})
		round(button, 8)
		buttons[option] = button
		window:_connect(button.Activated, function() api:Set(option) end)
	end
	function api:Set(nextValue, silent)
		value = nextValue
		api.Value = value
		paint()
		section:_emit(config.Flag, value, config.Callback, silent)
	end
	function api:Get() return value end
	window:_onTheme(paint)
	window:_register(config.Flag, api)
	paint()
	section:_emit(config.Flag, value, config.Callback, config.FireOnInit ~= true)
	return api
end

function Section:AddLog(config)
	config = config or {}
	local window = self.Window
	local height = config.Height or 130
	local maxLines = config.MaxLines or 200
	local row = self:_row(height + 36)
	local label = textLabel(row, config.Name or "Log", 12, window.Colors.Muted, true)
	label.Position = UDim2.fromOffset(0, 8)
	label.Size = UDim2.new(1, 0, 0, 16)
	window:_bind(label, "TextColor3", "Muted")
	local box = create("Frame", {
		BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 28),
		Size = UDim2.new(1, 0, 0, height), Parent = row,
	})
	round(box, 8)
	window:_bind(box, "BackgroundColor3", "Soft")
	local scroll = create("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageColor3 = window.Colors.Stroke, Parent = box,
	})
	window:_bind(scroll, "ScrollBarImageColor3", "Stroke")
	padding(scroll, 8, 6)
	create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = scroll })

	local order, lines = 0, {}
	local api = { Instance = row }
	function api:Add(text, kind)
		local colors = window.Colors
		local color = colors.Text
		if typeof(kind) == "Color3" then
			color = kind
		elseif kind == "info" then color = colors.Accent
		elseif kind == "success" then color = colors.Accent2
		elseif kind == "warning" then color = colors.Warning
		elseif kind == "error" then color = colors.Danger
		end
		order += 1
		local prefix = config.Timestamps == false and "" or ("[" .. os.date("%H:%M:%S") .. "] ")
		local line = create("TextLabel", {
			BackgroundTransparency = 1, Text = prefix .. tostring(text), TextColor3 = color, TextSize = 11,
			Font = Enum.Font.Code, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
			TextWrapped = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = order, Parent = scroll,
		})
		table.insert(lines, line)
		if #lines > maxLines then table.remove(lines, 1):Destroy() end
		task.defer(function() scroll.CanvasPosition = Vector2.new(0, scroll.AbsoluteCanvasSize.Y) end)
		return line
	end
	function api:Clear()
		for _, line in ipairs(lines) do line:Destroy() end
		table.clear(lines)
	end
	return api
end

function Section:AddImage(config)
	config = config or {}
	local window = self.Window
	local height = config.Height or 120
	local row = self:_row(height + 24)
	local image = create("ImageLabel", {
		BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0, Image = config.Image and resolveIcon(config.Image) or "",
		ScaleType = Enum.ScaleType[config.Scale or "Crop"], Position = UDim2.fromOffset(0, 12), Size = UDim2.new(1, 0, 0, height), Parent = row,
	})
	round(image, 8)
	window:_bind(image, "BackgroundColor3", "Soft")
	local api = { Instance = row }
	function api:Set(nextImage) image.Image = resolveIcon(nextImage) end
	return api
end

function Section:AddProfile(config)
	config = config or {}
	local window = self.Window
	local userId = config.UserId or (LOCAL_PLAYER and LOCAL_PLAYER.UserId) or 1
	local row = self:_row(64)
	local avatar = create("ImageLabel", {
		BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 10), Size = UDim2.fromOffset(44, 44), Parent = row,
	})
	round(avatar, 22)
	window:_bind(avatar, "BackgroundColor3", "Soft")
	local nameLabel = textLabel(row, config.Name or "Player", 14, window.Colors.Text, true)
	nameLabel.Position = UDim2.fromOffset(56, 12)
	nameLabel.Size = UDim2.new(1, -56, 0, 20)
	window:_bind(nameLabel, "TextColor3", "Text")
	local subLabel = textLabel(row, config.Subtitle or "", 11, window.Colors.Muted)
	subLabel.Position = UDim2.fromOffset(56, 34)
	subLabel.Size = UDim2.new(1, -56, 0, 16)
	window:_bind(subLabel, "TextColor3", "Muted")

	local isLocal = LOCAL_PLAYER and userId == LOCAL_PLAYER.UserId
	if isLocal and not config.Name then
		nameLabel.Text = LOCAL_PLAYER.DisplayName
		if not config.Subtitle then subLabel.Text = "@" .. LOCAL_PLAYER.Name .. "  •  " .. tostring(userId) end
	elseif not config.Name then
		task.spawn(function()
			local ok, name = pcall(Players.GetNameFromUserIdAsync, Players, userId)
			if ok then
				nameLabel.Text = name
				if not config.Subtitle then subLabel.Text = tostring(userId) end
			end
		end)
	end
	task.spawn(function()
		local ok, content = pcall(Players.GetUserThumbnailAsync, Players, userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		if ok and avatar.Parent then avatar.Image = content end
	end)
	local api = { Instance = row }
	function api:Set(name, subtitle)
		if name then nameLabel.Text = name end
		if subtitle then subLabel.Text = subtitle end
	end
	return api
end

function Section:AddPlayerDropdown(config)
	config = table.clone(config or {})
	local window = self.Window
	local function names(exclude)
		local list = {}
		for _, player in ipairs(Players:GetPlayers()) do
			if player ~= exclude and (config.IncludeSelf or player ~= LOCAL_PLAYER) then table.insert(list, player.Name) end
		end
		table.sort(list)
		return list
	end
	config.Options = names()
	config.Name = config.Name or "Player"
	local dropdown = self:AddDropdown(config)
	window:_connect(Players.PlayerAdded, function() dropdown:SetOptions(names(), true) end)
	window:_connect(Players.PlayerRemoving, function(leaving) dropdown:SetOptions(names(leaving), true) end)
	function dropdown:GetPlayer()
		local value = dropdown:Get()
		return type(value) == "string" and Players:FindFirstChild(value) or nil
	end
	return dropdown
end

function Section:AddConfigManager()
	local window = self.Window
	local selected = nil
	local function sanitize(text) return (string.gsub(text or "", "[^%w%-%_ ]", "")) end
	local function toast(title, text, kind) window:Notify({ Title = title, Text = text, Type = kind, Duration = 3 }) end

	local list = self:AddDropdown({ Name = "Saved configs", Options = window:ListConfigs(), Callback = function(value) selected = value end })
	local nameInput = self:AddInput({ Name = "Config name", Placeholder = "my-config" })
	local function refresh(pick)
		list:SetOptions(window:ListConfigs(), true)
		if pick then
			list:Set(pick, true)
			selected = pick
		end
	end

	self:AddButton({
		Name = "Create / save", Description = "Uses the name above, or the selected config", Primary = true,
		Callback = function()
			local name = sanitize(nameInput:Get())
			if name == "" then name = selected or "" end
			if name == "" then toast("No name", "Type a name or select a config first.", "warning") return end
			if window:SaveConfig(name) then
				refresh(name)
				toast("Config saved", name, "success")
			else
				toast("Save failed", "File access is unavailable here.", "error")
			end
		end,
	})
	self:AddButton({
		Name = "Load selected",
		Callback = function()
			if not selected then toast("Nothing selected", "Pick a config from the list.", "warning") return end
			local ok, report = window:LoadConfig(selected)
			if not ok then
				toast("Load failed", report and report.Error or ("Could not read " .. selected), "error")
			elseif report.Skipped > 0 then
				toast("Config loaded", string.format("%d applied, %d skipped", report.Applied, report.Skipped), "warning")
			else
				toast("Config loaded", string.format("%s (%d settings)", selected, report.Applied), "success")
			end
		end,
	})
	self:AddButton({
		Name = "Delete selected",
		Callback = function()
			if not selected then toast("Nothing selected", "Pick a config from the list.", "warning") return end
			local name = selected
			window:Confirm("Delete config?", "\"" .. name .. "\" will be permanently removed.", function()
				local ok = typeof(delfile) == "function" and pcall(delfile, "AuroraUI/" .. name .. ".json")
				if ok then
					selected = nil
					refresh()
					list:Set(nil, true)
					toast("Config deleted", name, "success")
				else
					toast("Delete failed", "File access is unavailable here.", "error")
				end
			end)
		end,
	})
	self:AddButton({ Name = "Refresh list", Callback = function() refresh() end })

	local autoSave, autoLoad
	autoSave = self:AddToggle({
		Name = "Auto-save changes", Description = "Writes the selected config whenever something changes",
		Callback = function(on)
			if on and not selected then
				toast("Nothing selected", "Select or create a config first.", "warning")
				autoSave:Set(false, true)
				return
			end
			window:SetAutoSave(on and selected or nil)
		end,
	})
	autoLoad = self:AddToggle({
		Name = "Load on startup", Description = "Runs RunAutoLoad() with the selected config",
		Callback = function(on)
			if on and not selected then
				toast("Nothing selected", "Select or create a config first.", "warning")
				autoLoad:Set(false, true)
				return
			end
			if not window:SetAutoLoad(on and selected or nil) then toast("Failed", "File access is unavailable here.", "error") end
		end,
	})
	return { Refresh = refresh }
end

function Section:AddRangeSlider(config)
	config = config or {}
	local section = self
	local window = self.Window
	local min, max = config.Min or 0, config.Max or 100
	assert(max > min, "RangeSlider Max must be greater than Min")
	local increment = config.Increment or 1
	local format = formatFor(increment)
	local suffix = config.Suffix or ""

	local function snap(number)
		number = math.clamp(math.floor((number - min) / increment + 0.5) * increment + min, min, max)
		return tonumber(string.format(format, number))
	end
	local default = config.Default or { min, max }
	local value = { snap(default[1]), snap(default[2]) }
	if value[1] > value[2] then value = { value[2], value[1] } end

	local row = self:_row(58)
	local label = textLabel(row, config.Name or "Range", 13, window.Colors.Text, true)
	label.Position = UDim2.fromOffset(0, 9)
	label.Size = UDim2.new(0.5, 0, 0, 20)
	window:_bind(label, "TextColor3", "Text")
	local valueLabel = textLabel(row, "", 12, window.Colors.Accent, true)
	valueLabel.Position = UDim2.new(0.5, 0, 0, 9)
	valueLabel.Size = UDim2.new(0.5, 0, 0, 20)
	valueLabel.TextXAlignment = Enum.TextXAlignment.Right
	window:_bind(valueLabel, "TextColor3", "Accent")

	local track = create("Frame", {
		BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 1, -17), Size = UDim2.new(1, 0, 0, 5), Parent = row,
	})
	round(track, 3)
	window:_bind(track, "BackgroundColor3", "Soft")
	local fill = create("Frame", { BackgroundColor3 = window.Colors.Accent, BorderSizePixel = 0, Size = UDim2.fromScale(0, 1), Parent = track })
	round(fill, 3)
	window:_bind(fill, "BackgroundColor3", "Accent")
	local function makeKnob()
		local knob = create("Frame", {
			BackgroundColor3 = WHITE, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(15, 15), ZIndex = 2, Parent = track,
		})
		round(knob, 8)
		window:_bind(outline(knob, window.Colors.Accent, 0.1, 2), "Color", "Accent")
		return knob
	end
	local knobs = { makeKnob(), makeKnob() }
	local hit = create("TextButton", {
		AutoButtonColor = false, BackgroundTransparency = 1, Text = "",
		Position = UDim2.new(0, -8, 0, -14), Size = UDim2.new(1, 16, 0, 33), ZIndex = 3, Parent = track,
	})

	local api = { Value = value, Instance = row }
	function api:Set(nextValue, silent)
		local low, high = snap(nextValue[1]), snap(nextValue[2])
		if low > high then low, high = high, low end
		value = { low, high }
		api.Value = value
		local lowAlpha, highAlpha = (low - min) / (max - min), (high - min) / (max - min)
		tween(fill, QUICK, { Position = UDim2.fromScale(lowAlpha, 0), Size = UDim2.fromScale(highAlpha - lowAlpha, 1) })
		tween(knobs[1], QUICK, { Position = UDim2.fromScale(lowAlpha, 0.5) })
		tween(knobs[2], QUICK, { Position = UDim2.fromScale(highAlpha, 0.5) })
		valueLabel.Text = string.format(format, low) .. suffix .. "  –  " .. string.format(format, high) .. suffix
		section:_emit(config.Flag, value, config.Callback, silent)
	end
	function api:Get() return value end

	local active = 1
	local function pointerValue(input)
		local alpha = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
		return min + (max - min) * alpha
	end
	local function update(input)
		local target = pointerValue(input)
		if active == 1 then target = math.min(target, value[2]) else target = math.max(target, value[1]) end
		local nextValue = { value[1], value[2] }
		nextValue[active] = target
		api:Set(nextValue)
	end
	window:_drag(hit, function(input)
		local target = pointerValue(input)
		if value[1] == value[2] then
			active = target < value[1] and 1 or 2
		else
			active = math.abs(target - value[1]) <= math.abs(target - value[2]) and 1 or 2
		end
		tween(knobs[active], FAST, { Size = UDim2.fromOffset(19, 19) })
		update(input)
	end, update, function()
		tween(knobs[active], FAST, { Size = UDim2.fromOffset(15, 15) })
	end)
	window:_register(config.Flag, api)
	api:Set(value, config.FireOnInit ~= true)
	return api
end

function Section:AddButtonRow(config)
	config = config or {}
	local section = self
	local window = self.Window
	local specs = config.Buttons or {}
	local count = math.max(#specs, 1)
	local container = create("Frame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 40), LayoutOrder = self:_next(), Parent = self.Body,
	})
	create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder, Parent = container,
	})

	local api = { Instance = container, Buttons = {} }
	for index, spec in ipairs(specs) do
		local primary = spec.Primary == true
		local role = primary and "Accent" or "Raised"
		local cell = create("Frame", {
			BackgroundColor3 = window.Colors[role], BorderSizePixel = 0, LayoutOrder = index,
			Size = UDim2.new(1 / count, -7 * (count - 1) / count, 1, 0), Parent = container,
		})
		round(cell, 10)
		window:_bind(cell, "BackgroundColor3", role)
		if not primary then window:_bind(outline(cell, window.Colors.Stroke, 0.5), "Color", "Stroke") end
		local hit = create("TextButton", {
			BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 2, Size = UDim2.fromScale(1, 1), Parent = cell,
		})
		local label = textLabel(cell, spec.Name or "Button", 13, primary and WHITE or window.Colors.Text, true)
		label.Size = UDim2.fromScale(1, 1)
		label.TextXAlignment = Enum.TextXAlignment.Center
		if not primary then window:_bind(label, "TextColor3", "Text") end
		window:_hover(hit, cell, role, primary and function() return window.Colors.Accent:Lerp(WHITE, 0.14) end or nil)
		window:_press(hit, cell)

		local button = { Instance = cell }
		function button:SetText(text) label.Text = text end
		function button:Fire()
			if spec.Callback then section:_guard(cell, label, spec.Name or "Button", spec.Callback) end
		end
		window:_connect(hit.Activated, function() button:Fire() end)
		api.Buttons[index] = button
	end
	return api
end

function Section:AddList(config)
	config = config or {}
	local section = self
	local window = self.Window
	local multi = config.Multi == true
	local columns = config.Columns
	local columnCount = columns and math.max(#columns, 1) or 1
	local items = config.Items or config.Options or {}
	local listHeight = config.Height or 150
	local searchable = config.Searchable == true
	local selected = {}
	local rows = {}
	local query = ""

	local function keyOf(item)
		if type(item) == "table" then return tostring(item[1]) end
		return tostring(item)
	end
	local function cellsOf(item)
		if type(item) == "table" then return item end
		return { item }
	end
	local function normalize(value)
		selected = {}
		if type(value) == "table" then
			for _, entry in ipairs(value) do selected[tostring(entry)] = true end
		elseif value ~= nil then
			selected[tostring(value)] = true
		end
	end
	normalize(config.Default)

	local y = 28
	local searchY, headerY
	if searchable then
		searchY = y
		y += 34
	end
	if columns then
		headerY = y
		y += 24
	end

	local row = self:_row(y + listHeight + 12)
	local label = textLabel(row, config.Name or "List", 12, window.Colors.Muted, true)
	label.Position = UDim2.fromOffset(0, 8)
	label.Size = UDim2.new(1, 0, 0, 16)
	window:_bind(label, "TextColor3", "Muted")

	local function applyFilter()
		for _, entry in pairs(rows) do
			entry.Button.Visible = query == "" or string.find(entry.Text, query, 1, true) ~= nil
		end
	end
	if searchable then
		local searchFrame = create("Frame", {
			BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0,
			Position = UDim2.fromOffset(0, searchY), Size = UDim2.new(1, 0, 0, 28), Parent = row,
		})
		round(searchFrame, 8)
		window:_bind(searchFrame, "BackgroundColor3", "Soft")
		local searchBox = create("TextBox", {
			BackgroundTransparency = 1, Text = "", PlaceholderText = "Search…", PlaceholderColor3 = window.Colors.Muted,
			TextColor3 = window.Colors.Text, TextSize = 12, Font = Enum.Font.GothamMedium, ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left, Size = UDim2.fromScale(1, 1), Parent = searchFrame,
		})
		padding(searchBox, 10, 0)
		window:_bind(searchBox, "TextColor3", "Text")
		window:_bind(searchBox, "PlaceholderColor3", "Muted")
		window:_connect(searchBox:GetPropertyChangedSignal("Text"), function()
			query = string.lower(searchBox.Text)
			applyFilter()
		end)
	end
	if columns then
		for index, title in ipairs(columns) do
			local header = textLabel(row, string.upper(tostring(title)), 10, window.Colors.Muted, true)
			header.Position = UDim2.new((index - 1) / columnCount, 10, 0, headerY)
			header.Size = UDim2.new(1 / columnCount, -12, 0, 20)
			window:_bind(header, "TextColor3", "Muted")
		end
	end

	local box = create("Frame", {
		BackgroundColor3 = window.Colors.Soft, BorderSizePixel = 0,
		Position = UDim2.fromOffset(0, y), Size = UDim2.new(1, 0, 0, listHeight), Parent = row,
	})
	round(box, 8)
	window:_bind(box, "BackgroundColor3", "Soft")
	local scroll = create("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageColor3 = window.Colors.Stroke, Parent = box,
	})
	window:_bind(scroll, "ScrollBarImageColor3", "Stroke")
	padding(scroll, 4, 4)
	create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder, Parent = scroll })

	local function currentValue()
		if not multi then
			for key in pairs(selected) do return key end
			return nil
		end
		local result = {}
		for _, item in ipairs(items) do
			local key = keyOf(item)
			if selected[key] then table.insert(result, key) end
		end
		return result
	end
	local function paintRow(key)
		local entry = rows[key]
		if not entry then return end
		local on = selected[key] == true
		tween(entry.Button, FAST, { BackgroundTransparency = on and 0.78 or 1 })
		tween(entry.Labels[1], FAST, { TextColor3 = on and window.Colors.Accent or window.Colors.Text })
	end
	local function paintRows()
		for key in pairs(rows) do paintRow(key) end
	end
	local function build()
		for _, child in ipairs(scroll:GetChildren()) do
			if child:IsA("TextButton") then child:Destroy() end
		end
		rows = {}
		for index, item in ipairs(items) do
			local key = keyOf(item)
			local parts = cellsOf(item)
			local button = create("TextButton", {
				AutoButtonColor = false, BackgroundColor3 = window.Colors.Accent, BackgroundTransparency = 1,
				Text = "", Size = UDim2.new(1, 0, 0, 30), LayoutOrder = index, Parent = scroll,
			})
			round(button, 6)
			local labels, searchText = {}, {}
			for column = 1, columnCount do
				local text = tostring(parts[column] or "")
				local cell = textLabel(button, text, 12, window.Colors.Text, column == 1)
				cell.Position = UDim2.new((column - 1) / columnCount, 10, 0, 0)
				cell.Size = UDim2.new(1 / columnCount, -12, 1, 0)
				labels[column] = cell
				table.insert(searchText, string.lower(text))
			end
			rows[key] = { Button = button, Labels = labels, Text = table.concat(searchText, " ") }
			button.MouseEnter:Connect(function()
				if not selected[key] then tween(button, FAST, { BackgroundTransparency = 0.9 }) end
			end)
			button.MouseLeave:Connect(function() paintRow(key) end)
			button.Activated:Connect(function()
				if multi then
					selected[key] = not selected[key] or nil
				elseif selected[key] then
					return
				else
					selected = { [key] = true }
				end
				paintRows()
				section:_emit(config.Flag, currentValue(), config.Callback)
			end)
		end
		paintRows()
		applyFilter()
	end

	local api = { Instance = row }
	function api:Set(value, silent)
		normalize(value)
		paintRows()
		section:_emit(config.Flag, currentValue(), config.Callback, silent)
	end
	function api:Get() return currentValue() end
	function api:SetItems(nextItems, keepSelection)
		items = nextItems
		if keepSelection then
			local known = {}
			for _, item in ipairs(items) do known[keyOf(item)] = true end
			for key in pairs(selected) do
				if not known[key] then selected[key] = nil end
			end
		else
			selected = {}
		end
		build()
	end
	function api:Add(item)
		table.insert(items, item)
		build()
	end
	function api:Remove(key)
		key = tostring(key)
		for index, item in ipairs(items) do
			if keyOf(item) == key then
				table.remove(items, index)
				break
			end
		end
		selected[key] = nil
		build()
	end
	function api:Clear()
		items = {}
		selected = {}
		build()
	end
	window:_onTheme(paintRows)
	build()
	window:_register(config.Flag, api)
	section:_emit(config.Flag, currentValue(), config.Callback, config.FireOnInit ~= true)
	return api
end

function Section:AddToggleGroup(config)
	config = config or {}
	local window = self.Window
	local container = create("Frame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = self:_next(), Parent = self.Body,
	})
	create("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder, Parent = container })
	local children = create("Frame", {
		BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 2, Visible = false, Parent = container,
	})
	create("UIListLayout", { Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder, Parent = children })
	create("UIPadding", { PaddingLeft = UDim.new(0, 14), Parent = children })

	local function subsection(body)
		return setmetatable({
			Window = window, Tab = self.Tab, Frame = container, Body = body, Name = config.Name or "", _n = 0, _items = {},
			_setCollapsed = function() end,
		}, Section)
	end
	local head = subsection(container)
	local inner = subsection(children)

	local toggleConfig = table.clone(config)
	toggleConfig.Tooltip = nil
	toggleConfig._onState = function(state) children.Visible = state end
	local toggle = head:AddToggle(toggleConfig)

	local group = { Instance = container, Toggle = toggle, Section = inner, _children = inner._items }
	function group:Set(value, silent) toggle:Set(value, silent) end
	function group:Get() return toggle:Get() end
	for _, method in ipairs(ELEMENT_METHODS) do
		group[method] = function(_, ...) return inner[method](inner, ...) end
	end
	group.AddDivider = function() return inner:AddDivider() end
	group.AddConfigManager = function() return inner:AddConfigManager() end
	return group
end

function Section:_decorate(api, config)
	if type(api) ~= "table" or typeof(api.Instance) ~= "Instance" then return api end
	local window = self.Window
	local instance = api.Instance
	local name = ""
	if type(config) == "table" then name = config.Name or config.Title or config.Text or ""
	elseif type(config) == "string" then name = config end
	if type(config) == "table" and config.Buttons then
		local names = {}
		for _, spec in ipairs(config.Buttons) do table.insert(names, tostring(spec.Name or "")) end
		name = table.concat(names, " ")
	end
	local item = {
		instance = instance, name = string.lower(tostring(name)), hidden = false, matched = true, children = api._children,
	}
	table.insert(self._items, item)

	function api:SetVisible(visible)
		item.hidden = not visible
		window:_applySearch()
	end
	local overlay
	function api:Lock(locked)
		if locked == false then
			if overlay then overlay:Destroy() overlay = nil end
			api.Locked = false
			return
		end
		if overlay or instance:FindFirstChildOfClass("UIListLayout") then return end
		local pad = instance:FindFirstChildOfClass("UIPadding")
		local left = pad and pad.PaddingLeft.Offset or 0
		local right = pad and pad.PaddingRight.Offset or 0
		local top = pad and pad.PaddingTop.Offset or 0
		local bottom = pad and pad.PaddingBottom.Offset or 0
		overlay = create("Frame", {
			BackgroundColor3 = window.Colors.Canvas, BackgroundTransparency = 0.35, BorderSizePixel = 0, Active = true,
			Position = UDim2.fromOffset(-left, -top), Size = UDim2.new(1, left + right, 1, top + bottom), ZIndex = 30, Parent = instance,
		})
		round(overlay, 10)
		api.Locked = true
	end
	api.SetLocked = api.Lock

	local inner = api.Destroy
	local section = self
	function api:Destroy()
		local index = table.find(section._items, item)
		if index then table.remove(section._items, index) end
		if inner then inner() else instance:Destroy() end
	end

	if type(config) == "table" and config.Tooltip then
		local entry = window:_addTooltip(instance, config.Tooltip)
		function api:SetTooltip(text) entry.text = text end
	end
	return api
end

for _, method in ipairs(ELEMENT_METHODS) do
	local original = Section[method]
	Section[method] = function(self, config, ...)
		local api = original(self, config, ...)
		return self:_decorate(api, config)
	end
end

-- ============================================================================
-- ESP overlay (name / health / distance)
-- ============================================================================

local ESP_DEFAULTS = {
	Enabled = false, ShowName = true, ShowHealth = true, ShowHealthText = true, ShowDistance = true,
	UseDisplayName = true, TeamCheck = false, IncludeSelf = false, MaxDistance = 1000, Scale = 1,
}
local ESP_WIDTH = 132

local ESP = {}
ESP.__index = ESP

local function healthColor(colors, ratio)
	if ratio >= 0.5 then return colors.Warning:Lerp(colors.Accent2, (ratio - 0.5) * 2) end
	return colors.Danger:Lerp(colors.Warning, ratio * 2)
end

function Window:CreateESP(config)
	local esp = setmetatable({
		Window = self, Options = table.clone(ESP_DEFAULTS), _entries = {}, _conns = {}, _playerConns = {},
		_clock = 0, _destroyed = false,
	}, ESP)
	for key, value in pairs(config or {}) do
		if ESP_DEFAULTS[key] ~= nil then esp.Options[key] = value end
	end
	esp.Folder = create("Folder", { Name = "ESP", Parent = self.Gui })

	for _, player in ipairs(Players:GetPlayers()) do esp:_watchPlayer(player) end
	table.insert(esp._conns, Players.PlayerAdded:Connect(function(player) esp:_watchPlayer(player) end))
	table.insert(esp._conns, Players.PlayerRemoving:Connect(function(player) esp:_unwatchPlayer(player) end))
	table.insert(esp._conns, RunService.Heartbeat:Connect(function(delta) esp:_tick(delta) end))
	self:_onTheme(function() esp:_recolor() end)
	self:OnDestroy(function() esp:Destroy() end)
	self.ESP = esp
	return esp
end

function ESP:_watchPlayer(player)
	local function attach(character)
		task.spawn(function()
			local humanoid = character:WaitForChild("Humanoid", 10)
			local head = character:WaitForChild("Head", 10)
			if self._destroyed or not humanoid or not head or not character:IsDescendantOf(workspace) then return end
			self:_makeEntry(character, { Player = player, Humanoid = humanoid, Adornee = head })
		end)
	end
	self._playerConns[player] = { player.CharacterAdded:Connect(attach) }
	if player.Character then attach(player.Character) end
end

function ESP:_unwatchPlayer(player)
	for _, connection in ipairs(self._playerConns[player] or {}) do connection:Disconnect() end
	self._playerConns[player] = nil
	for model, entry in pairs(self._entries) do
		if entry.Player == player then self:_removeEntry(model) end
	end
end

function ESP:_makeEntry(model, info)
	if self._destroyed then return nil end
	if self._entries[model] then return self._entries[model] end
	local window = self.Window
	local colors = window.Colors
	local humanoid = info.Humanoid or model:FindFirstChildOfClass("Humanoid")
	local adornee = info.Adornee or model:FindFirstChild("Head") or model.PrimaryPart
		or model:FindFirstChildWhichIsA("BasePart", true)
	if not humanoid or not adornee then return nil end

	local gui = create("BillboardGui", {
		Name = "ESP", Adornee = adornee, AlwaysOnTop = true, LightInfluence = 0, Enabled = false,
		Size = UDim2.fromOffset(ESP_WIDTH + 24, 90),
		StudsOffsetWorldSpace = Vector3.new(0, adornee.Size.Y / 2 + 0.7, 0), Parent = self.Folder,
	})
	local card = create("Frame", {
		Name = "Card", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 1),
		Size = UDim2.fromOffset(ESP_WIDTH, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = colors.Surface, BackgroundTransparency = 0.08, BorderSizePixel = 0, Parent = gui,
	})
	round(card, 9)
	local stroke = outline(card, info.Color or colors.Stroke, info.Color and 0.1 or 0.25)
	local scale = create("UIScale", { Parent = card })
	padding(card, 8, 6)
	create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = card })

	local header = create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 14), LayoutOrder = 1, Parent = card })
	local nameLabel = textLabel(header, "", 12, colors.Text, true)
	nameLabel.Size = UDim2.fromScale(1, 1)
	local distLabel = textLabel(header, "", 10, colors.Muted, false)
	distLabel.AnchorPoint = Vector2.new(1, 0)
	distLabel.Position = UDim2.fromScale(1, 0)
	distLabel.Size = UDim2.new(0, 40, 1, 0)
	distLabel.TextXAlignment = Enum.TextXAlignment.Right

	local track = create("Frame", {
		BackgroundColor3 = colors.Soft, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 5), LayoutOrder = 2, Parent = card,
	})
	round(track, 3)
	local fill = create("Frame", { BackgroundColor3 = colors.Accent2, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), Parent = track })
	round(fill, 3)
	local hpText = textLabel(card, "", 10, colors.Muted, false)
	hpText.Size = UDim2.new(1, 0, 0, 12)
	hpText.LayoutOrder = 3

	local entry = { Model = model, Player = info.Player, Humanoid = humanoid, Adornee = adornee, Gui = gui, Visible = false }
	local conns = {}

	function entry.UpdateHealth(instant)
		local max = math.max(humanoid.MaxHealth, 1)
		local hp = math.clamp(humanoid.Health, 0, max)
		local ratio = hp / max
		tween(fill, instant and INSTANT or QUICK, {
			Size = UDim2.fromScale(ratio, 1), BackgroundColor3 = healthColor(window.Colors, ratio),
		})
		hpText.Text = string.format("%d / %d", math.ceil(hp), math.floor(max + 0.5))
	end

	function entry.SetDistance(distance)
		distLabel.Text = string.format("%dm", distance + 0.5)
	end

	function entry.Layout()
		local options = self.Options
		local text = info.Name
		if not text then
			text = info.Player and (options.UseDisplayName and info.Player.DisplayName or info.Player.Name) or model.Name
		end
		nameLabel.Text = text
		nameLabel.Visible = options.ShowName
		distLabel.Visible = options.ShowDistance
		nameLabel.Size = options.ShowDistance and UDim2.new(1, -44, 1, 0) or UDim2.fromScale(1, 1)
		header.Visible = options.ShowName or options.ShowDistance
		track.Visible = options.ShowHealth
		hpText.Visible = options.ShowHealth and options.ShowHealthText
		card.Visible = header.Visible or track.Visible
		scale.Scale = options.Scale
	end

	function entry.Recolor()
		local current = window.Colors
		tween(card, SMOOTH, { BackgroundColor3 = current.Surface })
		if not info.Color then tween(stroke, SMOOTH, { Color = current.Stroke }) end
		tween(nameLabel, SMOOTH, { TextColor3 = current.Text })
		tween(distLabel, SMOOTH, { TextColor3 = current.Muted })
		tween(hpText, SMOOTH, { TextColor3 = current.Muted })
		tween(track, SMOOTH, { BackgroundColor3 = current.Soft })
		entry.UpdateHealth(false)
	end

	table.insert(conns, humanoid.HealthChanged:Connect(function() entry.UpdateHealth(false) end))
	table.insert(conns, humanoid:GetPropertyChangedSignal("MaxHealth"):Connect(function() entry.UpdateHealth(false) end))
	table.insert(conns, model.AncestryChanged:Connect(function(_, parent)
		if not parent then self:_removeEntry(model) end
	end))
	entry.Connections = conns

	entry.Layout()
	entry.UpdateHealth(true)
	self._entries[model] = entry
	self._clock = 1
	return entry
end

function ESP:_removeEntry(model)
	local entry = self._entries[model]
	if not entry then return end
	self._entries[model] = nil
	for _, connection in ipairs(entry.Connections) do connection:Disconnect() end
	entry.Gui:Destroy()
end

function ESP:_recolor()
	for _, entry in pairs(self._entries) do entry.Recolor() end
end

function ESP:_tick(delta)
	self._clock += delta
	if self._clock < 0.1 then return end
	self._clock = 0
	local options = self.Options
	local camera = workspace.CurrentCamera
	local origin = camera and camera.CFrame.Position
	local myTeam = LOCAL_PLAYER and LOCAL_PLAYER.Team
	for model, entry in pairs(self._entries) do
		local visible = false
		if options.Enabled and origin and entry.Humanoid.Health > 0 and entry.Adornee.Parent then
			local distance = (entry.Adornee.Position - origin).Magnitude
			visible = distance <= options.MaxDistance
			local player = entry.Player
			if visible and player then
				if player == LOCAL_PLAYER then
					visible = options.IncludeSelf
				elseif options.TeamCheck and myTeam ~= nil and player.Team == myTeam then
					visible = false
				end
			end
			if visible and self._filter then
				local ok, result = pcall(self._filter, player or model, model)
				visible = ok and result ~= false
			end
			if visible and options.ShowDistance then entry.SetDistance(distance) end
		end
		if entry.Visible ~= visible then
			entry.Visible = visible
			entry.Gui.Enabled = visible
		end
	end
end

function ESP:Refresh()
	for _, entry in pairs(self._entries) do entry.Layout() end
	self._clock = 1
end

function ESP:Set(key, value)
	if ESP_DEFAULTS[key] == nil then return false end
	self.Options[key] = value
	self:Refresh()
	return true
end

function ESP:Get(key) return self.Options[key] end
function ESP:SetEnabled(enabled) return self:Set("Enabled", enabled == true) end
function ESP:Toggle() return self:SetEnabled(not self.Options.Enabled) end

-- Hide anyone the callback rejects: esp:SetFilter(function(playerOrModel, model) return true end)
function ESP:SetFilter(callback)
	self._filter = callback
	self._clock = 1
end

-- Track a non-player (NPC, boss, etc): esp:AddTarget(model, { Name = "Boss", Color = Color3.new(1, 0, 0) })
function ESP:AddTarget(model, info)
	local entry = self:_makeEntry(model, table.clone(info or {}))
	if not entry then return nil end
	return { Remove = function() self:_removeEntry(model) end }
end

function ESP:RemoveTarget(model) self:_removeEntry(model) end

function ESP:Destroy()
	if self._destroyed then return end
	self._destroyed = true
	for _, connection in ipairs(self._conns) do connection:Disconnect() end
	for _, list in pairs(self._playerConns) do
		for _, connection in ipairs(list) do connection:Disconnect() end
	end
	for model in pairs(self._entries) do self:_removeEntry(model) end
	self.Folder:Destroy()
	if self.Window.ESP == self then self.Window.ESP = nil end
end

-- Builds the whole settings group in one call.
--   section:AddESP()                                  -- creates window.ESP and its controls
--   section:AddESP({ ESP = existing, Flag = "esp" })  -- bind controls to an existing overlay
function Section:AddESP(config)
	config = config or {}
	local window = self.Window
	local esp = config.ESP or window:CreateESP(config.Options)
	local flag = config.Flag or "esp"
	local group = self:AddToggleGroup({
		Name = config.Name or "Player ESP", Description = config.Description or "Name and health overlay",
		Default = esp:Get("Enabled"), Flag = flag .. "_enabled",
		Callback = function(on) esp:SetEnabled(on) end,
	})
	local function toggle(name, key, description, suffix)
		group:AddToggle({
			Name = name, Description = description, Default = esp:Get(key), Flag = flag .. "_" .. suffix,
			Callback = function(on) esp:Set(key, on) end,
		})
	end
	toggle("Names", "ShowName", nil, "names")
	toggle("Display names", "UseDisplayName", "Use display name instead of username", "display")
	toggle("Health bar", "ShowHealth", nil, "health")
	toggle("Health numbers", "ShowHealthText", nil, "healthtext")
	toggle("Distance", "ShowDistance", nil, "distance")
	toggle("Team check", "TeamCheck", "Hide your teammates", "team")
	group:AddSlider({
		Name = "Max distance", Min = 100, Max = 5000, Increment = 50, Suffix = " m",
		Default = math.clamp(esp:Get("MaxDistance"), 100, 5000), Flag = flag .. "_range",
		Callback = function(value) esp:Set("MaxDistance", value) end,
	})
	group:AddSlider({
		Name = "Overlay scale", Min = 70, Max = 150, Increment = 5, Suffix = "%",
		Default = math.clamp(esp:Get("Scale") * 100, 70, 150), Flag = flag .. "_scale",
		Callback = function(value) esp:Set("Scale", value / 100) end,
	})
	group.ESP = esp
	return group
end
table.insert(ELEMENT_METHODS, "AddESP")

Section.Toggle = Section.AddToggle
Section.Button = Section.AddButton
Section.Slider = Section.AddSlider
Section.RangeSlider = Section.AddRangeSlider
Section.ButtonRow = Section.AddButtonRow
Section.List = Section.AddList
Section.ToggleGroup = Section.AddToggleGroup
Section.Dropdown = Section.AddDropdown
Section.Input = Section.AddInput
Section.Textbox = Section.AddInput
Section.Keybind = Section.AddKeybind
Section.Label = Section.AddLabel
Section.Paragraph = Section.AddParagraph
Section.Divider = Section.AddDivider
Section.ColorPicker = Section.AddColorPicker
Section.Progress = Section.AddProgressBar
Section.Stat = Section.AddStat
Section.Radio = Section.AddRadio
Section.Log = Section.AddLog
Section.Image = Section.AddImage
Section.Profile = Section.AddProfile
Section.Spacer = Section.AddSpacer
Section.PlayerDropdown = Section.AddPlayerDropdown
Section.ConfigManager = Section.AddConfigManager
Section.ESP = Section.AddESP
Aurora.Window = Aurora.CreateWindow

return Aurora
end)()
local _r2=getgenv()
if _r2.AuroraFruitsWindow then
	 _r2.AuroraFruitsWindow:Destroy()
end 
local _r3=_r1:CreateWindow({Title=("Aurora"),Subtitle=("Blox Fruits"),Parent=_r0,ToggleKey=Enum.KeyCode.RightShift,Splash=false})_r2.AuroraFruitsWindow=_r3 _r3:CreateHomeTab()
local _r4={}_r4.Info=_r3:CreateTab({Name=("Status")})_r4.Main=_r3:CreateTab({Name=("Farming")})_r4.Settings=_r3:CreateTab({Name=("Farm Options")})_r4.Fish=_r3:CreateTab({Name=("Fishing")})_r4.Quests=_r3:CreateTab({Name=("Quests and Items")})_r4.SeaEvent=_r3:CreateTab({Name=("Sea Event")})_r4.Race=_r3:CreateTab({Name=("Mirage And Race")})_r4.Prehistoric=_r3:CreateTab({Name=("Volcano Event")})_r4.Esp=_r3:CreateTab({Name=("Stats and ESP")})_r4.Raids=_r3:CreateTab({Name=("Fruits and Raids")})_r4.Combat=_r3:CreateTab({Name=("Local Player")})_r4.Travel=_r3:CreateTab({Name=("Teleport")})_r4.Shop=_r3:CreateTab({Name=("Shopping")})_r4.Misc=_r3:CreateTab({Name=("Miscellaneous")})_r3:CreateSettingsTab()
local _r5,_r6=setmetatable({},{__mode=("k")}),{}
local _r7=false 
local _r8=setmetatable({},{__mode=("k")})
local _r9,_ra={},nil 
local _rb=task 
local 
function _rc(_rd,...)
	if _r7 then
		 
		return 
	end 
	local _re=coroutine.create(
	function(...)_r5[coroutine.running()]=true _rd(...)_r5[coroutine.running()]=nil 
	end)
	return _rb.spawn(_re,...)
end 
local 
function _rf(_rg,_rh)
	local _ri=_rg:Connect(
	function(...)
		if not _r7 then
			 _rh(...)
		end 
	end)table.insert(_r6,_ri)
	return _ri 
end _r3:OnDestroy(
function()_r7=true 
	for _rj,_rk in ipairs(_r6)do
		 _rk:Disconnect()
	end 
	for _rl in pairs(_r5)do
		 
		if _rl~=coroutine.running()then
			 pcall(_rb.cancel,_rl)
		end 
	end 
	if _r2.AuroraFruitsWindow==_r3 then
		 _r2.AuroraFruitsWindow=nil 
	end 
end)
local 
function _rm(_rn,_ro)
	local _rp=_ro.Options or{}
	local _rq=_ro.Default 
	local _rr=_ro.Callback 
	if _ro.Multi then
		 
		local _rs={}
		for _rt,_ru in ipairs(_rp)do
			 
			if type(_rq)==("table")and _rq[_ru]then
				 table.insert(_rs,_ru)
			end 
		end _ro.Default=_rs _ro.Callback=
		function(_rv)
			local _rw={}
			for _rx,_ry in ipairs(_rv)do
				 _rw[_ry]=true 
			end _rr(_rw)
		end 
	elseif type(_rq)==("number")then
		 _ro.Default=_rp[_rq]
	end 
	local _rz=_rn:AddDropdown(_ro)
	if _ro.Default~=nil then
		 _ro.Callback(_ro.Default)
	end 
	return _rz 
end 
if not game:IsLoaded()then
	 game.Loaded:Wait()
end ply=game.Players plr=ply.LocalPlayer Root=(plr.Character or plr.CharacterAdded:Wait()):WaitForChild(("HumanoidRootPart"))replicated=game:GetService(("ReplicatedStorage"))Lv=plr:WaitForChild(("Data")):WaitForChild(("Level")).Value TeleportService=game:GetService(("TeleportService"))TW=game:GetService(("TweenService"))Lighting=game:GetService(("Lighting"))Enemies=workspace:WaitForChild(("Enemies"))VirtualInputService=game:GetService(("VirtualInputManager"))VirtualUserService=game:GetService(("VirtualUser"))TeamSelf=plr.Team RunSer=game:GetService(("RunService"))Stats=game:GetService(("Stats"))Energy=plr.Character:WaitForChild(("Energy")).Value BringConnections={}BossList={}MaterialList={}NPCList={}shouldTween=false getgenv().OnFarm=false getgenv().AutoMaterial=false NextIs=false senth=false senth2=false FarmFlags={("Auto_StartRaid"),("SailBoat_Hydra"),("WardenBoss"),("AutoFactory"),("HighestMirage"),("HCM"),("PGB"),("Leviathan1"),("UPGDrago"),("Complete_Trials"),("TpDrago_Prehis"),("BuyDrago"),("AutoFireFlowers"),("DT_Uzoth"),("AutoBerry"),("Prefully"),("Prehis_Find"),("Prehis_Skills"),("Prehis_DB"),("Prehis_DE"),("FarmBlazeEM"),("Dojoo"),("CollectPresent"),("AutoLawKak"),("TpLab"),("AutoPhoenixF"),("AutoFarmChest"),("AutoHytHallow"),("LongsWord"),("BlackSpikey"),("AutoHolyTorch"),("TrainDrago"),("AutoSaber"),("FarmMastery_Dev"),("CitizenQuest"),("AutoEctoplasm"),("KeysRen"),("Auto_Rainbow_Haki"),("obsFarm"),("AutoBigmom"),("Doughv2"),("AuraBoss"),("Raiding"),("Auto_Cavender"),("TpPly"),("Bartilo_Quest"),("Level"),("FarmEliteHunt"),("AutoZou"),("AutoFarm_Bone"),("CraftVM"),("FrozenTP"),("TPDoor"),("AcientOne"),("AutoFarmNear"),("AutoRaidCastle"),("DarkBladev3"),("AutoFarmRaid"),("Auto_Cake_Prince"),("Addealer"),("TPNpc"),("TwinHook"),("FindMirage"),("FarmChestM"),("Shark"),("TerrorShark"),("Piranha"),("MobCrew"),("SeaBeast1"),("FishBoat"),("AutoPole"),("AutoPoleV2"),("Auto_SuperHuman"),("AutoDeathStep"),("Auto_SharkMan_Karate"),("Auto_Electric_Claw"),("AutoDragonTalon"),("Auto_Def_DarkCoat"),("Auto_God_Human"),("Auto_Tushita"),("AutoMatSoul"),("AutoKenVTWO"),("AutoSerpentBow"),("AutoFMon"),("Auto_Soul_Guitar"),("TPGEAR"),("AutoSaw"),("AutoTridentW2"),("AutoEvoRace"),("AutoGetQuestBounty"),("MarinesCoat"),("TravelDres"),("Defeating"),("DummyMan"),("Auto_Yama"),("Auto_SwanGG"),("SwanCoat"),("AutoEcBoss"),("Auto_Mink"),("Auto_Human"),("Auto_Skypiea"),("Auto_Fish"),("CDK_TS"),("CDK_YM"),("CDK"),("AutoFarmGodChalice"),("AutoFistDarkness"),("AutoMiror"),("Teleport"),("AutoKilo"),("AutoGetUsoap"),("Praying"),("TryLucky"),("AutoColShad"),("AutoUnHaki"),("Auto_DonAcces"),("AutoRipIngay"),("DragoV3"),("DragoV1"),("SailBoats"),("FarmGodChalice"),("IceBossRen"),("Lvthan"),("beasthunter"),("DangerLV"),("Relic123"),("tweenKitsune"),("Collect_Ember"),("AutofindKitIs"),("snaguine"),("TwFruits"),("tweenKitShrine"),("Tp_LgS"),("Tp_MasterA"),("tweenShrine"),("FarmMastery_G"),("FarmMastery_S"),("FarmBoss"),("AutoFarmAllBoss"),("AutoFishSlap"),("FarmTyrant"),("FarmPhaBinh"),("AutoSpawnCP"),("AutoBerryH"),("AutoChestBP"),("FarmEliteHop"),("AutoHop_Dough"),("AutoDoughKing"),("AutoAttackDoughKing"),("StartEvent"),("AutoMysticIsland"),("AutoPlayerHunter"),("SafeMode"),("AutoKillMob"),("AutoStartPrehistoric"),("AutoAttackRipIndra"),("AutoFarmIsland"),("AutoFarmDungeon"),("AutoFarmCandy"),("AutoTP_Gift"),("AutoTPGift"),("AutoTPAndCollect"),("MasterAutoLevel"),("MasterAutoCandy"),("TPFloor1"),("TPFloor2"),("TPFloor3"),("TPFloor4"),("AutoMagnetToken")}
for _r10,_r11 in ipairs(FarmFlags)do
	 _G[_r11]=nil 
end SoulGuitar=false KenTest=true dojoStepStarted=false Brazier1=false Brazier2=false Brazier3=false Sec=0.1 ClickState=(0xE7C5-0xE7C5)Num_self=((25*80)-1975)_rf(plr.CharacterAdded,
function(_r12)
	local _r13=_r12:WaitForChild(("HumanoidRootPart"),(0xC82B-0xC81C))
	if _r13 and plr.Character==_r12 then
		 Root=_r13 
	end 
end)
local 
function _r14()pcall(
	function()
		local _r15=plr.Character 
		if not _r15 then
			 
			return 
		end 
		local _r16=_r15:FindFirstChild(("HumanoidRootPart"))
		if _r16 then
			 
			local _r17=_r16:FindFirstChild(("BodyClip"))
			if _r17 then
				 _r17:Destroy()
			end 
			for _r18,_r19 in ipairs(_r16:GetChildren())do
				 
				if _r19.Name==("BodyClip")or(_r19:IsA(("BodyVelocity"))and _r19.Name==("BodyClip"))then
					 _r19:Destroy()
				end 
			end _r16.Anchored=false 
		end 
		local _r1a=_r15:FindFirstChild(("highlight"))
		if _r1a then
			 _r1a:Destroy()
		end 
		local _r1b=_r15:FindFirstChildOfClass(("Humanoid"))
		if _r1b then
			 _r1b.PlatformStand=false _r1b.AutoRotate=true _r1b.WalkSpeed=(0xBF23-0xBF13)_r1b.JumpPower=(0x67DB-0x67A9)_r1b.JumpHeight=7.2 _r1b.UseJumpPower=true 
		end 
	end)
end _r14()_rf(plr.CharacterAdded,
function()task.wait(0.5)_r14()
end)World1=game.PlaceId==((2753915549*41)-110156621960)or game.PlaceId==(0x4D7FE6DA028C-0xF941)World2=game.PlaceId==(0x108C7DD97-0x2BE0)or game.PlaceId==((79091703265657*11)-790917032656570)World3=game.PlaceId==(0x1BC060E79-0xDF66)or game.PlaceId==((100117331123089*46)-4505279900539005)do
	 Marines=
	function()replicated.Remotes.CommF_:InvokeServer(("SetTeam"),("Marines"))
	end 
end do
	 Pirates=
	function()replicated.Remotes.CommF_:InvokeServer(("SetTeam"),("Pirates"))
	end 
end 
if World1 then
	 BossList={("The Gorilla King"),("Bobby"),("The Saw"),("Yeti"),("Mob Leader"),("Vice Admiral"),("Saber Expert"),("Warden"),("Chief Warden"),("Swan"),("Magma Admiral"),("Fishman Lord"),("Wysper"),("Thunder God"),("Cyborg"),("Ice Admiral"),("Greybeard")}
elseif World2 then
	 BossList={("Diamond"),("Jeremy"),("Orbitus"),("Don Swan"),("Smoke Admiral"),("Awakened Ice Admiral"),("Tide Keeper"),("Darkbeard"),("Cursed Captain"),("Order")}
elseif World3 then
	 BossList={("Stone"),("Hydra Leader"),("Kilo Admiral"),("Captain Elephant"),("Beautiful Pirate"),("Cake Queen"),("Dough King"),("Longma"),("Soul Reaper"),("rip_indra True Form"),("Tyrant of the Skies")}
end 
if World1 then
	 MaterialList={("Leather + Scrap Metal"),("Angel Wings"),("Magma Ore"),("Fish Tail")}
elseif World2 then
	 MaterialList={("Leather + Scrap Metal"),("Radioactive Material"),("Ectoplasm"),("Mystic Droplet"),("Magma Ore"),("Vampire Fang")}
elseif World3 then
	 MaterialList={("Scrap Metal"),("Demonic Wisp"),("Conjured Cocoa"),("Dragon Scale"),("Gunpowder"),("Fish Tail"),("Mini Tusk")}
end 
local _r1c={("Snow Lurker"),("Arctic Warrior"),("Hidden Key"),("Awakened Ice Admiral")}
local _r1d={("Part"),("SpawnLocation"),("Terrain"),("WedgePart"),("MeshPart")}
local _r1e={("Swan Pirate"),("Jeremy")}
local _r1f={("Fajita"),("Jeremy"),("Diamond")}
local _r1g={("Cookie Crafter")}
local _r1h={("Reborn Skeleton")}
local _r1i={[("Pirate Millionaire")]=CFrame.new(-712.8272705078125,98.577049255371094,5711.9541015625),[("Pistol Billionaire")]=CFrame.new(-723.43316650390625,147.42906188964844,5931.9931640625),[("Dragon Crew Warrior")]=CFrame.new(7021.50439453125,55.762702941894531,-730.12908935546875),[("Dragon Crew Archer")]=CFrame.new((0xD16C-0xB78B),((378*77)-28728),(11412-11168)),[("Female Islander")]=CFrame.new(4692.7939453125,797.9766845703125,858.8480224609375),[("Venomous Assailant")]=CFrame.new(((4902*6)-24510),(55604-54934),(44946-44907)),[("Marine Commodore")]=CFrame.new(((2401*90)-213689),(0xDEB1-0xDE36),-(59217-51628)),[("Marine Rear Admiral")]=CFrame.new(((3588*89)-315744),(4636-4407),-(0x6902-0x4D55)),[("Fishman Raider")]=CFrame.new(-((10941*32)-339171),(0x29B8-0x286C),-(0xC760-0xA528)),[("Fishman Captain")]=CFrame.new(-(0x71E8-0x46CD),((332*71)-23240),-(31781-22694)),[("Forest Pirate")]=CFrame.new(-(55244-41798),((413*96)-39235),-(27432-19672)),[("Mythological Pirate")]=CFrame.new(-(46135-32625),(0xC0C4-0xBE7C),-(0xB8F1-0x9DA6)),[("Jungle Pirate")]=CFrame.new(-(0x80EA-0x52E8),(44434-44008),-(29369-18777)),[("Musketeer Pirate")]=CFrame.new(-(0xF7DD-0xC3FB),(7121-6625),-(0x2958-0x3FB)),[("Reborn Skeleton")]=CFrame.new(-(48352-39588),((142*93)-13064),((5963*10)-53667)),[("Living Zombie")]=CFrame.new(-(0x3730-0xF3D),((421*6)-2105),(66547-60386)),[("Demonic Soul")]=CFrame.new(-((9579*16)-143685),(0x5133-0x512D),(16187-9993)),[("Posessed Mummy")]=CFrame.new(-(0xA75D-0x81F2),(0x2B0D-0x2B07),(35864-29670)),[("Peanut Scout")]=CFrame.new(-(0xE4B4-0xDCEB),(18323-18136),-(0x5727-0x2FB0)),[("Peanut President")]=CFrame.new(-(0x6A73-0x61CC),((159*67)-10494),-(0x40F2-0x1808)),[("Ice Cream Chef")]=CFrame.new(-(0xCFC2-0xCC55),((118*95)-11092),-((11032*87)-948752)),[("Ice Cream Commander")]=CFrame.new(-(60070-59193),((118*27)-3068),-(0xC40C-0x98F4)),[("Cookie Crafter")]=CFrame.new(-(46628-44607),((38*50)-1862),-(69551-57523)),[("Cake Guard")]=CFrame.new(-(44989-42965),((38*28)-1026),-((12026*13)-144312)),[("Baking Staff")]=CFrame.new(-((1932*59)-112056),(53266-53228),-(54091-41243)),[("Head Baker")]=CFrame.new(-(2563-631),(0xC55-0xC2F),-((12848*20)-244112)),[("Cocoa Warrior")]=CFrame.new((0x9AB7-0x9A58),(3918-3845),-((12309*35)-418506)),[("Chocolate Bar Battler")]=CFrame.new((39605-38958),(55644-55602),-(0x1280F-0xF79E)),[("Sweet Thief")]=CFrame.new(((116*92)-10556),(0xE81D-0xE7F9),-((12478*59)-723724)),[("Candy Rebel")]=CFrame.new((48280-48233),((61*59)-3538),-(0xF3FC-0xC1A3)),Ghost=CFrame.new(((5251*80)-414829),(0x70E-0x709),((1111*41)-44440))}
local _r1j={RFJobsRemoteFunction=replicated.Modules.Net[("RF/JobsRemoteFunction")],RFCraft=replicated:WaitForChild(("Modules")):WaitForChild(("Net")):WaitForChild(("RF/Craft"))}EquipWeapon=
function(_r1k)
	if not _r1k then
		 
		return 
	end 
	if plr.Backpack:FindFirstChild(_r1k)then
		 plr.Character.Humanoid:EquipTool(plr.Backpack:FindFirstChild(_r1k))
	end 
end weaponSc=
function(_r1l)
	for _r1m,_r1n in pairs(plr.Backpack:GetChildren())do
		 
		if _r1n:IsA(("Tool"))and _r1n.ToolTip==_r1l then
			 EquipWeapon(_r1n.Name)
		end 
	end 
end 
_G.CustomFarmHeight=false _G.FarmHeight=30 function _G.__GetFarmY(dy) if _G.CustomFarmHeight and type(_G.FarmHeight)==('number') then return _G.FarmHeight end return dy end local _r1o={}_r1o.__index=_r1o do
	 _r1o.Alive=
	function(_r1p)
		if not _r1p then
			 
			return 
		end 
		local _r1q=_r1p:FindFirstChild(("Humanoid"))
		return _r1q and _r1q.Health>(17812-17812)
	end 
end _r1o.Pos=
function(_r1r,_r1s)
	return(Root.Position-mode.Position).Magnitude<=_r1s 
end _r1o.Dist=
function(_r1t,_r1u)
	return(Root.Position-_r1t:FindFirstChild(("HumanoidRootPart")).Position).Magnitude<=_r1u 
end _r1o.DistH=
function(_r1v,_r1w)
	return(Root.Position-_r1v:FindFirstChild(("HumanoidRootPart")).Position).Magnitude>_r1w 
end do
	 _r1o.Kill=
	function(_r1x,_r1y)
		if _r1x and _r1y and shouldTween then
			 
			if not _r1x:GetAttribute(("Locked"))then
				 _r1x:SetAttribute(("Locked"),_r1x.HumanoidRootPart.CFrame)
			end PosMon=_r1x:GetAttribute(("Locked")).Position BringEnemy()EquipWeapon(_G.SelectWeapon)
			local _r1z=game.Players.LocalPlayer.Character:FindFirstChildOfClass(("Tool"))
			if(_r1z and _r1z:FindFirstChild(("ToolTip"))and _r1z.ToolTip or("\194\143"))==("Blox Fruit")then
				 _tp(_r1x.HumanoidRootPart.CFrame*CFrame.new((62011-62011),_G.__GetFarmY(((30*71)-2100)),(0x20AC-0x20AC))*CFrame.Angles((52062-52062),math.rad(((90*26)-2250)),(55432-55432)))
			else _tp(_r1x.HumanoidRootPart.CFrame*CFrame.new((6902-6902),_G.__GetFarmY((0x1F0C-0x1F02)),((0*9)-0))*CFrame.Angles(((0*43)-0),math.rad((0x6FD6-0x6F22)),(0x3E0A-0x3E0A)))
		end 
		if RandomCFrame then
			 wait(0.5)_tp(_r1x.HumanoidRootPart.CFrame*CFrame.new(((0*55)-0),_G.__GetFarmY(((30*45)-1320)),(0x2CFD-0x2CE4)))wait(0.5)_tp(_r1x.HumanoidRootPart.CFrame*CFrame.new((0xA7CB-0xA7B2),_G.__GetFarmY(((30*45)-1320)),((0*32)-0)))wait(0.5)_tp(_r1x.HumanoidRootPart.CFrame*CFrame.new(-((25*48)-1175),_G.__GetFarmY(((30*27)-780)),(11881-11881)))wait(0.5)_tp(_r1x.HumanoidRootPart.CFrame*CFrame.new(((0*41)-0),_G.__GetFarmY((0x9EF9-0x9EDB)),(0x6444-0x642B)))wait(0.5)_tp(_r1x.HumanoidRootPart.CFrame*CFrame.new(-(0x103-0xEA),_G.__GetFarmY((0xE83B-0xE81D)),(25413-25413)))
		end 
	end 
end 
end _r1o.Kill2=
function(_r20,_r21)
	if _r20 and _r21 and shouldTween then
		 
		if not _r20:GetAttribute(("Locked"))then
			 _r20:SetAttribute(("Locked"),_r20.HumanoidRootPart.CFrame)
		end PosMon=_r20:GetAttribute(("Locked")).Position BringEnemy()EquipWeapon(_G.SelectWeapon)
		local _r22=game.Players.LocalPlayer.Character:FindFirstChildOfClass(("Tool"))
		local _r23=_r22 and _r22:FindFirstChild(("ToolTip"))and _r22.ToolTip 
		if(_r23 or("\194\143"))==("Blox Fruit")then
			 _tp(_r20.HumanoidRootPart.CFrame*CFrame.new((27404-27404),_G.__GetFarmY(((30*72)-2130)),((0*79)-0))*CFrame.Angles((35083-35083),math.rad((0x8F8B-0x8F31)),((0*89)-0)))
		else _tp(_r20.HumanoidRootPart.CFrame*CFrame.new((0x7516-0x7516),_G.__GetFarmY((11544-11534)),(47856-47848))*CFrame.Angles(((0*32)-0),math.rad((0x1CD1-0x1C1D)),(0x5F77-0x5F77)))
	end 
	if RandomCFrame then
		 wait(0.1)_tp(_r20.HumanoidRootPart.CFrame*CFrame.new((5361-5361),_G.__GetFarmY((0xD229-0xD20B)),(0x31C2-0x31A9)))wait(0.1)_tp(_r20.HumanoidRootPart.CFrame*CFrame.new((59696-59671),_G.__GetFarmY((0x7C4F-0x7C31)),((0*49)-0)))wait(0.1)_tp(_r20.HumanoidRootPart.CFrame*CFrame.new(-(0xFEA6-0xFE8D),_G.__GetFarmY((27928-27898)),((0*56)-0)))wait(0.1)_tp(_r20.HumanoidRootPart.CFrame*CFrame.new((23997-23997),_G.__GetFarmY(((30*77)-2280)),((25*94)-2325)))wait(0.1)_tp(_r20.HumanoidRootPart.CFrame*CFrame.new(-(0x8A29-0x8A10),_G.__GetFarmY(((30*84)-2490)),(25501-25501)))
	end 
end 
end do
	 _r1o.KillSea=
	function(_r24,_r25)
		if _r24 and _r25 then
			 
			if not _r24:GetAttribute(("Locked"))then
				 _r24:SetAttribute(("Locked"),_r24.HumanoidRootPart.CFrame)
			end PosMon=_r24:GetAttribute(("Locked")).Position BringEnemy()EquipWeapon(_G.SelectWeapon)
			local _r26=game.Players.LocalPlayer.Character:FindFirstChildOfClass(("Tool"))
			if(_r26 and _r26:FindFirstChild(("ToolTip"))and _r26.ToolTip or("\194\143"))==("Blox Fruit")then
				 _tp(_r24.HumanoidRootPart.CFrame*CFrame.new(((0*21)-0),_G.__GetFarmY(((30*96)-2850)),((0*88)-0))*CFrame.Angles((31915-31915),math.rad(((90*53)-4680)),(28008-28008)))
			else notween(_r24.HumanoidRootPart.CFrame*CFrame.new(((0*85)-0),_G.__GetFarmY(((50*48)-2350)),(23121-23113)))wait(0.85)notween(_r24.HumanoidRootPart.CFrame*CFrame.new((0x844-0x844),(28366-27966),((0*70)-0)))wait(((1*94)-93))
		end 
	end 
end 
end do
	 _r1o.Sword=
	function(_r27,_r28)
		if _r27 then
			 
			if _r28 then
				 
				if not _r27:GetAttribute(("Locked"))then
					 _r27:SetAttribute(("Locked"),_r27.HumanoidRootPart.CFrame)
				end PosMon=_r27:GetAttribute(("Locked")).Position BringEnemy()weaponSc(("Sword"))_tp(_r27.HumanoidRootPart.CFrame*CFrame.new((4476-4476),_G.__GetFarmY((0xDFA0-0xDF82)),(47504-47504)))
				if RandomCFrame then
					 wait(0.1)_tp(_r27.HumanoidRootPart.CFrame*CFrame.new((0x113-0x113),_G.__GetFarmY((20602-20572)),(28481-28456)))wait(0.1)_tp(_r27.HumanoidRootPart.CFrame*CFrame.new((12912-12887),_G.__GetFarmY((0x2EB3-0x2E95)),(11675-11675)))wait(0.1)_tp(_r27.HumanoidRootPart.CFrame*CFrame.new(-(0x3A58-0x3A3F),_G.__GetFarmY((11497-11467)),((0*62)-0)))wait(0.1)_tp(_r27.HumanoidRootPart.CFrame*CFrame.new((0x5FA1-0x5FA1),_G.__GetFarmY((443-413)),(42212-42187)))wait(0.1)_tp(_r27.HumanoidRootPart.CFrame*CFrame.new(-((25*82)-2025),_G.__GetFarmY((0xAEE1-0xAEC3)),((0*92)-0)))
				end 
			end 
		end 
	end 
end _r1o.Mas=
function(_r29,_r2a)
	if _r29 and _r2a then
		 
		if not _r29:GetAttribute(("Locked"))then
			 _r29:SetAttribute(("Locked"),_r29.HumanoidRootPart.CFrame)
		end PosMon=_r29:GetAttribute(("Locked")).Position BringEnemy()
		if _r29.Humanoid.Health<=HealthM then
			 _tp(_r29.HumanoidRootPart.CFrame*CFrame.new((41123-41123),_G.__GetFarmY((2005-1985)),(15077-15077)))
			local _r2b=_G.SelectedMasterySkills 
			if type(_r2b)~=("table")then
				 _r2b={("Z"),("X"),("C"),("V"),("F")}
			end 
			for _r2c,_r2d in pairs(_r2b)do
				 
				if type(_r2c)==("number")then
					 Useskills(("Blox Fruit"),_r2d)
				elseif type(_r2c)==("string")and _r2d==true then
					 Useskills(("Blox Fruit"),_r2c)
				end 
			end 
		else weaponSc(("Melee"))_tp(_r29.HumanoidRootPart.CFrame*CFrame.new((12138-12138),_G.__GetFarmY(((30*19)-540)),(0x49B-0x49B)))
	end 
end 
end do
	 _r1o.Masgun=
	function(_r2e,_r2f)
		if _r2e and _r2f then
			 
			if not _r2e:GetAttribute(("Locked"))then
				 _r2e:SetAttribute(("Locked"),_r2e.HumanoidRootPart.CFrame)
			end PosMon=_r2e:GetAttribute(("Locked")).Position BringEnemy()
			if _r2e.Humanoid.Health<=HealthM then
				 _tp(_r2e.HumanoidRootPart.CFrame*CFrame.new((51557-51557),_G.__GetFarmY((0x350E-0x34EB)),((8*33)-256)))
				local _r2g=_G.SelectedMasterySkills 
				if type(_r2g)~=("table")then
					 _r2g={("Z"),("X"),("C"),("V"),("F")}
				end 
				for _r2h,_r2i in pairs(_r2g)do
					 
					if type(_r2h)==("number")then
						 Useskills(("Gun"),_r2i)
					elseif type(_r2h)==("string")and _r2i==true then
						 Useskills(("Gun"),_r2h)
					end 
				end 
			else weaponSc(("Melee"))_tp(_r2e.HumanoidRootPart.CFrame*CFrame.new(((0*13)-0),_G.__GetFarmY((59219-59189)),((0*23)-0)))
		end 
	end 
end 
end statsSetings=
function(_r2j,_r2k)
	if _r2j==("Melee")then
		 
		if plr.Data.Points.Value~=(28180-28180)then
			 replicated.Remotes.CommF_:InvokeServer(("AddPoint"),("Melee"),_r2k)
		end 
	elseif _r2j==("Defense")then
		 
		if plr.Data.Points.Value~=((0*34)-0)then
			 replicated.Remotes.CommF_:InvokeServer(("AddPoint"),("Defense"),_r2k)
		end 
	elseif _r2j==("Sword")then
		 
		if plr.Data.Points.Value~=((0*21)-0)then
			 replicated.Remotes.CommF_:InvokeServer(("AddPoint"),("Sword"),_r2k)
		end 
	elseif _r2j==("Gun")then
		 
		if plr.Data.Points.Value~=(13017-13017)then
			 replicated.Remotes.CommF_:InvokeServer(("AddPoint"),("Gun"),_r2k)
		end 
	elseif _r2j==("Devil")and plr.Data.Points.Value~=(50592-50592)then
		 replicated.Remotes.CommF_:InvokeServer(("AddPoint"),("Demon Fruit"),_r2k)
	end 
end BringEnemy=
function(_r2l)
	if not _B then
		 
		return 
	end 
	if not _r2l then
		 
		local _r2m=plr.Character and plr.Character:FindFirstChild(("HumanoidRootPart"))
		if not _r2m then
			 
			return 
		end 
		local _r2n=math.huge 
		for _r2o,_r2p in ipairs(workspace.Enemies:GetChildren())do
			 
			local _r2q=_r2p:FindFirstChildOfClass(("Humanoid"))
			local _r2r=_r2p:FindFirstChild(("HumanoidRootPart"))
			if _r2q and _r2r and _r2q.Health>((0*12)-0)then
				 
				local _r2s=(_r2r.Position-_r2m.Position).Magnitude 
				if _r2s<_r2n then
					 _r2n=_r2s _r2l=_r2p 
				end 
			end 
		end 
		if not _r2l then
			 
			return 
		end 
	end 
	local _r2t=false 
	local 
	function _r2u(_r2v)
		local _r2w=_r2v:FindFirstChildOfClass(("Humanoid"))
		local _r2x=_r2v:FindFirstChild(("HumanoidRootPart"))
		return _r2w and _r2x and _r2w.Health>((0*53)-0),_r2x,_r2w 
	end 
	local 
	function _r2y(_r2z)
		if isnetworkowner then
			 
			return isnetworkowner(_r2z)
		end 
		return _r2z.ReceiveAge==((0*8)-0)and not _r2z.Anchored and _r2z.Velocity.Magnitude>(8757-8757)
	end pcall(
	function()
		if sethiddenproperty then
			 sethiddenproperty(plr,("SimulationRadius"),math.huge)
		end 
		local _r30=_r2l.HumanoidRootPart.Position 
		for _r31,_r32 in ipairs(workspace.Enemies:GetChildren())do
			 
			if _r32~=_r2l then
				 
				local _r33,_r34,_r35=_r2u(_r32)
				if _r33 and _r32.Name==_r2l.Name then
					 
					local _r36=(_r34.Position-_r30).Magnitude 
					if _r36<=((3000*51)-150000)then
						 
						if not _r34:FindFirstChild(("BodyVelocity"))then
							 
							local _r37=Instance.new(("BodyVelocity"))_r37.Name=("BodyVelocity")_r37.MaxForce=Vector3.new(1e9,1e9,1e9)_r37.Velocity=Vector3.zero _r37.Parent=_r34 
						end 
						if _r36<=((10*68)-670)then
							 _r2t=true 
						end 
						if not _r2t and _r2y(_r34)then
							 _r34.CFrame=CFrame.new(_r30)
						end _r34.CanCollide=false _r35.WalkSpeed=(0xBEB0-0xBEB0)_r35.JumpPower=(43139-43139)
					end 
				end 
			end 
		end 
		if _r2l and _r2l:FindFirstChild(("HumanoidRootPart"))then
			 _r2l.HumanoidRootPart.CanCollide=false _r2l.Humanoid.WalkSpeed=((0*51)-0)_r2l.Humanoid.JumpPower=((0*87)-0)
		end 
	end)
end do
	 
	local 
	function _r38(_r39,_r3a)
		local _r3b=game.Players.LocalPlayer 
		local _r3c 
		for _r3d,_r3e in pairs(_r3b.Character:GetChildren())do
			 
			if _r3e:IsA(("Tool"))and _r3e.ToolTip==_r39 then
				 _r3c=_r3e.Name break 
			end 
		end 
		if not _r3c then
			 
			for _r3f,_r3g in pairs(_r3b.Backpack:GetChildren())do
				 
				if _r3g:IsA(("Tool"))then
					 
					if _r3g.ToolTip==_r39 then
						 _r3c=_r3g.Name break 
					end 
				end 
			end 
		end 
		if _r3c then
			 
			if _r3b.PlayerGui:FindFirstChild(("Main"))then
				 
				if _r3b.PlayerGui.Main:FindFirstChild(("Skills"))then
					 
					local _r3h=_r3b.PlayerGui.Main.Skills:FindFirstChild(_r3c)
					if _r3h then
						 
						local _r3i=_r3h:FindFirstChild(_r3a)
						if not _r3i then
							 
							return false 
						end 
						local _r3j=_r3i:FindFirstChild(("Title"))
						if _r3j and _r3j:IsA(("TextLabel"))and _r3j.TextColor3.R<0.5 then
							 
							return false 
						end 
						local _r3k=_r3i:FindFirstChild(("Cooldown"))
						if _r3k and(_r3k.Size.X.Scale>(22171-22171)or _r3k.AbsoluteSize.X>(21251-21251))then
							 
							return false 
						end 
						return true 
					end 
				end 
			end 
		end 
		return true 
	end Useskills=
	function(_r3l,_r3m)
		if _r3l==("Melee")then
			 weaponSc(("Melee"))
			if not _r38(_r3l,_r3m)then
				 
				return 
			end 
			if _r3m==("Z")then
				 VirtualInputService:SendKeyEvent(true,("Z"),false,game)VirtualInputService:SendKeyEvent(false,("Z"),false,game)
			elseif _r3m==("X")then
				 VirtualInputService:SendKeyEvent(true,("X"),false,game)VirtualInputService:SendKeyEvent(false,("X"),false,game)
			elseif _r3m==("C")then
				 VirtualInputService:SendKeyEvent(true,("C"),false,game)VirtualInputService:SendKeyEvent(false,("C"),false,game)
			elseif _r3m==("V")then
				 VirtualInputService:SendKeyEvent(true,("V"),false,game)VirtualInputService:SendKeyEvent(false,("V"),false,game)
			elseif _r3m==("F")then
				 VirtualInputService:SendKeyEvent(true,("F"),false,game)VirtualInputService:SendKeyEvent(false,("F"),false,game)
			elseif _r3m==("Y")then
				 VirtualInputService:SendKeyEvent(true,("Y"),false,game)VirtualInputService:SendKeyEvent(false,("Y"),false,game)
			end 
		elseif _r3l==("Sword")then
			 weaponSc(("Sword"))
			if not _r38(_r3l,_r3m)then
				 
				return 
			end 
			if _r3m==("Z")then
				 VirtualInputService:SendKeyEvent(true,("Z"),false,game)VirtualInputService:SendKeyEvent(false,("Z"),false,game)
			elseif _r3m==("X")then
				 VirtualInputService:SendKeyEvent(true,("X"),false,game)VirtualInputService:SendKeyEvent(false,("X"),false,game)
			elseif _r3m==("C")then
				 VirtualInputService:SendKeyEvent(true,("C"),false,game)VirtualInputService:SendKeyEvent(false,("C"),false,game)
			elseif _r3m==("V")then
				 VirtualInputService:SendKeyEvent(true,("V"),false,game)VirtualInputService:SendKeyEvent(false,("V"),false,game)
			elseif _r3m==("F")then
				 VirtualInputService:SendKeyEvent(true,("F"),false,game)VirtualInputService:SendKeyEvent(false,("F"),false,game)
			elseif _r3m==("Y")then
				 VirtualInputService:SendKeyEvent(true,("Y"),false,game)VirtualInputService:SendKeyEvent(false,("Y"),false,game)
			end 
		elseif _r3l==("Blox Fruit")then
			 weaponSc(("Blox Fruit"))
			if not _r38(_r3l,_r3m)then
				 
				return 
			end 
			if _r3m==("Z")then
				 VirtualInputService:SendKeyEvent(true,("Z"),false,game)VirtualInputService:SendKeyEvent(false,("Z"),false,game)
			elseif _r3m==("X")then
				 VirtualInputService:SendKeyEvent(true,("X"),false,game)VirtualInputService:SendKeyEvent(false,("X"),false,game)
			elseif _r3m==("C")then
				 VirtualInputService:SendKeyEvent(true,("C"),false,game)VirtualInputService:SendKeyEvent(false,("C"),false,game)
			elseif _r3m==("V")then
				 VirtualInputService:SendKeyEvent(true,("V"),false,game)VirtualInputService:SendKeyEvent(false,("V"),false,game)
			elseif _r3m==("F")then
				 VirtualInputService:SendKeyEvent(true,("F"),false,game)VirtualInputService:SendKeyEvent(false,("F"),false,game)
			elseif _r3m==("Y")then
				 VirtualInputService:SendKeyEvent(true,("Y"),false,game)VirtualInputService:SendKeyEvent(false,("Y"),false,game)
			end 
		elseif _r3l==("Gun")then
			 weaponSc(("Gun"))
			if not _r38(_r3l,_r3m)then
				 
				return 
			end 
			if _r3m==("Z")then
				 VirtualInputService:SendKeyEvent(true,("Z"),false,game)VirtualInputService:SendKeyEvent(false,("Z"),false,game)
			elseif _r3m==("X")then
				 VirtualInputService:SendKeyEvent(true,("X"),false,game)VirtualInputService:SendKeyEvent(false,("X"),false,game)
			elseif _r3m==("C")then
				 VirtualInputService:SendKeyEvent(true,("C"),false,game)VirtualInputService:SendKeyEvent(false,("C"),false,game)
			elseif _r3m==("V")then
				 VirtualInputService:SendKeyEvent(true,("V"),false,game)VirtualInputService:SendKeyEvent(false,("V"),false,game)
			elseif _r3m==("F")then
				 VirtualInputService:SendKeyEvent(true,("F"),false,game)VirtualInputService:SendKeyEvent(false,("F"),false,game)
			elseif _r3m==("Y")then
				 VirtualInputService:SendKeyEvent(true,("Y"),false,game)VirtualInputService:SendKeyEvent(false,("Y"),false,game)
			end 
		end 
		if _r3l==("nil")and _r3m==("Y")then
			 VirtualInputService:SendKeyEvent(true,("Y"),false,game)VirtualInputService:SendKeyEvent(false,("Y"),false,game)
		end 
	end 
end do
	 
	local _r3n=getrawmetatable(game)
	local _r3o=_r3n.__namecall setreadonly(_r3n,false)_r3n.__namecall=newcclosure(
	function(...)
		local _r3p=getnamecallmethod()
		local _r3q={...}
		if tostring(_r3p)==("FireServer")and tostring(_r3q[((1*9)-8)])==("RemoteEvent")and tostring(_r3q[(36587-36585)])~=("true")and tostring(_r3q[((2*61)-120)])~=("false")then
			 
			if _G.FarmMastery_G and not SoulGuitar or _G.FarmMastery_Dev or _G.FarmBlazeEM or _G.Prehis_Skills or _G.SeaBeast1 or _G.FishBoat or _G.PGB or _G.Leviathan1 or _G.Complete_Trials or _G.AimMethod and ABmethod==("Aim Player")or _G.AimMethod and ABmethod==("Nearest Aim")then
				 _r3q[(44657-44655)]=MousePos 
				return _r3o(unpack(_r3q))
			end 
		end 
		return _r3o(...)
	end)
end GetConnectionEnemies=
function(_r3r)
	for _r3s,_r3t in pairs(replicated:GetChildren())do
		 
		if _r3t:IsA(("Model"))then
			 
			if(typeof(_r3r)==("table")and table.find(_r3r,_r3t.Name)or _r3t.Name==_r3r)and _r3t:FindFirstChild(("Humanoid"))and _r3t.Humanoid.Health>(0xC043-0xC043)then
				 
				return _r3t 
			end 
		end 
	end 
	for _r3u,_r3v in pairs(game.Workspace.Enemies:GetChildren())do
		 
		if _r3v:IsA(("Model"))then
			 
			if(typeof(_r3r)==("table")and table.find(_r3r,_r3v.Name)or _r3v.Name==_r3r)and _r3v:FindFirstChild(("Humanoid"))and _r3v.Humanoid.Health>(23378-23378)then
				 
				return _r3v 
			end 
		end 
	end 
end LowCpu=
function()
	local _r3w=game.Workspace.Terrain _r3w.WaterWaveSize=(6530-6530)_r3w.WaterWaveSpeed=((0*21)-0)_r3w.WaterReflectance=((0*13)-0)_r3w.WaterTransparency=(0x8C93-0x8C93)game.Lighting.GlobalShadows=false game.Lighting.FogEnd=9e9 game.Lighting.Brightness=(0x3C7E-0x3C7E)settings().Rendering.QualityLevel=("Level01")
	for _r3x,_r3y in pairs(game:GetDescendants())do
		 
		if not(_r3y:IsA(("Part"))or _r3y:IsA(("Union"))or _r3y:IsA(("CornerWedgePart")))then
			 
			if not _r3y:IsA(("TrussPart"))then
				 
				if not _r3y:IsA(("Decal"))then
					 
					if not _r3y:IsA(("Texture"))then
						 
						if _r3y:IsA(("ParticleEmitter"))or _r3y:IsA(("Trail"))then
							 _r3y.Lifetime=NumberRange.new((5492-5492))
						elseif _r3y:IsA(("Explosion"))then
							 _r3y.BlastPressure=(0x41E-0x41D)_r3y.BlastRadius=(57634-57633)
						elseif _r3y:IsA(("Fire"))or _r3y:IsA(("SpotLight"))or _r3y:IsA(("Smoke"))or _r3y:IsA(("Sparkles"))then
							 _r3y.Enabled=false 
						elseif _r3y:IsA(("MeshPart"))then
							 _r3y.Material=("Plastic")_r3y.Reflectance=((0*48)-0)_r3y.TextureID=(0x24E5EC6C9B6FB1-0x5AB5)
						end continue 
					end 
				end _r3y.Transparency=(21856-21855)continue 
			end 
		end _r3y.Material=("Plastic")_r3y.Reflectance=((0*72)-0)
	end 
	for _r3z,_r40 in pairs(game.Lighting:GetChildren())do
		 
		if _r40:IsA(("BlurEffect"))or _r40:IsA(("SunRaysEffect"))or _r40:IsA(("ColorCorrectionEffect"))or _r40:IsA(("BloomEffect"))or _r40:IsA(("DepthOfFieldEffect"))then
			 _r40.Enabled=false 
		end 
	end 
end CheckF=
function()
	if not(GetBP(("Dragon-Dragon"))or GetBP(("Gas-Gas")))then
		 
		if not(GetBP(("Yeti-Yeti"))or GetBP(("Kitsune-Kitsune"))or not not GetBP(("T-Rex-T-Rex")))then
			 
			return 
		end 
	end 
	return true 
end CheckBoat=
function()
	for _r41,_r42 in ipairs(workspace.Boats:GetChildren())do
		 
		local _r43=_r42:FindFirstChild(("Owner"))
		if _r43 and tostring(_r43.Value)==plr.Name then
			 
			return _r42 
		end 
	end 
	return false 
end CheckEnemiesBoat=
function()
	for _r44,_r45 in pairs(workspace.Enemies:GetChildren())do
		 
		if _r45.Name==("FishBoat")then
			 
			if _r45:FindFirstChild(("Health")).Value>((0*94)-0)then
				 
				return true 
			end 
		end 
	end 
	return false 
end CheckPirateGrandBrigade=
function()
	for _r46,_r47 in pairs(workspace.Enemies:GetChildren())do
		 
		if(_r47.Name==("PirateGrandBrigade")or _r47.Name==("PirateBrigade"))and _r47:FindFirstChild(("Health")).Value>(39105-39105)then
			 
			return true 
		end 
	end 
	return false 
end CheckShark=
function()
	for _r48,_r49 in pairs(workspace.Enemies:GetChildren())do
		 
		if _r49.Name==("Shark")and _r1o.Alive(_r49)then
			 
			return true 
		end 
	end 
	return false 
end do
	 CheckTerrorShark=
	function()
		for _r4a,_r4b in pairs(workspace.Enemies:GetChildren())do
			 
			if _r4b.Name==("Terrorshark")and _r1o.Alive(_r4b)then
				 
				return true 
			end 
		end 
		return false 
	end 
end do
	 CheckPiranha=
	function()
		for _r4c,_r4d in pairs(workspace.Enemies:GetChildren())do
			 
			if _r4d.Name==("Piranha")then
				 
				if _r1o.Alive(_r4d)then
					 
					return true 
				end 
			end 
		end 
		return false 
	end 
end CheckFishCrew=
function()
	for _r4e,_r4f in pairs(workspace.Enemies:GetChildren())do
		 
		if _r4f.Name~=("Fish Crew Member")then
			 
			if _r4f.Name~=("Haunted Crew Member")then
				 continue 
			end 
		end 
		if _r1o.Alive(_r4f)then
			 
			return true 
		end 
	end 
	return false 
end do
	 CheckHauntedCrew=
	function()
		for _r4g,_r4h in pairs(workspace.Enemies:GetChildren())do
			 
			if _r4h.Name==("Haunted Crew Member")and _r1o.Alive(_r4h)then
				 
				return true 
			end 
		end 
		return false 
	end 
end do
	 CheckSeaBeast=
	function()
		if workspace.SeaBeasts:FindFirstChild(("SeaBeast1"))then
			 
			return true 
		end 
		return false 
	end 
end do
	 CheckLeviathan=
	function()
		if workspace.SeaBeasts:FindFirstChild(("Leviathan"))then
			 
			return true 
		end 
		return false 
	end 
end do
	 UpdStFruit=
	function()
		for _r4i,_r4j in pairs(plr.Backpack:GetChildren())do
			 StoreFruit=_r4j:FindFirstChild(("EatRemote"),true)
			if StoreFruit then
				 replicated.Remotes.CommF_:InvokeServer(("StoreFruit"),StoreFruit.Parent:GetAttribute(("OriginalName")),plr.Backpack:FindFirstChild(_r4j.Name))
			end 
		end 
	end 
end collectFruits=
function(_r4k)
	if _r4k then
		 
		local _r4l=plr.Character 
		for _r4m,_r4n in pairs(workspace:GetChildren())do
			 
			if string.find(_r4n.Name,("Fruit"))then
				 _r4n.Handle.CFrame=_r4l.HumanoidRootPart.CFrame 
			end 
		end 
	end 
end Getmoon=
function()
	if World1 then
		 
		return Lighting.FantasySky.MoonTextureId 
	end 
	if World2 then
		 
		return Lighting.FantasySky.MoonTextureId 
	end 
	if World3 then
		 
		return Lighting.Sky.MoonTextureId 
	end 
end DropFruits=
function()
	for _r4o,_r4p in pairs(plr.Backpack:GetChildren())do
		 
		if string.find(_r4p.Name,("Fruit"))then
			 EquipWeapon(_r4p.Name)wait(0.1)
			if plr.PlayerGui.Main.Dialogue.Visible==true then
				 plr.PlayerGui.Main.Dialogue.Visible=false 
			end EquipWeapon(_r4p.Name)plr.Character:FindFirstChild(_r4p.Name).EatRemote:InvokeServer(("Drop"))
		end 
	end 
	for _r4q,_r4r in pairs(plr.Character:GetChildren())do
		 
		if string.find(_r4r.Name,("Fruit"))then
			 EquipWeapon(_r4r.Name)wait(0.1)
			if plr.PlayerGui.Main.Dialogue.Visible==true then
				 plr.PlayerGui.Main.Dialogue.Visible=false 
			end EquipWeapon(_r4r.Name)plr.Character:FindFirstChild(_r4r.Name).EatRemote:InvokeServer(("Drop"))
		end 
	end 
end do
	 GetBP=
	function(_r4s)
		return plr.Backpack:FindFirstChild(_r4s)or plr.Character:FindFirstChild(_r4s)
	end 
end do
	 GetIn=
	function(_r4t)
		for _r4u,_r4v in pairs(replicated.Remotes.CommF_:InvokeServer(("getInventory")))do
			 
			if type(_r4v)==("table")then
				 
				if _r4v.Name==_r4t then
					 
					return true 
				end 
				if plr.Character:FindFirstChild(_r4t)then
					 
					return true 
				end 
				if plr.Backpack:FindFirstChild(_r4t)then
					 
					return true 
				end 
			end 
		end 
		return false 
	end 
end GetM=
function(_r4w)
	for _r4x,_r4y in pairs(replicated.Remotes.CommF_:InvokeServer(("getInventory")))do
		 
		if type(_r4y)==("table")and _r4y.Type==("Material")and _r4y.Name==_r4w then
			 
			return _r4y.Count 
		end 
	end 
	return(44846-44846)
end GetWP=
function(_r4z)
	local _r50=replicated.Remotes.CommF_:InvokeServer(("getInventory"))
	if type(_r50)~=("table")then
		 
		return false 
	end 
	for _r51,_r52 in pairs(_r50)do
		 
		if type(_r52)==("table")and _r52.Type==("Sword")then
			 
			if _r52.Name==_r4z then
				 
				return true 
			end 
			if plr.Character then
				 
				if plr.Character:FindFirstChild(_r4z)then
					 
					return true 
				end 
			end 
			if not plr.Backpack then
				 continue 
			end 
			if plr.Backpack:FindFirstChild(_r4z)then
				 
				return true 
			end 
		end 
	end 
	return false 
end getInfinity_Ability=
function(_r53,_r54)
	if not Root then
		 
		return 
	end 
	if _r53==("Soru")and _r54 then
		 
		for _r55,_r56 in pairs(getgc())do
			 
			if plr.Character.Soru then
				 
				if typeof(_r56)==("function")and getfenv(_r56).script==plr.Character.Soru then
					 
					for _r57,_r58 in pairs(getupvalues(_r56))do
						 
						if typeof(_r58)==("table")then
							 
							repeat wait(Sec)_r58.LastUse=((0*34)-0)
							until plr.Character.Humanoid.Health<=(0xE17-0xE17)
						end 
					end 
				end 
			end 
		end 
	elseif _r53==("Energy")and _r54 then
		 _rf(plr.Character.Energy.Changed,
		function()
			if _r54 then
				 plr.Character.Energy.Value=Energy 
			end 
		end)
	elseif _r53==("Observation")and _r54 then
		 plr.VisionRadius.Value=math.huge 
	end 
end Hop=
function()pcall(
	function()
		for _r59=math.random((51916-51915),math.random((62543-62503),((75*94)-6975))),((100*63)-6200)do
			 
			for _r5a,_r5b in pairs(replicated.__ServerBrowser:InvokeServer(_r59))do
				 
				if tonumber(_r5b.Count)<(3015-3003)then
					 TeleportService:TeleportToPlaceInstance(game.PlaceId,_r5a)
				end 
			end 
		end 
	end)
end 
local _r5c=Instance.new(("Part"),workspace)_r5c.Size=Vector3.new(((1*78)-77),(0x9C3B-0x9C3A),((1*82)-81))_r5c.Name=("Rip_Indra")_r5c.Anchored=true _r5c.CanCollide=false _r5c.CanTouch=false _r5c.Transparency=((1*92)-91)do
	 
	local _r5d=workspace:FindFirstChild(_r5c.Name)
	if _r5d and _r5d~=_r5c then
		 _r5d:Destroy()
	end 
end do
	 _rc(
	function()
		while task.wait()do
			 
			if _r5c and _r5c.Parent==workspace then
				 
				if shouldTween then
					 getgenv().OnFarm=true 
				else getgenv().OnFarm=false 
			end 
		else getgenv().OnFarm=false 
	end 
end 
end)
end do
	 _rc(
	function()
		local _r5e=game.Players.LocalPlayer 
		while true do
			 task.wait()
			if not _r5e.Character then
				 continue 
			end 
			if _r5e.Character.PrimaryPart then
				 break 
			end 
		end _r5c.CFrame=_r5e.Character.PrimaryPart.CFrame 
		while task.wait()do
			 pcall(
			function()
				if getgenv().OnFarm and shouldTween then
					 
					if not _G.WasOnFarm then
						 _G.WasOnFarm=true 
					end 
					if _r5c and _r5c.Parent==workspace then
						 
						local _r5f=_r5e.Character and _r5e.Character.PrimaryPart 
						if _r5f and(_r5f.Position-_r5c.Position).Magnitude<=(0xD67A-0xD5B2)then
							 _r5f.CFrame=CFrame.new(_r5c.Position)
						else _r5c.CFrame=_r5f.CFrame 
					end 
				end 
				local _r5g=_r5e.Character 
				if _r5g then
					 
					for _r5h,_r5i in pairs(_r5g:GetChildren())do
						 
						if _r5i:IsA(("BasePart"))then
							 _r5i.CanCollide=false 
						end 
					end 
				end 
			elseif _G.WasOnFarm then
				 _G.WasOnFarm=false 
				local _r5j=_r5e.Character 
				if _r5j then
					 
					for _r5k,_r5l in pairs(_r5j:GetChildren())do
						 
						if _r5l:IsA(("BasePart"))then
							 
							local _r5m=_r9[_r5l]
							if _r5m then
								 _r5l.CanCollide=_r5m.CanCollide 
							end 
						end 
					end 
				end 
			end 
		end)
	end 
end)
end 
local _r5n=game:GetService(("ReplicatedStorage"))game:GetService(("TweenService"))game:GetService(("RunService"))do
	 
	local _r5o=game:GetService(("Players")).LocalPlayer sea1=game.PlaceId==(0xA426158A-0xAAED)or game.PlaceId==(85211729224675-55960)sea2=game.PlaceId==(4442286569-14386)or game.PlaceId==((79091703265657*69)-5378235822064676)sea3=game.PlaceId==(0x1BC0591AF-0x629C)or game.PlaceId==(0x5B0E61F5267D-0xAEC)
	local _r5p={[("Tween Speed")]=((200*21)-4000),[("Bypass Teleport")]=false,[("Up Y")]=false,[("Up Y When Low Health")]=false,[("Same Y")]=false}
	local _r5q=CFrame.new(10641.0918,-1953.92981,9825.07031,-0.652825892,-9.2805891e-08,-0.757508039,-2.73638356e-08,(0xA33A-0xA339),-9.89323823e-08,0.757508039,-4.38572947e-08,-0.652825892)
	local _r5r=CFrame.new(-16271.126,25.5847301,1371.98755,0.999396622,-5.78875188e-08,-0.0347310975,5.52972779e-08,(61931-61930),-8.7544322e-08,0.034731105,8.28877091e-08,0.999396741)Convert_CFrame=
	function(_r5s)
		if not _r5s then
			 
			return 
		end 
		if typeof(_r5s)==("Vector3")then
			 
			return CFrame.new(_r5s)
		end 
		if typeof(_r5s)==("CFrame")then
			 
			return _r5s 
		end 
		if typeof(_r5s)==("Model")then
			 
			return _r5s:GetPivot()
		end 
		if _r5s.CFrame then
			 
			return _r5s.CFrame 
		end 
		return nil 
	end GetDistance=
	function(_r5t,_r5u,_r5v)
		if _r5t==nil then
			 
			return 9e9 
		end 
		local _r5w=_r5o.Character 
		if not _r5w then
			 
			return 9e9 
		end 
		local _r5x=_r5w:FindFirstChild(("Humanoid"))
		if not _r5x or _r5x.Health<=(26738-26738)then
			 
			return 9e9 
		end 
		if _r5u==nil then
			 _r5u=_r5w:FindFirstChild(("HumanoidRootPart"))
			if not _r5u then
				 
				return 9e9 
			end 
		end 
		local _r5y=Convert_CFrame(_r5t)
		local _r5z=Convert_CFrame(_r5u)
		if _r5v then
			 
			return(Vector3.new(_r5y.X,(0x556B-0x556B),_r5y.Z)-Vector3.new(_r5z.X,((0*33)-0),_r5z.Z)).Magnitude 
		end 
		return(_r5y.Position-_r5z.Position).Magnitude 
	end InArea=
	function(_r60)
		local _r61=workspace:FindFirstChild(("_WorldOrigin"))
		if not _r61 then
			 
			return{Name=("\194\143")}
		end 
		local _r62=Convert_CFrame(_r60)
		for _r63,_r64 in pairs(_r61.Locations:GetChildren())do
			 
			if _r64:FindFirstChild(("Mesh"))and(_r62.Position-_r64.Position).Magnitude<=_r64.Mesh.Scale.X then
				 
				return _r64 
			end 
		end 
		return{Name=("\194\143")}
	end GetSpawnPoint=
	function(_r65)
		local _r66=workspace:FindFirstChild(("_WorldOrigin"))and workspace._WorldOrigin:FindFirstChild(("PlayerSpawns"))and workspace._WorldOrigin.PlayerSpawns:FindFirstChild(("Pirates"))
		if not _r66 then
			 
			return 
		end 
		for _r67,_r68 in pairs(_r66:GetChildren())do
			 
			if _r68:FindFirstChild(("Part"))and(_r68.Part.Position-_r65.Position).Magnitude<=(0x56AD-0x4CE9)then
				 
				return _r68 
			end 
		end 
	end CheckLegendaryItems=
	function()
		local 
		function _r69(_r6a)
			for _r6b,_r6c in pairs(_r5o.Backpack:GetChildren())do
				 
				if _r6c:IsA(("Tool"))then
					 
					if _r6c.Name==_r6a then
						 
						return _r6c 
					end 
					if string.find(_r6c.Name,_r6a)then
						 
						return _r6c 
					end 
				end 
			end 
			for _r6d,_r6e in pairs(_r5o.Character:GetChildren())do
				 
				if _r6e:IsA(("Tool"))and(_r6e.Name==_r6a or string.find(_r6e.Name,_r6a))then
					 
					return _r6e 
				end 
			end 
		end 
		if _r69(("God's Chalice"))or _r69(("Fist of Darkness"))or _r69(("Sweet Chalice"))or _r69(("Hallow Essence"))or _r69(("Flower1"))then
			 
			return true 
		end 
		return false 
	end WaitForHumanoid=
	function()
		local _r6f=_r5o.Character 
		if not _r6f then
			 
			return nil 
		end 
		local _r6g=_r6f:FindFirstChild(("Humanoid"))
		if _r6g then
			 
			return _r6g 
		end 
		local _r6h=tick()+(11180-11175)
		local _r6i 
		while true do
			 
			if not(tick()<_r6h)then
				 
				return nil 
			end _r6i=_r6f:FindFirstChild(("Humanoid"))
			if _r6i then
				 break 
			end task.wait(0.1)
		end 
		return _r6i 
	end checkinventory=
	function(_r6j)
		if _r6j then
			 
			for _r6k,_r6l in pairs(_r5n.Remotes.CommF_:InvokeServer(("getInventory")))do
				 
				if _r6l.Name==_r6j then
					 
					return true 
				end 
			end 
		end 
		return false 
	end getdis=
	function(_r6m,_r6n)
		local _r6o=_r6n or _r5o.Character.HumanoidRootPart.CFrame 
		return(CFrame.new(_r6m.X,_r6o.Y,_r6m.Z).Position-CFrame.new(_r6o.X,_r6o.Y,_r6o.Z).Position).Magnitude 
	end CanBypassTeleport=
	function(_r6p)
		local _r6q=InArea(_r6p).Name 
		if _r6q==("\194\143")then
			 
			return false 
		end 
		if _r5p[("Bypass Teleport")]and not _r6q:find(("Dimension"))then
			 
			if not(_r6q:find(("Submerged"))or _r6q==("Sealed Cavern"))then
				 
				if not _r6q:lower():find(("under"))and not CheckLegendaryItems()then
					 
					if _r5o.Data and _r5o.Data.LastSpawnPoint and _r5o.Data.LastSpawnPoint.Value==("SubmergedIsland")then
						 
						return false 
					end 
					if GetDistance(_r6p.Position)<=(62555-59055)then
						 
						return false 
					end 
					return true 
				end 
			end 
		end 
		return false 
	end GetBypassCFrame=
	function(_r6r)
		local _r6s=math.huge 
		local _r6t 
		local _r6u=workspace._WorldOrigin.PlayerSpawns.Pirates:GetChildren()
		local _r6v=_r5o.Character and _r5o.Character:FindFirstChild(("HumanoidRootPart"))
		if not _r6v then
			 
			return nil 
		end 
		for _r6w,_r6x in pairs(_r6u)do
			 
			if _r6x:FindFirstChild(("Part"))and(_r6r.Position-_r6v.Position).Magnitude>=(0xDFB4-0xD3FC)and GetSpawnPoint(_r6x.Part)~=GetSpawnPoint(_r6v)and(_r6x.Part.Position-_r6v.Position).Magnitude<=(0x430D-0x1BFD)and(_r6x.Part.Position-_r6r.Position).Magnitude<=_r6s then
				 _r6s=(_r6x.Part.Position-_r6r.Position).Magnitude _r6t=_r6x 
			end 
		end 
		return _r6t 
	end BypassTP=
	function(_r6y)
		local _r6z=_r5o.Character 
		if not _r6z then
			 
			return 
		end 
		local _r70=WaitForHumanoid()
		if not _r70 or _r70.Health<=(7540-7540)then
			 
			return 
		end 
		if CanBypassTeleport(_r6y)and GetBypassCFrame(_r6y)then
			 
			local _r71=GetBypassCFrame(_r6y)
			if _r71 and _r71:FindFirstChild(("Part"))then
				 _r6z.LastSpawnPoint.Disabled=true _r5n.Remotes.CommF_:InvokeServer(("SetLastSpawnPoint"),_r71.Name)_r5n.Remotes.CommF_:InvokeServer(("SetSpawnPoint"))_r6z:PivotTo(_r71.Part.CFrame)_r70:ChangeState(((15*50)-735))
				while true do
					 task.wait()
					if not _r5o.Character then
						 continue 
					end 
					if WaitForHumanoid()and WaitForHumanoid().Health>(0x7462-0x7462)then
						 break 
					end 
				end 
			end 
		end 
	end totopofgreattree=
	function()
		if getdis(CFrame.new(28310.0234,14895.1123,109.456741))>(37880-36380)then
			 _r5n.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(28310.0234,14895.1123,109.456741))wait(0.3)
		end 
		local _r72=CFrame.new(28607.5352,14896.5449,106.011726)_tp(_r72)
		repeat wait()
		until getdis(_r72)<=(15818-15813)wait(0.5)
		for _r73=(49580-49579),((4*20)-76)do
			 _r5n.Remotes.CommF_:InvokeServer(("RaceV4Progress"),("TeleportBack"))
		end 
	end requestentrance=
	function(_r74)
		local _r75=_r74 
		if typeof(_r74)==("CFrame")then
			 _r75=_r74.Position 
		end 
		local _r76 
		if sea1 then
			 _r76={Sky3=Vector3.new(-(0xB8D6-0x9A00),((5547*57)-310632),-(45775-45395)),Sky3Exit=Vector3.new(-((4607*58)-262599),(0xD105-0xCD9B),-(62636-60969)),UnderWater=Vector3.new(((61163*77)-4648388),(0xD715-0xD70A),(0x9E34-0x9719)),[("Underwater City")]=Vector3.new(61165.19140625,0.18704631924629211,1897.379150390625),[("Pirate Village")]=Vector3.new(-1242.4625244140625,4.7870597839355469,3901.282958984375),UnderwaterExit=Vector3.new((58127-54077),-(25010-25009),-(63251-61437))}
		elseif sea2 then
			 _r76={[("Swan Mansion")]=Vector3.new(-((390*62)-23790),(0xFE57-0xFD0B),(24408-23735)),[("Swan Room")]=Vector3.new((44910-42625),((15*79)-1170),(24723-23818)),[("Cursed Ship")]=Vector3.new((37307-36384),((126*80)-9954),((32852*30)-952708)),[("Zombie Island")]=Vector3.new(-(54750-48241),((83*50)-4067),-(0x538-0x4B3))}
		else _r76={[("Hydra Island")]=Vector3.new(5657.88623046875,1013.0790405273438,-335.4996337890625),Mansion=Vector3.new(-((12462*51)-623100),(0xA413-0xA29C),-((7552*6)-37760)),Castle=Vector3.new(-(0xA5D8-0x922C),(54563-54248),-(0x7943-0x6CD8)),[("Temple of Time")]=Vector3.new((0xB030-0x41B2),(23948-9051),(0x975B-0x96F4)),[("Greate Tree")]=Vector3.new(3024.1709,2280.69434,-7325.12793)}
		if not checkinventory(("Valkyrie Helm"))then
			 
			return 
		end 
	end 
	local _r77 
	local _r78=math.huge 
	for _r79,_r7a in pairs(_r76)do
		 
		local _r7b=typeof(_r7a)==("Vector3")and(_r7a-_r75).Magnitude or(_r7a.Position-_r75).Magnitude 
		if _r7b<_r78 then
			 _r78=_r7b _r77=_r7a 
		end 
	end 
	if _r77 and _r78 and _r78<getdis(_r74)then
		 pcall(
		function()
			if _G.TweenCache then
				 _G.TweenCache:Cancel()
			end 
		end)
		local _r7c=not(typeof(_r77)==("Vector3")and _r77.X==3024.1709 and _r77.Y==2280.69434 and _r77.Z==-7325.12793)
		if not _r7c then
			 _r7c=not(_r5n.Remotes.CommF_:InvokeServer(("RaceV4Progress"),("Check"))>=((2*64)-126))
		end 
		if _r7c then
			 
			if _r78<getdis(_r74)then
				 _r5n.Remotes.CommF_:InvokeServer(("requestEntrance"),typeof(_r77)==("Vector3")and _r77 or _r77.Position)wait((0x9C31-0x9C30))
			end 
		else totopofgreattree()wait((0xE969-0xE968))
	end 
end 
end _tp=
function(_r7d)
	if not shouldTween then
		 
		local _r7e=tick()
		repeat task.wait()
		until shouldTween or tick()-_r7e>0.5 
		if not shouldTween then
			 
			return 
		end 
	end 
	local _r7f 
	if typeof(_r7d)==("Vector3")then
		 _r7f=CFrame.new(_r7d)
	elseif typeof(_r7d)==("CFrame")then
		 _r7f=_r7d 
	else _r7f=_r7d and _r7d.CFrame 
end 
if not _r7f then
	 
	return 
end 
if not plr.Character or not plr.Character:FindFirstChild(("HumanoidRootPart"))then
	 
	return 
end 
local _r7g=plr.Character.HumanoidRootPart getgenv().OnFarm=false pcall(
function()
	if CanBypassTeleport(_r7f)then
		 BypassTP(_r7f)task.wait(0.5)
	end 
end)pcall(
function()requestentrance(_r7d)
end)
if sea3 then
	 
	if getdis(_r7f.Position,_r5q.Position)<((2000*9)-16000)then
		 
		local _r7h=plr.Character.HumanoidRootPart 
		if math.abs(_r5q.Position.Y-_r7h.CFrame.Y)>(44439-43439)then
			 
			repeat task.wait()old_tp(_r5r)
				if getdis(_r5r)<((10*20)-190)then
					 
					local _r7i=_r5n.Modules.Net _r7i[("RF/SubmarineWorkerSpeak")]:InvokeServer(("AskKilledTikiBoss"))task.wait(0.5)_r7i[("RF/SubmarineWorkerSpeak")]:InvokeServer(("TravelToSubmergedIsland"))
				end 
			until getdis(_r7f.Position)<(22990-20990)task.wait(0.6)pcall(
			function()
				if _r7h:FindFirstChild(("BodyClip"))then
					 _r7h.BodyClip:Destroy()
				end 
			end)
		end 
	end 
end 
if(_r5c.Position-_r7g.Position).Magnitude>((200*5)-800)then
	 _r5c.CFrame=_r7g.CFrame 
end 
local _r7j=(_r7f.Position-_r7g.Position).Magnitude 
local _r7k=TweenInfo.new(_r7j/(_r7j<=((15*19)-270)and(getgenv().TweenSpeedNear or(0xC594-0xC4E0))or getgenv().TweenSpeedFar or(19247-19097)),Enum.EasingStyle.Linear)
local _r7l=game:GetService(("TweenService")):Create(_r5c,_r7k,{CFrame=CFrame.new(_r7f.Position)})_G.TweenCache=_r7l 
if plr.Character.Humanoid.Sit==true then
	 _r5c.CFrame=CFrame.new(_r5c.Position.X,_r7f.Y,_r5c.Position.Z)
end _r8[_r7l]=true _r7l:Play()_rc(
function()
	while _r7l.PlaybackState==Enum.PlaybackState.Playing do
		 
		if shouldTween then
			 task.wait(0.1)
		else _r7l:Cancel()break 
	end 
end 
if shouldTween then
	 getgenv().OnFarm=true 
end 
end)
return _r7l 
end 
end old_tp=
function(_r7m)
	if plr.Character and plr.Character:FindFirstChild(("HumanoidRootPart"))then
		 plr.Character.HumanoidRootPart.CFrame=_r7m 
	end 
end TeleportToTarget=
function(_r7n)
	local _r7o=_tp(_r7n)
	if _r7o then
		 _r7o.Completed:Wait()
	end task.wait(0.1)
end notween=
function(_r7p)plr.Character.HumanoidRootPart.CFrame=_r7p 
end do
	 BTP=
	function(_r7q)
		local _r7r=game.Players.LocalPlayer 
		local _r7s=_r7r.Character.HumanoidRootPart 
		local _r7t=_r7r.Character.Humanoid 
		local _r7u=_r7r.PlayerGui.Main 
		local _r7v=_r7s.Position 
		repeat _r7t.Health=((0*91)-0)_r7s.CFrame=_r7q _r7u.Quest.Visible=false 
			if(_r7s.Position-_r7v).Magnitude>((1*40)-39)then
				 _r7v=_r7s.Position _r7s.CFrame=_r7q 
			end task.wait(0.5)
		until(_r7q.Position-_r7s.Position).Magnitude<=((2000*61)-120000)
	end 
end do
	 
	local _r7w=FarmFlags 
	local 
	function _r7x()
		local _r7y=_G 
		for _r7z=((1*19)-18),#_r7w do
			 
			if _r7y[_r7w[_r7z]]==true then
				 
				if _G.__AuroraDebugFlags then
					 warn(("[Aurora] stuck flag:"),_r7w[_r7z],("="),tostring(_r7y[_r7w[_r7z]]))_G.__AuroraDebugFlags=false 
				end 
				return true 
			end 
		end 
		if getgenv().AutoMaterial then
			 
			if _G.__AuroraDebugFlags then
				 warn(("[Aurora] stuck flag: getgenv().AutoMaterial"))_G.__AuroraDebugFlags=false 
			end 
			return true 
		end 
		if NextIs or senth or senth2 then
			 
			if _G.__AuroraDebugFlags then
				 warn(("[Aurora] stuck flag: NextIs/senth/senth2"),tostring(NextIs),tostring(senth),tostring(senth2))_G.__AuroraDebugFlags=false 
			end 
			return true 
		end 
		return false 
	end _G.__AuroraTweenFlags=_r7w _G.__AuroraWipeFlags=
	function()
		for _r80=(17339-17338),#_r7w do
			 _G[_r7w[_r80]]=nil 
		end NextIs=false senth=false senth2=false getgenv().AutoMaterial=false 
	end _rc(
	function()_r14()
		while task.wait()do
			 pcall(
			function()
				if _r7x()then
					 
					if not shouldTween and plr.Character then
						 table.clear(_r9)
						for _r81,_r82 in ipairs(plr.Character:GetDescendants())do
							 
							if _r82:IsA(("BasePart"))then
								 _r9[_r82]={CanCollide=_r82.CanCollide,Massless=_r82.Massless}
							end 
						end 
						local _r83=plr.Character:FindFirstChildOfClass(("Humanoid"))
						if _r83 then
							 _ra={Humanoid=_r83,Values={WalkSpeed=_r83.WalkSpeed,JumpPower=_r83.JumpPower,JumpHeight=_r83.JumpHeight,UseJumpPower=_r83.UseJumpPower,AutoRotate=_r83.AutoRotate,PlatformStand=_r83.PlatformStand}}
						end 
					end shouldTween=true 
					local _r84=plr.Character and plr.Character:FindFirstChild(("HumanoidRootPart"))
					if _r84 and not _r84:FindFirstChild(("BodyClip"))then
						 
						local _r85=Instance.new(("BodyVelocity"))_r85.Name=("BodyClip")_r85.MaxForce=Vector3.new(((100000*39)-3800000),((100000*8)-700000),((100000*58)-5700000))_r85.Velocity=Vector3.new((0x44E4-0x44E4),(0x19B6-0x19B6),((0*84)-0))_r85.Parent=_r84 
					end 
					if not plr.Character:FindFirstChild(("highlight"))then
						 
						local _r86=Instance.new(("Highlight"))_r86.Name=("highlight")_r86.Enabled=true _r86.FillColor=Color3.fromRGB((60698-60528),(0xDB59-0xDB59),((255*85)-21420))_r86.OutlineColor=Color3.fromRGB(((170*51)-8500),((0*55)-0),(62701-62446))_r86.FillTransparency=0.5 _r86.OutlineTransparency=0.2 _r86.Parent=plr.Character 
					end 
					for _r87,_r88 in pairs(plr.Character:GetDescendants())do
						 
						if _r88:IsA(("BasePart"))then
							 _r88.CanCollide=false 
						end 
					end 
				else 
				local _r89=shouldTween shouldTween=false getgenv().OnFarm=false _G.WasOnFarm=false 
				if _r89 then
					 
					for _r8a in pairs(_r8)do
						 pcall(
						function()_r8a:Cancel()
						end)
					end table.clear(_r8)Useskill=false pcall(
					function()game:GetService(("VirtualUser")):Button1Up(Vector2.new((0x7F0A-0x7A0A),((672*19)-12096)))
					end)
					if _G.TweenCache then
						 pcall(
						function()_G.TweenCache:Cancel()
						end)_G.TweenCache=nil 
					end 
					if plr.Character and plr.Character:FindFirstChild(("HumanoidRootPart"))then
						 
						local _r8b=plr.Character.HumanoidRootPart 
						for _r8c,_r8d in ipairs(_r8b:GetChildren())do
							 
							if _r8d.Name==("BodyClip")then
								 _r8d:Destroy()
							end 
						end _r8b.Anchored=false _r8b.Velocity=Vector3.new(((0*5)-0),(15645-15645),(0xA015-0xA015))_r8b.RotVelocity=Vector3.new(((0*43)-0),(0xAD48-0xAD48),(0xA885-0xA885))
					end 
					if plr.Character and plr.Character:FindFirstChild(("highlight"))then
						 plr.Character.highlight:Destroy()
					end pcall(
					function()
						local _r8e=plr.Character and plr.Character:FindFirstChild(("HumanoidRootPart"))
						local _r8f=workspace:FindFirstChild(("Rip_Indra"))
						if _r8e and _r8f then
							 _r8f.CFrame=_r8e.CFrame 
						end 
					end)
					if plr.Character then
						 
						for _r8g,_r8h in pairs(plr.Character:GetDescendants())do
							 
							if _r8h:IsA(("BasePart"))then
								 
								local _r8i=_r9[_r8h]
								if _r8i then
									--[==[31I6JcRV5itS6Z5pzb6NLiSEMNy1vQqRiajKqn3XTyIKgfkAEeFnENSYdWkVQBKkQdMrX5Dd4pdt4cZ8jdpJ6H4w7RlhvyYlW0KwjCI3hOQGDbpvPkRVAx2PFZTHq6K8plUqnRSExZBcEIlSXO3EPTYEGgB3auOExf6FkzCyIISnLTx9M2EJK10Spx9pN0VBsADO9CEt7MNL3p9XfM7p82DMX80XyjXe1zHpkYc14744G56IETplf1Tdd83SoQmCMz9VlmzyHfU671uyHsSsYT2SrJtkTXEinm7W6sQnKISovZfH0z3RAQa7BlQdd4FYvXGrZSeAjZ83Gqs4c6WkzU3YnuJuwbxbwkZp7ZmQTBcYdIhgaJdjRnB9jmnBKjOoCbBkDozrjE5XBNq1m6p9PRVrwPKGiLO6ntqpBprXlAksDkYB7eHO000tveTkg3PdXbNq9QzzGaU0WJ2TwZY2tf5Ysi0x1UBN21JMnSuEfvEesUyoqA9fegbUN85XvDskNkq3ItpFCfmk94CJpIg7KCYR0zYsojzzdHUFndzvZjBd4GMpV1RNZ5LxN3XO5OBvLALeJ2XdZGGSnsP2CPtwufvuKrXppTbfh4wDHUPqkRltftg6PWqAb37fGq7Du7WC0zpFFxrGWCRUapEV3KffHccyLbji5RFfxiISYjlsFYDpZccPzHPCzt11Hw7UQ2JMbMdBXsp8LZMJ9aJ4tTESIFT4opNmTEKBVRDdiPdErH9jy6lmjNYHNtjhht7wGu9u55Bzxf7TMlZgHjM4RFWqD01dztA6EGO5JB5vaJZ37d7H0RArJeq0KtZsY2ql9qBLrlMgi15Hb130h6AAiUJZuOY3PbF7ktSS85jz1pZZXJBsdmGJe9qTKOcrlsrs8A3L3n31mmhve2RFyQYjHhyswGmDrQkSba5hAKlFdqNvlIiaHRvNClOJZX049Vle5u4gX3p3Z8z1VT4myPtPJIE0mB5FTYnl3icdyibDgzE5Zo4ayZbCBsxv0HcrvySigZEXeOzqblXqmzXCusKLEVZm7sXwpAaJiGRuYkoNQkhbWrS6tlSkLpkC2QvPiDDDNfbpKmTILxNrbD5k6x9CSYbbzVvRlypeT2UoDhCNmJ36D2eTMYsUY8eIv5jvjHsRYrClq9nn8eZwfFQEeYaZvbYqOikRrqp7x7kb40cyVBuHrMbd8idbCioKepdf39SjUBryMkzBj0bGpwoo3LRANkbbh7hQhFWPD6xyDOt3VZoyE2su00vk2WC6S0yXU5t0WkIKsDyymMbh5M3EBRg1aQLFudR46b8Cbqsr5oWojslG4a6CfdDblQFeSv5P3CAETL4Vx5tf8p9IhJrOS9UnIMnyjPr1NkprD7aL8JVZlMrUYc0qqz1eB42BWdP31sczyZ1ga0sIx5uMIvqRlJC5QZKqSARU2YDLvzfjFYB0EPhMl7ANJjiNHwHuDp6PxJYYmAz0nPtybWF3xaXKyWB0hNqEwBx4WDdoHtTyItbmMPX4rXXAEZUnMvFHGmsiBJLStp9suqlffibXceo2P9aJfCMWeXTTNDhLyZuMGLB01Gp2gubcC9KL90zlazxohmUlhgma4dJmZyVAOAelSk70SKr4uvY3T18FNd9GhIJaN7o3IuwYQYJJGthkUbE2K3cQhCoqNbL6KT0L2JqK0DE9OYALeFJWbcn3AEsGkDzXadJtP0tq8mEe5y5C8Jf0755LksqudfhwWq62AsH0KQTeoj1iLN1r5vzXYD72hKiqjHPeDj7V0eEcEp2ATAa60r8z0U7v4NThPvB7kO28AssnwtHmvR6x9kD2E]==] _r8h.CanCollide=_r8i.CanCollide _r8h.Massless=_r8i.Massless 
								end 
							end 
						end 
						local _r8j=plr.Character:FindFirstChildOfClass(("Humanoid"))
						if _r8j then
							 _r8j.PlatformStand=false _r8j.AutoRotate=true _r8j.WalkSpeed=(60588-60572)_r8j.JumpPower=((50*54)-2650)_r8j.JumpHeight=7.2 _r8j.UseJumpPower=true 
							if _ra and _ra.Humanoid==_r8j then
								 
								for _r8k,_r8l in pairs(_ra.Values)do
									 _r8j[_r8k]=_r8l 
								end 
							end _r8j:ChangeState(Enum.HumanoidStateType.GettingUp)
						end 
					end table.clear(_r9)_ra=nil 
				end 
			end 
		end)
	end 
end)
end QuestB=
function()
	if World1 then
		 
		if _G.FindBoss==("The Gorilla King")then
			 bMon=("The Gorilla King")Qname=("JungleQuest")Qdata=(49485-49482)PosQBoss=CFrame.new(-1601.6553955078,36.85213470459,153.38809204102)PosB=CFrame.new(-1088.75977,8.13463783,-488.559906,-0.707134247,((0*26)-0),0.707079291,(28931-28931),(6237-6236),(0x1DA9-0x1DA9),-0.707079291,((0*63)-0),-0.707134247)
		elseif _G.FindBoss==("Bobby")then
			 bMon=("Bobby")Qname=("BuggyQuest1")Qdata=(0xBAE6-0xBAE3)PosQBoss=CFrame.new(-1140.1761474609,4.752049446106,3827.4057617188)PosB=CFrame.new(-1087.3760986328,46.949409484863,4040.1462402344)
		elseif _G.FindBoss==("The Saw")then
			 bMon=("The Saw")PosB=CFrame.new(-784.89715576172,72.427383422852,1603.5822753906)
		elseif _G.FindBoss==("Yeti")then
			 bMon=("Yeti")Qname=("SnowQuest")Qdata=(0x5CD1-0x5CCE)PosQBoss=CFrame.new(1386.8073730469,87.272789001465,-1298.3576660156)PosB=CFrame.new(1218.7956542969,138.01184082031,-1488.0262451172)
		elseif _G.FindBoss==("Mob Leader")then
			 bMon=("Mob Leader")PosB=CFrame.new(-2844.7307128906,7.4180502891541,5356.6723632813)
		elseif _G.FindBoss==("Vice Admiral")then
			 bMon=("Vice Admiral")Qname=("MarineQuest2")Qdata=(48938-48936)PosQBoss=CFrame.new(-5036.2465820313,28.677835464478,4324.56640625)PosB=CFrame.new(-5006.5454101563,88.032081604004,4353.162109375)
		elseif _G.FindBoss==("Saber Expert")then
			 bMon=("Saber Expert")PosB=CFrame.new(-1458.89502,29.8870335,-50.633564)
		elseif _G.FindBoss==("Warden")then
			 bMon=("Warden")Qname=("ImpelQuest")Qdata=((1*54)-53)PosB=CFrame.new(5278.04932,2.15167475,944.101929,0.220546961,-4.49946401e-06,0.975376427,-1.95412576e-05,(0x1BC6-0x1BC5),9.03162072e-06,-0.975376427,-2.10519756e-05,0.220546961)PosQBoss=CFrame.new(5191.86133,2.84020686,686.438721,-0.731384635,((0*77)-0),0.681965172,((0*70)-0),(0x5070-0x506F),((0*65)-0),-0.681965172,(0x2149-0x2149),-0.731384635)
		elseif _G.FindBoss==("Chief Warden")then
			 bMon=("Chief Warden")Qname=("ImpelQuest")Qdata=(44949-44947)PosB=CFrame.new(5206.92578,0.997753382,814.976746,0.342041343,-0.00062915677,0.939684749,0.00191645394,0.999998152,-2.80422337e-05,-0.939682961,0.00181045406,0.342041939)PosQBoss=CFrame.new(5191.86133,2.84020686,686.438721,-0.731384635,(18808-18808),0.681965172,((0*94)-0),((1*58)-57),(0xDCD-0xDCD),-0.681965172,((0*32)-0),-0.731384635)
		elseif _G.FindBoss==("Swan")then
			 bMon=("Swan")Qname=("ImpelQuest")Qdata=(0x61FB-0x61F8)PosB=CFrame.new(5325.09619,7.03906584,719.570679,-0.309060812,(0x1C2D-0x1C2D),0.951042235,(0xEDC6-0xEDC6),(41341-41340),(0xBDA8-0xBDA8),-0.951042235,(54866-54866),-0.309060812)PosQBoss=CFrame.new(5191.86133,2.84020686,686.438721,-0.731384635,((0*3)-0),0.681965172,(31309-31309),((1*41)-40),(59531-59531),-0.681965172,(61526-61526),-0.731384635)
		elseif _G.FindBoss==("Magma Admiral")then
			 bMon=("Magma Admiral")Qname=("MagmaQuest")Qdata=(55252-55249)PosQBoss=CFrame.new(-5314.6220703125,12.262420654297,8517.279296875)PosB=CFrame.new(-5765.8969726563,82.92064666748,8718.3046875)
		elseif _G.FindBoss==("Fishman Lord")then
			 bMon=("Fishman Lord")Qname=("FishmanQuest")Qdata=((3*24)-69)PosQBoss=CFrame.new(61122.65234375,18.497442245483,1569.3997802734)PosB=CFrame.new(61260.15234375,30.950881958008,1193.4329833984)
		elseif _G.FindBoss==("Wysper")then
			 bMon=("Wysper")Qname=("SkyExp1Quest")Qdata=(52920-52917)PosQBoss=CFrame.new(-7861.947265625,5545.517578125,-379.85974121094)PosB=CFrame.new(-7866.1333007813,5576.4311523438,-546.74816894531)
		elseif _G.FindBoss==("Thunder God")then
			 bMon=("Thunder God")Qname=("SkyExp2Quest")Qdata=(0x46E5-0x46E2)PosQBoss=CFrame.new(-7903.3828125,5635.9897460938,-1410.923828125)PosB=CFrame.new(-7994.984375,5761.025390625,-2088.6479492188)
		elseif _G.FindBoss==("Cyborg")then
			 bMon=("Cyborg")Qname=("FountainQuest")Qdata=(0xDA0D-0xDA0A)PosQBoss=CFrame.new(5258.2788085938,38.526931762695,4050.044921875)PosB=CFrame.new(6094.0249023438,73.770050048828,3825.7348632813)
		elseif _G.FindBoss==("Ice Admiral")then
			 bMon=("Ice Admiral")Qdata=nil PosQBoss=CFrame.new(1266.08948,26.1757946,-1399.57678,-0.573599219,((0*63)-0),-0.81913656,(0x585F-0x585F),(46231-46230),(51176-51176),0.81913656,((0*76)-0),-0.573599219)PosB=CFrame.new(1266.08948,26.1757946,-1399.57678,-0.573599219,(0x632B-0x632B),-0.81913656,((0*41)-0),(9925-9924),((0*44)-0),0.81913656,((0*74)-0),-0.573599219)
		elseif _G.FindBoss==("Greybeard")then
			 bMon=("Greybeard")Qdata=nil PosQBoss=CFrame.new(-5081.3452148438,85.221641540527,4257.3588867188)PosB=CFrame.new(-5081.3452148438,85.221641540527,4257.3588867188)
		end 
	end 
	if World2 then
		 
		if _G.FindBoss==("Diamond")then
			 bMon=("Diamond")Qname=("Area1Quest")Qdata=((3*5)-12)PosQBoss=CFrame.new(-427.5666809082,73.313781738281,1835.4208984375)PosB=CFrame.new(-1576.7166748047,198.59265136719,13.724286079407)
		elseif _G.FindBoss==("Jeremy")then
			 bMon=("Jeremy")Qname=("Area2Quest")Qdata=(0x8323-0x8320)PosQBoss=CFrame.new(636.79943847656,73.413787841797,918.00415039063)PosB=CFrame.new(2006.9261474609,448.95666503906,853.98284912109)
		elseif _G.FindBoss==("Orbitus")then
			 bMon=("Orbitus")Qname=("MarineQuest3")Qdata=(4532-4529)PosQBoss=CFrame.new(-2441.986328125,73.359344482422,-3217.5324707031)PosB=CFrame.new(-2172.7399902344,103.32216644287,-4015.025390625)
		elseif _G.FindBoss==("Don Swan")then
			 bMon=("Don Swan")PosB=CFrame.new(2286.2004394531,15.177839279175,863.8388671875)
		elseif _G.FindBoss==("Smoke Admiral")then
			 bMon=("Smoke Admiral")Qname=("IceSideQuest")Qdata=(21536-21533)PosQBoss=CFrame.new(-5429.0473632813,15.977565765381,-5297.9614257813)PosB=CFrame.new(-5275.1987304688,20.757257461548,-5260.6669921875)
		elseif _G.FindBoss==("Awakened Ice Admiral")then
			 bMon=("Awakened Ice Admiral")Qname=("FrostQuest")Qdata=(10645-10642)PosQBoss=CFrame.new(5668.9780273438,28.519989013672,-6483.3520507813)PosB=CFrame.new(6403.5439453125,340.29766845703,-6894.5595703125)
		elseif _G.FindBoss==("Tide Keeper")then
			 bMon=("Tide Keeper")Qname=("ForgottenQuest")Qdata=(19732-19729)PosQBoss=CFrame.new(-3053.9814453125,237.18954467773,-10145.0390625)PosB=CFrame.new(-3795.6423339844,105.88877105713,-11421.307617188)
		elseif _G.FindBoss==("Darkbeard")then
			 bMon=("Darkbeard")Qdata=nil PosQBoss=CFrame.new(3677.08203125,62.751937866211,-3144.8332519531)PosB=CFrame.new(3677.08203125,62.751937866211,-3144.8332519531)
		elseif _G.FindBoss==("Cursed Captaim")then
			 bMon=("Cursed Captain")Qdata=nil PosQBoss=CFrame.new(916.928589,181.092773,(0x121A4-0x9F16))PosB=CFrame.new(916.928589,181.092773,((33422*17)-534752))
		elseif _G.FindBoss==("Order")then
			 bMon=("Order")Qdata=nil PosQBoss=CFrame.new(-6217.2021484375,28.047645568848,-5053.1357421875)PosB=CFrame.new(-6217.2021484375,28.047645568848,-5053.1357421875)
		end 
	end 
	if World3 then
		 
		if _G.FindBoss==("Stone")then
			 bMon=("Stone")Qname=("PiratePortQuest")Qdata=(0x7B0B-0x7B08)PosQBoss=CFrame.new(-289.76705932617,43.819011688232,5579.9384765625)PosB=CFrame.new(-1027.6512451172,92.404174804688,6578.8530273438)
		elseif _G.FindBoss==("Hydra Leader")then
			 bMon=("Hydra Leader")Qname=("VenomCrewQuest")Qdata=(0xAADB-0xAAD8)PosQBoss=CFrame.new(5211.021484375,1004.35778859375,758.18475341796875)PosB=CFrame.new(5821.89794921875,1019.0950927734375,-73.719230651855469)
		elseif _G.FindBoss==("Kilo Admiral")then
			 bMon=("Kilo Admiral")Qname=("MarineTreeIsland")Qdata=(0xD938-0xD935)PosQBoss=CFrame.new(2179.3010253906,28.731239318848,-6739.9741210938)PosB=CFrame.new(2764.2233886719,432.46154785156,-7144.4580078125)
		elseif _G.FindBoss==("Captain Elephant")then
			 bMon=("Captain Elephant")Qname=("DeepForestIsland")Qdata=(57040-57037)PosQBoss=CFrame.new(-13232.682617188,332.40396118164,-7626.01171875)PosB=CFrame.new(-13376.7578125,433.28689575195,-8071.392578125)
		elseif _G.FindBoss==("Beautiful Pirate")then
			 bMon=("Beautiful Pirate")Qname=("DeepForestIsland2")Qdata=(0xD296-0xD293)PosQBoss=CFrame.new(-12682.096679688,390.88653564453,-9902.1240234375)PosB=CFrame.new(5283.609375,22.56223487854,-110.78285217285)
		elseif _G.FindBoss==("Cake Queen")then
			 bMon=("Cake Queen")Qname=("IceCreamIslandQuest")Qdata=(11487-11484)PosQBoss=CFrame.new(-819.376709,64.9259796,-10967.2832,-0.766061664,(0x37F8-0x37F8),0.642767608,((0*38)-0),((1*41)-40),((0*55)-0),-0.642767608,(41873-41873),-0.766061664)PosB=CFrame.new(-678.648804,381.353943,-11114.2012,-0.908641815,0.00149294338,0.41757378,0.00837114919,0.999857843,0.0146408929,-0.417492568,0.0167988986,-0.90852499)
		elseif _G.FindBoss==("Longma")then
			 bMon=("Longma")Qdata=nil PosQBoss=CFrame.new(-10238.875976563,389.7912902832,-9549.7939453125)PosB=CFrame.new(-10238.875976563,389.7912902832,-9549.7939453125)
		elseif _G.FindBoss==("Soul Reaper")then
			 bMon=("Soul Reaper")Qdata=nil PosQBoss=CFrame.new(-9524.7890625,315.80429077148,6655.7192382813)PosB=CFrame.new(-9524.7890625,315.80429077148,6655.7192382813)
		end 
	end 
end QuestBeta=
function()QuestB()
	return{[(4523-4523)]=_G.FindBoss,bMon,Qdata,Qname,PosB,PosQBoss}
end do
	 
	local _r8m=require(game:GetService(("ReplicatedStorage")):WaitForChild(("Quests")))
	local _r8n=require(game:GetService(("ReplicatedStorage")):WaitForChild(("GuideModule")))
	local _r8o={("MarineQuest"),("BartiloQuest"),("CitizenQuest"),("Trainees")}CheckSea=
	function(_r8p)
		if(game.PlaceId==((2753915549*27)-71601804274)or game.PlaceId==(0x4D7FE6D973B6-0x6A6B))and _r8p==(43677-43676)then
			 
			return true 
		end 
		if(game.PlaceId==(0x108C84002-0x8E4B)or game.PlaceId==(79091703290685-25028))and _r8p==((2*17)-32)then
			 
			return true 
		end 
		if(game.PlaceId==(0x1BC05968D-0x677A)or game.PlaceId==((100117331123089*65)-6407509191877696))and _r8p==(8338-8335)then
			 
			return true 
		end 
		return false 
	end GetQuestPointFromNPC=
	function(_r8q)
		for _r8r,_r8s in pairs(workspace.NPCs:GetChildren())do
			 
			if _r8s.Name==_r8q and _r8s:FindFirstChild(("HumanoidRootPart"))then
				 
				return _r8s.HumanoidRootPart.CFrame 
			end 
		end 
		for _r8t,_r8u in pairs(replicated.NPCs:GetChildren())do
			 
			if _r8u.Name==_r8q and _r8u:FindFirstChild(("HumanoidRootPart"))then
				 
				return _r8u.HumanoidRootPart.CFrame 
			end 
		end 
		return nil 
	end GetQuests=
	function()
		local _r8v=plr.Data.Level.Value 
		local _r8w=(28117-28117)
		local _r8x={}
		if _r8v>=(65178-64478)and CheckSea((0xE608-0xE607))then
			 _r8x.Mob=("Galley Captain")_r8x.NameQuest=("FountainQuest")_r8x.ID=(17984-17982)_r8x.LevelReq=(27331-26631)
		elseif _r8v>=((1500*71)-105000)and CheckSea(((2*78)-154))then
			 _r8x.Mob=("Water Fighter")_r8x.NameQuest=("ForgottenQuest")_r8x.ID=(11759-11757)_r8x.LevelReq=((1450*24)-33350)
		else 
		for _r8y,_r8z in pairs(_r8m)do
			 
			for _r90,_r91 in pairs(_r8z)do
				 
				local _r92=_r91.LevelReq 
				for _r93 in pairs(_r91.Task)do
					 
					if _r92<=_r8v and _r8w<=_r92 and _r91.Task[_r93]>((1*73)-72)then
						 
						if not table.find(_r8o,_r8y)then
							 _r8w=_r92 _r8x.Mob=_r93 _r8x.NameQuest=_r8y _r8x.ID=_r90 _r8x.LevelReq=_r92 
						end 
					end 
				end 
			end 
		end 
	end 
	return _r8x 
end GetQuestPoint=
function()
	if _r8n and _r8n.Data then
		 
		if _r8n.Data.LastClosestNPC then
			 
			return GetQuestPointFromNPC(_r8n.Data.LastClosestNPC)
		end 
	end 
	return nil 
end 
end MaterialMon=
function()
	local _r94=game.Players.LocalPlayer 
	local _r95=_r94.Character and _r94.Character:FindFirstChild(("HumanoidRootPart"))
	if not _r95 then
		 
		return 
	end shouldRequestEntrance=
	function(_r96,_r97)
		if _r97<=(_r95.Position-_r96).Magnitude then
			 replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),_r96)
		end 
	end 
	if World1 then
		 
		if SelectMaterial==("Angel Wings")then
			 MMon={("Shanda"),("Royal Squad"),("Royal Soldier"),("Wysper"),("Thunder God")}MPos=CFrame.new(-(0xAFD9-0x9D7F),((845*47)-38870),-((1912*38)-70744))SP=("Default")shouldRequestEntrance(Vector3.new(-4607.82275,872.54248,-1667.55688),(38821-28821))
		elseif SelectMaterial==("Leather + Scrap Metal")then
			 MMon={("Brute"),("Pirate")}MPos=CFrame.new(-((1145*56)-62975),(40248-40233),(0x26BE-0x15C0))SP=("Default")
		elseif SelectMaterial==("Magma Ore")then
			 MMon={("Military Soldier"),("Military Spy"),("Magma Admiral")}MPos=CFrame.new(-(25123-19308),(51150-51066),(69148-60328))SP=("Default")
		elseif SelectMaterial==("Fish Tail")then
			 MMon={("Fishman Warrior"),("Fishman Commando"),("Fishman Lord")}MPos=CFrame.new((121780-60657),(9170-9151),(0x4BC1-0x45A0))SP=("Default")shouldRequestEntrance(Vector3.new(61163.8515625,5.3423423767089844,1819.7841796875),(34235-17235))
		end 
	elseif World2 then
		 
		if SelectMaterial==("Leather + Scrap Metal")then
			 MMon={("Marine Captain")}MPos=CFrame.new(-2010.5059814453125,73.00115966796875,-3326.620849609375)SP=("Default")
		elseif SelectMaterial==("Magma Ore")then
			 MMon={("Magma Ninja"),("Lava Pirate")}MPos=CFrame.new(-((5428*44)-233404),(0x9C24-0x9BD6),-((5959*7)-35754))SP=("Default")
		elseif SelectMaterial==("Ectoplasm")then
			 MMon={("Ship Deckhand"),("Ship Engineer"),("Ship Steward"),("Ship Officer")}MPos=CFrame.new(911.35827636719,125.95812988281,33159.5390625)SP=("Default")shouldRequestEntrance(Vector3.new(61163.8515625,5.3423423767089844,1819.7841796875),((18000*50)-882000))
		elseif SelectMaterial==("Mystic Droplet")then
			 MMon={("Water Fighter")}MPos=CFrame.new(-((3385*16)-50775),(52655-52416),-((10542*78)-811734))SP=("Default")
		elseif SelectMaterial==("Radioactive Material")then
			 MMon={("Factory Staff")}MPos=CFrame.new((4347-4052),((73*17)-1168),-(6825-6769))SP=("Default")
		elseif SelectMaterial==("Vampire Fang")then
			 MMon={("Vampire")}MPos=CFrame.new(-(0x6FBE-0x582D),(0x4DC3-0x4DBC),-((1317*29)-36876))SP=("Default")
		end 
	elseif World3 then
		 
		if SelectMaterial==("Scrap Metal")then
			 MMon={("Jungle Pirate"),("Forest Pirate")}MPos=CFrame.new(-11975.78515625,331.77340698242188,-10620.0302734375)SP=("Default")
		elseif SelectMaterial==("Fish Tail")then
			 MMon={("Fishman Raider"),("Fishman Captain")}MPos=CFrame.new(-((10993*4)-32979),(56500-56168),-((8940*74)-652620))SP=("Default")
		elseif SelectMaterial==("Conjured Cocoa")then
			 MMon={("Chocolate Bar Battler"),("Cocoa Warrior")}MPos=CFrame.new(620.63446044921875,78.936447143554688,-12581.369140625)SP=("Default")
		elseif SelectMaterial==("Dragon Scale")then
			 MMon={("Dragon Crew Archer"),("Dragon Crew Warrior")}MPos=CFrame.new((0xD858-0xBE96),(64460-64077),(0xD01F-0xCF94))SP=("Default")
		elseif SelectMaterial==("Gunpowder")then
			 MMon={("Pistol Billionaire")}MPos=CFrame.new(-84.855690002441406,85.620613098144531,6132.0087890625)SP=("Default")
		elseif SelectMaterial==("Mini Tusk")then
			 MMon={("Mythological Pirate")}MPos=CFrame.new(-((13545*79)-1056510),(12349-11879),-(30501-23584))SP=("Default")
		elseif SelectMaterial==("Demonic Wisp")then
			 MMon={("Demonic Soul")}MPos=CFrame.new(-9495.6806640625,453.58624267578125,5977.3486328125)SP=("Default")
		end 
	end 
end do
	 QuestNeta=
	function()
		local _r98=GetQuests()
		return{_r98.Mob,_r98.ID,_r98.NameQuest,_r98.LevelReq,_r98.Mob,(GetQuestPoint())}
	end 
end do
	 
	local _r99=_r4.Info:CreateSection({Name=("Time Zone")}):AddLabel(("\194\143"))UpdateOS=
	function()
		local _r9a=os.date(("*t"))
		local _r9b=_r9a.hour%((24*61)-1440)
		local _r9c=_r9b<((12*60)-708)and("AM")
		local _r9d=string.format(("%02i:%02i:%02i %s"),(_r9b-(0x4673-0x4672))%(31438-31426)+(0x9D06-0x9D05),_r9a.min,_r9a.sec,_r9c or("PM"))
		local _r9e=string.format(("%02d/%02d/%04d"),_r9a.day,_r9a.month,_r9a.year)
		local _r9f=game:GetService(("LocalizationService"))
		local _r9g=game:GetService(("Players")).LocalPlayer 
		local _r9h 
		if getgenv().countryRegionCode then
			 _r9h=getgenv().countryRegionCode 
		else 
		local _r9i _r9i,_r9h=pcall(
		function()
			return _r9f:GetCountryRegionForPlayerAsync(_r9g)
		end)
		if _r9i then
			 getgenv().countryRegionCode=_r9h 
		else getgenv().countryRegionCode=("Unknown")
	end 
end _r99:Set(_r9e..(" - ").._r9d..(" [ ").._r9h..(" ]"))
end 
end _rc(
function()
	while true do
		 UpdateOS()wait(((1*49)-48))
	end 
end)do
	 
	local _r9j=_r4.Info:CreateSection({Name=("Game Time")}):AddLabel(("\194\143"))UpdateGameTime=
	function()
		local _r9k=math.floor(workspace.DistributedGameTime+0.5)_r9j:Set(math.floor(_r9k/(14322-10722))%(0x2FF-0x2E7)..(" Hour (h) ")..math.floor(_r9k/(12462-12402))%(64657-64597)..(" Minute (m) ")..math.floor(_r9k/(7081-7080))%((60*21)-1200)..(" Second (s)"))
	end 
end _rc(
function()
	while true do
		 UpdateGameTime()wait((4389-4388))
	end 
end)do
	 
	local _r9l=_r4.Info:CreateSection({Name=("Mirage Island")}):AddLabel(("Status: "))
	local _r9m=("\194\143")_rc(
	function()pcall(
		function()
			while true do
				 wait(((1*56)-55))
				local _r9n=game.Workspace._WorldOrigin.Locations:FindFirstChild(("Mirage Island"))~=nil and("\195\162\194\156\194\133")or("\195\162\194\157\194\140")
				if _r9n~=_r9m then
					 _r9l:Set(("Status: ").._r9n)_r9m=_r9n 
				end 
			end 
		end)
	end)
end do
	 
	local _r9o=_r4.Info:CreateSection({Name=("Kitsune Island")}):AddLabel(("Status: "))
	local _r9p=("\194\143")_rc(
	function()
		while task.wait((9527-9526))do
			 pcall(
			function()
				local _r9q=game:GetService(("Workspace")).Map:FindFirstChild(("KitsuneIsland"))and("\195\162\194\156\194\133")or("\195\162\194\157\194\140")
				if _r9q~=_r9p then
					 _r9o:Set(("Status: ").._r9q)_r9p=_r9q 
				end 
			end)
		end 
	end)
end do
	 
	local _r9r=_r4.Info:CreateSection({Name=("Prehistoric Island")}):AddLabel(("Status: "))
	local _r9s=("\194\143")_rc(
	function()
		while task.wait(((1*35)-34))do
			 pcall(
			function()
				local _r9t=workspace:FindFirstChild(("_WorldOrigin"))
				local _r9u=_r9t and _r9t:FindFirstChild(("Locations"))
				local _r9v=(_r9u and _r9u:FindFirstChild(("Prehistoric Island")))and("\195\162\194\156\194\133")or("\195\162\194\157\194\140")
				if _r9v~=_r9s then
					 _r9r:Set(("Status: ").._r9v)_r9s=_r9v 
				end 
			end)
		end 
	end)
end do
	 
	local _r9w=_r4.Info:CreateSection({Name=("Frozen Dimension")}):AddLabel(("Status: "))
	local _r9x=("\194\143")_rc(
	function()
		while wait(((1*41)-40))do
			 pcall(
			function()
				local _r9y=workspace:FindFirstChild(("_WorldOrigin"))
				local _r9z=_r9y and _r9y:FindFirstChild(("Locations"))
				local _ra0=(_r9z and _r9z:FindFirstChild(("Frozen Dimension")))and("\195\162\194\156\194\133")or("\195\162\194\157\194\140")
				if _ra0~=_r9x then
					 _r9w:Set(("Status: ").._ra0)_r9x=_ra0 
				end 
			end)
		end 
	end)
end do
	 
	local _ra1=_r4.Info:CreateSection({Name=("Cake Prince Status")}):AddLabel(("\194\143"))_rc(
	function()
		while wait((0x6E6D-0x6E6C))do
			 pcall(
			function()
				local _ra2=game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("CakePrinceSpawner"))
				local _ra3=("Cake Prince: \195\162\194\156\194\133")
				if type(_ra2)==("string")and string.len(_ra2)>=((86*16)-1290)then
					 _ra3=("Killed: ")..(string.sub(_ra2,((39*40)-1521),(0xEAD1-0xEAA8))or("?"))
				end _ra1:Set(_ra3)
			end)
		end 
	end)
end do
	 
	local _ra4=_r4.Info:CreateSection({Name=("Rip Indra")}):AddLabel(("Status: "))
	local _ra5=("\194\143")_rc(
	function()
		while wait((0xD117-0xD116))do
			 pcall(
			function()
				local _ra6=game:GetService(("ReplicatedStorage")):FindFirstChild(("rip_indra True Form"))_ra6=(_ra6 or game:GetService(("Workspace")).Enemies:FindFirstChild(("rip_indra")))and("\195\162\194\156\194\133")_ra6=_ra6 or("\195\162\194\157\194\140")
				if _ra6~=_ra5 then
					 _ra4:Set(("Status: ").._ra6)_ra5=_ra6 
				end 
			end)
		end 
	end)
end do
	 
	local _ra7=_r4.Info:CreateSection({Name=("Dough King")}):AddLabel(("Status: "))
	local _ra8=("\194\143")_rc(
	function()
		while wait((0x5DCA-0x5DC9))do
			 pcall(
			function()
				local _ra9=(game:GetService(("ReplicatedStorage")):FindFirstChild(("Dough King"))or game:GetService(("Workspace")).Enemies:FindFirstChild(("Dough King")))and("\195\162\194\156\194\133")or("\195\162\194\157\194\140")
				if _ra9~=_ra8 then
					 _ra7:Set(("Status: ").._ra9)_ra8=_ra9 
				end 
			end)
		end 
	end)
end do
	 
	local _raa=_r4.Info:CreateSection({Name=("Full Moon")}):AddLabel(("\194\143"))_rc(
	function()
		while task.wait((0xA0D-0xA0C))do
			 
			local _rab=game:GetService(("Lighting")).Sky.MoonTextureId 
			local _rac=("Moon: 0/5")
			if _rab==("http://www.roblox.com/asset/?id=9709149431")then
				 _rac=("Moon: 5/5 (Full Moon) \195\162\194\156\194\133")
			elseif _rab==("http://www.roblox.com/asset/?id=9709149052")then
				 _rac=("Moon: 4/5")
			elseif _rab==("http://www.roblox.com/asset/?id=9709143733")then
				 _rac=("Moon: 3/5")
			elseif _rab==("http://www.roblox.com/asset/?id=9709150401")then
				 _rac=("Moon: 2/5")
			elseif _rab==("http://www.roblox.com/asset/?id=9709149680")then
				 _rac=("Moon: 1/5")
			end _raa:Set(_rac)
		end 
	end)
end do
	 
	local _rad=_r4.Info:CreateSection({Name=("Legendary Sword")}):AddLabel(("Status: "))_rc(
	function()
		while wait((0x7F21-0x7F20))do
			 
			local _rae=("Not Found")
			if game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("LegendarySwordDealer"),("1"))then
				 _rae=("Shisui \195\162\194\156\194\133")
			elseif game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("LegendarySwordDealer"),("2"))then
				 _rae=("Wando \195\162\194\156\194\133")
			elseif game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("LegendarySwordDealer"),("3"))then
				 _rae=("Saddi \195\162\194\156\194\133")
			end _rad:Set(_rae)
		end 
	end)
end 
local _raf=_r4.Info:CreateSection({Name=("Bone")}):AddLabel(("\194\143"))selectWeaponSection=_r4.Main:CreateSection({Name=("Select Weapon")})WeaponDropdown=_rm(selectWeaponSection,{Name=("Select Weapon"),Options={("Melee"),("Sword"),("Blox Fruit"),("Gun")},Default=("Melee"),Callback=
function(_rag)_G.ChooseWP=_rag 
end})do
	 _rc(
	function()
		while task.wait(0.5)do
			 pcall(
			function()
				if _G.ChooseWP==("Melee")then
					 
					for _rah,_rai in pairs(plr.Backpack:GetChildren())do
						 
						if _rai.ToolTip==("Melee")then
							 _G.SelectWeapon=_rai.Name 
						end 
					end 
				elseif _G.ChooseWP==("Sword")then
					 
					for _raj,_rak in pairs(plr.Backpack:GetChildren())do
						 
						if _rak.ToolTip==("Sword")then
							 _G.SelectWeapon=_rak.Name 
						end 
					end 
				elseif _G.ChooseWP==("Gun")then
					 
					for _ral,_ram in pairs(plr.Backpack:GetChildren())do
						 
						if _ram.ToolTip==("Gun")then
							 _G.SelectWeapon=_ram.Name 
						end 
					end 
				elseif _G.ChooseWP==("Blox Fruit")then
					 
					for _ran,_rao in pairs(plr.Backpack:GetChildren())do
						 
						if _rao.ToolTip==("Blox Fruit")then
							 _G.SelectWeapon=_rao.Name 
						end 
					end 
				end 
			end)
		end 
	end)
end farmingSection=_r4.Main:CreateSection({Name=("Farming")})FarmLevel=farmingSection:AddToggle({Name=("Auto Farm Level"),Default=false,Callback=
function(_rap)_G.Level=_rap 
	if not _rap then
		 alreadyTeleported=false teleporting=false 
	end 
end})do
	 
	local _raq=false 
	local _rar=false _G.CheckQuestVisible=
	function(_ras)
		local _rat=_ras or game.Players.LocalPlayer 
		local _rau=_rat.PlayerGui:FindFirstChild(("Main"))and _rat.PlayerGui.Main:FindFirstChild(("Quest"))
		local _rav=_rat.PlayerGui:FindFirstChild(("TrackedQuestFrame"))
		if _rau and _rau.Visible then
			 
			local _raw=("\194\143")pcall(
			function()_raw=_rau.Container.QuestTitle.Title.Text 
			end)
			return true,_raw 
		end 
		if _rav then
			 
			if _rav.Enabled then
				 
				local _rax=("\194\143")pcall(
				function()_rax=_rav.Frame.header.textLabel.Text 
				end)
				if _rax==("\194\143")then
					 pcall(
					function()_rax=_rav.Frame.header.textLabel.textLabel.Text 
					end)
				end 
				return true,_rax 
			end 
		end 
		return false,("\194\143")
	end 
	local 
	function _ray()
		if not plr.Character then
			 
			return false 
		end 
		local _raz=plr.Character:FindFirstChild(("HumanoidRootPart"))
		if not _raz then
			 
			return false 
		end 
		if _raz.Position.Y<-((1000*5)-4000)then
			 
			return true 
		end 
		local _rb0=Vector3.new(10533.28,((0*40)-0),9940.48)
		return(Vector3.new(_raz.Position.X,(0x7975-0x7975),_raz.Position.Z)-_rb0).Magnitude<(0xF362-0xE1CE)
	end 
	local 
	function _rb1(...)
		local _rb2=game.Players.LocalPlayer.PlayerGui:FindFirstChild(("Main"))
		if not _rb2 then
			 
			return nil 
		end 
		local _rb3=_rb2 
		for _rb4,_rb5 in ipairs({...})do
			 
			if _rb3 then
				 _rb3=_rb3:FindFirstChild(_rb5)continue 
			end 
			return nil 
		end 
		return _rb3 
	end 
	local 
	function _rb6(...)
		if select(("#"),...)==((1*34)-33)and select(((1*73)-72),...)==("Quest")then
			 
			local _rb7=game.Players.LocalPlayer.PlayerGui:FindFirstChild(("TrackedQuestFrame"))
			if _rb7 then
				 
				local _rb8=_rb7:FindFirstChild(("Frame"))
				if _rb8 then
					 
					return _rb7.Enabled and _rb8.Visible 
				end 
			end 
		end 
		local _rb9=_rb1(...)
		return _rb9~=nil and _rb9.Visible==true 
	end 
	local 
	function _rba()
		local _rbb=game.Players.LocalPlayer.PlayerGui:FindFirstChild(("TrackedQuestFrame"))
		if _rbb then
			 
			local _rbc=_rbb:FindFirstChild(("Frame"))
			if _rbc and _rbc.Visible then
				 
				local _rbd=_rbc:FindFirstChild(("header"))
				local _rbe=_rbd and _rbd:FindFirstChild(("textLabel"))
				if _rbe and _rbe:IsA(("TextLabel"))then
					 
					return tostring(_rbe.Text)
				end 
			end 
		end 
		local _rbf=_rb1(("Quest"),("Container"),("QuestTitle"),("Title"))
		if _rbf then
			 
			return tostring(_rbf.Text)
		end 
		return("\194\143")
	end 
	local 
	function _rbg(_rbh)
		if not _rbh then
			 
			return false 
		end 
		if not _rb6(("Quest"))then
			 
			return false 
		end 
		local _rbi=_rba()
		if _rbi==("\194\143")then
			 
			return false 
		end 
		return string.find(string.lower(_rbi),string.lower(_rbh),(35628-35627),true)~=nil 
	end 
	local 
	function _rbj(_rbk,_rbl,_rbm)
		if _rbg(_rbm)then
			 
			return true 
		end 
		local _rbn=game:GetService(("ReplicatedStorage")):FindFirstChild(("Remotes"))and game:GetService(("ReplicatedStorage")).Remotes:FindFirstChild(("CommF_"))
		if not _rbn then
			 
			return false 
		end 
		local 
		function _rbo()
			return _rbn:InvokeServer(("StartQuest"),_rbk,_rbl)
		end 
		local _rbp=pcall(_rbo)
		if not _rbp then
			 
			return false 
		end 
		local _rbq=os.clock()+((3*53)-156)
		repeat 
			if _rbg(_rbm)then
				 
				return true 
			end task.wait(0.25)
		until _rbq<=os.clock()
		return _rbg(_rbm)
	end _rc(
	function()
		while task.wait(Sec)do
			 
			if _G.Level then
				 
				local _rbr 
				repeat pcall(
					function()
						local _rbs=plr.Character or plr.CharacterAdded:Wait()
						local _rbt=_rbs:WaitForChild(("HumanoidRootPart"))
						if not _rbt then
							 
							return 
						end 
						local _rbu=plr.Data.Level.Value 
						local _rbv=_ray()_rb6(("Quest"))_rba()
						if World3 and _rbu>=((2600*56)-143000)and not(_rbv or _rar or _raq)then
							 _rar=true 
							local _rbw=CFrame.new(-16269.7041,25.2288494,1373.65955)
							local _rbx=(0xE0E2-0xE0E2)
							while true do
								 task.wait(Sec)_tp(_rbw)_rbx+=(20941-20940)
								if _G.Level then
									 
									if(_rbt.Position-_rbw.Position).Magnitude<=(21676-21668)or _rbx>((20*88)-1740)then
										 break 
									end 
								else break 
							end 
						end 
						if not _G.Level then
							 _rar=false 
							return 
						end task.wait(((1*54)-53))pcall(
						function()game:GetService(("ReplicatedStorage")).Modules.Net:FindFirstChild(("RF/SubmarineWorkerSpeak")):InvokeServer(unpack({("TravelToSubmergedIsland")}))
						end)
						local _rby=tick()
						while true do
							 task.wait(0.5)
							local _rbz=_ray()
							local _rc0=(_rbt.Position-_rbw.Position).Magnitude>((50*58)-2850)
							if _rbz then
								 break 
							elseif _rc0 or not _G.Level or tick()-_rby>(31922-31907)then
								 break 
							end 
						end task.wait((22662-22660))_raq=true _rar=false 
					elseif _rbv or _rbu<(0xE7D9-0xDDB1)or not World3 then
						 _raq=true _rar=false 
						local _rc1=QuestNeta()
						if not _rc1 or not _rc1[((1*86)-85)]then
							 task.wait(((1*73)-72))
							return 
						end 
						local _rc2=_rb6(("Quest"))
						if _rc2 then
							 _rc2=_rbg(_rc1[((5*23)-110)]or _rc1[(52687-52686)])
						end 
						if _rb6(("Quest"))and not _rc2 then
							 replicated.Remotes.CommF_:InvokeServer(("AbandonQuest"))task.wait(0.2)
							return 
						end 
						if not _rc2 then
							 
							local _rc3=_rc1[(0xDEE9-0xDEE3)]
							if _rc3 then
								 _tp(_rc3)task.wait((21299-21297))
								if(_rbt.Position-_rc3.Position).Magnitude<=(0x8806-0x87FC)then
									 _rbj(_rc1[(0x26BB-0x26B8)],_rc1[((2*91)-180)],_rc1[(39768-39763)]or _rc1[(8320-8319)])
								end 
							else _rbj(_rc1[((3*20)-57)],_rc1[((2*41)-80)],_rc1[(0x1B11-0x1B0C)]or _rc1[(0xA35A-0xA359)])
						end 
						return 
					end 
					local _rc4=_rc1[(0x3702-0x3701)]
					local _rc5=false 
					local _rc6 
					local _rc7 
					for _rc8,_rc9 in pairs(workspace.Enemies:GetChildren())do
						 _rc7=_rc9 
						if string.find(_rc7.Name,_rc4)and _r1o.Alive(_rc7)then
							 _rc6=(0x3991-0x3990)break 
						end 
					end 
					if _rc6==(0x9338-0x9337)then
						 _rc5=true 
						while true do
							 task.wait(Sec)_tp(_rc7.HumanoidRootPart.CFrame*CFrame.new((56605-56605),_G.__GetFarmY((62744-62724)),((0*92)-0)))_r1o.Kill(_rc7,_G.Level)
							if _rb6(("Quest"))then
								 
								if not _G.Level or not _rc7.Parent or _rc7.Humanoid.Health<=(36941-36941)then
									 break 
								end 
							else break 
						end 
					end 
				end 
				if not _rc5 then
					 
					for _rca,_rcb in pairs(replicated:GetChildren())do
						 
						if string.find(_rcb.Name,_rc4)then
							 
							if _r1o.Alive(_rcb)then
								 _rc5=true _tp(_rcb.HumanoidRootPart.CFrame*CFrame.new(((0*30)-0),_G.__GetFarmY((0x6DB4-0x6DA0)),((0*28)-0)))break 
							end 
						end 
					end 
				end 
				if not _rc5 then
					 
					for _rcc,_rcd in pairs(workspace._WorldOrigin.EnemySpawns:GetChildren())do
						 
						if string.find(_rcd.Name,_rc4)then
							 _tp(_rcd.CFrame*CFrame.new((0xE32C-0xE32C),_G.__GetFarmY((23494-23474)),(60651-60651)))break 
						end 
					end 
				end 
			end 
		end)_rbr=nil 
		while task.wait(Sec)do
			 
			if _G.Level then
				 _rbr=((1*10)-9)break 
			end _rar=false _raq=false 
		end 
	until _rbr~=((1*60)-59)
	return 
end _rar=false _raq=false 
end 
end)
end ClosetMons=farmingSection:AddToggle({Name=("Auto Farm Nearest"),Default=false,Callback=
function(_rce)_G.AutoFarmNear=_rce 
end})_rc(
function()
	while wait()do
		 pcall(
		function()
			if _G.AutoFarmNear then
				 
				for _rcf,_rcg in pairs(workspace.Enemies:GetChildren())do
					 
					if(_rcg:FindFirstChild(("Humanoid"))or _rcg:FindFirstChild(("HumanoidRootPart")))and _rcg.Humanoid.Health>(0xF6BE-0xF6BE)then
						 
						while true do
							 wait()_r1o.Kill(_rcg,_G.AutoFarmNear)
							if _G.AutoFarmNear then
								 
								if not _rcg.Parent or _rcg.Humanoid.Health<=(0x8CE7-0x8CE7)then
									 break 
								end 
							else break 
						end 
					end 
				end 
			end 
		end 
	end)
end 
end)FactoryRaids=farmingSection:AddToggle({Name=("Auto Factory Raid"),Default=false,Callback=
function(_rch)_G.AutoFactory=_rch 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.AutoFactory then
				 
				local _rci=GetConnectionEnemies(("Core"))
				if _rci then
					 
					while true do
						 wait()EquipWeapon(_G.SelectWeapon)_tp(CFrame.new(448.46756,199.356781,-441.389252))
						if _rci.Humanoid.Health<=(0x93B2-0x93B2)then
							 break 
						elseif _G.AutoFactory==false then
							 break 
						end 
					end 
				else _tp(CFrame.new(448.46756,199.356781,-441.389252))
			end 
		end 
	end)
end 
end)do
	 CastleRaids=farmingSection:AddToggle({Name=("Auto Pirate Raid"),Default=false,Callback=
	function(_rcj)_G.AutoRaidCastle=_rcj 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.AutoRaidCastle then
				 pcall(
				function()
					local _rck=CFrame.new(-5496.17432,313.768921,-2841.53027,0.924894512,7.37058015e-09,0.380223751,3.5881019e-08,(0x2577-0x2576),-1.06665446e-07,-0.380223751,1.12297109e-07,0.924894512)
					if(CFrame.new(-5539.3115234375,313.800537109375,-2972.372314453125).Position-Root.Position).Magnitude<=((500*9)-4000)then
						 
						for _rcl,_rcm in pairs(workspace.Enemies:GetChildren())do
							 
							if _rcm:FindFirstChild(("HumanoidRootPart"))and _rcm:FindFirstChild(("Humanoid"))and _rcm.Humanoid.Health>((0*4)-0)and _rcm.Name and(_rcm.HumanoidRootPart.Position-Root.Position).Magnitude<=(0x9072-0x88A2)then
								 
								while true do
									 wait()_r1o.Kill(_rcm,_G.AutoRaidCastle)
									if _G.AutoRaidCastle and _rcm.Parent and not(_rcm.Humanoid.Health<=((0*79)-0))then
										 
										if not workspace.Enemies:FindFirstChild(_rcm.Name)then
											 break 
										end 
									else break 
								end 
							end 
						end 
					end 
				else 
				local _rcn={("Galley Pirate"),("Galley Captain"),("Raider"),("Mercenary"),("Vampire"),("Zombie"),("Snow Trooper"),("Winter Warrior"),("Lab Subordinate"),("Horned Warrior"),("Magma Ninja"),("Lava Pirate"),("Ship Deckhand"),("Ship Engineer"),("Ship Steward"),("Ship Officer"),("Arctic Warrior"),("Snow Lurker"),("Sea Soldier"),("Water Fighter")}
				for _rco=(0x7C4A-0x7C49),#_rcn do
					 
					if replicated:FindFirstChild(_rcn[_rco])then
						 
						for _rcp,_rcq in pairs(replicated:GetChildren())do
							 
							if table.find(_rcn,_rcq.Name)then
								 _tp(_rck)
							end 
						end 
					end 
				end 
			end 
		end)
	end 
end 
end)
end Ecto=farmingSection:AddToggle({Name=("Auto Farm Ectoplasm"),Default=false,Callback=
function(_rcr)_G.AutoEctoplasm=_rcr 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.AutoEctoplasm then
				 
				local _rcs=GetConnectionEnemies({("Ship Deckhand"),("Ship Engineer"),("Ship Steward"),("Ship Officer"),("Arctic Warrior")})
				if _r1o.Alive(_rcs)then
					 
					while true do
						 wait()_r1o.Kill(_rcs,_G.AutoEctoplasm)
						if _G.AutoEctoplasm then
							 
							if not _rcs.Parent or _rcs.Humanoid.Health<=(34974-34974)then
								 break 
							end 
						else break 
					end 
				end 
			else replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(923.21252441406,126.9760055542,32852.83203125))
		end 
	end 
end)
end 
end)chestSection=_r4.Main:CreateSection({Name=("Chest")})do
	 ChestTW=chestSection:AddToggle({Name=("Auto Farm Chest"),Default=false,Callback=
	function(_rct)_G.AutoFarmChest=_rct 
	end})
end _rc(
function()
	while wait(Sec)do
		 
		if _G.AutoFarmChest then
			 pcall(
			function()
				local _rcu=game:GetService(("CollectionService"))
				local _rcv=game:GetService(("Players")).LocalPlayer 
				local _rcw=_rcv.Character or _rcv.CharacterAdded:Wait()
				if not _rcw then
					 
					return 
				end 
				local _rcx=_rcw:GetPivot().Position 
				local _rcy=_rcu:GetTagged(("_ChestTagged"))
				local _rcz=math.huge 
				local _rd0 
				for _rd1=((1*52)-51),#_rcy do
					 
					local _rd2=_rcy[_rd1]
					local _rd3=(_rd2:GetPivot().Position-_rcx).Magnitude 
					if(not SelectedIsland or _rd2:IsDescendantOf(SelectedIsland))and not _rd2:GetAttribute(("IsDisabled"))and _rd3<_rcz then
						 _rcz=_rd3 _rd0=_rd2 
					end 
				end 
				if _rd0 then
					 _tp(_rd0:GetPivot())
				end 
			end)
		end 
	end 
end)do
	 ChestBP=chestSection:AddToggle({Name=("Auto Chest Bypass"),Default=false,Callback=
	function(_rd4)_G.AutoChestBP=_rd4 
		if _rd4 then
			 
			local _rd5=game:GetService(("Players")).LocalPlayer 
			local _rd6=false 
			local _rd7={}
			local _rd8=true 
			local 
			function _rd9()
				if not _rd5.Character then
					 _rd5.CharacterAdded:Wait()
				end _rd5.Character:WaitForChild(("HumanoidRootPart"))
				return _rd5.Character 
			end 
			local 
			function _rda()
				if _rd8 then
					 _rd8=false 
					for _rdb,_rdc in pairs(game:GetDescendants())do
						 
						if _rdc.Name:find(("Chest"))and _rdc.ClassName==("Part")then
							 table.insert(_rd7,_rdc)
						end 
					end 
				end 
				local _rdd={}
				for _rde,_rdf in pairs(_rd7)do
					 
					if _rdf:FindFirstChild(("TouchInterest"))then
						 table.insert(_rdd,_rdf)
					end 
				end 
				local _rdg=_rd9().LowerTorso table.sort(_rdd,
				function(_rdh,_rdi)
					return(_rdg.Position-_rdh.Position).Magnitude<(_rdg.Position-_rdi.Position).Magnitude 
				end)
				return _rdd 
			end 
			local 
			function _rdj()
				if _rd6 then
					 
					return 
				end _rd6=true _rc(
				function()
					while _G.AutoChestBP do
						 
						if not _rd5.Character or not _rd5.Character.Parent then
							 break 
						end 
						local _rdk=_rda()
						if#_rdk>((0*75)-0)then
							 _rd9().HumanoidRootPart.CFrame=_rdk[(0x2713-0x2712)].CFrame 
						end task.wait(0.1)
					end _rd6=false 
				end)
			end _rf(_rd5.CharacterAdded,
			function()_rd9()task.wait(0.5)
				if _G.AutoChestBP then
					 _rdj()
				end 
			end)_rdj()
		end 
	end})
end do
	 StopI=chestSection:AddToggle({Name=("Stop Items"),Default=false,Callback=
	function(_rdl)_G.StopWhenChalice=_rdl 
	end})
end do
	 _rc(
	function()
		while wait(0.2)do
			 
			if _G.StopWhenChalice and(_G.AutoFarmChest or _G.AutoChestBP)then
				 
				local _rdm 
				repeat pcall(
					function()
						if GetBP(("God's Chalice"))or GetBP(("Sweet Chalice"))then
							 _G.AutoFarmChest=false _G.AutoChestBP=false 
						elseif GetBP(("Fist of Darkness"))then
							 _G.AutoFarmChest=false _G.AutoChestBP=false 
							return 
						end 
					end)_rdm=nil 
					while wait(0.2)do
						 
						if _G.StopWhenChalice and(_G.AutoFarmChest or _G.AutoChestBP)then
							 _rdm=(26997-26996)break 
						end 
					end 
				until _rdm~=(0xB82A-0xB829)
				return 
			end 
		end 
	end)
end collectBerrySection=_r4.Main:CreateSection({Name=("Collect Berry")})Berry=collectBerrySection:AddToggle({Name=("Auto Farm Berry"),Default=false,Callback=
function(_rdn)_G.AutoBerry=_rdn 
end})_rc(
function()
	while wait(Sec)do
		 
		if _G.AutoBerry then
			 
			local _rdo=game:GetService(("CollectionService"))
			local _rdp=game:GetService(("Players")).LocalPlayer 
			local _rdq=_rdo:GetTagged(("BerryBush"))
			local _rdr=(61424-61423)
			local _rds=#_rdq 
			if true then
				 
				if _rdr<=_rds then
					 
				end continue 
			end 
			if _rdr>=_rds then
				 
			end 
		end 
	end 
end)BerryH=collectBerrySection:AddToggle({Name=("Auto Farm Berry + Hop"),Default=false,Callback=
function(_rdt)_G.AutoBerryH=_rdt 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.AutoBerryH then
				 
				local _rdu=game:GetService(("CollectionService"))
				local _rdv=game:GetService(("Players")).LocalPlayer 
				local _rdw=_rdu:GetTagged(("BerryBush"))
				if#_rdw==((0*18)-0)then
					 
					local _rdx=game:GetService(("TeleportService"))
					local _rdy={}
					local _rdz=pcall(
					function()_rdy=game:GetService(("HttpService")):JSONDecode(game:HttpGet(("https://games.roblox.com/v1/games/")..game.PlaceId..("/servers/Public?sortOrder=Asc&limit=100")))
					end)
					if _rdz then
						 
						if _rdy.data then
							 
							for _re0,_re1 in pairs(_rdy.data)do
								 
								if _re1.playing<_re1.maxPlayers and _re1.id~=game.JobId then
									 _rdx:TeleportToPlaceInstance(game.PlaceId,_re1.id,_rdv)break 
								end 
							end 
						end 
					end 
				else 
				for _re2=(0x727C-0x727B),#_rdw do
					 
					local _re3=_rdw[_re2]
					for _re4,_re5 in pairs(_re3:GetAttributes())do
						 
						if not BerryArray or table.find(BerryArray,_re5)then
							 _tp(_re3.Parent:GetPivot())
							for _re6=(6870-6869),#_rdw do
								 
								for _re7,_re8 in pairs(_rdw[_re6]:GetChildren())do
									 
									if not BerryArray or table.find(BerryArray,_re8.Name)then
										 _tp(_re8.WorldPivot)fireproximityprompt(_re8.ProximityPrompt,math.huge)
									end 
								end 
							end 
						end 
					end 
				end 
			end 
		end 
	end 
end)
end farmMobSection=_r4.Main:CreateSection({Name=("Farm Mob")})do
	 
	if World1 then
		 _rm(farmMobSection,{Name=("Select Mob"),Options={("Bandit"),("Monkey"),("Gorilla"),("Pirate"),("Brute"),("Desert Bandit"),("Desert Officer"),("Snow Bandit"),("Snowman"),("Chief Petty Officer"),("Sky Bandit"),("Dark Master"),("Toga Warrior"),("Gladiator"),("Military Soldier"),("Military Spy"),("Fishman Warrior"),("Fishman Commando"),("God's Guard"),("Shanda"),("Royal Squad"),("Royal Soldier"),("Galley Pirate"),("Galley Captain")},Default=((1*48)-47),Callback=
		function(_re9)getgenv().SelectMob=_re9 
		end})
	end 
end 
if World2 then
	 _rm(farmMobSection,{Name=("Select Mob"),Options={("Raider"),("Mercenary"),("Swan Pirate"),("Factory Staff"),("Marine Lieutenant"),("Marine Captain"),("Zombie"),("Vampire"),("Snow Trooper"),("Winter Warrior"),("Lab Subordinate"),("Horned Warrior"),("Magma Ninja"),("Lava Pirate"),("Ship Deckhand"),("Ship Engineer"),("Ship Steward"),("Ship Officer"),("Arctic Warrior"),("Snow Lurker"),("Sea Soldier"),("Water Fighter")},Default=(58894-58893),Callback=
	function(_rea)getgenv().SelectMob=_rea 
	end})
end do
	 
	if World3 then
		 _rm(farmMobSection,{Name=("Select Mob"),Options={("Pirate Millionaire"),("Dragon Crew Warrior"),("Dragon Crew Archer"),("Female Islander"),("Giant Islander"),("Marine Commodore"),("Marine Rear Admiral"),("Fishman Raider"),("Fishman Captain"),("Forest Pirate"),("Mythological Pirate"),("Jungle Pirate"),("Musketeer Pirate"),("Reborn Skeleton"),("Living Zombie"),("Demonic Soul"),("Posessed Mummy"),("Peanut Scout"),("Peanut President"),("Ice Cream Chef"),("Ice Cream Commander"),("Cookie Crafter"),("Cake Guard"),("Baking Staff"),("Head Baker"),("Cocoa Warrior"),("Chocolate Bar Battler"),("Sweet Thief"),("Candy Rebel"),("Candy Pirate"),("Snow Demon"),("Isle Outlaw"),("Island Boy"),("Sun-kissed Warrior"),("Isle Champion")},Default=((1*81)-80),Callback=
		function(_reb)getgenv().SelectMob=_reb 
		end})
	end 
end farmMobSection:AddToggle({Name=("Auto Kill Mob"),Default=false,Callback=
function(_rec)_G.AutoKillMob=_rec 
end})do
	 _rc(
	function()
		while wait()do
			 
			if _G.AutoKillMob then
				 pcall(
				function()
					if game:GetService(("Workspace")).Enemies:FindFirstChild(getgenv().SelectMob)then
						 
						for _red,_ree in pairs(game:GetService(("Workspace")).Enemies:GetChildren())do
							 
							if _ree.Name==getgenv().SelectMob and _ree:FindFirstChild(("Humanoid"))and _ree:FindFirstChild(("HumanoidRootPart"))and _ree.Humanoid.Health>(28127-28127)then
								 
								while true do
									 game:GetService(("RunService")).Heartbeat:Wait()_r1o.Kill(_ree,_G.AutoKillMob)
									if _G.AutoKillMob then
										 
										if not _ree.Parent or _ree.Humanoid.Health<=(0x571E-0x571E)then
											 break 
										end 
									else break 
								end 
							end 
						end 
					end 
				end 
			end)
		end 
	end 
end)
end farmAllIslandSection=_r4.Main:CreateSection({Name=("Farm All Island")})do
	 
	local _ref={Pirates={CFrame=CFrame.new(-2709.67944,24.5206585,2104.24585,-0.744724929,-3.97967455e-08,-0.667371571,4.32403588e-08,((1*16)-15),-1.07884304e-07,0.667371571,-1.09201515e-07,-0.744724929),Mobs={("Bandit")}},Marine={CFrame=CFrame.new(-2709.67944,24.5206585,2104.24585,-0.744724929,-3.97967455e-08,-0.667371571,4.32403588e-08,(0xCDBC-0xCDBB),-1.07884304e-07,0.667371571,-1.09201515e-07,-0.744724929),Mobs={("Trainee")}},Jungle={CFrame=CFrame.new(-((1600*60)-94400),((36*9)-288),(0xF26B-0xF1D5)),Mobs={("Monkey"),("Gorilla")}},[("Pirate Village")]={CFrame=CFrame.new(-((1100*58)-62700),(0x3643-0x363F),((3850*76)-288750)),Mobs={("Pirate"),("Brute")}},Desert={CFrame=CFrame.new((0x2524-0x20E2),(62696-62689),((4370*33)-139840)),Mobs={("Desert Bandit"),("Desert Officer")}},[("Frozen Village")]={CFrame=CFrame.new((44360-43160),((28*15)-392),-(44279-42779)),Mobs={("Snow Bandit"),("Snowman")}},[("Marine Fortress")]={CFrame=CFrame.new(-(27305-22805),(0xDA1A-0xDA06),((4250*83)-348500)),Mobs={("Chief Petty Officer")}},[("Skylands Lower")]={CFrame=CFrame.new(-(0x10A55-0xF6CD),(41444-40744),-((2500*85)-210000)),Mobs={("Sky Bandit"),("Dark Master")}},Prison={CFrame=CFrame.new((57423-52548),((6*65)-384),((735*89)-64680)),Mobs={("Prisoner"),("Dangerous Prisoner")}},Colosseum={CFrame=CFrame.new(-((1500*82)-121500),(19387-19327),-(45338-45048)),Mobs={("Toga Warrior"),("Gladiator")}},[("Magma Village")]={CFrame=CFrame.new(-((5200*82)-421200),(14435-14427),(0x5087-0x2FB7)),Mobs={("Military Soldier"),("Military Spy")}},[("Underwater City")]={CFrame=CFrame.new(((61160*14)-795080),(10494-10489),((1819*93)-167348)),Mobs={("Fishman Warrior"),("Fishman Commando")}},[("Skylands Upper")]={CFrame=CFrame.new(-((7880*50)-386120),((5545*76)-415875),-(0xE2A4-0xE128)),Mobs={("Shanda"),("Royal Squad"),("Royal Soldier")}}}
	local _reg={[("Kingdom of Rose")]={CFrame=CFrame.new(-(0xECD4-0xEB93),((73*66)-4745),(0x100C4-0xFF9B)),Mobs={("Raider"),("Mercenary"),("Swan Pirate"),("Factory Staff")}},[("Green Zone")]={CFrame=CFrame.new(-((2447*94)-227571),((73*85)-6132),-((3211*41)-128440)),Mobs={("Marine Lieutenant"),("Marine Captain")}},[("Graveyard Island")]={CFrame=CFrame.new(-(49479-39964),((142*11)-1420),(12963-7427)),Mobs={("Zombie"),("Vampire")}},[("Snow Mountain")]={CFrame=CFrame.new((51478-50917),(19765-19364),-(0x10D25-0xF86B)),Mobs={("Snow Trooper"),("Winter Warrior")}},[("Hot and Cold (Cold)")]={CFrame=CFrame.new(-((6026*35)-204884),((15*76)-1125),-((5062*66)-329030)),Mobs={("Lab Subordinate"),("Horned Warrior")}},[("Hot and Cold (Hot)")]={CFrame=CFrame.new(-((5478*55)-295812),((15*36)-525),-(29508-24268)),Mobs={("Magma Ninja"),("Lava Pirate")}},[("Cursed Ship")]={CFrame=CFrame.new((0xD7CB-0xD445),(40376-40250),(64978-31907)),Mobs={("Ship Deckhand"),("Ship Engineer"),("Ship Steward"),("Ship Officer")}},[("Ice Castle")]={CFrame=CFrame.new((0xC747-0xAF4E),(6862-6568),-(0x4EA3-0x3448)),Mobs={("Arctic Warrior"),("Snow Lurker")}},[("Forgotten Island")]={CFrame=CFrame.new(-((3043*16)-45645),(28827-28589),-(0xDBA8-0xB3D9)),Mobs={("Sea Soldier"),("Water Fighter")}}}
	local _reh={[("Port Town")]={CFrame=CFrame.new(-(0x7301-0x71DF),(0x85FB-0x85CF),(0x7032-0x5AE8)),Mobs={("Pirate Millionaire"),("Pistol Billionaire")}},[("Hydra Island")]={CFrame=CFrame.new((0x5092-0x3C26),(0xF9E2-0xF786),((345*74)-25185)),Mobs={("Dragon Crew Warrior"),("Dragon Crew Archer"),("Female Islander"),("Giant Islander"),("Training Dummy")}},[("Great Tree")]={CFrame=CFrame.new(((2682*85)-225288),(0x1BF8-0x1566),-(0x3C12-0x1FFC)),Mobs={("Marine Commodore"),("Marine Rear Admiral")}},[("Floating Turtle")]={CFrame=CFrame.new(-(25715-13715),(4595-4264),-((8500*96)-807500)),Mobs={("Forest Pirate"),("Mythological Pirate"),("Jungle Pirate"),("Musketeer Pirate"),("Fishman Raider"),("Fishman Captain")}},[("Haunted Castle")]={CFrame=CFrame.new(-((9515*3)-19030),((142*66)-9230),(57735-52199)),Mobs={("Reborn Skeleton"),("Living Zombie"),("Demonic Soul"),("Posessed Mummy")}},[("Sea of Treats")]={CFrame=CFrame.new(-(0xAE4D-0xA9D4),((13*42)-533),-((14450*36)-505750)),Mobs={("Peanut Scout"),("Peanut President"),("Ice Cream Commander"),("Cookie Crafter"),("Cake Guard"),("Baking Staff"),("Head Baker"),("Cocoa Warrior"),("Chocolate Bar Battler"),("Sweet Thief"),("Candy Rebel")}},[("Tiki Outpost")]={CFrame=CFrame.new(-((16200*30)-469800),(18435-18345),-(35827-18527)),Mobs={("Isle Outlaw"),("Island Boy"),("Sun-kissed Warrior"),("Isle Champion")}},[("Submerged Island")]={CFrame=CFrame.new(-(8856-5656),-(0xB90F-0xB905),-(39590-29590)),Mobs={("Reef Bandit"),("Coral Pirate"),("Sea Chanter"),("Ocean Prophet"),("High Disciple"),("Grand Devotee")}}}
	if World1 then
		 _rm(farmAllIslandSection,{Name=("Select Island"),Options={("Pirates"),("Marine"),("Jungle"),("Pirate Village"),("Desert"),("Frozen Village"),("Marine Fortress"),("Skylands Lower"),("Prison"),("Colosseum"),("Magma Village"),("Underwater City"),("Skylands Upper")},Default=((1*51)-50),Callback=
		function(_rei)_G.SelectIsland=_rei 
		end})
	end 
	if World2 then
		 _rm(farmAllIslandSection,{Name=("Select Island"),Options={("Kingdom of Rose"),("Green Zone"),("Graveyard Island"),("Snow Mountain"),("Hot and Cold (Cold)"),("Hot and Cold (Hot)"),("Cursed Ship"),("Ice Castle"),("Forgotten Island")},Default=(4251-4250),Callback=
		function(_rej)_G.SelectIsland=_rej 
		end})
	end 
	if World3 then
		 _rm(farmAllIslandSection,{Name=("Select Island"),Options={("Port Town"),("Hydra Island"),("Great Tree"),("Floating Turtle"),("Haunted Castle"),("Sea of Treats"),("Tiki Outpost"),("Submerged Island")},Default=(34448-34447),Callback=
		function(_rek)_G.SelectIsland=_rek 
		end})
	end 
	local _rel 
	if World1 then
		 _rel=_ref 
	elseif World2 then
		 _rel=_reg 
	elseif World3 then
		 _rel=_reh 
	end farmAllIslandSection:AddToggle({Name=("Auto Farm All Island"),Default=false,Callback=
	function(_rem)_G.AutoFarmIsland=_rem 
	end})_rc(
	function()
		while task.wait(0.2)do
			 
			if _G.AutoFarmIsland and _G.SelectIsland and _rel then
				 
				local _ren=_rel[_G.SelectIsland]
				if _ren then
					 
					local _reo=_ren.CFrame 
					local _rep={}
					for _req,_rer in ipairs(_ren.Mobs)do
						 _rep[_rer]=true 
					end 
					local _res=false 
					for _ret,_reu in pairs(workspace.Enemies:GetChildren())do
						 
						if _rep[_reu.Name]then
							 
							if _reu:FindFirstChild(("Humanoid"))then
								 
								if _reu:FindFirstChild(("HumanoidRootPart"))and _reu.Humanoid.Health>(0x66D0-0x66D0)then
									 _res=true 
									while true do
										 task.wait()_tp(_reu.HumanoidRootPart.CFrame*CFrame.new((63183-63183),_G.__GetFarmY((23087-23077)),((0*63)-0)))_r1o.Kill(_reu,true)
										if not _G.AutoFarmIsland then
											 break 
										end 
										if _reu.Parent then
											 
											if not(_reu.Humanoid.Health<=(0x5917-0x5917))then
												 continue 
											end 
										end break 
									end 
								end 
							end 
						end 
					end 
					if not _res then
						 _tp(_reo)
					end 
				end 
			end 
		end 
	end)
end farmEliteHunterSection=_r4.Main:CreateSection({Name=("Farm Elite Hunter")})do
	 
	local _rev=farmEliteHunterSection:AddLabel(("Elite Progress : 0"))_rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				local _rew=replicated.Remotes.CommF_:InvokeServer(("EliteHunter"),("Progress"))_rev:Set(("Elite Progress : ")..tostring(_rew or(0xF6C5-0xF6C5)))
			end)
		end 
	end)
end do
	 
	local _rex=farmEliteHunterSection:AddLabel(("Status: Not Found"))_rc(
	function()
		local _rey=("\194\143")
		while wait((0xB2C4-0xB2C3))do
			 pcall(
			function()
				local _rez=(game:GetService(("ReplicatedStorage")):FindFirstChild(("Diablo"))or game:GetService(("ReplicatedStorage")):FindFirstChild(("Deandre"))or game:GetService(("ReplicatedStorage")):FindFirstChild(("Urban"))or game:GetService(("Workspace")).Enemies:FindFirstChild(("Diablo"))or game:GetService(("Workspace")).Enemies:FindFirstChild(("Deandre"))or game:GetService(("Workspace")).Enemies:FindFirstChild(("Urban")))and("\195\162\194\156\194\133")or("\195\162\194\157\194\140")
				local _rf0=game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("EliteHunter"),("Progress"))
				if _rez~=_rey then
					 _rex:Set(("Status: ").._rez..(" | Killed: ")..tostring(_rf0 or("?")))_rey=_rez 
				end 
			end)
		end 
	end)
end do
	 EliteQ=farmEliteHunterSection:AddToggle({Name=("Auto Farm Elite"),Default=false,Callback=
	function(_rf1)_G.FarmEliteHunt=_rf1 
	end})
end do
	 _rc(
	function()
		while wait((0x39DD-0x39DC))do
			 pcall(
			function()
				if _G.FarmEliteHunt then
					 
					local _rf2=plr.PlayerGui.Main.Quest 
					local _rf3=_rf2.Container.QuestTitle.Title.Text 
					if _rf2.Visible then
						 
						local _rf4 
						for _rf5,_rf6 in pairs({("Diablo"),("Urban"),("Deandre")})do
							 
							if string.find(_rf3,_rf6)then
								 _rf4=_rf6 break 
							end 
						end 
						if _rf4 then
							 
							local _rf7 
							for _rf8,_rf9 in pairs(replicated:GetChildren())do
								 
								if _rf9.Name==_rf4 and _rf9:FindFirstChild(("HumanoidRootPart"))then
									 _rf7=_rf9 break 
								end 
							end 
							for _rfa,_rfb in pairs(Enemies:GetChildren())do
								 
								if _rfb.Name==_rf4 and _r1o.Alive(_rfb)then
									 _rf7=_rfb break 
								end 
							end 
							if _rf7 and _rf7:FindFirstChild(("HumanoidRootPart"))then
								 _tp(_rf7.HumanoidRootPart.CFrame*CFrame.new((0x31EE-0x31EE),_G.__GetFarmY((0x121A-0x11FC)),((0*61)-0)))
								while true do
									 wait()_r1o.Kill(_rf7,_G.FarmEliteHunt)
									if _G.FarmEliteHunt then
										 
										if not _rf7.Parent or _rf7.Humanoid.Health<=(0x4904-0x4904)or not _rf2.Visible then
											 break 
										end 
									else break 
								end 
							end 
						else wait(((5*76)-375))
					end 
				else replicated.Remotes.CommF_:InvokeServer(("AbandonQuest"))
			end 
		else 
		local _rfc=replicated.Remotes.CommF_:InvokeServer(("EliteHunter"))
		if _rfc==nil or string.find(_rfc,("Cooldown"))then
			 wait(((10*56)-550))
			return 
		end task.wait(((1*56)-55))
	end 
end 
end)
end 
end)
end do
	 EliteH=farmEliteHunterSection:AddToggle({Name=("Auto Farm Elite + Hop"),Default=false,Callback=
	function(_rfd)_G.FarmEliteH=_rfd 
	end})
end do
	 
	local 
	function _rfe()
		local _rff=game:GetService(("HttpService"))
		local _rfg=game:GetService(("TeleportService"))
		local _rfh=("\194\143")
		local _rfi=false 
		repeat 
			local _rfj,_rfk=pcall(
			function()
				return game:HttpGet(("https://games.roblox.com/v1/games/")..game.PlaceId..("/servers/Public?sortOrder=Asc&limit=100&cursor=").._rfh)
			end)
			if _rfj and _rfk then
				 
				local _rfl=_rff:JSONDecode(_rfk)
				if _rfl.data then
					 
					for _rfm,_rfn in pairs(_rfl.data)do
						 
						if _rfn.playing<_rfn.maxPlayers and _rfn.id~=game.JobId then
							 _rfi=true _rfg:TeleportToPlaceInstance(game.PlaceId,_rfn.id)break 
						end 
					end _rfh=_rfl.nextPageCursor or("\194\143")
				end 
			end 
		until not _rfh or _rfi 
	end _rc(
	function()
		if task.wait(((1*73)-72))then
			 
			repeat pcall(
				function()
					if _G.FarmEliteH then
						 
						local _rfo=plr.PlayerGui.Main.Quest 
						local _rfp=_rfo.Container.QuestTitle.Title.Text 
						if _rfo.Visible then
							 
							local _rfq 
							for _rfr,_rfs in pairs({("Diablo"),("Urban"),("Deandre")})do
								 
								if string.find(_rfp,_rfs)then
									 _rfq=_rfs break 
								end 
							end 
							if _rfq then
								 
								local _rft 
								for _rfu,_rfv in pairs(replicated:GetChildren())do
									 
									if _rfv.Name==_rfq and _rfv:FindFirstChild(("HumanoidRootPart"))then
										 _rft=_rfv break 
									end 
								end 
								for _rfw,_rfx in pairs(workspace.Enemies:GetChildren())do
									 
									if _rfx.Name==_rfq and _r1o.Alive(_rfx)then
										 _rft=_rfx break 
									end 
								end 
								if _rft and _rft:FindFirstChild(("HumanoidRootPart"))then
									 _tp(_rft.HumanoidRootPart.CFrame*CFrame.new((0xE8AA-0xE8AA),_G.__GetFarmY((23904-23874)),(0x5CC6-0x5CC6)))
									while true do
										 wait()_r1o.Kill(_rft,_G.FarmEliteH)
										if _G.FarmEliteH then
											 
											if not _rft.Parent or _rft.Humanoid.Health<=((0*14)-0)or not _rfo.Visible then
												 break 
											end 
										else break 
									end 
								end 
							else task.wait((16697-16692))_rfe()
						end 
					else replicated.Remotes.CommF_:InvokeServer(("AbandonQuest"))task.wait(((1*86)-85))_rfe()
				end 
			else 
			local _rfy=replicated.Remotes.CommF_:InvokeServer(("EliteHunter"))
			if _rfy==nil or string.find(_rfy,("Cooldown"))then
				 _rfe()
				return 
			end task.wait((0x1D16-0x1D15))
		end 
	end 
end)
until not task.wait((0x87CD-0x87CC))
end 
end)
end farmRipIndraSection=_r4.Main:CreateSection({Name=("Farm Rip Indra")})farmRipIndraSection:AddToggle({Name=("Auto Attack Rip Indra"),Default=false,Callback=
function(_rfz)_G.AutoRipIngay=_rfz 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.AutoRipIngay then
					 
					local _rg0=GetConnectionEnemies(("rip_indra"))
					if GetWP(("Dark Dagger"))and(GetIn(("Valkyrie"))or not _rg0)then
						 replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(-5097.93164,316.447021,-3142.66602,-0.405007899,-4.31682743e-08,0.914313197,-1.90943332e-08,(30016-30015),3.8755779e-08,-0.914313197,-1.76180437e-09,-0.405007899))wait(0.1)_tp(CFrame.new(-5344.822265625,423.98541259766,-2725.0930175781))
					else 
					while true do
						 wait()_r1o.Kill(_rg0,_G.AutoRipIngay)
						if _G.AutoRipIngay then
							 
							if not _rg0.Parent or _rg0.Humanoid.Health<=(54789-54789)then
								 break 
							end 
						else break 
					end 
				end 
			end 
		end 
	end)
end 
end)
end farmRipIndraSection:AddToggle({Name=("Auto Unlocked Haki"),Default=false,Callback=
function(_rg1)_G.AutoUnHaki=_rg1 
end})do
	 AuraSkin=
	function(_rg2)replicated:WaitForChild(("Modules")):WaitForChild(("Net")):WaitForChild(("RF/FruitCustomizerRF")):InvokeServer(unpack({{StorageName=_rg2,Type=("AuraSkin"),Context=("Equip")}}))
	end 
end VaildColor=
function(_rg3)
	if _rg3 and _rg3.BrickColor then
		 
		return tostring(_rg3.BrickColor)==("Lime green")
	end 
end HakiCalculate=
function(_rg4)
	local _rg5={[("Really red")]=("Pure Red"),Oyster=("Snow White"),[("Hot pink")]=("Winter Sky")}
	if _rg4 and _rg4.BrickColor then
		 
		return _rg5[tostring(_rg4.BrickColor)]
	end 
end _rc(
function()
	while wait(Sec)do
		 
		if _G.AutoUnHaki then
			 pcall(
			function()
				local _rg6=workspace.Map[("Boat Castle")]:FindFirstChild(("Summoner"))
				if _rg6 and _rg6:FindFirstChild(("Circle"))then
					 
					local _rg7 
					local _rg8,_rg9 
					for _rga,_rgb in pairs(_rg6:FindFirstChild(("Circle")):GetChildren())do
						 _rg8=_rgb 
						if _rg8.Name==("Part")then
							 _rg9=_rg8:FindFirstChild(("Part"))
							if VaildColor(_rg9)==false then
								 _rg7=(43669-43668)break 
							end 
						end 
					end 
					if _rg7==(0xBAF9-0xBAF8)then
						 
						local _rgc 
						repeat AuraSkin(HakiCalculate(_rg8))
							while true do
								 wait()_tp(_rg8.CFrame)
								if VaildColor(_rg9)==true then
									 break 
								elseif not _G.AutoUnHaki then
									 break 
								end 
							end _rgc=nil 
							while true do
								 
								local _rgd=table.pack(nextCirclePart())
								if not _rgd[((1*57)-56)]then
									 break 
								end _rg8=_rgd[(0x842-0x83F)]
								if _rg8.Name--[==[Z0dJSVi5ZalxYACLUTjz7qmYcS51JWnDV17JSNw0JXK5MKEKhnU6j6cctLtRrqWU9vy0YaQ5DrnoIHo5SSAexSvBg3qDXfmJf2pVKkZqB0yceWA94zQ5KiHFirRjSQHer8yOFnkiXJFPzIN0su0ZLXLGOWOfL4MQLOQXGgt6EIAmniNMvTEuiqYhvtQ8Wir3flj4EbhtHB8aiZR9X5U9kHQ1NfQvZFaeIk6DIxisizzzT3BRr0J61bUbwaPdQfYxP5g1yuKZjdYWAJlITR8hkd7MnwH5YFTPKk0lN6UASpsWqLANNEe5MiLooEXiJZOKv6vNLkLNmgoLHSnK6gcFMRIgBZv1z0fIhuIYETEtcmOiLEdkB5tdEkqmIeYIKkbwSD4tIv4UXjrQmOPvH9tkk0CDPNTEJP2hgrUrMaPN6rzaWDmagNvgEB5pvyeZ8mm5IQbC1MEbAkeJg7dHspAPOknAU6ow5vmWfSh8DOUvP2kEBcH8KAMXPPKQaTCc0bSYFZJ9UmMjYzLwxEMkFuoJYvK2k5RvIxTj33bMQPx1Igd4K0GMkTUG68YEYA1s6HiJjCGL9vspXFZ1gMKPFsTX61OzJ7081caI0ucKMrAY1xt0acfmWYuybHAJfSlZIY3rnTwoVkY2eJ7O3iXOiZmkpU4W5uyg28LNdnWPx1qiKQc5mLMLZrhmYzVA1w7FJUY8g8OPMacP3evG0qHp2nNb4EuQTCvKyi2LA5yfrVpdQWibVrkeWY57D1C9X7HzfKPBLwYTsm2X6uV5VwFzd2mx7eTqKMamSvRuuKyNZAlNToMJ5UN2i78lXpqSyhE1iKIGFZ5CfmiMVL5yQNzUrsCffn7fTMaYmq0e5VjnI6ysC2T4bgRMCQrc9Srb8DpzyJQeXiongGvQHQH8U0XbJHz074CAKa7ApHOwpmXzSaMJ8aZJqyDjvkQP9nggByBb7MME297sx9VcXRsjvPxn376Vib1Yt4k4CKcQ7iXdo2fHgn5AhUf2xmaMyxwEWxcbWgRaBBEGHKpr9DOq8yuIvuGkBHan4Luk0cjcs4enuKbsXdG0ganUuIydEOYUlcrGzhumJqvRMKv0jv2sUaqvaMwbwl0R10GPvhY5WiipQ5ZfH260cvrbRhQ2kZfaLniSDgwOf4RDTPrWg7sqB39xaX7mcOgtLUblvdTgi9p6fbyIqrNlXQ0mOzzua9zovvRZ1uVwSPxKttcyTz08sPJCjq7ppb7XM8Qp5GHbyVxCYBH71dwEyfkOHIuKALsCwVnviEMsU9yqiTRpFTDp13JoUp577MdVzq3Jj5CGz2POcZAV6YlRseRZl55ezU3y86WCbD2IBiNUfGfncI3N4ok9akf3Le09HD3oXFS6gqxjEAj8wNmo8MQ83wGhD8dd6w9E5ZefUcPD7xSwGAdRy6gui0pAVexji2Y7OXddXNJaZKzuBqZQc7yQuDhYu0J6SNIWM42blEzEd2QUzaQ6pkfTxoV53DOcpvfYuIcQU6oeXFHMpjR2vNPELHhjO5RMP3I3rMopkwaW1J2rlNdUXOx9IkZjHiEer9tLu5eUPdGMfPXdE6rD5Zd6EeZOHrRfkzjzjlzh1BDnFQIHS9bJzNftdwmd3stXJgLTAeNFrBabYznevpon66csozU3eoalrb7YFwnNM1LPKQAJJpxxpB7funPwRerID0uhPAAEFV1eJSg47OjQxXTo7coHkL4SFFwlzwVF9v79lYckOIFUKp4kFTQa9bIR2soxet7TAYaHshA554J45P1vrYVncB237b2WWFSFduGCF0XJYjst8WZoG2Q9txLipZiic]==] ==("Part")then
									 _rg9=_rg8:FindFirstChild(("Part"))
									if VaildColor(_rg9)==false then
										 _rgc=(22607-22606)break 
									end 
								end 
							end 
						until _rgc~=(26023-26022)
					end 
				end 
			end)
		end 
	end 
end)farmingCakeSection=_r4.Main:CreateSection({Name=("Farming Cake")})do
	 
	local _rge=farmingCakeSection:AddLabel(("\194\143"))_rc(
	function()
		while wait(0.2)do
			 pcall(
			function()
				local _rgf=replicated.Remotes.CommF_:InvokeServer(("CakePrinceSpawner"))
				if type(_rgf)~=("string")then
					 
					return 
				end 
				local _rgg=string.match(_rgf,("%d+"))
				local _rgh=_rgg and tonumber(_rgg)
				if _rgh then
					 _rge:Set(("Killed : ")..tostring(((500*10)-4500)-_rgh))
				end 
			end)
		end 
	end)
end Cake=farmingCakeSection:AddToggle({Name=("Auto Farm Cake Prince"),Default=false,Callback=
function(_rgi)_G.Auto_Cake_Prince=_rgi 
end})do
	 _rc(
	function()
		while task.wait()do
			 
			if _G.Auto_Cake_Prince and not _G.AutoRaidCastle then
				 
				local _rgj 
				repeat pcall(
					function()
						local _rgk=game.Players.LocalPlayer 
						local _rgl=_rgk.Character and _rgk.Character:FindFirstChild(("HumanoidRootPart"))
						local _rgm=workspace.Map:FindFirstChild(("CakeLoaf"))
						local _rgn=_rgm and _rgm:FindFirstChild(("BigMirror"))
						if not _rgl then
							 
							return 
						end 
						if _G.AcceptQuestC and not _G.CheckQuestVisible(_rgk)then
							 
							local _rgo=CFrame.new(-1927.92,37.8,-12842.54)_tp(_rgo)
							while(_rgo.Position-_rgl.Position).Magnitude>((50*5)-200)do
								 task.wait(0.2)
							end 
							local _rgp=math.random(((1*70)-69),(0xD1FE-0xD1FA))
							local _rgq={{("StartQuest"),("CakeQuest2"),(15711-15709)},{("StartQuest"),("CakeQuest2"),(0x316D-0x316C)},{("StartQuest"),("CakeQuest1"),(0xFE16-0xFE15)},{("StartQuest"),("CakeQuest1"),((2*94)-186)}}pcall(
							function()game.ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack(_rgq[_rgp]))
							end)
						end 
						if not _rgm then
							 _tp(CFrame.new(-(0xCBD0-0xC3B3),(28754-28502),-(0x5907-0x28B2)))task.wait((0x15BB-0x15B9))
							return 
						end 
						if _rgn and(_rgn.Other.Transparency==((0*36)-0)or workspace.Enemies:FindFirstChild(("Cake Prince")))then
							 
							local _rgr=GetConnectionEnemies(("Cake Prince"))
							if _rgr then
								 
								while true do
									 task.wait()_r1o.Kill2(_rgr,_G.Auto_Cake_Prince)
									if _G.Auto_Cake_Prince then
										 
										if not _rgr.Parent or _rgr.Humanoid.Health<=(39494-39494)then
											 break 
										end 
									else break 
								end 
							end 
						else _tp(CFrame.new(-2151.82,149.32,-12404.91))
					end 
				else 
				local _rgs=GetConnectionEnemies({("Cookie Crafter"),("Cake Guard"),("Baking Staff"),("Head Baker")})
				if _rgs then
					 
					while true do
						 task.wait()_r1o.Kill(_rgs,_G.Auto_Cake_Prince)
						if _G.Auto_Cake_Prince then
							 
							if not _rgs.Parent or _rgs.Humanoid.Health<=(0x9448-0x9448)or _rgn and _rgn.Other.Transparency==(38257-38257)then
								 break 
							end 
						else break 
					end 
				end 
			else _tp(CFrame.new(-((2077*38)-76849),(0xD274-0xD178),-(0x6D0B-0x3CB6)))
		end 
	end 
end)_rgj=nil 
while task.wait()do
	 
	if _G.Auto_Cake_Prince and not _G.AutoRaidCastle then
		 _rgj=(41457-41456)break 
	end 
end 
until _rgj~=((1*27)-26)
return 
end 
end 
end)
end do
	 CakeQ=farmingCakeSection:AddToggle({Name=("Accept Quests"),Default=false,Callback=
	function(_rgt)_G.AcceptQuestBoss=_rgt 
	end})
end do
	 CakeSM=farmingCakeSection:AddToggle({Name=("Auto Summon Cake Prince"),Default=false,Callback=
	function(_rgu)_G.AutoSpawnCP=_rgu 
	end})
end _rc(
function()
	while task.wait(((2*68)-134))do
		 
		if _G.AutoSpawnCP then
			 pcall(
			function()
				local _rgv=game.ReplicatedStorage.Remotes.CommF_ 
				local _rgw=workspace.Map.CakeLoaf:FindFirstChild(("BigMirror"))
				if not _rgw then
					 
					return 
				end 
				if workspace.Enemies:FindFirstChild(("Cake Prince"))then
					 
					return 
				end 
				if _rgw.Other.Transparency==(0xFA75-0xFA75)then
					 
					return 
				end _rgv:InvokeServer(("CakePrinceSpawner"),true)
			end)
		end 
	end 
end)farmingCakeSection:AddToggle({Name=("Auto Dough King [Fully]"),Default=false,Callback=
function(_rgx)_G.AutoDoughKing=_rgx 
end})do
	 _rc(
	function()
		while wait()do
			 
			if _G.AutoDoughKing then
				 
				local _rgy 
				repeat pcall(
					function()
						if workspace.Map.CakeLoaf:FindFirstChild(("RedDoor"))then
							 
							if workspace.Map.CakeLoaf:FindFirstChild(("RedDoor"))then
								 
								if GetBP(("Red Key"))then
									 
									while true do
										 task.wait()_tp(CFrame.new(-2681.97998,64.3921585,-12853.7363,0.149007782,-1.87902192e-08,0.98883605,3.60619588e-08,((1*74)-73),1.35681812e-08,-0.98883605,3.36376011e-08,0.149007782))
										if getgenv().AutoDoughKing then
											 
											if(plr.Character.HumanoidRootPart.CFrame-CFrame.new(-2681.97998,64.3921585,-12853.7363,0.149007782,-1.87902192e-08,0.98883605,3.60619588e-08,((1*34)-33),1.35681812e-08,-0.98883605,3.36376011e-08,0.149007782)).Magnitude<=(7087-7082)then
												 break 
											end 
										else break 
									end 
								end EquipWeapon(("Red Key"))
							end 
						elseif GetConnectionEnemies(("Dough King"))then
							 
							local _rgz=GetConnectionEnemies(("Dough King"))
							if _rgz then
								 
								while true do
									 task.wait()_r1o.Kill(_rgz,_G.AutoDoughKing)
									if _G.AutoDoughKing then
										 
										if not _rgz.Parent or _rgz.Humanoid.Health<=(0x46DD-0x46DD)then
											 break 
										end 
									else break 
								end 
							end 
						else _tp(CFrame.new(-1943.676513671875,251.50956726074219,-12337.880859375))
					end 
				end 
			elseif GetBP(("Red Key"))then
				 replicated.Remotes.CommF_:InvokeServer(("CakeScientist"),("Check"))replicated.Remotes.CommF_:InvokeServer(("RaidsNpc"),("Check"))
			end 
			if GetBP(("Sweet Chalice"))then
				 replicated.Remotes.CommF_:InvokeServer(("CakePrinceSpawner"),true)_G.AutoAttackDoughKing=true 
			else _G.AutoAttackDoughKing=false 
		end 
		if GetBP(("God's Chalice"))and GetM(("Conjured Cocoa"))>=(9387-9377)then
			 replicated.Remotes.CommF_:InvokeServer(("SweetChaliceNpc"))
		end 
		local _rh0=not plr.Backpack:FindFirstChild(("God's Chalice"))
		if not _rh0 then
			 _rh0=not not plr.Character:FindFirstChild(("God's Chalice"))
		end 
		if _rh0 then
			 _G.FarmEliteHunt=true 
		else _G.FarmEliteHunt=false 
	end 
	if GetM(("Conjured Cocoa"))<=(33402-33392)then
		 
		local _rh1=GetConnectionEnemies({("Cocoa Warrior"),("Chocolate Bar Battler")})
		if _rh1 then
			 
			while true do
				 task.wait()_r1o.Kill(_rh1,_G.AutoDoughKing)
				if _G.AutoDoughKing==false then
					 break 
				elseif not _rh1.Parent or _rh1.Humanoid.Health<=(19757-19757)then
					 break 
				end 
			end 
		else _tp(CFrame.new(402.71890258789062,81.060501098632812,-12259.54296875))
	end 
end 
end)_rgy=nil 
while wait()do
	 
	if _G.AutoDoughKing then
		 _rgy=(0x3123-0x3122)break 
	end 
end 
until _rgy~=((1*77)-76)
return 
end 
end 
end)
end farmingCakeSection:AddToggle({Name=("Auto Farm Dough King"),Default=false,Callback=
function(_rh2)_G.AutoAttackDoughKing=_rh2 
end})_rc(
function()
	while wait()do
		 
		if _G.AutoAttackDoughKing then
			 
			local _rh3 
			repeat pcall(
				function()
					local _rh4=GetConnectionEnemies(("Dough King"))
					if _rh4 then
						 
						while true do
							 task.wait()_r1o.Kill(_rh4,_G.AutoAttackDoughKing)
							if _G.AutoAttackDoughKing then
								 
								if not _rh4.Parent or _rh4.Humanoid.Health<=(33991-33991)then
									 break 
								end 
							else break 
						end 
					end 
				else _tp(CFrame.new(-1943.6765,251.5095,-12337.8809))
			end 
		end)_rh3=nil 
		while wait()do
			 
			if _G.AutoAttackDoughKing then
				 _rh3=((1*45)-44)break 
			end 
		end 
	until _rh3~=(0x5B86-0x5B85)
	return 
end 
end 
end)do
	 farmingCakeSection:AddToggle({Name=("Auto Farm Dough King + Hop"),Default=false,Callback=
	function(_rh5)_G.AutoHop_Dough=_rh5 
	end})
end do
	 
	local 
	function _rh6()pcall(
		function()
			local _rh7=game:GetService(("HttpService"))
			local _rh8={}
			local _rh9=game:HttpGet(("https://games.roblox.com/v1/games/")..game.PlaceId..("/servers/Public?sortOrder=Asc&limit=100"))
			for _rha,_rhb in pairs(_rh7:JSONDecode(_rh9).data)do
				 
				if _rhb.playing<_rhb.maxPlayers then
					 table.insert(_rh8,_rhb.id)
				end 
			end 
			if#_rh8>(0xF40-0xF40)then
				 game:GetService(("TeleportService")):TeleportToPlaceInstance(game.PlaceId,_rh8[math.random((1710-1709),#_rh8)],game.Players.LocalPlayer)
			end 
		end)
	end _rc(
	function()
		while task.wait()do
			 
			if _G.AutoHop_Dough then
				 
				local _rhc 
				repeat pcall(
					function()
						local _rhd=GetConnectionEnemies(("Dough King"))
						if _rhd then
							 
							while true do
								 task.wait()_r1o.Kill(_rhd,_G.AutoHop_Dough)
								if _G.AutoHop_Dough then
									 
									if not _rhd.Parent or _rhd.Humanoid.Health<=((0*45)-0)then
										 break 
									end 
								else break 
							end 
						end 
					else _tp(CFrame.new(-1943.6765,251.5095,-12337.8809))task.wait((46614-46612))
					if not GetConnectionEnemies(("Dough King"))and _G.AutoHop_Dough then
						 _rh6()
					end 
				end 
			end)_rhc=nil 
			while task.wait()do
				 
				if _G.AutoHop_Dough then
					 _rhc=(32899-32898)break 
				end 
			end 
		until _rhc~=(0xE65C-0xE65B)
		return 
	end 
end 
end)
end farmingBoneSection=_r4.Main:CreateSection({Name=("Farming Bone")})do
	 
	local _rhe=farmingBoneSection:AddLabel(("\194\143"))_rc(
	function()
		while wait((19605-19604))do
			 pcall(
			function()
				local _rhf=game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("Bones"),("Check"))or(6902-6902)_rhe:Set(("You Have: ")..tostring(_rhf)..(" Bones"))_raf:Set(("You Have: ")..tostring(_rhf)..(" Bones"))
			end)
		end 
	end)
end do
	 farmingBoneSection:AddToggle({Name=("Auto Farm Bone"),Default=false,Callback=
	function(_rhg)_G.AutoFarm_Bone=_rhg 
	end})
end do
	 _rc(
	function()
		local _rhh=game.Players.LocalPlayer 
		local _rhi={("Reborn Skeleton"),("Living Zombie"),("Demonic Soul"),("Possessed Mummy")}
		while wait(0.5)do
			 
			if _G.AutoFarm_Bone then
				 
				local _rhj 
				repeat pcall(
					function()
						local _rhk=_rhh.Character 
						local _rhl=_rhk and _rhk:FindFirstChild(("HumanoidRootPart"))
						if not _rhl then
							 
							return 
						end 
						if _rhh.PlayerGui:FindFirstChild(("Main"))then
							 _rhh.PlayerGui.Main:FindFirstChild(("Quest"))
						end 
						local _rhm=GetConnectionEnemies(_rhi)
						if _G.AcceptQuestB then
							 
							if not _G.CheckQuestVisible(_rhh)then
								 
								local _rhn=CFrame.new(-9516.99316,172.01718,6078.46533)_tp(_rhn)
								while true do
									 wait((4115-4113))
									if _G.AutoFarm_Bone then
										 
										if(_rhn.Position-_rhl.Position).Magnitude<=((50*64)-3150)then
											 break 
										end 
									else break 
								end 
							end 
							if not _G.AutoFarm_Bone then
								 
								return 
							end 
							local _rho={{("StartQuest"),("HauntedQuest2"),((2*88)-174)},{("StartQuest"),("HauntedQuest2"),((1*25)-24)},{("StartQuest"),("HauntedQuest1"),((1*27)-26)},{("StartQuest"),("HauntedQuest1"),(0x24AD-0x24AB)}}game.ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack(_rho[math.random(((1*8)-7),#_rho)]))
						end 
					end 
					if _rhm then
						 
						while true do
							 wait()_r1o.Kill(_rhm,true)
							if _G.AutoFarm_Bone then
								 
								if not _rhm.Parent or _rhm.Humanoid.Health<=((0*28)-0)then
									 break 
								end 
							else break 
						end 
					end 
				else _tp(CFrame.new(-9495.6806640625,453.58624267578125,5977.3486328125))
			end 
		end)_rhj=nil 
		while wait(0.5)do
			 
			if _G.AutoFarm_Bone then
				 _rhj=(0x7508-0x7507)break 
			end 
		end 
	until _rhj~=((1*8)-7)
	return 
end 
end 
end)
end do
	 BoneQ=farmingBoneSection:AddToggle({Name=("Accept Quests"),Default=false,Callback=
	function(_rhp)_G.AcceptQuestBoss=_rhp 
	end})
end farmingBoneSection:AddToggle({Name=("Auto Soul Reaper"),Default=false,Callback=
function(_rhq)_G.AutoHytHallow=_rhq 
end})_rc(
function()
	while wait(Sec)do
		 
		if _G.AutoHytHallow then
			 pcall(
			function()
				local _rhr=GetConnectionEnemies(("Soul Reaper"))
				if _rhr then
					 
					while true do
						 task.wait()_r1o.Kill(_rhr,_G.AutoHytHallow)
						if _rhr.Humanoid.Health<=(0x6AE5-0x6AE5)then
							 break 
						elseif _G.AutoHytHallow==false then
							 break 
						end 
					end 
				elseif GetBP(("Hallow Essence"))then
					 
					while true do
						 wait(0.1)_tp(CFrame.new(-8932.322265625,146.83154296875,6062.55078125))
						if _G.AutoHytHallow==false then
							 break 
						elseif plr.Character.HumanoidRootPart.CFrame==CFrame.new(-8932.322265625,146.83154296875,6062.55078125)then
							 break 
						end 
					end EquipWeapon(("Hallow Essence"))
				else 
				while true do
					 task.wait(0.1)replicated.Remotes.CommF_:InvokeServer(("Bones"),("Buy"),(61151-61150),(0x6B92-0x6B91))
					if _G.AutoHytHallow==false then
						 break 
					elseif GetBP(("Hallow Essence"))then
						 break 
					end 
				end 
			end 
		end)
	end 
end 
end)RanBone=farmingBoneSection:AddToggle({Name=("Auto Random Bones"),Default=false,Callback=
function(_rhs)_G.Auto_Random_Bone=_rhs 
end})_rc(
function()
	if wait(Sec)then
		 
		repeat pcall(
			function()
				if _G.Auto_Random_Bone then
					 
					repeat task.wait()replicated.Remotes.CommF_:InvokeServer(("Bones"),("Buy"),(3155-3154),((1*87)-86))
					until not _G.Auto_Random_Bone 
				end 
			end)
		until not wait(Sec)
	end 
end)do
	 Lucky=farmingBoneSection:AddToggle({Name=("Auto Try Luck Gravestone"),Default=false,Callback=
	function(_rht)_G.TryLucky=_rht 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.TryLucky then
				 
				local _rhu=CFrame.new(-8761.3154296875,164.85829162598,6161.1567382813)
				if plr.Character.HumanoidRootPart.CFrame~=_rhu then
					 _tp(CFrame.new(-8761.3154296875,164.85829162598,6161.1567382813))
				elseif plr.Character.HumanoidRootPart.CFrame==_rhu then
					 replicated.Remotes.CommF_:InvokeServer(("gravestoneEvent"),((1*20)-19))
				end 
			end 
		end 
	end)
end do
	 Pray=farmingBoneSection:AddToggle({Name=("Auto Pray Gravestone"),Default=false,Callback=
	function(_rhv)_G.Praying=_rhv 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.Praying then
				 
				local _rhw=CFrame.new(-8761.3154296875,164.85829162598,6161.1567382813)
				if plr.Character.HumanoidRootPart.CFrame~=_rhw then
					 
					local _rhx 
					repeat _tp(CFrame.new(-8761.3154296875,164.85829162598,6161.1567382813))_rhx=nil 
						while wait(Sec)do
							 
							if _G.Praying then
								 
								local _rhy=CFrame.new(-8761.3154296875,164.85829162598,6161.1567382813)
								if plr.Character.HumanoidRootPart.CFrame~=_rhy then
									 _rhx=(0xC697-0xC696)break 
								elseif plr.Character.HumanoidRootPart.CFrame==_rhy then
									 replicated.Remotes.CommF_:InvokeServer(("gravestoneEvent"),(52538-52536))
								end 
							end 
						end 
					until _rhx~=((1*3)-2)
					return 
				elseif plr.Character.HumanoidRootPart.CFrame==_rhw then
					 replicated.Remotes.CommF_:InvokeServer(("gravestoneEvent"),(0xE464-0xE462))
				end 
			end 
		end 
	end)
end tyrantOfTheSkiesSection=_r4.Main:CreateSection({Name=("Tyrant of the Skies")})do
	 
	local _rhz=tyrantOfTheSkiesSection:AddLabel(("Tyrant of the Skies: "))_rc(
	function()pcall(
		function()
			while wait((0xF155-0xF154))do
				 
				if workspace.Enemies:FindFirstChild(("Tyrant of the Skies"))then
					 _rhz:Set(("Tyrant of the Skies: \195\162\194\156\194\133"))
				else _rhz:Set(("Tyrant of the Skies: \195\162\194\157\194\140"))
			end 
		end 
	end)
end)
end do
	 
	local _ri0=tyrantOfTheSkiesSection:AddLabel(("Eyes: 0/4"))Check_Eye=
	function()
		local _ri1=workspace:FindFirstChild(("Map"))and workspace.Map:FindFirstChild(("TikiOutpost"))
		local _ri2=_ri1 and _ri1:FindFirstChild(("IslandModel"))
		if not _ri2 then
			 
			return((0*3)-0),false 
		end 
		local _ri3=_ri2:FindFirstChild(("IslandChunks"))_ri3=_ri3 and _ri3:FindFirstChild(("E"))
		local _ri4=((0*42)-0)
		for _ri5,_ri6 in ipairs({_ri2:FindFirstChild(("Eye1")),_ri2:FindFirstChild(("Eye2")),_ri3 and _ri3:FindFirstChild(("Eye3")),_ri3 and _ri3:FindFirstChild(("Eye4"))})do
			 
			if _ri6 and _ri6.Transparency~=(50982-50981)then
				 _ri4+=((1*29)-28)
			end 
		end 
		return _ri4,_ri4==(0xBA2E-0xBA2A)
	end _rc(
	function()
		local _ri7=false 
		while task.wait((0x2AE9-0x2AE8))do
			 pcall(
			function()
				local _ri8,_ri9=Check_Eye()_ri0:Set(("Eyes: ")..tostring(_ri8 or(55948-55948))..("/4"))
				if _ri9 and not _ri7 then
					 _ri7=true 
				elseif not _ri9 then
					 _ri7=false 
				end 
			end)
		end 
	end)
end do
	 FarmTyrant=tyrantOfTheSkiesSection:AddToggle({Name=("Auto Farm Boss TOTS"),Default=false,Callback=
	function(_ria)_G.FarmTyrant=_ria 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.FarmTyrant then
				 pcall(
				function()
					if not plr.Character then
						 
						return 
					end 
					local _rib=plr.Character:FindFirstChild(("HumanoidRootPart"))
					if not _rib then
						 
						return 
					end 
					local _ric=Vector3.new(-16268.287,152.616,1390.773)
					if(_rib.Position-_ric).Magnitude>(0x5F41-0x5F3C)then
						 _tp(CFrame.new(_ric))
						while true do
							 wait()
							if _G.FarmTyrant then
								 
								if plr.Character then
									 
									if not plr.Character:FindFirstChild(("HumanoidRootPart"))or not((plr.Character.HumanoidRootPart.Position-_ric).Magnitude<=(0x4594-0x458F))then
										 continue 
									end 
								else continue 
							end break 
						end break 
					end 
				end 
				local _rid=workspace.Enemies:FindFirstChild(("Tyrant of the Skies"))
				if _rid and _rid:FindFirstChild(("Humanoid"))and _rid.Humanoid.Health>(0x1566-0x1566)then
					 
					while _G.FarmTyrant do
						 
						if _r1o and _r1o.Kill then
							 _r1o.Kill(_rid,_G.FarmTyrant)
						end wait()
						if not _G.FarmTyrant or not _rid.Parent or _rid.Humanoid.Health<=((0*67)-0)then
							 break 
						end 
					end 
					return 
				end 
				for _rie,_rif in ipairs({("Serpent Hunter"),("Skull Slayer"),("Isle Champion"),("Sun-kissed Warrior")})do
					 
					if not _G.FarmTyrant then
						 break 
					end 
					for _rig,_rih in pairs(workspace.Enemies:GetChildren())do
						 
						if not _G.FarmTyrant then
							 break 
						end 
						if _rih and _rih.Name==_rif and _rih:FindFirstChild(("HumanoidRootPart"))and _rih:FindFirstChild(("Humanoid"))and _rih.Humanoid.Health>(30036-30036)then
							 
							if(_rib.Position-_rih.HumanoidRootPart.Position).Magnitude>(0x9D65-0x89DD)then
								 _tp(_rih.HumanoidRootPart.CFrame*CFrame.new(((0*69)-0),_G.__GetFarmY((0x1B2C-0x1B0E)),((0*75)-0)))
								local _rii=tick()
								repeat wait()_rib=plr.Character and plr.Character:FindFirstChild(("HumanoidRootPart"))
								until not _G.FarmTyrant or not _rib or(_rib.Position-_rih.HumanoidRootPart.Position).Magnitude<=((6*86)-510)or tick()-_rii>(0xEF6B-0xEF63)
							end 
							while _G.FarmTyrant do
								 
								if _r1o and _r1o.Kill then
									 _r1o.Kill(_rih,_G.FarmTyrant)
								end wait()
								if not _G.FarmTyrant or not _rih.Parent or _rih.Humanoid.Health<=(25892-25892)then
									 break 
								end 
							end 
						end 
					end 
				end 
			end)
		end 
	end 
end)
end FarmPhaBinh=tyrantOfTheSkiesSection:AddToggle({Name=("Auto Summon Boss"),Default=false,Callback=
function(_rij)_G.FarmPhaBinh=_rij 
end})do
	 
	local 
	function _rik(_ril)
		local _rim=game:GetService(("VirtualInputManager"))_rim:SendKeyEvent(true,_ril,true,game)wait(0.05)_rim:SendKeyEvent(false,_ril,true,game)
	end 
	local 
	function _rin(_rio)
		if not plr.Character or not plr.Character:FindFirstChild(("Humanoid"))or not(plr.Character.Humanoid.Health>((0*68)-0))then
			 
			return 
		end 
		for _rip,_riq in pairs(plr.Backpack:GetChildren())do
			 
			if _riq:IsA(("Tool"))and _riq.ToolTip==_rio then
				 _riq.Parent=plr.Character wait(0.12)
				for _rir,_ris in ipairs({("Z"),("X"),("C"),("V"),("F")})do
					 
					if not _G.FarmPhaBinh then
						 break 
					end pcall(
					function()_rik(_ris)
					end)wait(0.12)
				end _riq.Parent=plr.Backpack 
				return 
			end 
		end 
	end 
	local _rit={CFrame.new(-16332.5263671875,158.07200622558594,1440.324951171875),CFrame.new(-16288.609375,158.16700744628906,1470.3680419921875),CFrame.new(-16245.412109375,158.43699645996094,1463.365966796875),CFrame.new(-16212.46875,158.16700744628906,1466.343994140625),CFrame.new(-16211.9462890625,158.07200622558594,1322.39794921875),CFrame.new(-16260.921875,154.92100524902344,1323.615966796875),CFrame.new(-16297.0595703125,159.322998046875,1317.2239990234375),CFrame.new(-16335.0966796875,159.33399963378906,1324.885986328125)}_rc(
	function()
		while wait(Sec)do
			 
			if _G.FarmPhaBinh then
				 pcall(
				function()
					if plr and plr.Character then
						 
						if plr.Character:FindFirstChild(("HumanoidRootPart"))then
							 
							if plr.Character:FindFirstChild(("Humanoid"))and plr.Character.Humanoid.Health>((0*57)-0)then
								 
								for _riu,_riv in ipairs(_rit)do
									 
									if not _G.FarmPhaBinh then
										 break 
									end _tp(_riv)
									local _riw=false 
									local _rix=tick()
									while true do
										 
										if tick()-_rix<((12*91)-1080)and _G.FarmPhaBinh then
											 
											local _riy=plr.Character and plr.Character:FindFirstChild(("HumanoidRootPart"))
											if not _riy then
												 break 
											end 
											if not((_riy.Position-_riv.Position).Magnitude<=(0x2B57-0x2B54))then
												 wait(0.1)continue 
											end _riw=true break 
										end break 
									end 
									if _G.FarmPhaBinh and _riw then
										 _rin(("Melee"))_rin(("Sword"))_rin(("Gun"))
									end 
								end 
								return 
							end 
						end 
					end 
				end)
			end 
		end 
	end)
end farmMaterialSection=_r4.Main:CreateSection({Name=("Farm Material")})do
	 Test=_rm(farmMaterialSection,{Name=("Choose Material"),Options=MaterialList,Default=(26615-26614),Callback=
	function(_riz)getgenv().SelectMaterial=_riz 
	end})
end Toggle=farmMaterialSection:AddToggle({Name=("Auto Farm Materials"),Default=false,Callback=
function(_rj0)getgenv().AutoMaterial=_rj0 
end})_rc(
function()
	local 
	function _rj1(_rj2,_rj3)
		if _rj2:FindFirstChild(("Humanoid"))and _rj2:FindFirstChild(("HumanoidRootPart"))and _rj2.Humanoid.Health>((0*77)-0)then
			 
			if _rj2.Name==_rj3 then
				 
				while true do
					 wait()_r1o.Kill(_rj2,getgenv().AutoMaterial)
					if getgenv().AutoMaterial then
						 
						if not _rj2.Parent or _rj2.Humanoid.Health<=(0xFE02-0xFE02)then
							 break 
						end 
					else break 
				end 
			end 
		end 
	end 
end 
local 
function _rj4()
	for _rj5,_rj6 in pairs(game:GetService(("Workspace"))._WorldOrigin.EnemySpawns:GetChildren())do
		 
		for _rj7,_rj8 in ipairs(MMon)do
			 
			if string.find(_rj6.Name,_rj8)and(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-_rj6.Position).Magnitude>=((10*24)-230)then
				 _tp(_rj6.CFrame*Pos)
			end 
		end 
	end 
end 
while wait()do
	 
	if getgenv().AutoMaterial then
		 pcall(
		function()
			if getgenv().SelectMaterial then
				 MaterialMon(getgenv().SelectMaterial)_tp(MPos)
			end 
			for _rj9,_rja in ipairs(MMon)do
				 
				for _rjb,_rjc in pairs(workspace.Enemies:GetChildren())do
					 _rj1(_rjc,_rja)
				end 
			end _rj4()
		end)
	end 
end 
end)farmBossSection=_r4.Main:CreateSection({Name=("Farm Boss")})BossDropdown=_rm(farmBossSection,{Name=("Select Boss"),Options=BossList,Default=(3049-3048),Callback=
function(_rjd)_G.FindBoss=_rjd 
end})FarmBoss=farmBossSection:AddToggle({Name=("Auto Farm Boss"),Default=false,Callback=
function(_rje)_G.FarmBoss=_rje _rc(
	function()
		while wait(Sec)do
			 
			if _G.FarmBoss then
				 
				local _rjf 
				repeat pcall(
					function()
						local _rjg=QuestBeta()[(0x6D5E-0x6D5C)]~=nil _rjg=_rjg and QuestBeta()[((3*73)-216)]~=nil 
						local _rjh=plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text 
						if _G.AcceptQuestBoss and _rjg then
							 
							if not string.find(_rjh,QuestBeta()[((0*53)-0)])then
								 replicated.Remotes.CommF_:InvokeServer(("AbandonQuest"))
							end 
							if plr.PlayerGui.Main.Quest.Visible==false then
								 _tp(QuestBeta()[(0xE733-0xE72E)])
								if(Root.Position-QuestBeta()[(0x1E60-0x1E5B)].Position).Magnitude<=((5*18)-85)then
									 replicated.Remotes.CommF_:InvokeServer(("StartQuest"),QuestBeta()[((3*50)-147)],QuestBeta()[(0x8935-0x8933)])
								end 
							elseif plr.PlayerGui.Main.Quest.Visible==true then
								 
								if workspace.Enemies:FindFirstChild(QuestBeta()[(21389-21388)])then
									 
									for _rji,_rjj in pairs(workspace.Enemies:GetChildren())do
										 
										if _r1o.Alive(_rjj)and _rjj.Name==QuestBeta()[((1*26)-25)]then
											 
											if string.find(_rjh,QuestBeta()[(0xDC38-0xDC38)])then
												 
												while true do
													 wait()_r1o.Kill(_rjj,_G.FarmBoss)
													if _G.FarmBoss then
														 
														if _rjj.Humanoid.Health<=(0xA889-0xA889)or not _rjj.Parent or plr.PlayerGui.Main.Quest.Visible==false then
															 break 
														end 
													else break 
												end 
											end 
										else replicated.Remotes.CommF_:InvokeServer(("AbandonQuest"))
									end 
								end 
							end 
						else _tp(QuestBeta()[((4*96)-380)])
						if replicated:FindFirstChild(QuestBeta()[((1*44)-43)])then
							 _tp(replicated:FindFirstChild(QuestBeta()[(0xF97E-0xF97D)]).HumanoidRootPart.CFrame*CFrame.new(((0*61)-0),_G.__GetFarmY(((30*94)-2790)),(38549-38549)))
						end 
					end 
				end 
			elseif workspace.Enemies:FindFirstChild(QuestBeta()[((1*56)-55)])then
				 
				for _rjk,_rjl in pairs(workspace.Enemies:GetChildren())do
					 
					if _r1o.Alive(_rjl)and _rjl.Name==QuestBeta()[(31465-31464)]then
						 
						while true do
							 wait()_r1o.Kill(_rjl,_G.FarmBoss)
							if _G.FarmBoss then
								 
								if _rjl.Humanoid.Health<=((0*55)-0)or not _rjl.Parent then
									 break 
								end 
							else break 
						end 
					end 
				end 
			end 
		else _tp(QuestBeta()[(0xA54C-0xA548)])
		if replicated:FindFirstChild(QuestBeta()[(35710-35709)])then
			 _tp(replicated:FindFirstChild(QuestBeta()[((1*9)-8)]).HumanoidRootPart.CFrame*CFrame.new((0xCE54-0xCE54),_G.__GetFarmY(((30*71)-2100)),(0x39AB-0x39AB)))
		end 
	end 
end)_rjf=nil 
while wait(Sec)do
	 
	if _G.FarmBoss then
		 _rjf=((1*73)-72)break 
	end 
end 
until _rjf~=(62776-62775)
return 
end 
end 
end)
end})BossQ=farmBossSection:AddToggle({Name=("Accept Quests"),Default=false,Callback=
function(_rjm)_G.AcceptQuestBoss=_rjm 
end})FarmAllBoss=farmBossSection:AddToggle({Name=("Auto Farm All Boss"),Default=false,Callback=
function(_rjn)_G.AutoFarmAllBoss=_rjn 
end})_rc(
function()
	while task.wait(0.3)do
		 
		if _G.AutoFarmAllBoss then
			 pcall(
			function()
				local _rjo=game.Players.LocalPlayer 
				if _rjo.Character then
					 
					if _rjo.Character:FindFirstChild(("HumanoidRootPart"))then
						 
						local _rjp=_rjo.Character.HumanoidRootPart 
						local _rjq 
						local _rjr=math.huge 
						for _rjs,_rjt in pairs(workspace.Enemies:GetChildren())do
							 
							if _rjt:FindFirstChild(("HumanoidRootPart"))and _rjt:FindFirstChild(("Humanoid"))and _rjt.Humanoid.Health>(60388-60388)and table.find(BossList,_rjt.Name)then
								 
								local _rju=(_rjp.Position-_rjt.HumanoidRootPart.Position).Magnitude 
								if _rju<_rjr then
									 _rjq=_rjt _rjr=_rju 
								end 
							end 
						end 
						if _rjq and _rjq:FindFirstChild(("HumanoidRootPart"))then
							 
							local _rjv=_rjq.HumanoidRootPart 
							local _rjw=_rjq.Humanoid 
							while true do
								 task.wait(0.1)
								if _G.AutoFarmAllBoss then
									 
									local _rjx=_rjv.CFrame*CFrame.new((31147-31147),(43602-43597),(12291-12291))
									if(_rjp.Position-_rjx.Position).Magnitude>(0xA385-0xA321)then
										 _rjo.Character:PivotTo(_rjx)
									else _tp(_rjx)
								end 
								if _r1o and typeof(_r1o.Kill)==("function")then
									 _r1o.Kill(_rjq,true)
								end 
								if not _rjq.Parent or _rjw.Health<=(0x53B7-0x53B7)or not _G.AutoFarmAllBoss then
									 break 
								end 
							else break 
						end 
					end 
				end 
				return 
			end 
		end 
	end)
end 
end 
end)_G.MasteryHealthPct=(0x9A07-0x99C1)_G.SelectedMasterySkills={Z=true,X=true,C=true,V=true,F=true}do
	 
	local _rjy=_r4.Main:CreateSection({Name=("Farming Mastery")})
	local _rjz=("Cake")_rm(_rjy,{Name=("Choose Island"),Options={("Cake"),("Bone")},Default=((1*12)-11),Callback=
	function(_rk0)_rjz=_rk0 
	end})_rjy:AddSlider({Name=("NPC Health % Switch to Weapon"),Min=((10*96)-950),Max=((95*53)-4940),Default=(10042-9972),Increment=0.1,Callback=
	function(_rk1)_G.MasteryHealthPct=_rk1 
	end})_rm(_rjy,{Name=("Select Skills to Use"),Options={("Z"),("X"),("C"),("V"),("F"),("Y")},Multi=true,Default={Z=true,X=true,C=true,V=true,F=true},Callback=
	function(_rk2,_rk3)
		if type(_rk2)==("table")then
			 _G.SelectedMasterySkills=_rk2 
		elseif type(_rk2)==("string")then
			 
			if type(_G.SelectedMasterySkills)~=("table")then
				 _G.SelectedMasterySkills={}
			end _G.SelectedMasterySkills[_rk2]=_rk3 and true or nil 
		end 
	end})_rjy:AddToggle({Name=("Auto Mastery Fruits"),Default=false,Callback=
	function(_rk4)_G.FarmMastery_Dev=_rk4 
	end})_rc(
	function()_rf(RunSer.RenderStepped,
		function()pcall(
			function()
				if _G.FarmMastery_Dev or _G.FarmMastery_G or _G.FarmMastery_S then
					 
					for _rk5,_rk6 in pairs(plr.PlayerGui.Notifications:GetChildren())do
						 
						if _rk6.Name==("NotificationTemplate")and string.find(_rk6.Text,("Skill locked!"))then
							 _rk6:Destroy()
						end 
					end 
				end 
			end)
		end)
	end)_rc(
	function()
		while wait(Sec)do
			 
			if _G.FarmMastery_Dev then
				 pcall(
				function()
					if _rjz==("Cake")then
						 
						local _rk7=GetConnectionEnemies(_r1g)
						if _rk7 then
							 
							while true do
								 wait()HealthM=_rk7.Humanoid.MaxHealth*(_G.MasteryHealthPct/(47674-47574))MousePos=_rk7.HumanoidRootPart.Position _r1o.Mas(_rk7,_G.FarmMastery_Dev)
								if _G.FarmMastery_Dev==false then
									 break 
								elseif _rk7.Humanoid.Health<=(56191-56191)or not _rk7.Parent then
									 break 
								end 
							end 
						else _tp(CFrame.new(-1943.676513671875,251.50956726074219,-12337.880859375))
					end 
				else 
				if _rjz~=("Bone")then
					 
					return 
				end 
				local _rk8=GetConnectionEnemies(_r1h)
				if _rk8 then
					 
					while true do
						 wait()HealthM=_rk8.Humanoid.MaxHealth*(_G.MasteryHealthPct/((100*34)-3300))MousePos=_rk8.HumanoidRootPart.Position _r1o.Mas(_rk8,_G.FarmMastery_Dev)
						if _G.FarmMastery_Dev==false or _rk8.Humanoid.Health<=(14256-14256)then
							 break 
						elseif not _rk8.Parent then
							 break 
						end 
					end 
					return 
				end _tp(CFrame.new(-9495.6806640625,453.58624267578125,5977.3486328125))
			end 
		end)
	end 
end 
end)_rjy:AddToggle({Name=("Auto Mastery Gun"),Default=false,Callback=
function(_rk9)_G.FarmMastery_G=_rk9 
end})_rc(
function()
	while wait(Sec)do
		 
		if _G.FarmMastery_G then
			 pcall(
			function()
				if _rjz==("Cake")then
					 
					local _rka=GetConnectionEnemies(_r1g)
					if _rka then
						 HealthM=_rka.Humanoid.MaxHealth*_G.MasteryHealthPct/(18897-18797)
						repeat wait()MousePos=_rka.HumanoidRootPart.Position _r1o.Masgun(_rka,_G.FarmMastery_G)
							local _rkb=replicated:FindFirstChild(("Modules")):FindFirstChild(("Net")):FindFirstChild(("RE/ShootGunEvent"))
							if plr.Character:FindFirstChildOfClass(("Tool")).ToolTip~=("Gun")then
								 
								return 
							end 
							local _rkc,_rkd 
							if plr.Character:FindFirstChildOfClass(("Tool"))then
								 
								if plr.Character:FindFirstChildOfClass(("Tool")).Name==("Skull Guitar")then
									 SoulGuitar=true plr.Character:FindFirstChildOfClass(("Tool")).RemoteEvent:FireServer(("TAP"),MousePos)
									if _G.FarmMastery_G then
										 VirtualInputService:SendMouseButtonEvent((58870-58870),(0x9D9C-0x9D9C),((0*43)-0),true,game,(12556-12555))wait(0.05)VirtualInputService:SendMouseButtonEvent(((0*9)-0),((0*64)-0),((0*29)-0),false,game,((1*82)-81))wait(0.05)
									end 
								else _rkc=plr.Character 
								if _rkc:FindFirstChildOfClass(("Tool"))then
									 _rkd=plr.Character 
									if _rkd:FindFirstChildOfClass(("Tool")).Name~=("Skull Guitar")then
										 SoulGuitar=false _rkb:FireServer(MousePos,{_rka.HumanoidRootPart})
										if _G.FarmMastery_G then
											 VirtualInputService:SendMouseButtonEvent(((0*48)-0),(0xE22-0xE22),(61988-61988),true,game,(0x1EC8-0x1EC7))wait(0.05)VirtualInputService:SendMouseButtonEvent((47834-47834),((0*63)-0),((0*11)-0),false,game,((1*42)-41))wait(0.05)
										end 
									end 
								end 
							end 
						else _rkc=plr.Character 
						if _rkc:FindFirstChildOfClass(("Tool"))then
							 _rkd=plr.Character 
							if _rkd:FindFirstChildOfClass(("Tool")).Name~=("Skull Guitar")then
								 SoulGuitar=false _rkb:FireServer(MousePos,{_rka.HumanoidRootPart})
								if _G.FarmMastery_G then
									 VirtualInputService:SendMouseButtonEvent(((0*4)-0),(0xD4D9-0xD4D9),(47286-47286),true,game,(0x3A8A-0x3A89))wait(0.05)VirtualInputService:SendMouseButtonEvent((0xFC89-0xFC89),(0xCF9A-0xCF9A),(0x5C83-0x5C83),false,game,((1*58)-57))wait(0.05)
								end 
							end 
						end 
						if _G.FarmMastery_G==false or _rka.Humanoid.Health<=(0xFBBA-0xFBBA)or not _rka.Parent then
							 break 
						end 
					end 
				until _G.FarmMastery_G==false or _rka.Humanoid.Health<=(10620-10620)or not _rka.Parent SoulGuitar=false 
			else _tp(CFrame.new(-1943.676513671875,251.50956726074219,-12337.880859375))
		end 
	elseif _rjz==("Bone")then
		 
		local _rke=GetConnectionEnemies(_r1h)
		if _rke then
			 HealthM=_rke.Humanoid.MaxHealth*_G.MasteryHealthPct/(0xCA41-0xC9DD)
			repeat wait()MousePos=_rke.HumanoidRootPart.Position _r1o.Masgun(_rke,_G.FarmMastery_G)
				local _rkf=replicated:FindFirstChild(("Modules")):FindFirstChild(("Net")):FindFirstChild(("RE/ShootGunEvent"))
				if plr.Character:FindFirstChildOfClass(("Tool")).ToolTip~=("Gun")then
					 
					return 
				end 
				local _rkg,_rkh 
				if plr.Character:FindFirstChildOfClass(("Tool"))then
					 
					if plr.Character:FindFirstChildOfClass(("Tool")).Name==("Skull Guitar")then
						 SoulGuitar=true plr.Character:FindFirstChildOfClass(("Tool")).RemoteEvent:FireServer(("TAP"),MousePos)
						if _G.FarmMastery_G then
							 VirtualInputService:SendMouseButtonEvent(((0*60)-0),(10852-10852),(55773-55773),true,game,((1*9)-8))wait(0.05)VirtualInputService:SendMouseButtonEvent((38406-38406),(2861-2861),(59714-59714),false,game,(0x2280-0x227F))wait(0.05)
						end 
					else _rkg=plr.Character 
					if _rkg:FindFirstChildOfClass(("Tool"))then
						 _rkh=plr.Character 
						if _rkh:FindFirstChildOfClass(("Tool")).Name~=("Skull Guitar")then
							 SoulGuitar=false _rkf:FireServer(MousePos,{_rke.HumanoidRootPart})
							if _G.FarmMastery_G then
								 VirtualInputService:SendMouseButtonEvent((0x254E-0x254E),(0x11FA-0x11FA),(1169-1169),true,game,(47436-47435))wait(0.05)VirtualInputService:SendMouseButtonEvent((51953-51953),((0*74)-0),((0*55)-0),false,game,((1*96)-95))wait(0.05)
							end 
						end 
					end 
				end 
			else _rkg=plr.Character 
			if _rkg:FindFirstChildOfClass(("Tool"))then
				 _rkh=plr.Character 
				if _rkh:FindFirstChildOfClass(("Tool")).Name~=("Skull Guitar")then
					 SoulGuitar=false _rkf:FireServer(MousePos,{_rke.HumanoidRootPart})
					if _G.FarmMastery_G then
						 VirtualInputService:SendMouseButtonEvent(((0*20)-0),((0*13)-0),((0*41)-0),true,game,(33776-33775))wait(0.05)VirtualInputService:SendMouseButtonEvent((0x77EE-0x77EE),(55778-55778),((0*12)-0),false,game,((1*6)-5))wait(0.05)
					end 
				end 
			end 
			if _G.FarmMastery_G==false or _rke.Humanoid.Health<=(21100-21100)or not _rke.Parent then
				 break 
			end 
		end 
	until _G.FarmMastery_G==false or _rke.Humanoid.Health<=(41421-41421)or not _rke.Parent SoulGuitar=false 
else _tp(CFrame.new(-9495.6806640625,453.58624267578125,5977.3486328125))
end 
end 
end)
end 
end 
end)_rjy:AddToggle({Name=("Auto Mastery All Sword"),Default=false,Callback=
function(_rki)_G.FarmMastery_S=_rki 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if not _G.FarmMastery_S then
				 
				return 
			end 
			if _rjz==("Cake")then
				 
				local _rkj=replicated.Remotes.CommF_:InvokeServer(("getInventory"))
				local _rkk 
				local _rkl 
				for _rkm,_rkn in pairs(_rkj)do
					 
					if type(_rkn)==("table")and _rkn.Type==("Sword")then
						 _rkl=_rkn _rkk=((1*94)-93)break 
					end 
				end 
				if _rkk==(2512-2511)then
					 SwordName=_rkl.Name 
					if tonumber(_rkl.Mastery)>=(61971-61970)or tonumber(_rkl.Mastery)<=(0x212B-0x1ED4)then
						 
						local _rko=GetConnectionEnemies(_r1g)
						if not GetBP(SwordName)then
							 replicated.Remotes.CommF_:InvokeServer(("LoadItem"),SwordName)
							return 
						end 
						if _rko then
							 
							while true do
								 wait()_r1o.Sword(_rko,_G.FarmMastery_S)
								if _G.FarmMastery_S==false then
									 break 
								elseif not _rko.Parent or _rko.Humanoid.Health<=(35925-35925)then
									 break 
								end 
							end 
						else _tp(CFrame.new(-1943.676513671875,251.50956726074219,-12337.880859375))
					end 
					return 
				elseif tonumber(_rkl.Mastery)>=((600*57)-33600)then
					 
					if GetBP(SwordName)then
						 
						return nil 
					end replicated.Remotes.CommF_:InvokeServer(("LoadItem"),SwordName)
				end 
			end 
		else 
		if _rjz~=("Bone")then
			 
			return 
		end 
		local _rkp=replicated.Remotes.CommF_:InvokeServer(("getInventory"))
		local _rkq 
		local _rkr 
		for _rks,_rkt in pairs(_rkp)do
			 
			if type(_rkt)==("table")and _rkt.Type==("Sword")then
				 _rkr=_rkt _rkq=(9018-9017)break 
			end 
		end 
		if _rkq==((1*37)-36)then
			 SwordName=_rkr.Name 
			if tonumber(_rkr.Mastery)>=(19081-19080)or tonumber(_rkr.Mastery)<=(47425-46826)then
				 
				local _rku=GetConnectionEnemies(_r1h)
				if not GetBP(SwordName)then
					 replicated.Remotes.CommF_:InvokeServer(("LoadItem"),SwordName)
					return 
				end 
				if _rku then
					 
					while true do
						 wait()_r1o.Sword(_rku,_G.FarmMastery_S)
						if _G.FarmMastery_S==false then
							 break 
						elseif not _rku.Parent or _rku.Humanoid.Health<=(15002-15002)then
							 break 
						end 
					end 
					return 
				end _tp(CFrame.new(-9495.6806640625,453.58624267578125,5977.3486328125))
				return 
			end 
			if tonumber(_rkr.Mastery)>=((600*78)-46200)then
				 
				if GetBP(SwordName)then
					 
					return nil 
				end replicated.Remotes.CommF_:InvokeServer(("LoadItem"),SwordName)
			end 
		end 
	end 
end)
end 
end)
end do
	 
	local _rkv=require(game.ReplicatedStorage.EventConfig.MagnetEvent26)
	local 
	function _rkw()
		local _rkx=workspace:GetServerTimeNow()
		local _rky=_rkv.START_AT._Value 
		return _rkv.ENABLED and _rkx>=_rky and _rkx<_rkv.NO_MORE_GAMEPLAY_AT._Value 
	end 
end magnetTokenSection=_r4.Main:CreateSection({Name=("Update 30 / Magnet Token")})do
	 
	local _rkz=magnetTokenSection:AddLabel(("Loading..."))
	local _rl0=magnetTokenSection:AddLabel(("Idle"))
	local 
	function _rl1(_rl2)_rl0:Set(_rl2)
	end _rc(
	function()
		while task.wait(((1*72)-71))do
			 pcall(
			function()
				local _rl3=os.time()
				local _rl4=os.date(("*t"),_rl3)
				local _rl5=_rl4.min 
				local _rl6=_rl4.sec 
				local _rl7=_rl5>=(23650-23650)and _rl5<(57087-57077)
				local _rl8=false 
				for _rl9,_rla in pairs(workspace.Enemies:GetChildren())do
					 
					if _rla:IsA(("Model"))and(_rla:GetAttribute(("MagnetEnemy"))==true or string.find(string.lower(_rla.Name),("magnetized")))then
						 _rl8=true break 
					end 
				end 
				local _rlb=("\195\176\194\159\194\148\194\180")
				local _rlc 
				if _rl8 then
					 
					local _rld=("\195\176\194\159\194\159\194\162")
					local _rle=(((10*7)-60)-_rl5)*(0x4959-0x491D)-_rl6 
					if _rle<((0*14)-0)then
						 _rle=(28124-28124)
					end _rlc=string.format(("%s ACTIVE - Time Left: %02d:%02d (\195\162\194\156\194\133 Enemies Found)"),_rld,math.floor(_rle/(0xE1CF-0xE193)),_rle%((60*20)-1140))
				elseif _rl7 then
					 
					local _rlf=("\195\176\194\159\194\159\194\162")
					local _rlg=((20001-19991)-_rl5)*(7769-7709)-_rl6 
					if _rlg<(0xA672-0xA672)then
						 _rlg=(0x588C-0x588C)
					end _rlc=string.format(("%s ACTIVE - Time Left: %02d:%02d"),_rlf,math.floor(_rlg/(32596-32536)),_rlg%(52326-52266))
				else 
				local _rlh=(((60*80)-4740)-_rl5)*(26210-26150)-_rl6 
				if _rlh<=(0xCD4B-0xCD4B)then
					 _rlh=(0xD1C3-0xD1C3)
				end _rlc=string.format(("%s INACTIVE - Next Event: %02d:%02d"),_rlb,math.floor(_rlh/((60*43)-2520)),_rlh%((60*88)-5220))
			end _rkz:Set(_rlc)
		end)
	end 
end)_G.MagnetEventSpawnIndex=_G.MagnetEventSpawnIndex or(29936-29935)
local _rli={sky=true,skyarea2=true,uppersky=true,[("upper sky")]=true,[("underwater city")]=true,[("fishman island")]=true,sewers=true,[("sewer gangs")]=true}
local _rlj={}
local 
function _rlk(_rll)
	if not _rll then
		 
		return 
	end 
	if _rll:IsA(("BasePart"))then
		 
		return _rll.Position 
	end 
	local _rlm,_rln=pcall(
	function()
		return _rll:GetPivot()
	end)
	local _rlo=_rlm and typeof(_rln)==("CFrame")and _rln.Position or nil 
	return _rlo 
end 
local 
function _rlp(_rlq)
	local _rlr=workspace:FindFirstChild(("_WorldOrigin"))and workspace._WorldOrigin:FindFirstChild(("Locations"))
	if not _rlr then
		 
		return("unknown")
	end 
	local _rls 
	local _rlt 
	for _rlu,_rlv in ipairs(_rlr:GetChildren())do
		 
		if _rlv:IsA(("BasePart"))then
			 
			local _rlw=(_rlv.Position-_rlq).Magnitude 
			if not _rls or _rlw<_rlt then
				 _rls=_rlv.Name _rlt=_rlw 
			end 
		end 
	end 
	return _rls and string.lower(_rls)or("unknown")
end 
local 
function _rlx(_rly,_rlz)
	local _rm0=string.lower(tostring(_rlz or("\194\143")))
	local _rm1=string.lower(tostring(_rly.Name or("\194\143")))
	local _rm2=string.lower(tostring(_rly:GetAttribute(("DisplayName"))or("\194\143")))
	local _rm3=_rm1..(" ").._rm2 
	if _rli[_rm0]or _rm0:find(("fishman"),(12708-12707),true)or _rm0:find(("underwater"),(9756-9755),true)or _rm0:find(("sewer"),(0xB449-0xB448),true)or _rm3:find(("boss"),((1*16)-15),true)then
		 
		return true 
	end 
	return _rlj[_rm1]or _rlj[_rm2]
end 
local 
function _rm4()
	local _rm5={}
	local _rm6={}
	local _rm7=workspace:FindFirstChild(("_WorldOrigin"))
	local _rm8=_rm7 and _rm7:FindFirstChild(("EnemySpawns"))
	if not _rm8 then
		 
		return _rm5 
	end 
	for _rm9,_rma in ipairs(_rm8:GetChildren())do
		 
		local _rmb=_rlk(_rma)
		if _rmb then
			 
			local _rmc=_rlp(_rmb)
			local _rmd=tostring(_rma:GetAttribute(("DisplayName"))or _rma.Name or("\194\143"))
			if _rmd~=("\194\143")and not _rlx(_rma,_rmc)then
				 _rm6[_rmc]=_rm6[_rmc]or{}_rm6[_rmc][_rmd]=_rm6[_rmc][_rmd]or{}_rm6[_rmc][_rmd][#_rm6[_rmc][_rmd]+((1*57)-56)]=_rmb 
			end 
		end 
	end 
	local _rme={}
	for _rmf in pairs(_rm6)do
		 _rme[#_rme+((1*14)-13)]=_rmf 
	end table.sort(_rme)
	for _rmg,_rmh in ipairs(_rme)do
		 
		local _rmi=_rm6[_rmh]
		local _rmj={}
		for _rmk in pairs(_rmi)do
			 _rmj[#_rmj+(5315-5314)]=_rmk 
		end table.sort(_rmj)
		local _rml 
		local _rmm=_rm7 and _rm7:FindFirstChild(("Locations"))
		if _rmm then
			 
			for _rmn,_rmo in ipairs(_rmm:GetChildren())do
				 
				if _rmo:IsA(("BasePart"))and string.lower(_rmo.Name)==_rmh then
					 _rml=_rmo.Position break 
				end 
			end 
		end 
		for _rmp,_rmq in ipairs(_rmj)do
			 
			local _rmr=_rmi[_rmq][((1*18)-17)]
			if#_rmj>(0x7530-0x752F)then
				 _rm5[#_rm5+((1*78)-77)]={Island=_rmh,Name=_rmq,CFrame=CFrame.new(_rmr+Vector3.new((0xB70F-0xB70F),((40*38)-1480),(0x6696-0x6696)))}
			else 
			local _rms=Vector3.new((0xE6A1-0xE6A0),(0xDF63-0xDF63),((0*59)-0))
			if _rml then
				 
				local _rmt=Vector3.new(_rmr.X-_rml.X,(6690-6690),_rmr.Z-_rml.Z)
				if _rmt.Magnitude>0.01 then
					 _rms=_rmt.Unit 
				end 
			end _rm5[#_rm5+(0x3D4A-0x3D49)]={Island=_rmh,Name=_rmq,CFrame=CFrame.new(_rmr+_rms*(0x16B9-0x167D)+Vector3.new((23652-23652),(0x4AF3-0x4ACB),((0*41)-0)))}_rm5[#_rm5+(47077-47076)]={Island=_rmh,Name=_rmq,CFrame=CFrame.new(_rmr-_rms*((60*90)-5340)+Vector3.new(((0*92)-0),((40*79)-3120),(0xFE99-0xFE99)))}
		end 
	end 
end 
return _rm5 
end 
local 
function _rmu()
	local _rmv=workspace:FindFirstChild(("Enemies"))
	if not _rmv then
		 
		return 
	end 
	local _rmw=game.Players.LocalPlayer.Character 
	local _rmx=_rmw and _rmw:FindFirstChild(("HumanoidRootPart"))
	local _rmy 
	local _rmz 
	for _rn0,_rn1 in ipairs(_rmv:GetChildren())do
		 
		if _rn1:IsA(("Model"))and(_rn1:GetAttribute(("MagnetEnemy"))==true or string.find(string.lower(_rn1.Name),("magnetized")))and _rn1:FindFirstChild(("Humanoid"))and _rn1.Humanoid.Health>(59477-59477)and _rn1:FindFirstChild(("HumanoidRootPart"))then
			 
			local _rn2=_rmx and(_rn1.HumanoidRootPart.Position-_rmx.Position).Magnitude or(0xBCC3-0xBCC3)
			if not _rmy or _rn2<_rmz then
				 _rmy=_rn1 _rmz=_rn2 
			end 
		end 
	end 
	return _rmy 
end 
local 
function _rn3(_rn4)
	if not _rn4 or typeof(_rn4.CFrame)~=("CFrame")then
		 
		return false 
	end 
	local _rn5=game.Players.LocalPlayer 
	local _rn6=_rn5.Character 
	local _rn7=_rn6 and _rn6:FindFirstChild(("HumanoidRootPart"))
	if not _rn7 then
		 
		return false 
	end _rl1(("Patrolling - ")..tostring(_rn4.Island))pcall(
	function()_tp(_rn4.CFrame)
	end)
	local _rn8=tick()
	local _rn9 
	local _rna 
	while true do
		 
		if not _G.AutoMagnetToken then
			 _rn9=(0x3343-0x3342)break 
		end _rna=_rmu()
		if _rna then
			 _rn9=(57847-57845)break 
		end 
		local _rnb=_rn5.Character 
		local _rnc=_rnb and _rnb:FindFirstChild(("HumanoidRootPart"))
		if _rnc then
			 
			if not((_rn4.CFrame.Position-_rnc.Position).Magnitude<=(0xD9C0-0xD9B1))and not(tick()-_rn8>(52146-52136))then
				 task.wait(0.1)continue 
			end _rn9=(59245-59244)break 
		end break 
	end 
	if _rn9~=(15556-15555)then
		 
		if _rn9==(0x5B11-0x5B0F)then
			 
			return _rna 
		end 
		return false 
	end 
	if not _G.AutoMagnetToken then
		 
		return false 
	end _rl1(("Searching - ")..tostring(_rn4.Island))
	local _rnd=tick()
	while _G.AutoMagnetToken and tick()-_rnd<(34450-34449)do
		 
		local _rne=_rmu()
		if _rne then
			 
			return _rne 
		end task.wait(0.05)
	end 
	local _rnf=_rmu()or false 
	return _rnf 
end magnetTokenSection:AddToggle({Name=("Auto Farm Magnet Token"),Default=false,Callback=
function(_rng)_G.AutoMagnetToken=_rng _rl1(_rng and("Starting...")or("Idle"))
	if not _rng then
		 _G.MagnetEventSpawnIndex=(35470-35469)
	end 
end})_rc(
function()
	local _rnh={}
	local _rni=(17328-17327)
	local _rnj=true 
	while task.wait()do
		 
		if _G.AutoMagnetToken then
			 
			if _rnj or#_rnh==(1501-1501)then
				 _rnh=_rm4()
				if#_rnh==(49559-49559)then
					 task.wait(((5*47)-230))continue 
				end _rni=_G.MagnetEventSpawnIndex or((1*3)-2)
				if _rni>#_rnh then
					 _rni=((1*11)-10)
				end _rnj=false _G.MagnetEventSpawnRoute=_rnh 
			end 
			local _rnk=_rnh[_rni]
			if not _rnk then
				 _rni=(40939-40938)_rnk=_rnh[_rni]
			end 
			local _rnl=_rn3(_rnk)
			if _rnl then
				 _rl1(("Farming - ")..tostring(_rnl.Name))
				while true do
					 task.wait(0.1)
					if _rnl.Parent and _rnl:FindFirstChild(("HumanoidRootPart"))then
						 _tp(_rnl.HumanoidRootPart.CFrame*CFrame.new((0xAF0C-0xAF0C),_G.__GetFarmY((64220-64190)),(0x5989-0x5989)))_r1o.Kill(_rnl,_G.AutoMagnetToken)
						if not _G.AutoMagnetToken or _rnl.Humanoid.Health<=((0*8)-0)or not _rnl.Parent then
							 break 
						end 
					else break 
				end 
			end _rni+=(7957-7956)
			if _rni>#_rnh then
				 _rni=((1*86)-85)
			end _G.MagnetEventSpawnIndex=_rni 
		else _rni+=(0x59A9-0x59A8)
		if _rni>#_rnh then
			 _rni=((1*28)-27)
		end _G.MagnetEventSpawnIndex=_rni task.wait(0.2)
	end 
else _rl1(("Idle"))_G.MagnetEventSpawnIndex=_rni task.wait((12572-12571))
end 
end 
end)
end configureSection=_r4.Settings:CreateSection({Name=("Settings / Configure")})do
	 Initialize=configureSection:AddToggle({Name=("Fast Attack"),Default=true,FireOnInit=true,Callback=
	function(_rnm)_G.Seriality=_rnm 
	end})
end do
	 Bringmob=configureSection:AddToggle({Name=("Bring Mobs"),Default=true,FireOnInit=true,Callback=
	function(_rnn)_B=_rnn 
	end})
end do configureSection:AddToggle({Name=("Custom Farm Height"),Default=false,Callback=function(_cfh)_G.CustomFarmHeight=_cfh end})end do configureSection:AddSlider({Name=("Farm Height (Y)"),Min=-30,Max=100,Default=30,Increment=1,Callback=function(_fhy)_G.FarmHeight=_fhy end})end do
	 configureSection:AddToggle({Name=("Auto Hop Server with time"),Default=false,Callback=
	function(_rno)_G.AutoHopServer=_rno 
		if not _rno then
			 _G.HopTimer=nil 
		end 
	end})
end do
	 _rc(
	function()
		while task.wait((0x12F3-0x12F2))do
			 
			if _G.AutoHopServer then
				 pcall(
				function()
					if not _G.HopTimer then
						 _G.HopTimer=tick()
					end 
					if _G.HopDelay<=tick()-_G.HopTimer then
						 _G.HopTimer=tick()game:GetService(("TeleportService")):Teleport(game.PlaceId,game.Players.LocalPlayer)
					end 
				end)
			end 
		end 
	end)
end do
	 configureSection:AddSlider({Name=("Hop Delay (Minutes)"),Min=(0xD070-0xD06B),Max=(13203-13083),Default=((30*95)-2820),Increment=(58901-58900),Callback=
	function(_rnp)_G.HopDelay=_rnp*(0x283-0x247)
	end})
end do
	 configureSection:AddToggle({Name=("Auto Set Spawn Point"),Default=false,Callback=
	function(_rnq)getgenv().Set=_rnq 
		if _rnq then
			 pcall(
			function()game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("SetSpawnPoint"))
			end)
		end 
	end})
end BusuAura=configureSection:AddToggle({Name=("Auto Buso"),Default=false,Callback=
function(_rnr)Boud=_rnr 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if Boud then
					 
					local _rns={("HasBuso"),("Buso")}
					if not plr.Character:FindFirstChild(_rns[(64150-64149)])then
						 replicated.Remotes.CommF_:InvokeServer(_rns[(16153-16151)])
					end 
				end 
			end)
		end 
	end)
end do
	 configureSection:AddToggle({Name=("Auto Haki Observation"),Default=false,Callback=
	function(_rnt)getgenv().Observation=_rnt 
	end})
end _rc(
function()
	while wait()do
		 
		if getgenv().Observation then
			 pcall(
			function()game:GetService(("ReplicatedStorage")).Remotes.CommE:FireServer(("Ken"),true)
			end)
		end 
	end 
end)RaceV3Aura=configureSection:AddToggle({Name=("Auto Race V3"),Default=false,Callback=
function(_rnu)_G.RaceClickAutov3=_rnu 
end})do
	 _rc(
	function()
		while wait(0.2)do
			 pcall(
			function()
				if _G.RaceClickAutov3 then
					 
					repeat replicated.Remotes.CommE:FireServer(("ActivateAbility"))wait(((30*44)-1290))
					until not _G.RaceClickAutov3 
				end 
			end)
		end 
	end)
end do
	 RaceV4Aura=configureSection:AddToggle({Name=("Auto Race V4"),Default=false,Callback=
	function(_rnv)_G.RaceClickAutov4=_rnv 
	end})
end _rc(
function()
	while wait(0.2)do
		 pcall(
		function()
			if _G.RaceClickAutov4 then
				 
				if plr.Character:FindFirstChild(("RaceEnergy"))then
					 
					if plr.Character:FindFirstChild(("RaceEnergy")).Value==(0x3C36-0x3C35)then
						 Useskills(("nil"),("Y"))
					end 
				end 
			end 
		end)
	end 
end)RandomAround=configureSection:AddToggle({Name=("Auto Spin xyz"),Default=false,Callback=
function(_rnw)RandomCFrame=_rnw 
end})SafeModes=configureSection:AddToggle({Name=("Safe Mode"),Default=false,Callback=
function(_rnx)_G.Safemode=_rnx 
end})_rc(
function()
	while task.wait(Sec)do
		 pcall(
		function()
			if _G.Safemode then
				 
				if plr.Character.Humanoid.Health/plr.Character.Humanoid.MaxHealth*(0xD9B6-0xD952)<Num_self then
					 shouldTween=true _tp(Root.CFrame*CFrame.new(((0*22)-0),(0xD291-0xD09D),(0x5B30-0x5B30)))
				else shouldTween=false 
			end 
		end 
	end)
end 
end)do
	 DisableHitVFX=configureSection:AddToggle({Name=("Remove Hit VFX"),Default=false,Callback=
	function(_rny)_G.DestroyHit=_rny 
	end})
end do
	 
	local _rnz={("SlashHit"),("CurvedRing"),("SwordSlash"),("SlashTail")}_rc(
	function()
		while task.wait(Sec)do
			 
			if _G.DestroyHit then
				 pcall(
				function()
					for _ro0,_ro1 in pairs(workspace._WorldOrigin:GetChildren())do
						 
						if table.find(_rnz,_ro1.Name)then
							 _ro1:Destroy()
						end 
					end 
				end)
			end 
		end 
	end)
end RmvVFX=configureSection:AddToggle({Name=("Remove Death & Respawned VFX"),Default=false,Callback=
function(_ro2)RDeath=_ro2 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if RDeath then
					 
					if replicated.Effect.Container:FindFirstChild(("Death"))then
						 replicated.Effect.Container.Death:Destroy()
					end 
					if replicated.Effect.Container:FindFirstChild(("Respawn"))then
						 replicated.Effect.Container.Respawn:Destroy()
					end 
				end 
			end)
		end 
	end)
end DisblesNotify=configureSection:AddToggle({Name=("Disable Notify"),Default=false,Callback=
function(_ro3)RemoveDamage=_ro3 
end})_rc(
function()
	if wait(Sec)then
		 
		repeat pcall(
			function()
				if RemoveDamage then
					 replicated.Assets.GUI.DamageCounter.Enabled=false plr.PlayerGui.Notifications.Enabled=false 
				else replicated.Assets.GUI.DamageCounter.Enabled=true plr.PlayerGui.Notifications.Enabled=true 
			end 
		end)
	until not wait(Sec)
end 
end)configureSection:AddToggle({Name=("Anti AFK"),Default=false,Callback=
function(_ro4)
	if _ro4 then
		 
		local _ro5=game:GetService(("VirtualUser"))
		repeat wait()
		until game:IsLoaded()_rf(game:GetService(("Players")).LocalPlayer.Idled,
		function()_ro5:Button2Down(Vector2.new(((0*26)-0),(57355-57355)),workspace.CurrentCamera.CFrame)wait((0x9E12-0x9E11))_ro5:Button2Up(Vector2.new((0x7D56-0x7D56),(0xF309-0xF309)),workspace.CurrentCamera.CFrame)
		end)
	end 
end})do
	 configureSection:AddToggle({Name=("Auto Anti - Admin Join Server"),Default=false,Callback=
	function(_ro6)getgenv().HopServerAdmin=_ro6 
	end})
end _rc(
function()
	while wait()do
		 pcall(
		function()
			if getgenv().HopServerAdmin then
				 
				for _ro7,_ro8 in pairs(game.Players:GetPlayers())do
					 
					if table.find({("red_game43"),("rip_indra"),("Axiore"),("Polkster"),("wenlocktoad"),("Daigrock"),("toilamvidamme"),("oofficialnoobie"),("Uzoth"),("Azarth"),("arlthmetic"),("Death_King"),("Lunoven"),("TheGreateAced"),("rip_fud"),("drip_mama"),("layandikit12"),("Hingoi")},_ro8.Name)then
						 Hop()
					end 
				end 
			end 
		end)
	end 
end)do
	 configureSection:AddToggle({Name=("No Clip"),Default=false,Callback=
	function(_ro9)getgenv().NoClip=_ro9 
	end})
end do
	 _rc(
	function()pcall(
		function()_rf(game:GetService(("RunService")).Stepped,
			function()
				if getgenv().NoClip then
					 
					for _roa,_rob in pairs(game.Players.LocalPlayer.Character:GetDescendants())do
						 
						if _rob:IsA(("BasePart"))or _rob:IsA(("Part"))then
							 _rob.CanCollide=false 
						end 
					end 
				end 
			end)
		end)
	end)
end statsUpgradeSection=_r4.Esp:CreateSection({Name=("Stats Upgrade")})StatusSelect=statsUpgradeSection:AddSlider({Name=("Stats Value"),Min=(0x3E23-0x3E23),Max=((1000*18)-17000),Default=((10*8)-70),Increment=((1*57)-56),Callback=
function(_roc)pSats=_roc 
end})StatsUpg=statsUpgradeSection:AddToggle({Name=("Auto Melee"),Default=false,Callback=
function(_rod)_G.Auto_Melee=_rod 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Auto_Melee then
				 statsSetings(("Melee"),pSats)
			end 
		end)
	end 
end)StatsUpg=statsUpgradeSection:AddToggle({Name=("Auto Swords"),Default=false,Callback=
function(_roe)_G.Auto_Sword=_roe 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Auto_Sword then
				 statsSetings(("Sword"),pSats)
			end 
		end)
	end 
end)do
	 StatsUpg=statsUpgradeSection:AddToggle({Name=("Auto Gun"),Default=false,Callback=
	function(_rof)_G.Auto_Gun=_rof 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.Auto_Gun then
					 statsSetings(("Gun"),pSats)
				end 
			end)
		end 
	end)
end do
	 StatsUpg=statsUpgradeSection:AddToggle({Name=("Auto Blox Fruit"),Default=false,Callback=
	function(_rog)_G.Auto_DevilFruit=_rog 
	end})
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Auto_DevilFruit then
				 statsSetings(("Devil"),pSats)
			end 
		end)
	end 
end)do
	 StatsUpg=statsUpgradeSection:AddToggle({Name=("Auto Defense"),Default=false,Callback=
	function(_roh)_G.Auto_Defense=_roh 
	end})
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Auto_Defense then
				 statsSetings(("Defense"),pSats)
			end 
		end)
	end 
end)fishingSection=_r4.Fish:CreateSection({Name=("Fishing")})_rm(fishingSection,{Name=("Select Fishing Rod"),Options={("Fishing Rod"),("Gold Rod"),("Shark Rod"),("Shell Rod"),("Treasure Rod")},Default=("Fishing Rod"),Callback=
function(_roi)_G.SelectedRod=_roi 
end})BaitDropdown=_rm(fishingSection,{Name=("Select Bait"),Options--[==[gsxnItW0sY74qPQgeFWqdfvnMsBKFNn44CBxMfGRvbN47akBWkk0Dbz2pcf4JUftHtegvi6skUNGSW1HUT8aCw4kwpGBqauPbvDtQs5KM4NVVh9Q6ZnuZGlHp8PwJfNXxGRjWgX5zu7gcwRhSKX7MSlue03MOMvao71x89Rv9Q81PpIrpXDbArx5979af2F1Qd64Ly1ykNLacgJT3sBGORYIphaIJj9KNqxdONCNqXBogkmVJRXS9dTWa9yDkQdgQ859osGgI3uJj6nk8NL2FgmZWwbpWd5ZZe74NoBbg0ZnWdiTXQs74px7OXIGQMGFVmr6sdHyRbYAycnzJhVMSqNPn4saUYx3uvRXwdU6FV60IKGLsZVderoT0HRJKtHiyZvBNYNPOQKL06RBTgxmlAis1P4yRpStNQGWfCX2fjSjQJNu1uH7CD6bXOEezRqtAi2MbSwZlGFUuwADhkyE3kC6ztPx9yrpJrCNDjRlG0DrvUVG11UXyGAaezqrgFlVQVkia6tWw0oWC13ZixhmCety3MT0at2lR0HvH7wJmxbcE59SUjadqv7WdYNwlHGMtg9AWkg20yMX9v7KQuxPHyDKyJWoIHS1PacmPTRsIuEftqkVAPnWV9EvonFhoDaGSauPnR9HyedF2jJhwN3AJJFWYYoYOycHNn1jD8SP2rju07EUiixrfbHMyNJo7YYjaM2jFWV597zVft5Bh8jgcbeHy4EYNMhR7SrEvL0CrTQahLgweOKrJSH0IOiPFCg0QQX6f0nBXMf8T9wuejbAjKjc6F2HlvQseFIz4M4nncMncjUuq8fZ9VeiXnhjI3G32oQwotIMMzG9s2mj5d3Hte89lLmySmaiuY1BRqLlBrDaf1ntX3hCVHCPttLyFWrJSmQm06VuTZ050S4Qdlf4EFzs79i72m0Mg64ax7p3GqJJg94VL928FhycavgtWqnIa5QBeaXA7Dr6oGBAKMLwG4D3iAvGHNuq5uUP3DwRN4t3TSq8XNl7XN6s7h0owUTZyGqPtcTWKIwT7twuFvLiSTHH4mbDnGUOT05dPwcOeblzyotKlifvtx21a2sPrCIHcRZulMjvKNA1d3t1Bn7ZpARqTE18b7DAsSQzELYnBBAhdOvQYMIJOB5R0lxjhNGnA1jdzjHnKeoSW1LDmBElF09wZjfccWnRwq73L7OqDiINSa26LoSt1htS6sSmIxVRAWIzwSQ0WcKAvFH8OknlEvXWtIr4T9lIGuVGthD5HiVdUiw0ClmpN9JFbsD0NtipBw2FnW7KXTeVtXfYujWOeH97TJ9JNb8KiPvlcFJl9xpzCnhw7FIJmLZ54Vca2qq5TPLePdNAhG846LLIoe71cwEN7j0J7oPL6qk5OBshbH0vIgh27uJ1Hj1dG7T0lBdbnlNlpNWLiKg3vZNsLbP0hGOqOqIXuVPjJR28JyPuCXAKVbtPmlL3eLt8npstoLVRfSTenVmREWrynTchWidOzZJ5LibRd8xEuu4swbWb6GTogzElwHFN3HUNb7Sk5aXluEcIaRUXW2pUFZGa2dezMLSwH6KQRzYCzmAv8Ah4C6vuejC8eWkknQFcsBjMuucYnypPY4Up9HR7NmSAvGbljf5GkpMyk3xU2cJJDIuzjVIdYtl9MPvP3BoVa7qTbxqOkTNmkAYcOPnZS6UP3ju02wEsNzzVLbs9IDDfJ1W2Eh1VMMDko4wilew81wF9cN82tCYXUtsKEUjExoFDPtPVS2nyUIdgSMLgvlCZt0ZCCyVkosvSJlt6hrtVVw0tI6dDbZsalwCKIRFLTeuiNjJDd9AX2fRBK]==] ={("Basic Bait"),("Kelp Bait"),("Good Bait"),("Abyssal Bait"),("Frozen Bait"),("Epic Bait"),("Carnivore Bait")},Default=("Basic Bait"),Callback=
function(_roj)_G.SelectedBait=_roj 
	if _G.AutoBuyBait then
		 pcall(
		function()_r1j.RFCraft:InvokeServer(("Craft"),_G.SelectedBait,{})
		end)
	end 
end})BuyBaitToggle=fishingSection:AddToggle({Name=("Auto Buy Bait"),Default=false,Callback=
function(_rok)_G.AutoBuyBait=_rok 
	if _rok then
		 pcall(
		function()_r1j.RFCraft:InvokeServer(("Craft"),_G.SelectedBait,{})
		end)
	end 
end})_rc(
function()
	while task.wait(((2*72)-142))do
		 
		if _G.AutoBuyBait and _G.SelectedBait then
			 
			local _rol 
			repeat pcall(
				function()_r1j.RFCraft:InvokeServer(("Craft"),_G.SelectedBait,{})
				end)_rol=nil 
				while task.wait((21722-21720))do
					 
					if _G.AutoBuyBait and _G.SelectedBait then
						 _rol=(43157-43156)break 
					end 
				end 
			until _rol~=((1*24)-23)
			return 
		end 
	end 
end)FishingToggle=fishingSection:AddToggle({Name=("Auto Fishing"),Default=false,Callback=
function(_rom)_G.AutoFishing=_rom 
end})
local _ron=game:GetService(("Players"))do
	 
	local _roo=_ron.LocalPlayer 
	local _rop=game:GetService(("Workspace"))
	local _roq=game:GetService(("ReplicatedStorage"))
	local _ror=_roq:WaitForChild(("FishReplicated"))
	local _ros=_ror:WaitForChild(("FishingRequest"))
	local _rot=require(_ror.FishingClient.Config)
	local _rou=require(_roq.Util.GetWaterHeightAtLocation)
	local _rov=_rot.Rod.MaxLaunchDistance _rc(
	function()
		while task.wait(0.5)do
			 
			if _G.AutoFishing then
				 
				local _row 
				repeat pcall(
					function()
						local _rox=_roo.Character or _roo.CharacterAdded:Wait()
						local _roy=_rox:FindFirstChild(("HumanoidRootPart"))
						if not _roy then
							 
							return 
						end 
						local _roz=_rox:FindFirstChildOfClass(("Tool"))
						if _G.SelectedRod and(not _roz or _roz.Name~=_G.SelectedRod)then
							 
							local _rp0=_roo.Backpack:FindFirstChild(_G.SelectedRod)
							if _rp0 then
								 _rox.Humanoid:EquipTool(_rp0)_roz=_rp0 
							end 
						end 
						if _roz then
							 
							local _rp1=_rou(_roy.Position)
							local _rp2,_rp3=_rop:FindPartOnRayWithIgnoreList(Ray.new(_rox.Head.Position,_roy.CFrame.LookVector*_rov),{_rox,_rop.Characters,_rop.Enemies})
							local _rp4=_rp3 and Vector3.new(_rp3.X,math.max(_rp3.Y,_rp1),_rp3.Z)
							local _rp5=_roz:GetAttribute(("State"))
							local _rp6=_roz:GetAttribute(("ServerState"))
							if _rp4 and(_rp5==("ReeledIn")or _rp6==("ReeledIn"))then
								 _ros:InvokeServer(("StartCasting"))task.wait()_ros:InvokeServer(("CastLineAtLocation"),_rp4,((100*52)-5100),true)
							elseif _rp6==("Biting")then
								 _ros:InvokeServer(("Catching"),true)task.wait(0.1)_ros:InvokeServer(("Catch"),(65153-65152))
							end 
						end 
					end)_row=nil 
					while task.wait(0.5)do
						 
						if _G.AutoFishing then
							 _row=((1*93)-92)break 
						end 
					end 
				until _row~=(0xF2F8-0xF2F7)
				return 
			end 
		end 
	end)
end do
	 FishingQ=fishingSection:AddToggle({Name=("Auto Quest Fishing"),Default=false,Callback=
	function(_rp7)_G.AutoFishingQuest=_rp7 
	end})
end do
	 
	local _rp8=game:GetService(("Players")).LocalPlayer 
	local _rp9=game:GetService(("ReplicatedStorage")).Modules.Net:WaitForChild(("RF/JobsRemoteFunction"))
	local 
	function _rpa()
		local _rpb=_rp8.PlayerGui:FindFirstChild(("Quest"))or _rp8.PlayerGui:FindFirstChild(("QuestGui"))
		if _rpb and _rpb:FindFirstChild(("Container"))then
			 
			if _rpb.Container:FindFirstChild(("QuestTitle"))then
				 
				return true 
			end 
		end 
		return false 
	end _rc(
	function()
		while task.wait(((1*66)-65))do
			 
			if _G.AutoFishingQuest then
				 
				local _rpc 
				repeat pcall(
					function()
						if not _rpa()then
							 _rp9:InvokeServer(("FishingNPC"),("Angler"),("AskQuest"))
						end 
					end)_rpc=nil 
					while task.wait((0xFEC-0xFEB))do
						 
						if _G.AutoFishingQuest then
							 _rpc=(36805-36804)break 
						end 
					end 
				until _rpc~=(0x5CD3-0x5CD2)
				return 
			end 
		end 
	end)
end QuestToggle=fishingSection:AddToggle({Name=("Auto Complete Quest"),Default=false,Callback=
function(_rpd)_G.AutoQuestComplete=_rpd 
	if _rpd then
		 pcall(
		function()_r1j.RFJobsRemoteFunction:InvokeServer(("FishingNPC"),("FinishQuest"))
		end)
	end 
end})do
	 _rc(
	function()
		while task.wait((16034-16029))do
			 
			if _G.AutoQuestComplete then
				 pcall(
				function()_r1j.RFJobsRemoteFunction:InvokeServer(("FishingNPC"),("FinishQuest"))
				end)
			end 
		end 
	end)
end SellFishToggle=fishingSection:AddToggle({Name=("Auto Sell Fish"),Default=false,Callback=
function(_rpe)_G.AutoSellFish=_rpe 
	if _rpe then
		 pcall(
		function()_r1j.RFJobsRemoteFunction:InvokeServer(("FishingNPC"),("SellFish"))
		end)
	end 
end})do
	 _rc(
	function()
		while task.wait((0x27E0-0x27DB))do
			 
			if _G.AutoSellFish then
				 pcall(
				function()_r1j.RFJobsRemoteFunction:InvokeServer(("FishingNPC"),("SellFish"))
				end)
			end 
		end 
	end)
end SpamSkillZ=fishingSection:AddToggle({Name=("Auto Spam Skill Z"),Default=false,Callback=
function(_rpf)_G.AutoSkillZ=_rpf 
end})do
	 
	local _rpg=game:GetService(("ReplicatedStorage")).Modules.Net:WaitForChild(("RF/JobToolAbilities"))_rc(
	function()
		while task.wait(0.5)do
			 
			if _G.AutoSkillZ then
				 pcall(
				function()_rpg:InvokeServer(("Z"),true)
				end)
			end 
		end 
	end)
end secondSeaQuestsSection=_r4.Quests:CreateSection({Name=("Auto Quest Sea 2")})do
	 TravelDress=secondSeaQuestsSection:AddToggle({Name=("Auto Quest Sea 2"),Default=false,Callback=
	function(_rph)_G.TravelDres=_rph 
	end})
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.TravelDres then
				 
				if plr.Data.Level.Value>=(0x50F7-0x4E3B)then
					 
					if workspace.Map.Ice.Door.CanCollide==true and workspace.Map.Ice.Door.Transparency==(0x6CA1-0x6CA1)then
						 replicated.Remotes.CommF_:InvokeServer(("DressrosaQuestProgress"),("Detective"))EquipWeapon(("Key"))
						while true do
							 wait()_tp(CFrame.new(1347.7124,37.3751602,-1325.6488))
							if _G.TravelDres then
								 
								if Root.Position==CFrame.new(1347.7124,37.3751602,-1325.6488).Position then
									 break 
								end 
							else break 
						end 
					end 
				else 
				if workspace.Map.Ice.Door.CanCollide~=false then
					 replicated.Remotes.CommF_:InvokeServer(("TravelDressrosa"))
					return 
				end 
				if workspace.Map.Ice.Door.Transparency==((1*77)-76)then
					 
					if Enemies:FindFirstChild(("Ice Admiral"))then
						 
						for _rpi,_rpj in pairs(Enemies:GetChildren())do
							 
							if _rpj.Name==("Ice Admiral")and _r1o.Alive(_rpj)then
								 
								while true do
									 task.wait()_r1o.Kill(_rpj,_G.TravelDres)
									if _G.TravelDres==false then
										 break 
									elseif _rpj.Humanoid.Health<=(0xD88C-0xD88C)then
										 break 
									end 
								end replicated.Remotes.CommF_:InvokeServer(("TravelDressrosa"))
							end 
						end 
					else _tp(CFrame.new(1347.7124,37.3751602,-1325.6488))
				end 
			else replicated.Remotes.CommF_:InvokeServer(("TravelDressrosa"))
		end 
	end 
end 
end 
end)
end 
end)Zou=secondSeaQuestsSection:AddToggle({Name=("Auto Quest Sea 3"),Default=false,Callback=
function(_rpk)_G.AutoZou=_rpk 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.AutoZou and plr.Data.Level.Value>=(27942-26442)then
				 
				if replicated.Remotes.CommF_:InvokeServer(("BartiloQuestProgress"),("Bartilo"))==(30234-30231)then
					 
					if replicated.Remotes.CommF_:InvokeServer(("GetUnlockables")).FlamingoAccess~=nil then
						 replicated.Remotes.CommF_:InvokeServer(("F_"),("TravelZou"))
						if replicated.Remotes.CommF_:InvokeServer(("ZQuestProgress"),("Check"))==(0x3635-0x3635)then
							 
							local _rpl=GetConnectionEnemies(("rip_indra"))
							if _rpl then
								 
								while true do
									 wait()_r1o.Kill(_rpl,_G.AutoZou)
									if _G.AutoZou then
										 
										if not _rpl.Parent or _rpl.Humanoid.Health<=((0*24)-0)then
											 break 
										end 
									else break 
								end 
							end Check=((2*64)-126)
							repeat wait()replicated.Remotes.CommF_:InvokeServer(("F_"),("TravelZou"))
							until Check==((1*69)-68)
						else replicated.Remotes.CommF_:InvokeServer(("F_"),("ZQuestProgress"),("Check"))wait(0.1)replicated.Remotes.CommF_:InvokeServer(("F_"),("ZQuestProgress"),("Begin"))
					end 
				elseif replicated.Remotes.CommF_:InvokeServer(("ZQuestProgress"),("Check"))==(64092-64091)then
					 replicated.Remotes.CommF_:InvokeServer(("F_"),("TravelZou"))
				else 
				local _rpm=GetConnectionEnemies(("Don Swan"))
				if _rpm then
					 
					while true do
						 wait()_r1o.Kill(_rpm,_G.AutoZou)
						if _G.AutoZou then
							 
							if not _rpm.Parent or _rpm.Humanoid.Health<=(49694-49694)then
								 break 
							end 
						else break 
					end 
				end 
			else 
			while true do
				 wait()_tp(CFrame.new(2288.802,15.1870775,863.034607))
				if _G.AutoZou then
					 
					if Root.Position==CFrame.new(2288.802,15.1870775,863.034607).Position then
						 break 
					end 
				else break 
			end 
		end 
		if Root.CFrame==CFrame.new(2288.802,15.1870775,863.034607)then
			 notween(CFrame.new(2288.802,15.1870775,863.034607))
		end 
	end 
end 
elseif replicated.Remotes.CommF_:InvokeServer(("GetUnlockables")).FlamingoAccess==nil then
	 TabelDevilFruitStore={}TabelDevilFruitOpen={}
	for _rpn,_rpo in pairs(replicated.Remotes.CommF_:InvokeServer(("getInventoryFruits")))do
		 
		for _rpp,_rpq in pairs(_rpo)do
			 
			if _rpp==("Name")then
				 table.insert(TabelDevilFruitStore,_rpq)
			end 
		end 
	end 
	local _rpr=game.ReplicatedStorage:WaitForChild(("Remotes")).CommF_:InvokeServer(("GetFruits"))
	for _rps,_rpt in pairs(_rpr)do
		 
		if _rpt.Price>=(1034881-34881)then
			 table.insert(TabelDevilFruitOpen,_rpt.Name)
		end 
	end 
	for _rpu,_rpv in pairs(TabelDevilFruitOpen)do
		 
		for _rpw,_rpx in pairs(TabelDevilFruitStore)do
			 
			if _rpv==_rpx then
				 
				if replicated.Remotes.CommF_:InvokeServer(("GetUnlockables")).FlamingoAccess==nil then
					 
					if plr.Backpack:FindFirstChild(_rpx)then
						 replicated.Remotes.CommF_:InvokeServer(("F_"),("TalkTrevor"),("1"))replicated.Remotes.CommF_:InvokeServer(("F_"),("TalkTrevor"),("2"))replicated.Remotes.CommF_:InvokeServer(("F_"),("TalkTrevor"),("3"))
					else replicated.Remotes.CommF_:InvokeServer(("F_"),("LoadFruit"),_rpx)
				end 
			end 
		end 
	end 
end replicated.Remotes.CommF_:InvokeServer(("F_"),("TalkTrevor"),("1"))replicated.Remotes.CommF_:InvokeServer(("F_"),("TalkTrevor"),("2"))replicated.Remotes.CommF_:InvokeServer(("F_"),("TalkTrevor"),("3"))
end 
elseif replicated.Remotes.CommF_:InvokeServer(("BartiloQuestProgress"),("Bartilo"))==((0*65)-0)then
	 
	if string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("Swan Pirates"))and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("50"))and plr.PlayerGui.Main.Quest.Visible==true then
		 
		local _rpy=GetConnectionEnemies(("Swan Pirate"))
		if _rpy then
			 pcall(
			function()
				while true do
					 wait()_r1o.Kill(_rpy,_G.AutoZou)
					if _rpy.Parent then
						 
						if _rpy.Humanoid.Health<=(0xFCCE-0xFCCE)or _G.AutoZou==false or plr.PlayerGui.Main.Quest.Visible==false then
							 break 
						end 
					else break 
				end 
			end 
		end)
	else _tp(CFrame.new(1057.92761,137.614319,1242.08069))
end 
else _tp(CFrame.new(-456.28952,73.0200958,299.895966))
end 
elseif replicated.Remotes.CommF_:InvokeServer(("BartiloQuestProgress"),("Bartilo"))==(0x1396-0x1395)then
	 
	local _rpz=GetConnectionEnemies(("Jeremy"))
	if _rpz then
		 
		while true do
			 wait()_r1o.Kill(_rpz,_G.AutoZou)
			if _rpz.Parent then
				 
				if _rpz.Humanoid.Health<=(0xA747-0xA747)or _G.AutoZou==false then
					 break 
				end 
			else break 
		end 
	end 
else _tp(CFrame.new(2099.88159,448.931,648.997375))
end 
elseif replicated.Remotes.CommF_:InvokeServer(("BartiloQuestProgress"),("Bartilo"))==(46343-46341)then
	 
	while true do
		 wait()_tp(CFrame.new(-((1836*91)-165240),(0x3FDE-0x3FD3),(46191-44477)))
		if _G.AutoZou then
			 
			if Root.Position==CFrame.new(-((1836*87)-157896),((11*51)-550),(0xC5EE-0xBF3C)).Position then
				 break 
			end 
		else break 
	end 
end 
if Root.CFrame==CFrame.new(-(3061-1225),((11*34)-363),(0x103E3-0xFD31))then
	 notween(CFrame.new(-(0xA3F0-0x9CC4),((11*12)-121),(0xBA0F-0xB35D)))
end notween(CFrame.new(-1850.49329,13.1789551,1750.89685))wait(0.1)notween(CFrame.new(-1858.87305,19.3777466,1712.01807))wait(0.1)notween(CFrame.new(-1803.94324,16.5789185,1750.89685))wait(0.1)notween(CFrame.new(-1858.55835,16.8604317,1724.79541))wait(0.1)notween(CFrame.new(-1869.54224,15.987854,1681.00659))wait(0.1)notween(CFrame.new(-1800.0979,16.4978027,1684.52368))wait(0.1)notween(CFrame.new(-1819.26343,14.795166,1717.90625))wait(0.1)notween(CFrame.new(-1813.51843,14.8604736,1724.79541))
end 
end 
end)
end 
end)tushitaYamaSection=_r4.Quests:CreateSection({Name=("Tushita + Yama")})Q=tushitaYamaSection:AddToggle({Name=("Auto Tushita Sword"),Default=false,Callback=
function(_rq0)_G.Auto_Tushita=_rq0 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.Auto_Tushita then
					 
					if workspace.Map.Turtle:FindFirstChild(("TushitaGate"))then
						 
						if GetBP(("Holy Torch"))then
							 EquipWeapon(("Holy Torch"))task.wait((0x456D-0x456C))
							while true do
								 task.wait()_tp(CFrame.new(-(0x6C54-0x4254),(36327-35910),-(0x5952-0x34BC)))
								if _G.Auto_Tushita then
									 
									if(CFrame.new(-(0x6A87-0x4087),(19480-19063),-(22685-13319)).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(0xF10F-0xF105)then
										 break 
									end 
								else break 
							end 
						end wait(0.7)
						while true do
							 task.wait()_tp(CFrame.new(-(0x7098-0x4300),(0x65C-0x50E),-(0x5171-0x2C6F)))
							if _G.Auto_Tushita then
								 
								if(CFrame.new(-(0x111AE-0xE416),(34135-33801),-((9474*75)-701076)).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(0xFC78-0xFC6E)then
									 break 
								end 
							else break 
						end 
					end wait(0.7)
					while true do
						 task.wait()_tp(CFrame.new(-((12132*36)-424620),((521*73)-37512),-(0xC3C5-0x9A26)))
						if _G.Auto_Tushita then
							 
							if(CFrame.new(-(20322-8190),(0xD5A4-0xD39B),-(0xEAB2-0xC113)).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(17736-17726)then
								 break 
							end 
						else break 
					end 
				end wait(0.7)
				while true do
					 task.wait()_tp(CFrame.new(-(30733-17397),(0x3AC0-0x38DA),-((6985*88)-607695)))
					if _G.Auto_Tushita then
						 
						if(CFrame.new(-(20781-7445),(59931-59445),-(54044-47059)).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(0xCFA5-0xCF9B)then
							 break 
						end 
					else break 
				end 
			end wait(0.7)
			while true do
				 task.wait()_tp(CFrame.new(-(0xFC03-0xC752),((332*66)-21580),-(0x11A3F-0xFB4A)))
				if _G.Auto_Tushita then
					 
					if(CFrame.new(-(0x3620-0x16F),(47688-47356),-(0xDC10-0xBD1B)).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(43168-43158)then
						 break 
					end 
				else break 
			end 
		end 
	else _tp(CFrame.new(5148.03613,162.352493,910.548218))wait(0.7)
end 
else 
local _rq1=GetConnectionEnemies(("Longma"))
if _rq1 then
	 
	while true do
		 task.wait()_r1o.Kill(_rq1,_G.Auto_Tushita)
		if _rq1.Humanoid.Health<=(0x2A89-0x2A89)then
			 break 
		elseif not _G.Auto_Tushita or not _rq1.Parent then
			 break 
		end 
	end 
elseif replicated:FindFirstChild(("Longma"))then
	 _tp(replicated:FindFirstChild(("Longma")).HumanoidRootPart.CFrame*CFrame.new(((0*71)-0),_G.__GetFarmY(((40*18)-680)),(0xB9AB-0xB9AB)))
end 
end 
end 
end)
end 
end)
end do
	 Q=tushitaYamaSection:AddToggle({Name=("Auto Yama Sword"),Default=false,Callback=
	function(_rq2)_G.Auto_Yama=_rq2 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.Auto_Yama then
					 
					if replicated.Remotes.CommF_:InvokeServer(("EliteHunter"),("Progress"))<(38295-38265)then
						 _G.FarmEliteHunt=true 
					elseif replicated.Remotes.CommF_:InvokeServer(("EliteHunter"),("Progress"))>(0x445F-0x4441)then
						 _G.FarmEliteHunt=false 
						if(workspace.Map.Waterfall.SealedKatana.Handle.Position-plr.Character.HumanoidRootPart.Position).Magnitude>=((20*17)-320)then
							 _tp(workspace.Map.Waterfall.SealedKatana.Handle.CFrame)
							local _rq3=GetConnectionEnemies(("Ghost"))
							if _rq3 then
								 
								while true do
									 wait()_r1o.Kill(_rq3,_G.Auto_Yama)
									if _rq3.Humanoid.Health<=(0x1A41-0x1A41)then
										 break 
									elseif not _rq3.Parent or not _G.Auto_Yama then
										 break 
									end 
								end fireclickdetector(workspace.Map.Waterfall.SealedKatana.Handle.ClickDetector)
							end 
						end 
					end 
				end 
			end)
		end 
	end)
end skullGuitarsMiscSection=_r4.Quests:CreateSection({Name=("Skull Guitars / Misc")})do
	 
	local _rq4=skullGuitarsMiscSection:AddLabel(("\194\143"))_rc(
	function()
		while wait(0.2)do
			 pcall(
			function()
				if Quest1==true then
					 _rq4:Set(("Quest Number : Quest1"))
				elseif Quest2==true then
					 _rq4:Set(("Quest Number : Quest2"))
				elseif Quest3==true then
					 _rq4:Set(("Quest Number : Quest3"))
				elseif Quest4==true then
					 _rq4:Set(("Quest Number : Quest4"))
				elseif GetWP(("Skull Guitar"))then
					 _rq4:Set(("Quest Number : Collect!!"))
				else _rq4:Set(("Quest Number : No Quest!!"))
			end 
		end)
	end 
end)
end do
	 skullGuitarsMiscSection:AddToggle({Name=("Auto Skull Guitar"),Default=false,Callback=
	function(_rq5)_G.Auto_Soul_Guitar=_rq5 
	end})
end do
	 _rc(
	function()
		while wait()do
			 
			if _G.Auto_Soul_Guitar then
				 pcall(
				function()
					local _rq6=GetConnectionEnemies(("Living Zombie"))
					if _rq6 then
						 _rq6.HumanoidRootPart.CFrame=CFrame.new(-10138.3974609375,138.6524658203125,5902.89208984375)_rq6.Head.CanCollide=false _rq6.Humanoid.Sit=false _rq6.HumanoidRootPart.CanCollide=false _rq6.Humanoid.JumpPower=(0x4ED3-0x4ED3)_rq6.Humanoid.WalkSpeed=(0xDA65-0xDA65)
						if _rq6.Humanoid:FindFirstChild(("Animator"))then
							 _rq6.Humanoid:FindFirstChild(("Animator")):Destroy()
						end 
					end 
				end)
			end 
		end 
	end)
end do
	 getT=
	function(_rq7)
		local _rq8 
		if _rq7==((1*68)-67)then
			 _rq8=workspace.Map[("Haunted Castle")].Tablet.Segment1.Line.Rotation 
		elseif _rq7==(0xB0FF-0xB0FC)then
			 _rq8=workspace.Map[("Haunted Castle")].Tablet.Segment3.Line.Rotation 
		elseif _rq7==((4*37)-144)then
			 _rq8=workspace.Map[("Haunted Castle")].Tablet.Segment4.Line.Rotation 
		elseif _rq7==(0x7973-0x796C)then
			 _rq8=workspace.Map[("Haunted Castle")].Tablet.Segment7.Line.Rotation 
		elseif _rq7==((10*28)-270)then
			 _rq8=workspace.Map[("Haunted Castle")].Tablet.Segment10.Line.Rotation 
		end 
		if _rq8 then
			 
			return _rq8.Z 
		end 
	end 
end do
	 getRT=
	function(_rq9)
		local _rqa 
		for _rqb,_rqc in pairs(workspace.Map[("Haunted Castle")].Trophies.Quest:GetChildren())do
			 
			if _rq9==(51653-51652)and _rqc.Name==("Trophy1")and _rqc:FindFirstChild(("Handle"))then
				 _rqa=_rqc.Handle.Rotation 
			elseif _rq9==((2*84)-166)and _rqc.Name==("Trophy2")and _rqc:FindFirstChild(("Handle"))then
				 _rqa=_rqc.Handle.Rotation 
			elseif _rq9==(22519-22516)and _rqc.Name==("Trophy3")and _rqc:FindFirstChild(("Handle"))then
				 _rqa=_rqc.Handle.Rotation 
			elseif _rq9==((4*72)-284)and _rqc.Name==("Trophy4")and _rqc:FindFirstChild(("Handle"))then
				 _rqa=_rqc.Handle.Rotation 
			elseif _rq9==(46232-46227)and _rqc.Name==("Trophy5")and _rqc:FindFirstChild(("Handle"))then
				 _rqa=_rqc.Handle.Rotation 
			end 
			if _rqa then
				 
				return _rqa.Z 
			end 
		end 
	end 
end do
	 GetFirePlacard=
	function(_rqd,_rqe)
		if tostring(workspace.Map[("Haunted Castle")][("Placard").._rqd][_rqe].Indicator.BrickColor)~=("Pearl")then
			 fireclickdetector(workspace.Map[("Haunted Castle")][("Placard").._rqd][_rqe].ClickDetector)
		end 
	end 
end do
	 _rc(
	function()
		repeat task.wait()
		until _G.Auto_Soul_Guitar 
		while wait(Sec)do
			 pcall(
			function()
				if _G.Auto_Soul_Guitar and World3 then
					 replicated.Remotes.CommF_:InvokeServer(("gravestoneEvent"),(0x7982-0x7980))replicated.Remotes.CommF_:InvokeServer(("gravestoneEvent"),(57599-57597),true)
					if replicated.Remotes.CommF_:InvokeServer(("GuitarPuzzleProgress"),("Check"))==nil then
						 _tp(CFrame.new(-8655.0166015625,141.31669616699219,6160.0224609375))replicated.Remotes.CommF_:InvokeServer(("gravestoneEvent"),(38252-38250))replicated.Remotes.CommF_:InvokeServer(("gravestoneEvent"),(0xD686-0xD684),true)
					elseif replicated.Remotes.CommF_:InvokeServer(("GuitarPuzzleProgress"),("Check")).Swamp==false then
						 Quest1=true Quest2=false Quest3=false Quest4=false 
						local _rqf=GetConnectionEnemies(("Living Zombie"))
						if _rqf then
							 
							while true do
								 task.wait()_r1o.Kill(_rqf,_G.Auto_Soul_Guitar)
								if _G.Auto_Soul_Guitar then
									 
									if _rqf.Humanoid.Health<=((0*90)-0)or not _rqf.Parent or workspace.Map[("Haunted Castle")].SwampWater.Color~=Color3.fromRGB(((117*21)-2340),(13732-13732),(37463-37463))then
										 break 
									end 
								else break 
							end 
						end 
					else _tp(CFrame.new(-10170.7275390625,138.6524658203125,5934.26513671875))
				end 
			elseif replicated.Remotes.CommF_:InvokeServer(("GuitarPuzzleProgress"),("Check")).Gravestones==false then
				 Quest1=false Quest2=true Quest3=false Quest4=false GetFirePlacard(("7"),("Left"))GetFirePlacard(("6"),("Left"))GetFirePlacard(("5"),("Left"))GetFirePlacard(("4"),("Right"))GetFirePlacard(("3"),("Left"))GetFirePlacard(("2"),("Right"))GetFirePlacard(("1"),("Right"))
			elseif replicated.Remotes.CommF_:InvokeServer(("GuitarPuzzleProgress"),("Check")).Ghost==false then
				 replicated.Remotes.CommF_:InvokeServer(("GuitarPuzzleProgress"),("Ghost"))replicated.Remotes.CommF_:InvokeServer(("GuitarPuzzleProgress"),("Ghost"),true)
			elseif replicated.Remotes.CommF_:InvokeServer(("GuitarPuzzleProgress"),("Check")).Trophies==false then
				 Quest1=false Quest2=false Quest3=true Quest4=false _tp(CFrame.new(-9532.8232421875,6.4716677665710449,6078.068359375))
				local _rqg,_rqh 
				repeat wait()_rqh=getRT((0x7B31-0x7B30))_rqg=getT((0xDB6E-0xDB6D))
					if _rqh and _rqg then
						 fireclickdetector(workspace.Map[("Haunted Castle")].Tablet.Segment1:FindFirstChild(("ClickDetector")))
					end 
				until _rqh==_rqg 
				local _rqi,_rqj 
				repeat wait()_rqj=getRT((0xE21B-0xE219))_rqi=getT(((3*34)-99))
					if _rqj and _rqi then
						 fireclickdetector(workspace.Map[("Haunted Castle")].Tablet.Segment3:FindFirstChild(("ClickDetector")))
					end 
				until _rqj==_rqi 
				local _rqk,_rql 
				repeat wait()_rql=getRT((0x6C7F-0x6C7C))_rqk=getT((0xB89B-0xB897))
					if _rql and _rqk then
						 fireclickdetector(workspace.Map[("Haunted Castle")].Tablet.Segment4:FindFirstChild(("ClickDetector")))
					end 
				until _rql==_rqk 
				local _rqm,_rqn 
				repeat wait()_rqn=getRT((48878-48874))_rqm=getT(((7*40)-273))
					if _rqn and _rqm then
						 fireclickdetector(workspace.Map[("Haunted Castle")].Tablet.Segment7:FindFirstChild(("ClickDetector")))
					end 
				until _rqn==_rqm 
				local _rqo,_rqp 
				repeat wait()_rqp=getRT(((5*44)-215))_rqo=getT((55502-55492))
					if _rqp and _rqo then
						 fireclickdetector(workspace.Map[("Haunted Castle")].Tablet.Segment10:FindFirstChild(("ClickDetector")))
					end 
				until _rqp==_rqo 
				while true do
					 wait()fireclickdetector(workspace.Map[("Haunted Castle")].Tablet.Segment2:FindFirstChild(("ClickDetector")))fireclickdetector(workspace.Map[("Haunted Castle")].Tablet.Segment5:FindFirstChild(("ClickDetector")))fireclickdetector(workspace.Map[("Haunted Castle")].Tablet.Segment6:FindFirstChild(("ClickDetector")))fireclickdetector(workspace.Map[("Haunted Castle")].Tablet.Segment8:FindFirstChild(("ClickDetector")))fireclickdetector(workspace.Map[("Haunted Castle")].Tablet.Segment9:FindFirstChild(("ClickDetector")))
					if workspace.Map[("Haunted Castle")].Tablet.Segment2.Line.Rotation.Z==(0x5B72-0x5B72)then
						 break 
					elseif workspace.Map[("Haunted Castle")].Tablet.Segment5.Line.Rotation.Z==(0xDF6B-0xDF6B)or workspace.Map[("Haunted Castle")].Tablet.Segment6.Line.Rotation.Z==(0x560D-0x560D)or workspace.Map[("Haunted Castle")].Tablet.Segment8.Line.Rotation.Z==(0x6A3C-0x6A3C)or workspace.Map[("Haunted Castle")].Tablet.Segment9.Line.Rotation.Z==(0xE53E-0xE53E)then
						 break 
					end 
				end 
			elseif replicated.Remotes.CommF_:InvokeServer(("GuitarPuzzleProgress"),("Check")).Pipes==false then
				 Quest1=false Quest2=false Quest3=false Quest4=true _tp(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part3.CFrame)fireclickdetector(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part3.ClickDetector)_tp(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part4.CFrame)fireclickdetector(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part4.ClickDetector)fireclickdetector(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part4.ClickDetector)fireclickdetector(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part4.ClickDetector)_tp(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part6.CFrame)fireclickdetector(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part6.ClickDetector)fireclickdetector(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part6.ClickDetector)_tp(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part8.CFrame)fireclickdetector(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part8.ClickDetector)_tp(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part10.CFrame)fireclickdetector(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part10.ClickDetector)fireclickdetector(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part10.ClickDetector)fireclickdetector(workspace.Map[("Haunted Castle")][("Lab Puzzle")].ColorFloor.Model.Part10.ClickDetector)
			end 
		end 
	end)
end 
end)
end do
	 skullGuitarsMiscSection:AddToggle({Name=("Auto Farm Material Skull Guitar"),Default=false,Callback=
	function(_rqq)_G.AutoMatSoul=_rqq 
	end})
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.AutoMatSoul and GetWP(("Skull Guitar"))==false then
				 
				if GetM(("Bones"))>=(0xC256-0xC062)and GetM(("Ectoplasm"))>=((250*96)-23750)and GetM(("Dark Fragment"))>=(29300-29299)then
					 replicated.Remotes.CommF_:InvokeServer(("soulGuitarBuy"),true)
				elseif not(GetM(("Ectoplasm"))<=((250*86)-21250))then
					 
					if GetM(("Dark Fragment"))<(0xD354-0xD353)then
						 
						if _G.AutoMatSoul and World2 then
							 
							local _rqr=GetConnectionEnemies(("Darkbeard"))
							if _rqr then
								 
								while true do
									 task.wait()_r1o.Kill(_rqr,_G.AutoMatSoul)
									if _G.AutoMatSoul then
										 break 
									elseif _rqr.Humanoid.Health<=(14796-14796)then
										 break 
									end 
								end 
							else _tp(CFrame.new(3798.4575195313,13.826690673828,-3399.806640625))
						end 
					else replicated.Remotes.CommF_:InvokeServer(("TravelDressrosa"))
				end 
				if not GetConnectionEnemies(("Darkbeard"))then
					 Hop()
				end 
			elseif GetM(("Bones"))<=(0xB3A7-0xB1B3)then
				 
				if _G.AutoMatSoul and World3 then
					 
					local _rqs=GetConnectionEnemies({("Reborn Skeleton"),("Living Zombie"),("Demonic Soul"),("Posessed Mummy")})
					if _rqs then
						 
						while true do
							 task.wait()_r1o.Kill(_rqs,_G.AutoMatSoul)
							if _G.AutoMatSoul then
								 
								if _rqs.Humanoid.Health<=(32747-32747)or not _rqs.Parent or _rqs.Humanoid.Health<=(0x8DFD-0x8DFD)then
									 break 
								end 
							else break 
						end 
					end 
				else _tp(CFrame.new(-9504.8564453125,172.14292907714844,6057.259765625))
			end 
		else replicated.Remotes.CommF_:InvokeServer(("TravelZou"))
	end 
end 
elseif _G.AutoMatSoul and World2 then
	 
	local _rqt=GetConnectionEnemies({("Ship Deckhand"),("Ship Engineer"),("Ship Steward"),("Ship Officer"),("Arctic Warrior")})
	if _rqt then
		 
		while true do
			 task.wait()_r1o.Kill(_rqt,_G.AutoMatSoul)
			if _G.AutoMatSoul then
				 
				if not _rqt.Parent or _rqt.Humanoid.Health<=(6167-6167)then
					 break 
				end 
			else break 
		end 
	end 
else replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(923.21252441406,126.9760055542,32852.83203125))
end 
else replicated.Remotes.CommF_:InvokeServer(("TravelDressrosa"))
end 
end 
end)
end 
end)cursedDualKatanaSection=_r4.Quests:CreateSection({Name=("Cursed Dual Katana")})do
	 
	local _rqu=cursedDualKatanaSection:AddLabel(("Quest Numbers :"))_rc(
	function()
		while wait(0.2)do
			 
			if QuestYama_1==true then
				 _rqu:Set(("Quest Numbers : yama quest 1"))
			elseif QuestYama_2==true then
				 _rqu:Set(("Quest Numbers : yama quest 2"))
			elseif QuestYama_3==true then
				 _rqu:Set(("Quest Numbers : yama quest 3"))
			elseif QuestTushita_1==true then
				 _rqu:Set(("Quest Numbers : tushita quest 1"))
			elseif QuestTushita_2==true then
				 _rqu:Set(("Quest Numbers : tushita quest 2"))
			elseif GetWP(("Cursed Dual Katana"))then
				 _rqu:Set(("Quest Numbers : CDK done!!"))
			end 
		end 
	end)
end do
	 Q=cursedDualKatanaSection:AddToggle({Name=("Auto Get CDK [ Last Quest ]"),Default=false,Callback=
	function(_rqv)_G.CDK=_rqv 
	end})
end do
	 _rc(
	function()
		if wait(Sec)then
			 
			repeat pcall(
				function()
					if _G.CDK then
						 replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress"),("Good"))replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress"),("Evil"))replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("StartTrial"),("Boss"))
						local _rqw=GetConnectionEnemies(("Cursed Skeleton Boss"))
						if _rqw then
							 
							repeat wait()
								if plr.Character:FindFirstChild(("Yama"))then
									 EquipWeapon(("Yama"))
								else 
								if plr.Backpack:FindFirstChild(("Yama"))then
									 EquipWeapon(("Yama"))_tp(_rqw.HumanoidRootPart.CFrame*CFrame.new((0x9735-0x9735),_G.__GetFarmY((59983-59963)),(0x4CB2-0x4CB2)))
									if not _G.CDK or not _rqw.Parent or _rqw.Humanoid.Health<=(19974-19974)then
										 break 
									end 
								end 
								if plr.Character:FindFirstChild(("Tushita"))then
									 EquipWeapon(("Tushita"))
								elseif plr.Backpack:FindFirstChild(("Tushita"))then
									 EquipWeapon(("Tushita"))_tp(_rqw.HumanoidRootPart.CFrame*CFrame.new((5047-5047),_G.__GetFarmY(((20*93)-1840)),(0x5C4-0x5C4)))
									if not _G.CDK or not _rqw.Parent or _rqw.Humanoid.Health<=(31957-31957)then
										 break 
									end 
								end 
							end _tp(_rqw.HumanoidRootPart.CFrame*CFrame.new((31764-31764),_G.__GetFarmY((0x1009-0xFF5)),((0*68)-0)))
						until not _G.CDK or not _rqw.Parent or _rqw.Humanoid.Health<=(14067-14067)
					else _tp(CFrame.new(-12318.193359375,601.95184326171875,-6538.662109375))wait(0.5)_tp(workspace.Map.Turtle.Cursed.BossDoor.CFrame)
				end 
			end 
		end)
	until not wait(Sec)
end 
end)
end Q=cursedDualKatanaSection:AddToggle({Name=("Auto Yama CDK"),Default=false,Callback=
function(_rqx)_G.CDK_YM=_rqx 
end})do
	 _rc(
	function()
		while wait()do
			 pcall(
			function()
				if _G.CDK_YM then
					 
					if tostring(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("OpenDoor")))~=("opened")then
						 replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("OpenDoor"))replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("OpenDoor"),true)
					elseif replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Finished==nil then
						 replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("StartTrial"),("Evil"))replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("StartTrial"),("Evil"))
					elseif replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Finished==false then
						 
						if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)==-(0x7761-0x775E)then
							 QuestYama_1=true QuestYama_2=false QuestYama_3=false 
							repeat task.wait()
								if workspace.Enemies:FindFirstChild(("Forest Pirate"))then
									 
									if GetConnectionEnemies(("Forest Pirate"))then
										 _tp(workspace.Enemies:FindFirstChild(("Forest Pirate")).HumanoidRootPart.CFrame)
									end 
								else _tp(CFrame.new(-13223.521484375,428.19381713867188,-7766.06787109375))
							end 
						until not(tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)~=((1*23)-22)and _G.CDK_YM)
					elseif tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)==-((4*4)-12)then
						 QuestYama_1=false QuestYama_2=true QuestYama_3=false 
						for _rqy,_rqz in pairs(game:GetService(("Players")).LocalPlayer.QuestHaze:GetChildren())do
							 
							for _rr0,_rr1 in pairs(_r1i)do
								 
								if string.find(_rr0,_rqz.Name)and _rqz.Value>(0x135F-0x135F)then
									 
									if(_rr1.Position-Root.Position).Magnitude<=(0x22B2-0x1ECA)then
										 
										if workspace.Enemies:FindFirstChild(_rr0)then
											 
											for _rr2,_rr3 in pairs(workspace.Enemies:GetChildren())do
												 
												if _rr3:FindFirstChild(("HumanoidRootPart"))and _rr3:FindFirstChild(("Humanoid"))and _rr3:FindFirstChild(("Humanoid")).Health>(29950-29950)and _rr3:FindFirstChild(("HazeESP"))then
													 
													while true do
														 wait()_r1o.Kill(_rr3,_G.CDK_YM)
														if _G.CDK_YM then
															 
															if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)==(0x3125-0x3123)or not _rr3:FindFirstChild(("HazeESP"))or _rr3.Humanoid.Health<=(45681-45681)then
																 break 
															end 
														else break 
													end 
												end 
											end 
										end continue 
									end 
								end _tp(_rr1)
							end 
						end 
					end 
				elseif tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)==-((5*52)-255)then
					 QuestYama_1=false QuestYama_2=false QuestYama_3=true 
					if workspace.Map:FindFirstChild(("HellDimension"))and(Root.Position-workspace.Map.HellDimension.Spawn.Position).Magnitude<=(38554-37554)then
						 
						for _rr4 in pairs(workspace.Map.HellDimension.Exit:GetChildren())do
							 
							if tonumber(_rr4)==((2*15)-28)then
								 
								while true do
									 task.wait()Root.CFrame=workspace.Map.HellDimension.Exit.CFrame 
									if _G.CDK_YM then
										 
										if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)==(0x204D-0x204A)then
											 break 
										end 
									else break 
								end 
							end 
						end 
					end EquipWeapon(_G.SelectWeapon)
					if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)~=(14137-14134)then
						 
						while true do
							 task.wait()
							repeat task.wait()_tp(workspace.Map.HellDimension.Torch1.Particles.CFrame)
								for _rr5,_rr6 in pairs(workspace.Map.HellDimension:GetDescendants())do
									 
									if _rr6:IsA(("ProximityPrompt"))then
										 fireproximityprompt(_rr6)
									end 
								end 
							until(workspace.Map.HellDimension.Torch1.Particles.Position-Root.Position).Magnitude<(0x976-0x971)wait((0x14A3-0x14A1))_G.T1Yama=true 
							if _G.CDK_YM and not _G.T1Yama then
								 
								if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)~=((3*26)-75)then
									 continue 
								end 
							end break 
						end 
						while true do
							 task.wait()
							repeat task.wait()_tp(workspace.Map.HellDimension.Torch2.Particles.CFrame)
								for _rr7,_rr8 in pairs(workspace.Map.HellDimension:GetDescendants())do
									 
									if _rr8:IsA(("ProximityPrompt"))then
										 fireproximityprompt(_rr8)
									end 
								end 
							until(workspace.Map.HellDimension.Torch2.Particles.Position-Root.Position).Magnitude<(3422-3417)wait((0xE7A-0xE78))_G.T2Yama=true 
							if not(_G.T2Yama or _G.CDK_YM==false)then
								 
								if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)~=(0xC615-0xC612)then
									 continue 
								end 
							end break 
						end 
						while true do
							 wait()
							repeat task.wait()_tp(workspace.Map.HellDimension.Torch3.Particles.CFrame)
								for _rr9,_rra in pairs(workspace.Map.HellDimension:GetDescendants())do
									 
									if _rra:IsA(("ProximityPrompt"))then
										 fireproximityprompt(_rra)
									end 
								end 
							until(workspace.Map.HellDimension.Torch3.Particles.Position-Root.Position).Magnitude<(15829-15824)wait((31903-31901))_G.T3Yama=true 
							if not(_G.T3Yama or _G.CDK_YM==false)then
								 
								if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)~=(4052-4049)then
									 continue 
								end 
							end break 
						end 
					end 
					for _rrb,_rrc in pairs(workspace.Enemies:GetChildren())do
						 
						if(_rrc:FindFirstChild(("HumanoidRootPart")).Position-workspace.Map.HellDimension.Spawn.Position).Magnitude<=((300*19)-5400)then
							 
							if _rrc:FindFirstChild(("HumanoidRootPart"))and _rrc:FindFirstChild(("Humanoid"))and _rrc:FindFirstChild(("Humanoid")).Health>(16551-16551)then
								 
								while true do
									 task.wait()_r1o.Kill(_rrc,_G.CDK_YM)
									if _G.CDK_YM and not(_rrc.Humanoid.Health<=(24861-24861))and _rrc.Parent then
										 
										if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)==(45268-45265)then
											 break 
										end 
									else break 
								end 
							end 
						end 
					end 
				end 
			end 
		end 
	end 
end 
end)
end 
end)
end do
	 _rc(
	function()
		while wait()do
			 pcall(
			function()
				if _G.CDK_YM then
					 
					if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)==-(0x3C9A-0x3C95)then
						 
						if not workspace.Map:FindFirstChild(("HellDimension"))or(Root.Position-workspace.Map.HellDimension.Spawn.Position).Magnitude>(0xDCF9-0xD911)then
							 
							local _rrd=GetConnectionEnemies(("Soul Reaper"))
							if _rrd then
								 
								while true do
									 task.wait()_tp(_rrd.HumanoidRootPart.CFrame)
									if not(_rrd.Humanoid.Health<=(6633-6633))and _G.CDK_YM and _rrd.Parent then
										 
										if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Evil)~=((3*56)-165)then
											 
											if not workspace.Map:FindFirstChild(("HellDimension"))or not((Root.Position-workspace.Map.HellDimension.Spawn.Position).Magnitude<=(47808-46808))then
												 continue 
											end 
										end break 
									end break 
								end 
							elseif plr.Backpack:FindFirstChild(("Hallow Essence"))then
								 
								repeat _tp(CFrame.new(-8932.322265625,146.83154296875,6062.55078125))task.wait()
								until(CFrame.new(-8932.322265625,146.83154296875,6062.55078125).Position-Root.Position).Magnitude<=(48103-48095)EquipWeapon(("Hallow Essence"))
							else 
							if plr.Character:FindFirstChild(("Hallow Essence"))then
								 
								repeat _tp(CFrame.new(-8932.322265625,146.83154296875,6062.55078125))task.wait()
								until(CFrame.new(-8932.322265625,146.83154296875,6062.55078125).Position-Root.Position).Magnitude<=(0xC221-0xC219)EquipWeapon(("Hallow Essence"))
								return 
							end 
							local _rre=not replicated:FindFirstChild(("Soul Reaper"))
							if not _rre then
								 _rre=not(replicated:FindFirstChild(("Soul Reaper")).Humanoid.Health>((0*4)-0))
							end 
							if _rre then
								 
								if not(replicated.Remotes.CommF_:InvokeServer(("Bones"),("Check"))<(26603-26553))then
									 replicated.Remotes.CommF_:InvokeServer(("Bones"),("Buy"),((1*14)-13),((1*17)-16))
									return 
								end 
								if workspace.Enemies:FindFirstChild(("Soul Reaper"))then
									 replicated.Remotes.CommF_:InvokeServer(("Bones"),("Buy"),(0x5E6C-0x5E6B),(0x96BD-0x96BC))
								else 
								if replicated:FindFirstChild(("Soul Reaper"))then
									 replicated.Remotes.CommF_:InvokeServer(("Bones"),("Buy"),(0x6B66-0x6B65),(45847-45846))
									return 
								end 
								if workspace.Map:FindFirstChild(("HellDimension"))then
									 replicated.Remotes.CommF_:InvokeServer(("Bones"),("Buy"),(51546-51545),(55845-55844))
									return 
								end 
								local _rrf=workspace.Enemies:FindFirstChild(("Reborn Skeleton"))
								if not _rrf then
									 _rrf=workspace.Enemies:FindFirstChild(("Living Zombie"))
								end 
								local _rrg=_rrf 
								if not _rrg then
									 _rrg=workspace.Enemies:FindFirstChild(("Domenic Soul"))
								end 
								local _rrh=_rrg 
								if not _rrh then
									 _rrh=not not workspace.Enemies:FindFirstChild(("Posessed Mummy"))
								end 
								if _rrh then
									 
									for _rri,_rrj in pairs(workspace.Enemies:GetChildren())do
										 
										if(_rrj.Name==("Reborn Skeleton")or _rrj.Name==("Living Zombie")or _rrj.Name==("Demonic Soul")or _rrj.Name==("Posessed Mummy"))and _rrj:FindFirstChild(("HumanoidRootPart"))and _rrj:FindFirstChild(("Humanoid"))and _rrj:FindFirstChild(("Humanoid")).Health>(36742-36742)then
											 
											while true do
												 task.wait()_r1o.Kill(_rrj,_G.CDK_YM)
												if _G.CDK_YM then
													 
													if _rrj.Humanoid.Health<=(0x9DC-0x9DC)or not _rrj.Parent then
														 break 
													end 
												else break 
											end 
										end 
									end 
								end 
							else _tp(CFrame.new(-9515.2255859375,164.0062255859375,5785.38330078125))
						end 
					end 
				else _tp(replicated:FindFirstChild(("Soul Reaper")).HumanoidRootPart.CFrame)
			end 
		end 
	end 
end 
end 
end)
end 
end)
end Q=cursedDualKatanaSection:AddToggle({Name=("Auto Tushita CDK"),Default=false,Callback=
function(_rrk)_G.CDK_TS=_rrk 
end})_rc(
function()
	while wait()do
		 pcall(
		function()
			if _G.CDK_TS then
				 
				if tostring(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("OpenDoor")))~=("opened")then
					 wait(0.7)replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("OpenDoor"))wait(0.3)replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("OpenDoor"),true)
				elseif replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Finished==nil then
					 replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("StartTrial"),("Good"))
				elseif replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Finished==false then
					 
					if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Good)==-(31251-31248)then
						 QuestTushita_1=true QuestTushita_2=false QuestTushita_3=false 
						while true do
							 wait()_tp(CFrame.new(-4602.5107421875,16.446542739868164,-2880.998046875))
							if not((CFrame.new(-4602.5107421875,16.446542739868164,-2880.998046875).Position-game:GetService(("Players")).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0xEE9B-0xEE98))and _G.CDK_TS then
								 
								if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Good)==(8967-8966)then
									 break 
								end 
							else break 
						end 
					end 
					if(CFrame.new(-4602.5107421875,16.446542739868164,-2880.998046875).Position-game:GetService(("Players")).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x3487-0x347D)then
						 wait(0.7)replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("BoatQuest"),workspace.NPCs:FindFirstChild(("Luxury Boat Dealer")),("Check"))wait(0.5)replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("BoatQuest"),workspace.NPCs:FindFirstChild(("Luxury Boat Dealer")))
					end wait((0xD3AA-0xD3A9))
					while true do
						 wait()_tp(CFrame.new(4001.185302734375,10.089399337768555,-2654.86328125))
						if not((CFrame.new(4001.185302734375,10.089399337768555,-2654.86328125).Position-game:GetService(("Players")).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(16485-16482))and _G.CDK_TS then
							 
							if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Good)==((1*11)-10)then
								 break 
							end 
						else break 
					end 
				end 
				if(CFrame.new(4001.185302734375,10.089399337768555,-2654.86328125).Position-game:GetService(("Players")).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(48977-48967)then
					 wait(0.7)replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("BoatQuest"),workspace.NPCs:FindFirstChild(("Luxury Boat Dealer")),("Check"))wait(0.5)replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("BoatQuest"),workspace.NPCs:FindFirstChild(("Luxury Boat Dealer")))
				end wait(((1*7)-6))
				while true do
					 wait()_tp(CFrame.new(-9530.763671875,7.245208740234375,-8375.5087890625))
					if not((CFrame.new(-9530.763671875,7.245208740234375,-8375.5087890625).Position-game:GetService(("Players")).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(0x975A-0x9757))and _G.CDK_TS then
						 
						if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Good)==(0x5D0E-0x5D0D)then
							 break 
						end 
					else break 
				end 
			end 
			if(CFrame.new(-9530.763671875,7.245208740234375,-8375.5087890625).Position-game:GetService(("Players")).LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(61890-61880)then
				 wait(0.7)replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("BoatQuest"),workspace.NPCs:FindFirstChild(("Luxury Boat Dealer")),("Check"))wait(0.5)replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("BoatQuest"),workspace.NPCs:FindFirstChild(("Luxury Boat Dealer")))
			end wait((0xA13-0xA12))
		elseif tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Good)==-(0xAE54-0xAE50)then
			 QuestTushita_1=false QuestTushita_2=true QuestTushita_3=false 
			while true do
				 wait()_G.AutoRaidCastle=true 
				if _G.CDK_TS then
					 
					if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Good)==(0xB973-0xB971)then
						 break 
					end 
				else break 
			end 
		end _G.AutoRaidCastle=false 
	elseif tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Good)==-(0xE782-0xE77D)then
		 QuestTushita_1=false QuestTushita_2=false QuestTushita_3=true 
		if workspace.Enemies:FindFirstChild(("Cake Queen"))then
			 
			for _rrl,_rrm in pairs(workspace.Enemies:GetChildren())do
				 
				if _rrm.Name==("Cake Queen")and _rrm:FindFirstChild(("Humanoid"))and _rrm:FindFirstChild(("HumanoidRootPart"))and _rrm.Humanoid.Health>(35135-35135)then
					 
					while true do
						 wait()_r1o.Kill(_rrm,_G.CDK_TS)
						if _G.CDK_TS and _rrm.Parent and not(_rrm.Humanoid.Health<=(63426-63426))then
							 
							if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Good)==(0xF956-0xF953)then
								 break 
							end 
						else break 
					end 
				end 
			end 
		end 
	else 
	local _rrn=not replicated:FindFirstChild(("Cake Queen"))
	if not _rrn then
		 _rrn=not(replicated:FindFirstChild(("Cake Queen")).Humanoid.Health>((0*43)-0))
	end 
	if _rrn then
		 
		if(game.Players.LocalPlayer.Character.HumanoidRootPart.Position-workspace.Map.HeavenlyDimension.Spawn.Position).Magnitude<=(24521-23521)then
			 
			for _rro in pairs(workspace.Map.HeavenlyDimension.Exit:GetChildren())do
				 Ex=_rro 
			end 
			if Ex==(0x130C-0x130A)then
				 
				while true do
					 wait()game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.Map.HeavenlyDimension.Exit.CFrame 
					if _G.CDK_TS then
						 
						if tonumber(replicated.Remotes.CommF_:InvokeServer(("CDKQuest"),("Progress")).Good)==((3*68)-201)then
							 break 
						end 
					else break 
				end 
			end 
		end 
		repeat wait()
			repeat wait()_tp(CFrame.new(-22529.6171875,5275.77392578125,3873.5712890625))
				for _rrp,_rrq in pairs(workspace.Map.HeavenlyDimension:GetDescendants())do
					 
					if _rrq:IsA(("ProximityPrompt"))then
						 fireproximityprompt(_rrq)
					end 
				end 
			until(CFrame.new(-22529.6171875,5275.77392578125,3873.5712890625).Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<((5*44)-215)wait(((2*49)-96))_G.DoneT1=true 
		until not _G.CDK_TS or _G.DoneT1 
		repeat wait()
			repeat wait()_tp(CFrame.new(-22637.291015625,5281.365234375,3749.28857421875))
				for _rrr,_rrs in pairs(workspace.Map.HeavenlyDimension:GetDescendants())do
					 
					if _rrs:IsA(("ProximityPrompt"))then
						 fireproximityprompt(_rrs)
					end 
				end 
			until(CFrame.new(-22637.291015625,5281.365234375,3749.28857421875).Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<((5*74)-365)wait(((2*14)-26))_G.DoneT2=true 
		until _G.DoneT2 or _G.CDK_TS==false 
		repeat wait()
			repeat task.wait()_tp(CFrame.new(-22791.14453125,5277.16552734375,3764.570068359375))
				for _rrt,_rru in pairs(workspace.Map.HeavenlyDimension:GetDescendants())do
					 
					if _rru:IsA(("ProximityPrompt"))then
						 fireproximityprompt(_rru)
					end 
				end 
			until(CFrame.new(-22791.14453125,5277.16552734375,3764.570068359375).Position-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<((5*90)-445)wait((55305-55303))_G.DoneT3=true 
		until _G.DoneT3 or _G.CDK_TS==false 
		for _rrv,_rrw in pairs(workspace.Enemies:GetChildren())do
			 
			if(_rrw:FindFirstChild(("HumanoidRootPart")).Position-CFrame.new(-22695.7012,5270.93652,3814.42847,0.11794927,3.32185834e-08,0.99301964,-8.73070718e-08,(39981-39980),-2.30819008e-08,-0.99301964,-8.3975138e-08,0.11794927).Position).Magnitude<=(0xC9B8-0xC88C)and _rrw:FindFirstChild(("HumanoidRootPart"))and _rrw:FindFirstChild(("Humanoid"))and _rrw:FindFirstChild(("Humanoid")).Health>(0x7F79-0x7F79)then
				 
				while true do
					 wait()_r1o.Kill(_rrw,_G.CDK_TS)
					if _G.CDK_TS then
						 
						if _rrw.Humanoid.Health<=(0x6F2D-0x6F2D)or not _rrw.Parent then
							 break 
						end 
					else break 
				end 
			end 
		end 
	end 
end 
else _tp(replicated:FindFirstChild(("Cake Queen")).HumanoidRootPart.CFrame*CFrame.new((14818-14818),_G.__GetFarmY(((30*67)-1980)),((0*90)-0)))
end 
end 
end 
end 
end 
end)
end 
end)trueTripleKatanaSwordSection=_r4.Quests:CreateSection({Name=("True Triple Katana Sword")})do
	 trueTripleKatanaSwordSection:AddButton({Name=("Buy Legendary Sword"),Callback=
	function()
		for _rrx=((1*68)-67),(0xB842-0xB83F)do
			 replicated.Remotes.CommF_:InvokeServer(("LegendarySwordDealer"),tostring(_rrx))task.wait(0.3)
		end 
	end})
end do
	 trueTripleKatanaSwordSection:AddButton({Name=("Buy True Triple Katana Sword"),Callback=
	function()replicated.Remotes.CommF_:InvokeServer(("MysteriousMan"),("2"))
	end})
end do
	 Q=trueTripleKatanaSwordSection:AddToggle({Name=("Tween to Legendary Sword Dealer"),Default=false,Callback=
	function(_rry)_G.Tp_LgS=_rry 
	end})
end _rc(
function()
	while wait(Sec)do
		 
		if _G.Tp_LgS then
			 pcall(
			function()
				for _rrz,_rs0 in pairs(replicated.NPCs:GetChildren())do
					 
					if _rs0.Name==("Legendary Sword Dealer ")then
						 _tp(_rs0.HumanoidRootPart.CFrame)
					end 
				end 
			end)
		end 
	end 
end)poleGodSection=_r4.Quests:CreateSection({Name=("Pole / God")})Q=poleGodSection:AddToggle({Name=("Auto Pole V1"),Default=false,Callback=
function(_rs1)_G.AutoPole=_rs1 
end})_rc(
function()
	while wait(Sec)do
		 
		if _G.AutoPole then
			 pcall(
			function()
				local _rs2=GetConnectionEnemies(("Thunder God"))
				if _rs2 then
					 
					while true do
						 task.wait()_r1o.Kill(_rs2,_G.AutoPole)
						if _G.AutoPole then
							 
							if not _rs2.Parent or _rs2.Humanoid.Health<=(0x6CB3-0x6CB3)then
								 break 
							end 
						else break 
					end 
				end 
			else _tp(CFrame.new(-7994.984375,5761.025390625,-2088.6479492188))
		end 
	end)
end 
end 
end)Q=poleGodSection:AddToggle({Name=("Auto Pole"),Default=false,Callback=
function(_rs3)_G.AutoPoleV2=_rs3 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.AutoPoleV2 then
					 
					if not GetBP(("Pole (1st Form)"))then
						 replicated.Remotes.CommF_:InvokeServer(("LoadItem"),("Pole (1st Form)"))
					end 
					if not GetBP(("Pole (2nd Form)"))then
						 replicated.Remotes.CommF_:InvokeServer(("LoadItem"),("Pole (2nd Form)"))
					end 
					if GetBP(("Pole (1st Form)"))and GetBP(("Pole (1st Form)")).Level.Value<=(0x765C-0x75A9)then
						 _G.Level=true 
					elseif GetBP(("Pole (1st Form)"))and GetBP(("Pole (1st Form)")).Level.Value>=((180*78)-13860)then
						 _G.Level=false 
					end 
					if not GetBP(("Rumble Fruit"))then
						 
						return 
					end 
					local _rs4=not GetBP(("Rumble Fruit")).AwakenedMoves:FindFirstChild(("Z"))
					if not _rs4 then
						 _rs4=not GetBP(("Rumble Fruit")).AwakenedMoves:FindFirstChild(("X"))
					end 
					local _rs5=_rs4 
					if not _rs5 then
						 _rs5=not GetBP(("Rumble Fruit")).AwakenedMoves:FindFirstChild(("C"))
					end 
					local _rs6=_rs5 
					if not _rs6 then
						 _rs6=not GetBP(("Rumble Fruit")).AwakenedMoves:FindFirstChild(("V"))
					end 
					local _rs7=_rs6 
					if not _rs7 then
						 _rs7=not GetBP(("Rumble Fruit")).AwakenedMoves:FindFirstChild(("F"))
					end 
					if _rs7 then
						 
						local _rs8=replicated.Remotes.CommF_:InvokeServer(("Awakener"),("Check"))==nil 
						if not _rs8 then
							 _rs8=replicated.Remotes.CommF_:InvokeServer(("Awakener"),("Check"))==(4660-4660)
						end 
						if _rs8 then
							 _G.SelectChip=("Rumble")
							local _rs9=replicated.Remotes.CommF_:InvokeServer(("RaidsNpc"),("Select"),_G.SelectChip)
							if _rs9 then
								 _rs9:Stop()
							end _G.Raiding=true _G.Auto_Awakener=true 
						end 
					else _G.SelectChip=nil _G.Raiding=false _G.Auto_Awakener=false 
					if plr.Data.Fragments.Value>=(12558-7558)then
						 replicated.Remotes.CommF_:InvokeServer(("Thunder God"),("Talk"))wait(Sec)replicated.Remotes.CommF_:InvokeServer(("Thunder God"),("Sure"))
					end 
				end 
			end 
		end)
	end 
end)
end poleGodSection:AddToggle({Name=("Auto Saw Sword"),Default=false,Callback=
function(_rsa)_G.AutoSaw=_rsa 
end})_rc(
function()
	while wait(0.2)do
		 pcall(
		function()
			if _G.AutoSaw then
				 
				local _rsb=GetConnectionEnemies(("The Saw"))
				if _rsb then
					 
					while true do
						 task.wait()_r1o.Kill(_rsb,_G.AutoSaw)
						if _G.AutoSaw==false then
							 break 
						elseif _rsb.Humanoid.Health<=(52447-52447)then
							 break 
						end 
					end 
				else _tp(CFrame.new(-784.89715576172,72.427383422852,1603.5822753906))
			end 
		end 
	end)
end 
end)do
	 Q=poleGodSection:AddToggle({Name=("Auto Saber Sword"),Default=false,Callback=
	function(_rsc)_G.AutoSaber=_rsc 
	end})
end _rc(
function()
	while wait(0.2)do
		 pcall(
		function()
			if _G.AutoSaber and plr.Data.Level.Value>=(17858-17658)then
				 
				if not plr.Backpack:FindFirstChild(("Saber"))then
					 
					if not plr.Character:FindFirstChild(("Saber"))then
						 
						if workspace.Map.Jungle.Final.Part.Transparency~=(0x10EE-0x10EE)then
							 
							local _rsd=workspace.Enemies:FindFirstChild(("Saber Expert"))
							if not _rsd then
								 _rsd=not not replicated:FindFirstChild(("Saber Expert"))
							end 
							if _rsd then
								 
								for _rse,_rsf in pairs(workspace.Enemies:GetChildren())do
									 
									if _rsf.Name==("Saber Expert")and _r1o.Alive(_rsf)then
										 
										while true do
											 task.wait()_r1o.Kill(_rsf,_G.AutoSaber)
											if _rsf.Humanoid.Health<=((0*71)-0)then
												 break 
											elseif _G.AutoSaber==false then
												 break 
											end 
										end 
										if _rsf.Humanoid.Health<=(61890-61890)then
											 replicated.Remotes.CommF_:InvokeServer(("ProQuestProgress"),("PlaceRelic"))
										end 
									end 
								end 
							else _tp(CFrame.new(-1401.85046,29.9773273,8.81916237,0.85820812,8.76083845e-08,0.513301849,-8.55007443e-08,((1*84)-83),-2.77243419e-08,-0.513301849,-2.00944328e-08,0.85820812))
						end 
					elseif workspace.Map.Jungle.QuestPlates.Door.Transparency==(0x242C-0x242C)then
						 
						if(CFrame.new(-1612.55884,36.9774132,148.719543,0.37091279,3.0717151e-09,-0.928667724,3.97099491e-08,((1*19)-18),1.91679348e-08,0.928667724,-4.39869794e-08,0.37091279).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(0xDECF-0xDE6B)then
							 _tp(plr.Character.HumanoidRootPart.CFrame)wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Jungle.QuestPlates.Plate1.Button.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Jungle.QuestPlates.Plate2.Button.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Jungle.QuestPlates.Plate3.Button.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Jungle.QuestPlates.Plate4.Button.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Jungle.QuestPlates.Plate5.Button.CFrame wait(0.5)
						else _tp(CFrame.new(-1612.55884,36.9774132,148.719543,0.37091279,3.0717151e-09,-0.928667724,3.97099491e-08,((1*72)-71),1.91679348e-08,0.928667724,-4.39869794e-08,0.37091279))
					end 
				elseif workspace.Map.Desert.Burn.Part.Transparency==(0xD256-0xD256)then
					 
					if plr.Backpack:FindFirstChild(("Torch"))then
						 EquipWeapon(("Torch"))firetouchinterest(plr.Character.Torch.Handle,workspace.Map.Desert.Burn.Fire,((0*15)-0))firetouchinterest(plr.Character.Torch.Handle,workspace.Map.Desert.Burn.Fire,((1*69)-68))_tp(CFrame.new(1114.61475,5.04679728,4350.22803,-0.648466587,-1.28799094e-09,0.761243105,-5.70652914e-10,(0xADD1-0xADD0),1.20584542e-09,-0.761243105,3.47544882e-10,-0.648466587))
					else 
					if plr.Character:FindFirstChild(("Torch"))then
						 EquipWeapon(("Torch"))firetouchinterest(plr.Character.Torch.Handle,workspace.Map.Desert.Burn.Fire,(0x5028-0x5028))firetouchinterest(plr.Character.Torch.Handle,workspace.Map.Desert.Burn.Fire,(0x3F38-0x3F37))_tp(CFrame.new(1114.61475,5.04679728,4350.22803,-0.648466587,-1.28799094e-09,0.761243105,-5.70652914e-10,(0x7219-0x7218),1.20584542e-09,-0.761243105,3.47544882e-10,-0.648466587))
						return 
					end _tp(CFrame.new(-1610.00757,11.5049858,164.001587,0.984807551,-0.167722285,-0.0449818149,0.17364943,0.951244235,0.254912198,3.42372805e-05,-0.258850515,0.965917408))
				end 
			elseif replicated.Remotes.CommF_:InvokeServer(("ProQuestProgress"),("SickMan"))~=(29706-29706)then
				 replicated.Remotes.CommF_:InvokeServer(("ProQuestProgress"),("GetCup"))wait(0.5)EquipWeapon(("Cup"))wait(0.5)replicated.Remotes.CommF_:InvokeServer(("ProQuestProgress"),("FillCup"),plr.Character.Cup)wait(Sec)replicated.Remotes.CommF_:InvokeServer(("ProQuestProgress"),("SickMan"))
			elseif replicated.Remotes.CommF_:InvokeServer(("ProQuestProgress"),("RichSon"))==nil then
				 replicated.Remotes.CommF_:InvokeServer(("ProQuestProgress"),("RichSon"))
			elseif replicated.Remotes.CommF_:InvokeServer(--[==[iLK7B1juXJnIQb5YRrvYViAtdW5OCmYO4vmPI9MojNUy04JS6ztTUaU8pfnKID9GNOYMRzOjHEpqLasc3pJJKWzgHFIXth4KthwyGqNwfetnnBzVBIf8lotWMyl6QcntABWfsSymyZkOKzEprEIrk5teC7Mcd0aKG7IEpYq9hzGrCZ1UVJkwO1nbaNgNwEfwUJZP4hl8REewmYnDxtbCAXCH9pOzDGVsATBWcgo0uFqSldS1hmLOGFVR23VI8jo6PuNzZVBVWknpRR10Y8ttiHRIwBn5eTl3qKp1qVchDYdsfTw5JQukk84nTl7qtb6fsEKQfSZm6rMYpH4PZImT0QxdZVNGTxV80zoXLCiHRNQSSbTTjUxcgzPGfOw9RCLT57BYyEq1wRsFxx08rBEYqfqDThiS7XKHWLn15RzsuWbMjFOxKRHiDafd3aCYxn4c2spFfOkLGMGamSoNZad6rJxxyVK0VrWgQSlHXbe1t2rYTgzuJdaXUUQxP8vOnpAR8lVGoUQPdc0oTSY4ud2jK3ZkUW47asYSaxk54BPaAPh8FxLQpHzuafKOdFYousxtzpxrTlEymk34k3p2TTPWeeOye5V7oABych7J9SUHSjkVHPaAAz8HOGzZ3PvtLDKaV0DQhvJl4gE3Flmn2YiS0FqH9L2SIWigGD1vXU0h6vSH17SRhe6w0bvyxerMYIidHFQHzNJyiaDEV0ckFJdSElix2MKQHKfGFD24BX137sXhFaJ5YsUZ9LFkxhSMe1QH0fSsFySoVqdbigmmqpSzRul7M29ND5OPgmYj3Xx4ZKijwvppNfCSioVC08PqTll03yhZ3OtnSqgz0WY4I4ojdJAIgTXDpNBMb3JtFcScdB7aB7P0U3BvsjMj8I0lpv2oP8djj1VolDHlpgPTUJGYqLDR2hizSd71b8eo95KwySWLBWjjUaqfmqFZg4M48qgpR6Z3oW43psRBYVimj8mExRTjeBAy1gQTPqnK2bRfBugOcgCOdbe1CNvK07BevW2OUtjRvJCrEuqSJYv87vgQN1cWCSw8W1YlukTu6zT8mzYiYzlsXLv2gx0Lur5v5YJTwc2m7L6oJP4FdWlSDqK0n8kZaRdt0XQCKn5MXnap3ZEyoCDcvpArhnuEJtD7UhNphf1INCS3ItVG46d7YLLpw4m1WoS5f5SMec024jKueoaF2h9HAfcMbqJb4LmJiKLBWmfFe0GpG9cgUyWX7RJ2h1w5lNR4TSKhbspePaOGSY5DcQN05PEyarg8jCBWMVWHIexW2mLW8L0347xxPTMgENz8bR1Ekr4YYAOiD7eUm66yNQiKWr5vt96eFTj6EIW8KXoeImLWFJ6zPhDL2MXGa23eQvAJZNZPCAbf6UYHPtRPpnICgUQiUvwYayCI6GMnPCvSCOToAXN4Ja4xmyRTCoI13rLJXVrjk8wmUnZLAy8RHieNiVZt5H5ojcggLNgLU4mmrR0DYhF6v7biV2aylTkjAc5dSaZ92gLroihKhVjLq87D5U2kvg3yl2Skt1bXZ8uao81po9uueRzoz78Nu5WEJ6r4Hz03wsrI13ehOlMaz7e9ppUGnHdf1IODjnrq34ToKPk18HtY3YqRKJCQL7xwWDt7zT6WvUfTBBDnZW96i04k1CxLBy4Q3868aeukWx1tc8a7oSzaXDY1ekQVjkmGl9QncKZlmAFDmgYZ9J0YVAttPl6g4xLWBPRF3CyJLaXhcXqcS0e1ld6nbYxTN8xs7ei5rQDS6HCYs6XJL747YYBuGRVZfzNPDtAUimr8iFzvUohTYPMG4abbtlluju6snGGO]==] ("ProQuestProgress"),("RichSon"))==(0x3E3A-0x3E3A)then
				 
				local _rsg=workspace.Enemies:FindFirstChild(("Mob Leader"))
				if not _rsg then
					 _rsg=not not replicated:FindFirstChild(("Mob Leader"))
				end 
				if _rsg then
					 _tp(CFrame.new(-2967.59521,-4.91089821,5328.70703,0.342208564,-0.0227849055,0.939347804,0.0251603816,0.999569714,0.0150796166,-0.939287126,0.0184739735,0.342634559))
					for _rsh,_rsi in pairs(workspace.Enemies:GetChildren())do
						 
						if _rsi.Name==("Mob Leader")and _r1o.Alive(_rsi)then
							 
							while true do
								 task.wait()_r1o.Kill(_rsi,_G.AutoSaber)
								if _rsi.Humanoid.Health<=(51757-51757)then
									 break 
								elseif _G.AutoSaber==false then
									 break 
								end 
							end 
						end 
					end 
				end 
			elseif replicated.Remotes.CommF_:InvokeServer(("ProQuestProgress"),("RichSon"))==(0xC63C-0xC63B)then
				 replicated.Remotes.CommF_:InvokeServer(("ProQuestProgress"),("RichSon"))EquipWeapon(("Relic"))_tp(CFrame.new(-1404.91504,29.9773273,3.80598116,0.876514494,5.66906877e-09,0.481375456,2.53851997e-08,(0xBB2F-0xBB2E),-5.79995607e-08,-0.481375456,6.30572643e-08,0.876514494))
			end 
		end 
	end 
end 
end)
end 
end)Q=poleGodSection:AddToggle({Name=("Auto Cybrog"),Default=false,Callback=
function(_rsj)_G.AutoColShad=_rsj 
end})do
	 _rc(
	function()
		while wait(0.2)do
			 
			if _G.AutoColShad then
				 pcall(
				function()
					local _rsk=GetConnectionEnemies(("Cyborg"))
					if _rsk then
						 
						while true do
							 task.wait()_r1o.Kill(_rsk,_G.AutoColShad)
							if _G.AutoColShad==false then
								 break 
							elseif not _rsk.Parent or _rsk.Humanoid.Health<=(23751-23751)then
								 break 
							end 
						end 
					else _tp(CFrame.new(6094.0249023438,73.770050048828,3825.7348632813))
				end 
			end)
		end 
	end 
end)
end do
	 Q=poleGodSection:AddToggle({Name=("Auto Usoap's Hat"),Default=false,Callback=
	function(_rsl)_G.AutoGetUsoap=_rsl 
	end})
end do
	 _rc(
	function()
		while task.wait(Sec)do
			 pcall(
			function()
				if _G.AutoGetUsoap then
					 
					for _rsm,_rsn in pairs(workspace.Characters:GetChildren())do
						 
						if _rsn.Name~=plr.Name and _rsn.Humanoid.Health>((0*76)-0)and _rsn:FindFirstChild(("HumanoidRootPart"))and _rsn.Parent and(Root.Position-_rsn.HumanoidRootPart.Position).Magnitude<=(0xEBA5-0xEABF)then
							 
							while true do
								 task.wait()EquipWeapon(_G.SelectWeapon)_tp(_rsn.HumanoidRootPart.CFrame*CFrame.new((0x4661-0x4660),(0xB2AB-0xB2AA),(4401-4399)))
								if _G.AutoGetUsoap==false then
									 break 
								elseif _rsn.Humanoid.Health<=(63062-63062)or not _rsn.Parent or not _rsn:FindFirstChild(("HumanoidRootPart"))or not _rsn:FindFirstChild(("Humanoid"))then
									 break 
								end 
							end 
						end 
					end 
				end 
			end)
		end 
	end)
end Q=poleGodSection:AddToggle({Name=("Auto Bisento"),Default=false,Callback=
function(_rso)_G.Greybeard=_rso 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.Greybeard then
				 pcall(
				function()
					if GetWP(("Bisento"))then
						 
						if GetWP(("Bisento"))then
							 replicated.Remotes.CommF_:InvokeServer(("LoadItem"),("Bisento"))
							local _rsp=GetConnectionEnemies(("Greybeard"))
							if _rsp then
								 
								while true do
									 wait()_r1o.Kill(_rsp,_G.Greybeard)
									if _G.Greybeard==false then
										 break 
									elseif not _rsp.Parent or _rsp.Humanoid.Health<=(57802-57802)then
										 break 
									end 
								end 
							else _tp(CFrame.new(-5023.38330078125,28.652032852172852,4332.3818359375))
						end 
					end 
				else replicated.Remotes.CommF_:InvokeServer(("BuyItem"),("Bisento"))
			end 
		end)
	end 
end 
end)
end Q=poleGodSection:AddToggle({Name=("Auto Warden Sword"),Default=false,Callback=
function(_rsq)_G.WardenBoss=_rsq 
end})do
	 _rc(
	function()
		while wait(0.1)do
			 
			if _G.WardenBoss then
				 pcall(
				function()
					local _rsr=GetConnectionEnemies(("Chief Warden"))
					if _rsr then
						 
						while true do
							 wait()_r1o.Kill(_rsr,_G.WardenBoss)
							if _G.WardenBoss==false then
								 break 
							elseif not _rsr.Parent or _rsr.Humanoid.Health<=(816-816)then
								 break 
							end 
						end 
					else _tp(CFrame.new(5206.92578,0.997753382,814.976746,0.342041343,-0.00062915677,0.939684749,0.00191645394,0.999998152,-2.80422337e-05,-0.939682961,0.00181045406,0.342041939))
				end 
			end)
		end 
	end 
end)
end do
	 Q=poleGodSection:AddToggle({Name=("Auto Marine Coat"),Default=false,Callback=
	function(_rss)_G.MarinesCoat=_rss 
	end})
end do
	 _rc(
	function()
		while wait(0.1)do
			 
			if _G.MarinesCoat then
				 pcall(
				function()
					local _rst=GetConnectionEnemies(("Vice Admiral"))
					if _rst then
						 
						while true do
							 wait()_r1o.Kill(_rst,_G.MarinesCoat)
							if _G.MarinesCoat==false then
								 break 
							elseif not _rst.Parent or _rst.Humanoid.Health<=(31117-31117)then
								 break 
							end 
						end 
					else _tp(CFrame.new(-5006.5454101563,88.032081604004,4353.162109375))
				end 
			end)
		end 
	end 
end)
end Q=poleGodSection:AddToggle({Name=("Auto Swan Coat"),Default=false,Callback=
function(_rsu)_G.SwanCoat=_rsu 
end})do
	 _rc(
	function()
		while wait(0.1)do
			 
			if _G.SwanCoat then
				 pcall(
				function()
					local _rsv=GetConnectionEnemies(("Swan"))
					if _rsv then
						 
						while true do
							 wait()_r1o.Kill(_rsv,_G.SwanCoat)
							if _G.SwanCoat==false then
								 break 
							elseif not _rsv.Parent or _rsv.Humanoid.Health<=(0xFE57-0xFE57)then
								 break 
							end 
						end 
					else _tp(CFrame.new(5325.09619,7.03906584,719.570679,-0.309060812,(0x6B5E-0x6B5E),0.951042235,((0*61)-0),(36873-36872),(0x9B00-0x9B00),-0.951042235,(7388-7388),-0.309060812))
				end 
			end)
		end 
	end 
end)
end rengokuSwordSection=_r4.Quests:CreateSection({Name=("Rengoku Sword")})Q=rengokuSwordSection:AddToggle({Name=("Auto Rengoku Sword"),Default=false,Callback=
function(_rsw)_G.IceBossRen=_rsw 
end})do
	 _rc(
	function()pcall(
		function()
			while wait(0.1)do
				 
				if _G.IceBossRen then
					 
					local _rsx=GetConnectionEnemies(("Awakened Ice Admiral"))
					if _rsx then
						 
						while true do
							 task.wait()_r1o.Kill(_rsx,_G.IceBossRen)
							if _G.IceBossRen==false then
								 break 
							elseif not _rsx.Parent or _rsx.Humanoid.Health<=(55385-55385)then
								 break 
							end 
						end 
					else _tp(CFrame.new(5668.9780273438,28.519989013672,-6483.3520507813))
				end 
			end 
		end 
	end)
end)
end do
	 Q=rengokuSwordSection:AddToggle({Name=("Auto Key Rengoku"),Default=false,Callback=
	function(_rsy)_G.KeysRen=_rsy 
	end})
end _rc(
function()
	while wait(0.1)do
		 pcall(
		function()
			if _G.KeysRen then
				 
				if plr.Backpack:FindFirstChild(_r1c[(0xF203-0xF200)])then
					 EquipWeapon(_r1c[((3*41)-120)])wait(0.1)_tp(CFrame.new(6571.1201171875,299.23028564453,-6967.841796875))
				else 
				if plr.Character:FindFirstChild(_r1c[(0x94E5-0x94E2)])then
					 EquipWeapon(_r1c[(56055-56052)])wait(0.1)_tp(CFrame.new(6571.1201171875,299.23028564453,-6967.841796875))
					return 
				end 
				local _rsz=GetConnectionEnemies(_r1c)
				if _rsz then
					 
					while true do
						 task.wait()_r1o.Kill(_rsz,_G.KeysRen)
						if plr.Backpack:FindFirstChild(_r1c[(0x7632-0x762F)])then
							 break 
						elseif _G.KeysRen==false or not _rsz.Parent or _rsz.Humanoid.Health<=((0*6)-0)then
							 break 
						end 
					end 
				else _tp(CFrame.new(5439.716796875,84.420944213867,-6715.1635742188))
			end 
		end 
	end 
end)
end 
end)do
	 Q=rengokuSwordSection:AddToggle({Name=("Auto Dragon Trident"),Default=false,Callback=
	function(_rt0)_G.AutoTridentW2=_rt0 
	end})
end _rc(
function()
	while wait(0.1)do
		 pcall(
		function()
			if _G.AutoTridentW2 then
				 
				local _rt1=GetConnectionEnemies(("Tide Keeper"))
				if _rt1 then
					 
					while true do
						 task.wait()_r1o.Kill(_rt1,_G.AutoTridentW2)
						if _G.AutoTridentW2==false then
							 break 
						elseif not _rt1.Parent or _rt1.Humanoid.Health<=(0x97AA-0x97AA)then
							 break 
						end 
					end 
				else _tp(CFrame.new(-3795.6423339844,105.88877105713,-11421.307617188))
			end 
		end 
	end)
end 
end)Q=rengokuSwordSection:AddToggle({Name=("Auto Long Sword"),Default=false,Callback=
function(_rt2)_G.LongsWord=_rt2 
end})_rc(
function()
	while wait(0.1)do
		 pcall(
		function()
			if _G.LongsWord then
				 
				local _rt3=GetConnectionEnemies(("Diamond"))
				if _rt3 then
					 
					while true do
						 task.wait()_r1o.Kill(_rt3,_G.LongsWord)
						if _G.LongsWord==false then
							 break 
						elseif not _rt3.Parent or _rt3.Humanoid.Health<=(0x271D-0x271D)then
							 break 
						end 
					end 
				else _tp(CFrame.new(-1576.7166748047,198.59265136719,13.724286079407))
			end 
		end 
	end)
end 
end)Q=rengokuSwordSection:AddToggle({Name=("Auto Black Spikey"),Default=false,Callback=
function(_rt4)_G.BlackSpikey=_rt4 
end})_rc(
function()
	while wait(0.1)do
		 
		if _G.BlackSpikey then
			 pcall(
			function()
				local _rt5=GetConnectionEnemies(("Jeremy"))
				if _rt5 then
					 
					while true do
						 wait()_r1o.Kill(_rt5,_G.BlackSpikey)
						if _G.BlackSpikey==false then
							 break 
						elseif not _rt5.Parent or _rt5.Humanoid.Health<=((0*13)-0)then
							 break 
						end 
					end 
				else _tp(CFrame.new(2006.9261474609,448.95666503906,853.98284912109))
			end 
		end)
	end 
end 
end)do
	 Q=rengokuSwordSection:AddToggle({Name=("Auto Dark Blade"),Default=false,Callback=
	function(_rt6)_G.DarkBladev3=_rt6 
	end})
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.DarkBladev3 and World2 then
				 
				if not GetBP(("Dark Blade"))then
					 replicated.Remotes.CommF_:InvokeServer(("LoadItem"),("Dark Blade"))
				end 
				if not(GetBP(("Fist of Darkness"))>(5888-5887))then
					 _G.AutoFarmChest=true 
				elseif not workspace.Enemies:FindFirstChild(("Darkbeard"))then
					 _tp(CFrame.new(3677.08203125,62.751937866211,-3144.8332519531))
				elseif GetConnectionEnemies(("Darkbeard"))then
					 
					if GetBP(("Fist of Darkness"))>=(0x8A59-0x8A58)then
						 
						while true do
							 wait()_tp(CFrame.new(-5719.36376953125,48.505905151367188,-782.9759521484375))
							if _G.DarkBladev3 then
								 
								if Root.Position==CFrame.new(-5719.36376953125,48.505905151367188,-782.9759521484375).Position then
									 break 
								end 
							else break 
						end 
					end fireclickdetector(workspace.Map.GraveIsland.Mountain.Rocks.Button.ClickDetector)
				end 
			end 
		end 
	end)
end 
end)Q=rengokuSwordSection:AddToggle({Name=("Auto Midnight Blade"),Default=false,Callback=
function(_rt7)_G.AutoEcBoss=_rt7 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.AutoEcBoss then
				 
				if GetM(("Ectoplasm"))>=(22717-22618)then
					 replicated.Remotes.CommF_:InvokeServer(("Ectoplasm"),("Buy"),(0xF53-0xF50))
				elseif GetM(("Ectoplasm"))<=((99*80)-7821)then
					 
					local _rt8=GetConnectionEnemies(("Cursed Captain"))
					if _rt8 then
						 
						while true do
							 wait()_r1o.Kill(_rt8,_G.AutoEcBoss)
							if _G.AutoEcBoss then
								 
								if not _rt8.Parent or _rt8.Humanoid.Health<=(11747-11747)then
									 break 
								end 
							else break 
						end 
					end 
				else replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(923.21252441406,126.9760055542,32852.83203125))wait(0.5)_tp(CFrame.new(916.928589,181.092773,(59699-26277)))
			end 
		end 
	end 
end)
end 
end)Q=rengokuSwordSection:AddToggle({Name=("Auto Darkbeard"),Default=false,Callback=
function(_rt9)_G.Auto_Def_DarkCoat=_rt9 
end})do
	 _rc(
	function()
		while wait(0.1)do
			 
			if _G.Auto_Def_DarkCoat then
				 pcall(
				function()
					local _rta=not GetBP(("Fist of Darkness"))
					if not _rta then
						 _rta=workspace.Enemies:FindFirstChild(("Darkbeard"))
					end 
					if not _rta then
						 _tp(CFrame.new(3677.08203125,62.751937866211,-3144.8332519531))
					elseif GetConnectionEnemies(("Darkbeard"))then
						 
						local _rtb=GetConnectionEnemies(("Darkbeard"))
						if _rtb then
							 
							while true do
								 wait()_r1o.Kill(_rtb,_G.Auto_Def_DarkCoat)
								if _G.Auto_Def_DarkCoat==false then
									 break 
								elseif not _rtb.Parent or _rtb.Humanoid.Helath<=(28026-28026)then
									 break 
								end 
							end 
						end 
					elseif not(GetBP(("Fist of Darkness"))or GetConnectionEnemies(("Darkbeard")))then
						 
						while true do
							 wait(0.1)_G.AutoFarmChest=true 
							if _G.Auto_Def_DarkCoat then
								 
								if GetBP(("Fist of Darkness"))or GetConnectionEnemies(("Darkbeard"))then
									 break 
								end 
							else break 
						end 
					end _G.AutoFarmChest=false 
				end 
			end)
		end 
	end 
end)
end do
	 Q=rengokuSwordSection:AddToggle({Name=("Auto Unlocked DonSwan"),Default=false,Callback=
	function(_rtc)_G.Auto_DonAcces=_rtc 
	end})
end _rc(
function()
	while wait(0.1)do
		 
		if _G.Auto_DonAcces then
			 pcall(
			function()
				if replicated.Remotes.CommF_:InvokeServer(("GetUnlockables")).FlamingoAccess==nil and plr.Data.Level.Value>=(0x1D60-0x1784)then
					 FruitPrice={}FruitStore={}
					for _rtd,_rte in pairs(replicated:WaitForChild(("Remotes")).CommF_:InvokeServer(("GetFruits")))do
						 
						if _rte.Price>=((1000000*70)-69000000)then
							 table.insert(FruitPrice,_rte.Name)
						end 
					end 
					for _rtf,_rtg in pairs(replicated.Remotes.CommF_:InvokeServer(("getInventoryFruits")))do
						 
						for _rth,_rti in pairs(_rtg)do
							 
							if _rth==("Name")then
								 table.insert(FruitStore,_rti)
							end 
						end replicated.Remotes.CommF_:InvokeServer(("Cousin"),("Buy"))
						for _rtj,_rtk in pairs(FruitPrice)do
							 
							for _rtl,_rtm in pairs(FruitStore)do
								 
								if _rtk==_rtm then
									 
									if replicated.Remotes.CommF_:InvokeServer(("GetUnlockables")).FlamingoAccess==nil then
										 _G.StoreF=false 
										if plr.Backpack:FindFirstChild(FruitStore)then
											 replicated.Remotes.CommF_:InvokeServer(("TalkTrevor"),("1"))replicated.Remotes.CommF_:InvokeServer(("TalkTrevor"),("2"))replicated.Remotes.CommF_:InvokeServer(("TalkTrevor"),("3"))
										else replicated.Remotes.CommF_:InvokeServer(("LoadFruit"),tostring(_rtk))
									end 
								end 
							end 
						end 
					end 
					if replicated.Remotes.CommF_:InvokeServer(("GetUnlockables")).FlamingoAccess~=nil then
						 _G.StoreF=true _G.Auto_DonAcces=false 
					end 
				end 
			end 
		end)
	end 
end 
end)do
	 Q=rengokuSwordSection:AddToggle({Name=("Auto Swan Glasses"),Default=false,Callback=
	function(_rtn)_G.Auto_SwanGG=_rtn 
	end})
end do
	 _rc(
	function()
		while wait(0.2)do
			 
			if _G.Auto_SwanGG then
				 pcall(
				function()
					local _rto=GetConnectionEnemies(("Don Swan"))
					if _rto then
						 
						while true do
							 wait()_r1o.Kill(_rto,_G.Auto_SwanGG)
							if _G.Auto_SwanGG==false then
								 break 
							elseif not _rto.Parent or _rto.Humanoid.Health<=(59957-59957)then
								 break 
							end 
						end 
					else _tp(CFrame.new(2286.2004394531,15.177839279175,863.8388671875))
				end 
			end)
		end 
	end 
end)
end cavenderTwinHooksBigmomSection=_r4.Quests:CreateSection({Name=("Cavender + Twin Hooks + Bigmom")})do
	 Q=cavenderTwinHooksBigmomSection:AddToggle({Name=("Auto Bigmom"),Default=false,Callback=
	function(_rtp)_G.AutoBigmom=_rtp 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.AutoBigmom then
				 pcall(
				function()
					local _rtq=GetConnectionEnemies(("Cake Queen"))
					if _rtq then
						 
						while true do
							 task.wait()_r1o.Kill(_rtq,_G.AutoBigmom)
							if _G.AutoBigmom then
								 
								if not _rtq.Parent or _rtq.Humanoid.Health<=(0x9A18-0x9A18)then
									 break 
								end 
							else break 
						end 
					end 
				else _tp(CFrame.new(-709.31329345703125,381.6005859375,-11011.396484375))
			end 
		end)
	end 
end 
end)
end do
	 Q=cavenderTwinHooksBigmomSection:AddToggle({Name=("Auto Canvendish Sword"),Default=false,Callback=
	function(_rtr)_G.Auto_Cavender=_rtr ender=v 
	end})
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Auto_Cavender then
				 
				local _rts=GetConnectionEnemies(("Beautiful Pirate"))
				if _rts then
					 
					while true do
						 wait()_r1o.Kill(_rts,_G.Auto_Cavender)
						if _G.Auto_Cavender then
							 
							if _rts.Humanoid.Health<=((0*42)-0)then
								 break 
							end 
						else break 
					end 
				end 
			else _tp(CFrame.new(5283.609375,22.56223487854,-110.78285217285))
		end 
	end 
end)
end 
end)do
	 Q=cavenderTwinHooksBigmomSection:AddToggle({Name=("Auto Twin Hooks"),Default=false,Callback=
	function(_rtt)_G.TwinHook=_rtt 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.TwinHook then
					 
					local _rtu=GetConnectionEnemies(("Captain Elephant"))
					if _rtu then
						 
						while true do
							 wait()_r1o.Kill(_rtu,_G.TwinHook)
							if _G.TwinHook then
								 
								if _rtu.Humanoid.Health<=(5589-5589)then
									 break 
								end 
							else break 
						end 
					end 
				else replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(-12471.169921875,374.94024658203,-7551.677734375))wait(0.2)_tp(CFrame.new(-13376.7578125,433.28689575195,-8071.392578125))
			end 
		end 
	end)
end 
end)
end Q=cavenderTwinHooksBigmomSection:AddToggle({Name=("Auto Serpent Bow"),Default=false,Callback=
function(_rtv)_G.AutoSerpentBow=_rtv 
end})_rc(
function()
	while wait(Sec)do
		 
		if _G.AutoSerpentBow then
			 
			local _rtw=GetConnectionEnemies(("Hydra Leader"))
			if _rtw then
				 
				while true do
					 wait()_r1o.Kill(_rtw,_G.AutoSerpentBow)
					if _G.AutoSerpentBow then
						 
						if not _rtw.Parent or _rtw.Humanoid.Health<=(0x5653-0x5653)then
							 break 
						end 
					else break 
				end 
			end 
		else _tp(CFrame.new(5821.89794921875,1019.0950927734375,-73.719230651855469))
	end 
end 
end 
end)do
	 Q=cavenderTwinHooksBigmomSection:AddToggle({Name=("Auto Lei Accessory"),Default=false,Callback=
	function(_rtx)_G.AutoKilo=_rtx 
	end})
end _rc(
function()
	while wait(0.2)do
		 
		if _G.AutoKilo then
			 pcall(
			function()
				local _rty=GetConnectionEnemies(("Kilo Admiral"))
				if _rty then
					 
					while true do
						 task.wait()_r1o.Kill(_rty,_G.AutoKilo)
						if _G.AutoKilo then
							 
							if not _rty.Parent or _rty.Humanoid.Health<=(0x176-0x176)then
								 break 
							end 
						else break 
					end 
				end 
			else _tp(CFrame.new(2764.2233886719,432.46154785156,-7144.4580078125))
		end 
	end)
end 
end 
end)busoAuraColoursSection=_r4.Quests:CreateSection({Name=("Buso/Aura Colours")})Q=busoAuraColoursSection:AddToggle({Name=("Auto Teleport Barista Cousin"),Default=false,Callback=
function(_rtz)_G.Tp_MasterA=_rtz 
end})do
	 _rc(
	function()
		while wait()do
			 
			if _G.Tp_MasterA then
				 pcall(
				function()
					for _ru0,_ru1 in pairs(replicated.NPCs:GetChildren())do
						 
						if _ru1.Name==("Barista Cousin")then
							 _tp(_ru1.HumanoidRootPart.CFrame)
						end 
					end 
				end)
			end 
		end 
	end)
end do
	 busoAuraColoursSection:AddButton({Name=("Buy Buso Colors"),Callback=
	function()replicated.Remotes.CommF_:InvokeServer(("ColorsDealer"),("2"))
	end})
end Q=busoAuraColoursSection:AddToggle({Name=("Auto Rainbow Colors"),Default=false,Callback=
function(_ru2)_G.Auto_Rainbow_Haki=_ru2 
end})_rc(
function()pcall(
	function()
		while wait(Sec)do
			 
			if _G.Auto_Rainbow_Haki then
				 
				if plr.PlayerGui.Main.Quest.Visible==false then
					 
					if _G.GetQFast then
						 
						if plr.PlayerGui.Main.Quest.Visible==false then
							 replicated.Remotes.CommF_:InvokeServer(("HornedMan"),("Bet"))
						end 
					else Rainbow1=CFrame.new(-11892.0703125,930.57672119141,-8760.1591796875)
					if plr.Character.HumanoidRootPart.CFrame~=Rainbow1 then
						 _tp(Rainbow1)
					elseif plr.Character.HumanoidRootPart.CFrame==Rainbow1 then
						 wait(((1*62)-61))replicated.Remotes.CommF_:InvokeServer(("HornedMan"),("Bet"))
					end 
				end 
			elseif plr.PlayerGui.Main.Quest.Visible==true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("Stone"))then
				 
				local _ru3=GetConnectionEnemies(("Stone"))
				if _ru3 then
					 
					while true do
						 wait()_r1o.Kill(_ru3,_G.Auto_Rainbow_Haki)
						if _G.Auto_Rainbow_Haki==false then
							 break 
						elseif _ru3.Humanoid.Health<=((0*19)-0)or not _ru3.Parent or plr.PlayerGui.Main.Quest.Visible==false then
							 break 
						end 
					end 
				else _tp(CFrame.new(-1086.11621,38.8425903,6768.71436,0.0231462717,-0.592676699,0.805107772,2.03251839e-05,0.805323839,0.592835128,-0.999732077,-0.0137055516,0.0186523199))
			end 
		elseif plr.PlayerGui.Main.Quest.Visible==true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("Hydra Leader"))then
			 
			local _ru4=GetConnectionEnemies(("Hydra Leader"))
			if _ru4 then
				 
				while true do
					 task.wait()_r1o.Kill(_ru4,_G.Auto_Rainbow_Haki)
					if _G.Auto_Rainbow_Haki==false then
						 break 
					elseif _ru4.Humanoid.Health<=((0*54)-0)or not _ru4.Parent or plr.PlayerGui.Main.Quest.Visible==false then
						 break 
					end 
				end 
			else replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(5643.45263671875,1013.0858154296875,-340.51025390625))
			local _ru5=Vector3.new(5643.45263671875,1013.0858154296875,-340.51025390625)
			local _ru6=CFrame.new(5821.89794921875,1019.0950927734375,-73.719230651855469)
			if plr.Character.HumanoidRootPart.CFrame.Position==_ru5 then
				 _tp(_ru6)
			end 
		end 
	elseif plr.PlayerGui.Main.Quest.Visible==true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("Kilo Admiral"))then
		 
		local _ru7=GetConnectionEnemies(("Kilo Admiral"))
		if _ru7 then
			 
			while true do
				 task.wait()_r1o.Kill(_ru7,_G.Auto_Rainbow_Haki)
				if _G.Auto_Rainbow_Haki==false then
					 break 
				elseif _ru7.Humanoid.Health<=(0x391F-0x391F)or not _ru7.Parent or plr.PlayerGui.Main.Quest.Visible==false then
					 break 
				end 
			end 
		else _tp(CFrame.new(2877.61743,423.558685,-7207.31006,-0.989591599,-(3752-3752),-0.143904909,-(0xE436-0xE436),1.00000012,-(47106-47106),0.143904924,(15390-15390),-0.989591479))
	end 
elseif plr.PlayerGui.Main.Quest.Visible==true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("Captain Elephant"))then
	 
	local _ru8=GetConnectionEnemies(("Captain Elephant"))
	if _ru8 then
		 
		while true do
			 task.wait()_r1o.Kill(_ru8,_G.Auto_Rainbow_Haki)
			if _G.Auto_Rainbow_Haki==false then
				 break 
			elseif _ru8.Humanoid.Health<=((0*23)-0)or not _ru8.Parent or plr.PlayerGui.Main.Quest.Visible==false then
				 break 
			end 
		end 
	else 
	local _ru9=Vector3.new(-12471.169921875,374.94024658203,-7551.677734375)
	local _rua=CFrame.new(-13376.7578125,433.28689575195,-8071.392578125)
	if plr.Character.HumanoidRootPart.CFrame.Position~=_ru9 then
		 replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(-12471.169921875,374.94024658203,-7551.677734375))
	elseif plr.Character.HumanoidRootPart.CFrame.Position==_ru9 then
		 _tp(_rua)
	end 
end 
elseif plr.PlayerGui.Main.Quest.Visible==true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("Beautiful Pirate"))then
	 
	local _rub=GetConnectionEnemies(("Captain Elephant"))
	if _rub then
		 
		while true do
			 task.wait()_r1o.Kill(_rub,_G.Auto_Rainbow_Haki)
			if _G.Auto_Rainbow_Haki==false then
				 break 
			elseif _rub.Humanoid.Health<=(0x59C3-0x59C3)or not _rub.Parent or plr.PlayerGui.Main.Quest.Visible==false then
				 break 
			end 
		end 
	else replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(5314.54638671875,22.562219619750977,-127.06755065917969))
end 
end 
end 
end 
end)
end)do
	 Q=busoAuraColoursSection:AddToggle({Name=("Accept Rainbow Quest Faster"),Default=false,Callback=
	function(_ruc)_G.GetQFast=_ruc 
	end})
end instinctObservationSection=_r4.Quests:CreateSection({Name=("Instinct / Observation")})do
	 Q=instinctObservationSection:AddToggle({Name=("Auto Farm Observation"),Default=false,Callback=
	function(_rud)_G.obsFarm=_rud 
	end})
end _rc(
function()
	while wait(0.2)do
		 pcall(
		function()
			if _G.obsFarm then
				 replicated.Remotes.CommE:FireServer(("Ken"),true)
				if plr:GetAttribute(("KenDodgesLeft"))==((0*4)-0)then
					 KenTest=false 
				elseif plr:GetAttribute(("KenDodgesLeft"))>(0xB98F-0xB98F)then
					 replicated.Remotes.CommE:FireServer(("Ken"),true)KenTest=true 
				end 
			end 
		end)
	end 
end)do
	 _rc(
	function()
		while wait(0.2)do
			 pcall(
			function()
				if _G.obsFarm then
					 
					if World1 then
						 
						if workspace.Enemies:FindFirstChild(("Galley Captain"))then
							 
							if KenTest then
								 
								while true do
									 wait()plr.Character.HumanoidRootPart.CFrame=workspace.Enemies:FindFirstChild(("Galley Captain")).HumanoidRootPart.CFrame*CFrame.new(((3*43)-126),((0*39)-0),((0*24)-0))
									if _G.obsFarm==false then
										 break 
									elseif KenTest==false then
										 break 
									end 
								end 
							else 
							while true do
								 wait()plr.Character.HumanoidRootPart.CFrame=workspace.Enemies:FindFirstChild(("Galley Captain")).HumanoidRootPart.CFrame*CFrame.new(((0*69)-0),((50*56)-2750),(0x1F56-0x1F56))
								if _G.obsFarm==false then
									 break 
								elseif KenTest then
									 break 
								end 
							end 
						end 
					else _tp(CFrame.new(5533.29785,88.1079102,4852.3916))
				end 
			elseif World2 then
				 
				if workspace.Enemies:FindFirstChild(("Lava Pirate"))then
					 
					if KenTest then
						 
						while true do
							 wait()plr.Character.HumanoidRootPart.CFrame=workspace.Enemies:FindFirstChild(("Lava Pirate")).HumanoidRootPart.CFrame*CFrame.new(((3*15)-42),((0*35)-0),(10164-10164))
							if _G.obsFarm==false then
								 break 
							elseif KenTest==false then
								 break 
							end 
						end 
					else 
					while true do
						 wait()plr.Character.HumanoidRootPart.CFrame=workspace.Enemies:FindFirstChild(("Lava Pirate")).HumanoidRootPart.CFrame*CFrame.new((0x1A05-0x1A05),(45086-45036),(0x762-0x762))
						if _G.obsFarm==false then
							 break 
						elseif KenTest then
							 break 
						end 
					end 
				end 
			else _tp(CFrame.new(-5478.39209,15.9775667,-5246.9126))
		end 
	elseif World3 then
		 
		if workspace.Enemies:FindFirstChild(("Venomous Assailant"))then
			 
			if KenTest then
				 
				while true do
					 wait()_tp(workspace.Enemies:FindFirstChild(("Venomous Assailant")).HumanoidRootPart.CFrame*CFrame.new((0x583F-0x583C),(0x2509-0x2509),(0x3175-0x3175)))
					if _G.obsFarm==false then
						 break 
					elseif KenTest==false then
						 break 
					end 
				end 
			else 
			while true do
				 wait()_tp(workspace.Enemies:FindFirstChild(("Venomous Assailant")).HumanoidRootPart.CFrame*CFrame.new((35236-35236),(63520-63470),((0*58)-0)))
				if _G.obsFarm==false then
					 break 
				elseif KenTest then
					 break 
				end 
			end 
		end 
	else _tp(CFrame.new(4530.3540039063,656.75695800781,-131.60952758789))
end 
end 
end 
end)
end 
end)
end Q=instinctObservationSection:AddToggle({Name=("Auto Observation"),Default=false,Callback=
function(_rue)_G.AutoKenVTWO=_rue 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.AutoKenVTWO then
				 pcall(
				function()
					local _ruf=CFrame.new(-12444.78515625,332.40396118164,-7673.1806640625)
					local _rug=CFrame.new(-10920.125,624.20275878906,-10266.995117188)
					local _ruh=CFrame.new(-13277.568359375,370.34185791016,-7821.1572265625)
					local _rui=CFrame.new(-13493.12890625,318.89553833008,-8373.7919921875)
					if plr.PlayerGui.Main.Quest.Visible==true and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("Defeat 50 Forest Pirates"))then
						 
						local _ruj=GetConnectionEnemies(("Forest Pirate"))
						if _ruj then
							 
							while true do
								 wait()_r1o.Kill(_ruj,_G.AutoKenVTWO)
								if _G.AutoKenVTWO then
									 
									if _ruj.Humanoid.Health<=(50647-50647)or plr.PlayerGui.Main.Quest.Visible==false then
										 break 
									end 
								else break 
							end 
						end 
					else _tp(_ruh)
				end 
			elseif plr.PlayerGui.Main.Quest.Visible==true then
				 
				local _ruk=GetConnectionEnemies(("Captain Elephant"))
				if _ruk then
					 
					while true do
						 wait()_r1o.Kill(_ruk,_G.AutoKenVTWO)
						if _G.AutoKenVTWO then
							 
							if _ruk.Humanoid.Health<=(0xC41C-0xC41C)or plr.PlayerGui.Main.Quest.Visible==false then
								 break 
							end 
						else break 
					end 
				end 
			else _tp(_rui)
		end 
	elseif plr.PlayerGui.Main.Quest.Visible==false then
		 replicated.Remotes.CommF_:InvokeServer(("CitizenQuestProgress"),("Citizen"))wait(0.1)replicated.Remotes.CommF_:InvokeServer(("StartQuest"),("CitizenQuest"),(59326-59325))
	end 
	if replicated.Remotes.CommF_:InvokeServer(("CitizenQuestProgress"),("Citizen"))==((2*15)-28)then
		 _tp(CFrame.new(-12513.51953125,340.11373901367188,-9873.048828125))
	end 
	local _rul=not plr.Backpack:FindFirstChild(("Fruit Bowl"))
	if not _rul then
		 _rul=not plr.Character:FindFirstChild(("Fruit Bowl"))
	end 
	if _rul then
		 
		if not GetBP(("Fruit Bowl"))then
			 
			if not GetBP(("Apple"))then
				 replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(-12471.169921875,374.94024658203,-7551.677734375))
				for _rum,_run in pairs(workspace:GetDescendants())do
					 
					if _run.Name==("Apple")then
						 _run.Handle.CFrame=plr.Character.HumanoidRootPart.CFrame*CFrame.new((0xB7CC-0xB7CC),((1*21)-20),(0x425C-0x4252))wait()firetouchinterest(plr.Character.HumanoidRootPart,_run.Handle,((0*14)-0))wait()
					end 
				end 
			elseif GetBP(("Banana"))then
				 
				if not GetBP(("Pineapple"))then
					 _tp(CFrame.new(-712.8272705078125,98.577049255371094,5711.9541015625))
					for _ruo,_rup in pairs(workspace:GetDescendants())do
						 
						if _rup.Name==("Pineapple")then
							 _rup.Handle.CFrame=plr.Character.HumanoidRootPart.CFrame*CFrame.new(((0*19)-0),((1*51)-50),((10*7)-60))wait()firetouchinterest(plr.Character.HumanoidRootPart,_rup.Handle,(0x3F0F-0x3F0F))wait()
						end 
					end 
				end 
			else _tp(CFrame.new(2286.0078125,73.133918762207031,-7159.80908203125))
			for _ruq,_rur in pairs(workspace:GetDescendants())do
				 
				if _rur.Name==("Banana")then
					 _rur.Handle.CFrame=plr.Character.HumanoidRootPart.CFrame*CFrame.new((50642-50642),((1*34)-33),(28068-28058))wait()firetouchinterest(plr.Character.HumanoidRootPart,_rur.Handle,(0xB445-0xB445))wait()
				end 
			end 
		end 
	end 
	local _rus=not plr.Backpack:FindFirstChild(("Banana"))
	if not _rus then
		 _rus=not plr.Backpack:FindFirstChild(("Apple"))
	end 
	local _rut=_rus 
	if not _rut then
		 _rut=not plr.Backpack:FindFirstChild(("Pineapple"))
	end 
	local _ruu 
	if not _rut then
		 
		repeat wait()_tp(_ruf)_ruu=_G.AutoKenVTWO 
			if not _ruu then
				 _ruu=plr.Character.HumanoidRootPart.CFrame==_ruf 
				if _ruu then
					 break 
				end 
			end 
		until _ruu 
	end 
	if plr:FindFirstChild(("Banana"))then
		 
		if plr:FindFirstChild(("Apple"))then
			 
			if plr:FindFirstChild(("Pineapple"))then
				 
				repeat wait()_tp(_ruf)_ruu=_G.AutoKenVTWO or plr.Character.HumanoidRootPart.CFrame==_ruf 
				until _ruu replicated.Remotes.CommF_:InvokeServer(("CitizenQuestProgress"),("Citizen"))
			end 
		end 
	end 
	local _ruv=plr.Backpack:FindFirstChild(("Fruit Bowl"))
	if not _ruv then
		 _ruv=not not plr.Character:FindFirstChild(("Fruit Bowl"))
	end 
	if _ruv then
		 
		if plr.Character.HumanoidRootPart.CFrame~=_rug then
			 _tp(_rug)
		elseif plr.Character.HumanoidRootPart.CFrame==_rug then
			 replicated.Remotes.CommF_:InvokeServer(("KenTalk2"),("Start"))wait(0.1)replicated.Remotes.CommF_:InvokeServer(("KenTalk2"),("Buy"))
		end 
	end 
end 
end)
end 
end 
end)
end Bartilo=instinctObservationSection:AddToggle({Name=("Auto Done Bartilo Quest"),Default=false,Callback=
function(_ruw)_G.Bartilo_Quest=_ruw 
end})do
	 _rc(
	function()
		while wait(0.1)do
			 pcall(
			function()
				if _G.Bartilo_Quest and Lv>=((850*8)-5950)then
					 
					local _rux=plr.PlayerGui.Main.Quest 
					if replicated.Remotes.CommF_:InvokeServer(("BartiloQuestProgress"),("Bartilo"))==(0xB0F7-0xB0F7)then
						 _G.Level=false 
						if _rux.Visible==true then
							 
							if GetConnectionEnemies(("Swan Pirate"))then
								 
								local _ruy=GetConnectionEnemies(_r1e)
								if _ruy then
									 
									repeat task.wait()
										if string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("Swan Pirate"))then
											 _r1o.Kill(_ruy,_G.Bartilo_Quest)
										else replicated.Remotes.CommF_:InvokeServer(("AbandonQuest"))
									end 
								until _G.Bartilo_Quest==false or not _ruy.Parent or _ruy.Humanoid.Health<=(2755-2755)or _rux.Visible==false or not _ruy:FindFirstChild(("HumanoidRootPart"))
							end 
						else _tp(CFrame.nee(970.369446,142.653198,1217.3667,0.162079468,-4.85452638e-08,-0.986777723,1.03357589e-08,(0xB192-0xB191),-4.74980872e-08,0.986777723,-2.50063148e-09,0.162079468))
					end 
				else 
				while true do
					 wait()_tp(CFrame.new(-461.533203,72.3478546,300.311096,0.050853312,-((0*52)-0),-0.998706102,((0*83)-0),(34817-34816),-((0*43)-0),0.998706102,((0*27)-0),0.050853312))
					if(CFrame.new(-461.533203,72.3478546,300.311096,0.050853312,-(39198-39198),-0.998706102,(30656-30656),(0xE4F-0xE4E),-(0xD18A-0xD18A),0.998706102,(0x7D48-0x7D48),0.050853312).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=((20*5)-80)then
						 break 
					elseif _G.Bartilo_Quest==false then
						 break 
					end 
				end 
				if(CFrame.new(-461.533203,72.3478546,300.311096,0.050853312,-(32283-32283),-0.998706102,(0x6E28-0x6E28),(0x493-0x492),-(4394-4394),0.998706102,(0x8678-0x8678),0.050853312).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(54729-54728)then
					 replicated.Remotes.CommF_:InvokeServer(("StartQuest"),("BartiloQuest"),((1*35)-34))
				end 
			end 
		elseif replicated.Remotes.CommF_:InvokeServer(("BartiloQuestProgress"),("Bartilo"))==(0x345F-0x345E)then
			 _G.Level=false 
			local _ruz=GetConnectionEnemies(("Jeremy"))
			if _ruz then
				 
				while true do
					 task.wait()_r1o.Kill(_ruz,_G.Bartilo_Quest)
					if _G.Bartilo_Quest==false then
						 break 
					elseif not _ruz.Parent or _ruz.Humanoid.Health<=((0*73)-0)or _rux.Visible==false or not _ruz:FindFirstChild(("HumanoidRootPart"))then
						 break 
					end 
				end 
			else _tp(CFrame.new(2158.97412,449.056244,705.411682,-0.754199564,-4.17389057e-09,-0.656645238,-4.47752875e-08,(11228-11227),4.50709301e-08,0.656645238,6.3393955e-08,-0.754199564))
		end 
	elseif replicated.Remotes.CommF_:InvokeServer(("BartiloQuestProgress"),("Bartilo"))==((2*80)-158)then
		 
		while true do
			 wait()_tp(CFrame.new(-1830.83972,10.5578213,1680.60229,0.979988456,-2.02152783e-08,-0.199054286,2.20792113e-08,(0x5802-0x5801),7.1442483e-09,0.199054286,-1.13962431e-08,0.979988456))
			if(CFrame.new(-1830.83972,10.5578213,1680.60229,0.979988456,-2.02152783e-08,-0.199054286,2.20792113e-08,(0xDD5F-0xDD5E),7.1442483e-09,0.199054286,-1.13962431e-08,0.979988456).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(18167-18166)then
				 break 
			elseif _G.Bartilo_Quest==false then
				 break 
			end 
		end wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Dressrosa.BartiloPlates.Plate1.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Dressrosa.BartiloPlates.Plate2.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Dressrosa.BartiloPlates.Plate3.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Dressrosa.BartiloPlates.Plate4.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Dressrosa.BartiloPlates.Plate5.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Dressrosa.BartiloPlates.Plate6.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Dressrosa.BartiloPlates.Plate7.CFrame wait(0.5)plr.Character.HumanoidRootPart.CFrame=workspace.Map.Dressrosa.BartiloPlates.Plate8.CFrame wait(2.5)
	end 
end 
end)
end 
end)
end CitizenQ=instinctObservationSection:AddToggle({Name=("Auto Done Citizen Quest"),Default=false,Callback=
function(_rv0)_G.CitizenQuest=_rv0 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.CitizenQuest then
				 
				local _rv1=not(Lv>=(19123-17323))
				if not _rv1 then
					 _rv1=replicated.Remotes.CommF_:InvokeServer(("CitizenQuestProgress")).KilledBandits~=false 
				end 
				if _rv1 then
					 
					local _rv2=not(Lv>=((1800*83)-147600))
					if not _rv2 then
						 _rv2=replicated.Remotes.CommF_:InvokeServer(("CitizenQuestProgress")).KilledBoss~=false 
					end 
					if not _rv2 then
						 
						local _rv3=GetConnectionEnemies(("Captain Elephant"))
						if plr.PlayerGui.Main.Quest.Visible and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("Captain Elephant"))and plr.PlayerGui.Main.Quest.Visible==true then
							 
							if _rv3 then
								 
								while true do
									 task.wait()_r1o.Kill(_rv3,_G.CitizenQuest)
									if _G.CitizenQuest==false then
										 break 
									elseif _rv3.Humanoid.Health<=(59763-59763)or not _rv3.Parent or plr.PlayerGui.Main.Quest.Visible==false then
										 break 
									end 
								end 
							else _tp(CFrame.new(-13374.889648438,421.27752685547,-8225.208984375))
						end 
					else _tp(CFrame.new(-12443.8671875,332.40396118164,-7675.4892578125))
					if(CFrame.new(-12443.8671875,332.40396118164,-7675.4892578125).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(0x474D-0x4749)then
						 wait(1.5)replicated.Remotes.CommF_:InvokeServer(("CitizenQuestProgress"),("Citizen"))
					end 
				end 
			elseif Lv>=(22650-20850)then
				 
				if replicated.Remotes.CommF_:InvokeServer(("CitizenQuestProgress"),("Citizen"))==((2*39)-76)then
					 _tp(CFrame.new(-12512.138671875,340.39279174805,-9872.8203125))
				end 
			end 
		elseif string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("Forest Pirate"))and string.find(plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,("50"))and plr.PlayerGui.Main.Quest.Visible==true then
			 
			local _rv4=GetConnectionEnemies(("Forest Pirate"))
			if _rv4 then
				 
				while true do
					 task.wait()_r1o.Kill(_rv4,_G.CitizenQuest)
					if _G.CitizenQuest==false then
						 break 
					elseif not _rv4.Parent or _rv4.Humanoid.Health<=((0*58)-0)or plr.PlayerGui.Main.Quest.Visible==false then
						 break 
					end 
				end 
			else _tp(CFrame.new(-13206.452148438,425.89199829102,-7964.5537109375))
		end 
	else _tp(CFrame.new(-12443.8671875,332.40396118164,-7675.4892578125))
	if(Vector3.new(-12443.8671875,332.40396118164,-7675.4892578125)-plr.Character.HumanoidRootPart.Position).Magnitude<=(43488-43458)then
		 wait(1.5)replicated.Remotes.CommF_:InvokeServer(("StartQuest"),("CitizenQuest"),(0x1ADF-0x1ADE))
	end 
end 
end 
end)
end 
end)Q=instinctObservationSection:AddToggle({Name=("Auto Training Dummy"),Default=false,Callback=
function(_rv5)_G.DummyMan=_rv5 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.DummyMan then
				 pcall(
				function()
					if plr.PlayerGui.Main.Quest.Visible==false then
						 replicated:WaitForChild(("Remotes")):WaitForChild(("CommF_")):InvokeServer(unpack({("ArenaTrainer")}))
					else 
					local _rv6=GetConnectionEnemies(("Training Dummy"))
					if _rv6 then
						 
						while true do
							 wait()_r1o.Kill(_rv6,_G.DummyMan)
							if _G.DummyMan then
								 
								if not _rv6.Parent or _rv6.Humanoid.Health<=((0*75)-0)then
									 break 
								end 
							else break 
						end 
					end 
				else _tp(CFrame.new(3688.005126953125,12.746943473815918,170.20953369140625))
			end 
		end 
	end)
end 
end 
end)
end fightingMeleeStylesSection=_r4.Quests:CreateSection({Name=("Fighting Melee Styles")})SuperHuman=fightingMeleeStylesSection:AddToggle({Name=("Auto Superhuman"),Default=false,Callback=
function(_rv7)_G.Auto_SuperHuman=_rv7 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.Auto_SuperHuman then
					 
					local _rv8=plr.Data.Beli.Value 
					local _rv9=plr.Data.Fragments.Value 
					if plr:FindFirstChild(("WeaponAssetCache"))and not GetBP(("Superhuman"))then
						 
						if GetBP(("Black Leg"))then
							 
							if GetBP(("Black Leg"))and GetBP(("Black Leg")).Level.Value<(55762-55463)then
								 _G.Level=true 
							elseif GetBP(("Black Leg"))and GetBP(("Black Leg")).Level.Value>=((300*96)-28500)then
								 _G.Level=false 
							end 
						elseif _rv8>=(0x2626D-0x187D)then
							 replicated.Remotes.CommF_:InvokeServer(("BuyBlackLeg"))
						end 
						if GetBP(("Electro"))then
							 
							if GetBP(("Electro"))and GetBP(("Electro")).Level.Value<((299*82)-24219)then
								 _G.Level=true 
							elseif GetBP(("Electro"))and GetBP(("Electro")).Level.Value>=(41711-41411)then
								 _G.Level=false 
							end 
						elseif _rv8>=(0x80C36-0x6B16)then
							 replicated.Remotes.CommF_:InvokeServer(("BuyElectro"))
						end 
						if GetBP(("Fishman Karate"))then
							 
							if GetBP(("Fishman Karate"))and GetBP(("Fishman Karate")).Level.Value<(17764-17465)then
								 _G.Level=true 
							elseif GetBP(("Fishman Karate"))and GetBP(("Fishman Karate")).Level.Value>=(33866-33566)then
								 _G.Level=false 
							end 
						elseif _rv8>=((750000*80)-59250000)then
							 replicated.Remotes.CommF_:InvokeServer(("BuyFishmanKarate"))
						end 
						if GetBP(("Dragon Claw"))then
							 
							if GetBP(("Dragon Claw"))and GetBP(("Dragon Claw")).Level.Value<((299*33)-9568)then
								 _G.Level=true 
							elseif GetBP(("Dragon Claw"))then
								 
								if GetBP(("Dragon Claw")).Level.Value>=((300*17)-4800)then
									 _G.Level=false 
								end 
							end 
						elseif _rv9>=(19791-18291)then
							 replicated.Remotes.CommF_:InvokeServer(("BlackbeardReward"),("DragonClaw"),("2"))
						end replicated.Remotes.CommF_:InvokeServer(("BuySuperhuman"))
					end 
				end 
			end)
		end 
	end)
end do
	 DeathStep=fightingMeleeStylesSection:AddToggle({Name=("Auto DeathStep"),Default=false,Callback=
	function(_rva)_G.AutoDeathStep=_rva 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.AutoDeathStep then
				 pcall(
				function()
					if plr:FindFirstChild(("WeaponAssetCache"))and not GetBP(("Death Step"))then
						 
						if not GetBP(("Black Leg"))then
							 replicated.Remotes.CommF_:InvokeServer(("BuyBlackLeg"))
						end 
						if GetBP(("Black Leg"))and GetBP(("Black Leg")).Level.Value>=(59725-59325)then
							 replicated.Remotes.CommF_:InvokeServer(("BuyDeathStep"))_G.Level=false 
						elseif GetBP(("Black Leg"))and GetBP(("Black Leg")).Level.Value<(4890-4491)then
							 _G.Level=true 
						end 
						if(GetBP(("Black Leg"))or GetBP(("Black Leg")).Level.Value>=((400*48)-18800))and workspace.Map.IceCastle.Hall.LibraryDoor.PhoeyuDoor.Transparency==((0*73)-0)then
							 
							if GetBP(("Library Key"))then
								 
								while true do
									 wait()_tp(CFrame.new(6371.2001953125,296.63433837890625,-6841.18115234375))
									if _G.AutoDeathStep then
										 
										if Root.Position==CFrame.new(6371.2001953125,296.63433837890625,-6841.18115234375).Position then
											 break 
										end 
									else break 
								end 
							end 
							if Root.CFrame==CFrame.new(6371.2001953125,296.63433837890625,-6841.18115234375)then
								 replicated.Remotes.CommF_:InvokeServer(("BuyDeathStep"))
							end 
						elseif not GetBP(("Library Key"))then
							 
							local _rvb=GetConnectionEnemies(("Awakened Ice Admiral"))
							if _rvb then
								 
								while true do
									 wait()_r1o.Kill(_rvb,_G.AutoDeathStep)
									if _rvb.Parent then
										 
										if _rvb.Humanoid.Health<=(65068-65068)or _G.AutoDeathStep==false or GetBP(("Library Key"))or GetBP(("Death Step"))then
											 break 
										end 
									else break 
								end 
							end 
						else _tp(CFrame.new(5668.9780273438,28.519989013672,-6483.3520507813))
					end 
				end 
			end 
		end 
	end)
end 
end 
end)
end SharkManV2=fightingMeleeStylesSection:AddToggle({Name=("Auto Sharkman Karate"),Default=false,Callback=
function(_rvc)_G.Auto_SharkMan_Karate=_rvc 
end})_rc(
function()
	while wait(Sec)do
		 
		if _G.Auto_SharkMan_Karate then
			 pcall(
			function()
				if plr:FindFirstChild(("WeaponAssetCache"))and not GetBP(("Sharkman Karate"))then
					 
					if not GetBP(("Fishman Karate"))then
						 replicated.Remotes.CommF_:InvokeServer(("BuyFishmanKarate"))
					end 
					if GetBP(("Fishman Karate"))and GetBP(("Fishman Karate")).Level.Value>=(17651-17251)then
						 replicated.Remotes.CommF_:InvokeServer(("BuySharkmanKarate"))_G.Level=false 
					elseif GetBP(("Fishman Karate"))and GetBP(("Fishman Karate")).Level.Value<(0xF72B-0xF59C)then
						 _G.Level=true 
					end 
					if GetBP(("Fishman Karate"))or GetBP(("Fishman Karate")).Level.Value>=(61148-60748)then
						 
						if GetBP(("Water Key"))then
							 
							if string.find(replicated.Remotes.CommF_:InvokeServer(("BuySharkmanKarate")),("keys"))and GetBP(("Water Key"))then
								 
								while true do
									 wait()_tp(CFrame.new(-2604.6958,239.432526,-10315.1982,0.0425701365,((0*3)-0),-0.999093413,(44402-44402),((1*50)-49),((0*5)-0),0.999093413,(0x56DE-0x56DE),0.0425701365))
									if _G.Auto_SharkMan_Karate then
										 
										if Root.Position==CFrame.new(-2604.6958,239.432526,-10315.1982,0.0425701365,(0x36D2-0x36D2),-0.999093413,(34759-34759),(0x9979-0x9978),((0*42)-0),0.999093413,((0*43)-0),0.0425701365).Position then
											 break 
										end 
									else break 
								end 
							end replicated.Remotes.CommF_:InvokeServer(("BuySharkmanKarate"))
						end 
					elseif not GetBP(("Water Key"))then
						 
						local _rvd=GetConnectionEnemies(("Tide Keeper"))
						if _rvd then
							 
							while true do
								 wait()_r1o.Kill(_rvd,_G.Auto_SharkMan_Karate)
								if _rvd.Parent then
									 
									if _rvd.Humanoid.Health<=(25573-25573)or _G.Auto_SharkMan_Karate==false or GetBP(("Water Key"))or GetBP(("Sharkman Karate"))then
										 break 
									end 
								else break 
							end 
						end 
					else _tp(CFrame.new(-3053.9814453125,237.18954467773,-10145.0390625))
				end 
			end 
		end 
	end 
end)
end 
end 
end)ElectricClaw=fightingMeleeStylesSection:AddToggle({Name=("Auto ElectricClaw"),Default=false,Callback=
function(_rve)_G.Auto_Electric_Claw=_rve 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.Auto_Electric_Claw then
				 pcall(
				function()
					if plr:FindFirstChild(("WeaponAssetCache"))then
						 
						if not GetBP(("Electro"))then
							 replicated.Remotes.CommF_:InvokeServer(("BuyElectro"))
						end 
						if GetBP(("Electro"))and GetBP(("Electro")).Level.Value>=((400*86)-34000)then
							 
							if replicated.Remotes.CommF_:InvokeServer(("BuyElectricClaw"),("Start"))==nil then
								 notween(CFrame.new(-(0x9460-0x635C),(0x467A-0x4529),-((7481*43)-314202)))
							end replicated.Remotes.CommF_:InvokeServer(("BuyElectricClaw"))
						elseif GetBP(("Electro"))and GetBP(("Electro")).Level.Value<(0x2954-0x27C4)then
							 
							while true do
								 _G.AutoFarm_Bone=true wait()
								if _G.Auto_Electric_Claw then
									 
									if GetBP(("Electric Claw"))then
										 break 
									end 
								else break 
							end 
						end _G.AutoFarm_Bone=false 
					end 
				end 
			end)
		end 
	end 
end)
end DragonTalon=fightingMeleeStylesSection:AddToggle({Name=("Auto DragonTalon"),Default=false,Callback=
function(_rvf)_G.AutoDragonTalon=_rvf 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.AutoDragonTalon then
				 pcall(
				function()
					if plr:FindFirstChild(("WeaponAssetCache"))then
						 
						if not GetBP(("Dragon Claw"))then
							 replicated.Remotes.CommF_:InvokeServer(("BlackbeardReward"),("DragonClaw"),("2"))
						end 
						if GetBP(("Dragon Claw"))and GetBP(("Dragon Claw")).Level.Value>=(13000-12600)then
							 replicated.Remotes.CommF_:InvokeServer(("Bones"),("Buy"),(0xC2FA-0xC2F9),(21424-21423))replicated.Remotes.CommF_:InvokeServer(("BuyDragonTalon"))
						elseif GetBP(("Dragon Claw"))and GetBP(("Dragon Claw")).Level.Value<((400*96)-38000)then
							 
							while true do
								 _G.AutoFarm_Bone=true wait()
								if _G.AutoDragonTalon then
									 
									if GetBP(("Dragon Talon"))then
										 break 
									end 
								else break 
							end 
						end _G.AutoFarm_Bone=false 
					end 
				end 
			end)
		end 
	end 
end)
end do
	 Godhuman=fightingMeleeStylesSection:AddToggle({Name=("Auto Godhuman"),Default=false,Callback=
	function(_rvg)_G.Auto_God_Human=_rvg 
	end})
end _rc(
function()
	while wait()do
		 pcall(
		function()
			if _G.Auto_God_Human then
				 
				if replicated.Remotes.CommF_:InvokeServer(("BuyGodhuman"),true)~=("Bring me 20 Fish Tails, 20 Magma Ore, 10 Dragon Scales and 10 Mystic Droplets.")then
					 
					if replicated.Remotes.CommF_:InvokeServer(("BuyGodhuman"),true)==((3*82)-243)then
						 
						return nil 
					end replicated.Remotes.CommF_:InvokeServer(("BuyGodhuman"))
				elseif GetM(("Dragon Scale"))~=false and not(GetM(("Dragon Scale"))<(0xF549-0xF53F))then
					 
					if GetM(("Fish Tail"))~=false and not(GetM(("Fish Tail"))<(38904-38884))then
						 
						if GetM(("Mystic Droplet"))~=false and not(GetM(("Mystic Droplet"))<((10*8)-70))then
							 
							if GetM(("Magma Ore"))==false or GetM(("Magma Ore"))<(55994-55974)then
								 
								if World2 then
									 Lv=(22729-21554)_G.Level=true 
								else replicated.Remotes.CommF_:InvokeServer(("TravelDressrosa"))
							end 
						end 
					elseif World2 then
						 Lv=(61018-59593)_G.Level=true 
					else replicated.Remotes.CommF_:InvokeServer(("TravelDressrosa"))
				end 
			elseif World3 then
				 Lv=(0x721A-0x6B2B)_G.Level=true 
			else replicated.Remotes.CommF_:InvokeServer(("TravelZou"))
		end 
	elseif World3 then
		 Lv=((1575*17)-25200)_G.Level=true 
	else replicated.Remotes.CommF_:InvokeServer(("TravelZou"))
end 
end 
end)
end 
end)do
	 SanguineArt=fightingMeleeStylesSection:AddToggle({Name=("Auto SanguineArt"),Default=false,Callback=
	function(_rvh)_G.Snaguine=_rvh 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.Snaguine then
				 pcall(
				function()
					if not GetBP(("Sanguine Art"))then
						 replicated.Remotes.CommF_:InvokeServer(("Sanguine Art"))
					end 
					if GetBP(("Sanguine Art"))then
						 replicated.Remotes.CommF_:InvokeServer(("BuySanguineArt"))
					else 
					if GetM(("Leviathan Heart"))>=(0xF64A-0xF649)then
						 print(("Completed!!"))
					elseif World3 then
						 _G.DangerSc=("Lv Infinite")_G.SailBoats=true 
					else _G.SailBoats=false 
				end 
				if GetM(("Vampire Fang"))<=(0x6012-0x5FFF)then
					 
					if World2 then
						 
						local _rvi=GetConnectionEnemies(("Vampire"))
						if _rvi then
							 
							while true do
								 task.wait()_r1o.Kill(_rvi,_G.Snaguine)
								if _G.Snaguine then
									 
									if _rvi.Humanoid.Health<=((0*65)-0)or not _rvi.Parent then
										 break 
									end 
								else break 
							end 
						end 
					else _tp(CFrame.new(-6041.29248046875,6.4027109146118164,-1304.63330078125))
				end 
			else replicated.Remotes.CommF_:InvokeServer(("TravelDressrosa"))
		end 
	end 
	if GetM(("Vampire Fang"))>=((20*79)-1560)and GetM(("Demonic Wisp"))<=(25691-25672)then
		 
		if World3 then
			 
			local _rvj=GetConnectionEnemies(("Demonic Soul"))
			if _rvj then
				 
				while true do
					 task.wait()_r1o.Kill(_rvj,_G.Snaguine)
					if _G.Snaguine then
						 
						if _rvj.Humanoid.Health<=((0*12)-0)or not _rvj.Parent then
							 break 
						end 
					else break 
				end 
			end 
		else _tp(CFrame.new(-9495.6806640625,453.58624267578125,5977.3486328125))
	end 
else replicated.Remotes.CommF_:InvokeServer(("TravelZou"))
end 
end 
if GetM(("Vampire Fang"))>=(0x1FCD-0x1FB9)and GetM(("Demonic Wisp"))>=(0xA216-0xA202)and GetM(("Dark Fragment"))<=((1*11)-10)then
	 
	if World2 then
		 
		if GetConnectionEnemies(("Darkbeard"))then
			 
			while true do
				 task.wait()_r1o.Kill(black,_G.Snaguine)
				if _G.Snaguine then
					 break 
				elseif black.Humanoid.Health<=(19865-19865)or not black.Parent then
					 break 
				end 
			end 
		else _tp(CFrame.new(3798.4575195313,13.826690673828,-3399.806640625))
	end 
else replicated.Remotes.CommF_:InvokeServer(("TravelDressrosa"))
end 
end 
end 
end)
end 
end 
end)
end mysticIslandFullMoonSection=_r4.Race:CreateSection({Name=("Mystic Island / Full Moon")})do
	 
	local _rvk=mysticIslandFullMoonSection:AddLabel(("\194\143"))
	local _rvl=mysticIslandFullMoonSection:AddLabel(("\194\143"))_rc(
	function()
		while wait(0.2)do
			 
			if not workspace.Map:FindFirstChild(("MysticIsland"))then
				 
				if not workspace._WorldOrigin.Locations:FindFirstChild(("Mirage Island"))then
					 _rvl:Set(("Mirage Island : False"))continue 
				end 
			end _rvl:Set(("Mirage Island : True"))
		end 
	end)_rc(
	function()
		while wait(0.2)do
			 pcall(
			function()
				local _rvm=Getmoon()
				if _rvm==("http://www.roblox.com/asset/?id=9709135895")then
					 _rvk:Set(("Moon : 0 / 8"))
				elseif _rvm==("http://www.roblox.com/asset/?id=9709139597")then
					 _rvk:Set(("Moon : 1 / 8"))
				elseif _rvm==("http://www.roblox.com/asset/?id=9709143733")then
					 _rvk:Set(("Moon : 2 / 8"))
				elseif _rvm==("http://www.roblox.com/asset/?id=9709149052")then
					 _rvk:Set(("Moon : 3 / 8 [ Next Night ]"))
				elseif _rvm==("http://www.roblox.com/asset/?id=9709149431")then
					 _rvk:Set(("Moon : 4 / 8 [ Full Moon ]"))
				elseif _rvm==("http://www.roblox.com/asset/?id=9709149680")then
					 _rvk:Set(("Moon : 5 / 8 [ Last Night ]"))
				elseif _rvm==("http://www.roblox.com/asset/?id=9709150086")then
					 _rvk:Set(("Moon : 6 / 8"))
				elseif _rvm==("http://www.roblox.com/asset/?id=9709150401")then
					 _rvk:Set(("Moon : 7 / 8"))
				end 
			end)
		end 
	end)
end mysticIslandFullMoonSection:AddToggle({Name=("Auto Find Mirage Island"),Default=false,Callback=
function(_rvn)_G.FindMirage=_rvn 
end})_rc(
function()
	while wait()do
		 
		if _G.FindMirage then
			 pcall(
			function()
				if workspace._WorldOrigin.Locations:FindFirstChild(("Mirage Island"),true)then
					 _tp(workspace.Map:FindFirstChild(("MysticIsland")).Center.CFrame*CFrame.new((0xA5E7-0xA5E7),((300*90)-26700),((0*48)-0)))
				else 
				local _rvo=CheckBoat()
				if _rvo then
					 
					if plr.Character.Humanoid.Sit==false then
						 _tp(_rvo.VehicleSeat.CFrame*CFrame.new(((0*76)-0),(0xB368-0xB367),((0*4)-0)))
					else 
					while true do
						 wait()
						local _rvp=CFrame.new(-((10000000*56)-550000000),((31*89)-2728),37016.25)
						if CheckEnemiesBoat()or CheckTerrorShark()or CheckPirateGrandBrigade()then
							 _tp(CFrame.new(-(0x98C931-0x32B1),((150*5)-600),37016.25))
						else _tp(CFrame.new(-((10000000*45)-440000000),((31*10)-279),37016.25))
					end 
					if _G.FindMirage and not((_rvp.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=((10*42)-410))then
						 
						if not(workspace._WorldOrigin.Locations:FindFirstChild(("Mirage Island"))or plr.Character.Humanoid.Sit==false)then
							 continue 
						end 
					end break 
				end plr.Character.Humanoid.Sit=false 
			end 
		else 
		local _rvq=CFrame.new(-16927.451,9.086,433.864)TeleportToTarget(_rvq)
		if(_rvq.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=((10*94)-930)then
			 replicated.Remotes.CommF_:InvokeServer(("BuyBoat"),_G.SelectedBoat)
		end 
	end 
end 
end)
end 
end 
end)mysticIslandFullMoonSection:AddToggle({Name=("Esp Mirage Island"),Default=false,Callback=
function(_rvr)MirageIslandESP=_rvr 
	if MirageIslandESP then
		 _rc(
		function()
			while MirageIslandESP do
				 UpdateIslandMirageESP()task.wait(((1*19)-18))
			end 
		end)
	else UpdateIslandMirageESP()
end 
end})do
	 mysticIslandFullMoonSection:AddToggle({Name=("Auto Tween To Mirage Island"),Default=false,Callback=
	function(_rvs)_G.AutoMysticIsland=_rvs 
	end})
end _rc(
function()
	while task.wait(0.1)do
		 pcall(
		function()
			if _G.AutoMysticIsland then
				 
				for _rvt,_rvu in pairs(game:GetService(("Workspace"))._WorldOrigin.Locations:GetChildren())do
					 
					if _rvu.Name==("Mirage Island")then
						 topos(_rvu.CFrame*CFrame.new((160-160),(5074-4741),((0*77)-0)))
					end 
				end 
			end 
		end)
	end 
end)mysticIslandFullMoonSection:AddToggle({Name=("Auto Tween To Highest Point"),Default=false,Callback=
function(_rvv)_G.HighestMirage=_rvv 
end})_rc(
function()
	while wait(Sec)do
		 
		if _G.HighestMirage then
			 pcall(
			function()
				if workspace._WorldOrigin.Locations:FindFirstChild(("Mirage Island"),true)then
					 _tp(workspace.Map:FindFirstChild(("MysticIsland")).Center.CFrame*CFrame.new((32189-32189),((400*32)-12400),(0xFBF9-0xFBF9)))
				end 
			end)
		end 
	end 
end)mysticIslandFullMoonSection:AddToggle({Name=("Auto Collect Gear"),Default=false,Callback=
function(_rvw)_G.TPGEAR=_rvw 
end})_rc(
function()pcall(
	function()
		while wait(0.1)do
			 
			if _G.TPGEAR then
				 
				local _rvx=workspace.Map:FindFirstChild(("MysticIsland"))
				for _rvy,_rvz in pairs(_rvx:GetChildren())do
					 
					if _rvz.Name==("Part")and _rvz.ClassName==("MeshPart")then
						 _tp(_rvz.CFrame)
					end 
				end 
			end 
		end 
	end)
end)do
	 mysticIslandFullMoonSection:AddToggle({Name=("Change Transparency can see"),Default=false,Callback=
	function(_rw0)_G.can=_rw0 
	end})
end _rc(
function()pcall(
	function()
		while wait(Sec)do
			 
			if _G.can then
				 
				local _rw1=workspace.Map:FindFirstChild(("MysticIsland"))
				for _rw2,_rw3 in pairs(_rw1:GetChildren())do
					 
					if _rw3.Name==("Part")then
						 
						if _rw3.ClassName==("MeshPart")then
							 _rw3.Transparency=(8886-8886)
						else _rw3.Transparency=(0xE289-0xE288)
					end 
				end 
			end 
		end 
	end 
end)
end)do
	 mysticIslandFullMoonSection:AddToggle({Name=("Auto Tween Advanced Fruit Dealer"),Default=false,Callback=
	function(_rw4)_G.Addealer=_rw4 
	end})
end do
	 _rc(
	function()
		while wait()do
			 
			if _G.Addealer then
				 pcall(
				function()
					for _rw5,_rw6 in pairs(replicated.NPCs:GetChildren())do
						 
						if _rw6.Name==("Advanced Fruit Dealer")then
							 _tp(_rw6.HumanoidRootPart.CFrame)
						end 
					end 
				end)
			end 
		end 
	end)
end do
	 mysticIslandFullMoonSection:AddToggle({Name=("Auto Collect Mirage Chest"),Default=false,Callback=
	function(_rw7)_G.FarmChestM=_rw7 
	end})
end do
	 _rc(
	function()
		while wait(0.2)do
			 
			if _G.FarmChestM then
				 pcall(
				function()
					local _rw8=workspace.Map:FindFirstChild(("MysticIsland")).Chests:FindFirstChild(("DiamondChest"))
					if not _rw8 then
						 _rw8=not not workspace.Map:FindFirstChild(("MysticIsland")).Chests:FindFirstChild(("FragChest"))
					end 
					if _rw8 then
						 
						local _rw9=game:GetService(("CollectionService"))
						local _rwa=game:GetService(("Players")).LocalPlayer 
						local _rwb=_rwa.Character or _rwa.CharacterAdded:Wait()
						if not _rwb then
							 
							return 
						end 
						local _rwc=_rwb:GetPivot().Position 
						local _rwd=_rw9:GetTagged(("_ChestTagged"))
						local _rwe=math.huge 
						local _rwf 
						local _rwg=((1*5)-4)
						local _rwh=#_rwd 
						local _rwi,_rwj,_rwk,_rwl,_rwm 
						if true then
							 
							if _rwg<=_rwh--[==[TJpWla1tO7k1GHjI1m6E720vLul55C98UUhtNf25duysmACHgiBaCHtLOp8a87EiTcVxAFLACEvujVmrkcK0wQ6V2DzhE6yglSTWZD0P94XEkW276mU9T6i63yPT5GVZPXdoSK8O6iNZkvt7tpdZlVAaXqSU0Nn8f0Z7MzjRlyYKLwQcs8sbE4qyj7rZqk1eiqa2qVx5PSlvqoYftO1rOWCDvLBrANRU0jSvPR9FX9p7UHjO9TR9TQHS1hRQyV7juk5cwx7GR50kYpUcpfs5UEeTtii9BZ0OhiKb2KP0Tri6jdaLDl5Mh2YQ5qWJ0anDpPDhvrhtedIyF4gyKc3d1Q0Jr1Vw4ewjVU4fj7Rpnu3tMVF14nh5Y5nZzgPzWhmCdH3suusHcLy4nvYKRmO5GIH2Iynr6PVTH9mRMporvo6o4TVJRH69FURrktGstqXvc2yHLyr9SiZkRRfdxEx483HGG5XiocmoXHOFBg7DEYuj603Lra6mrSuAZZKnGnH2hhhTAJCSyaqfrBTJf0VGFxnjoHOlBVbjhcr0KrwmHTwTrPmFzT7QS5WciEvqG3gA90CPb7wP6INKfSPqLKspdpRPQmW7K2Vebsf26rwptcDwmTcKa8E9jzydF4Wlp2N5VD8ZMWXAWDA1WMHG7U6GERiATlx9MgPIGv5hYdLWDOcokjGEG9wZkUgmv9qK4h9cBhbGr0t0Ib8A6k6hIWILsgOLtSk4RF9U6p6gUO6fj9tC1n3Oyy2CU188DiPc8Rxk7kS2aaOVzJPSSKCrN1W7NS0FEo0K2Ou2omWGdnoghsJaPtYFdIUdkp4WlVLRDeV5Kbo2u3Hl7SoNUS3mpqxtXm0diVmCbrCbrTG3ezPWkRnstQyZ1Z7phfjsJJci28UqX3zbbET9FDJRy3rmyYdZGgSKa97rmWa3hSMbf5IZMihaAKvDOyEm4HqvC17LBCj4cuvd7KxGOssJYFibBQ29898cLc2JqbibYBbExF3uv9gj09ptB86EvfnGPIL8Hri3y5O97Rn1DNOEvrzB4nYXT0LCmEVyG5FYDy449GtVdG8vO90wCevUBWkpFLtZF9E0hHnxQAr3Akd89VlNZABOdvvObKtQJBceuGvtoxd5bLmpZEu6lMu0t2uTE5Gp4IA63dNFbgbMqTjA9OrVUAEbFxLFHqIcdm6vj15AYIuZRga8touf06V9t1ZjFCKuTSNQnj3jk2LBUp42T4RgkZdfzdwM13XxU441fdrEnS52tSh9pLH3Dx4FDhdeDFZ0BaWadCQvMrbybkXWABhDpEbcjhDsRnYFfU3fjs6mqfHKECJYEbkeXRvyx3pW3BpWLPUUuCeAAPjgHvi6ycL4odkUsVlPdzVQbeUDaK2ZKknsz1V09KeEqYeAiZNmG99rJCYspBOiQTW3f7BQlqLpbOT4A97URHrKvRwnUWFK3Io1IyJEcRhgofxEmIgV8B9WVx7ikNoVfdD2lU6Wh2ZBGj9KLsTOXf6TYBQ5A2SMcGWTbI26mr6WwUzhciEVIqjudRbM3xyJaLCeEMHWztdqE4DqB1v2HPEKSsJMFFhppgan2Sg34C4TcKVdtxkQn83IlDyQ3lDSWFFKoUiv7iEFONXpCCLoTamLgY3w4P0p2VVFOmX8Tdo9PthYILx4KRXZg6KPjMNUEJ0b3R6OXVhp2q13zp0rwLDIVAJ07hglBWgHn3wfc899gqaa3SxA43HuVF0V8p7WQJdISOAZ1mnClfDShiXv4O8Ij8rOtpL0LjcuAXnzbWi6bP2Cil30TGhz2TUKJ35TZZA9MR191yMxYUejo8Mm4wD1]==] then
								 
								repeat _rwk=_rwg _rwj=nil 
									while true do
										 _rwl=_rwd[_rwk]_rwm=(_rwl:GetPivot().Position-_rwc).Magnitude 
										if(not SelectedIsland or _rwl:IsDescendantOf(SelectedIsland))and not _rwl:GetAttribute(("IsDisabled"))and _rwm<_rwe then
											 _rwe=_rwm _rwf=_rwl 
										end _rwi+=nil 
										if not(nil<=(0xA7C5-0xA7C5))then
											 _rwj=(59148-59147)break 
										elseif _rwi>=nil then
											 _rwk=_rwg continue 
										end break 
									end 
								until _rwj~=((1*31)-30)or not(_rwi<=nil)
								if _rwf then
									 _tp(_rwf:GetPivot())
								end 
							end 
						else 
						if not(_rwg>=_rwh)then
							 
							return 
						end 
						local _rwn 
						while true do
							 _rwk=_rwg _rwl=_rwd[_rwk]_rwm=(_rwl:GetPivot().Position-_rwc).Magnitude 
							if(not SelectedIsland or _rwl:IsDescendantOf(SelectedIsland))and not _rwl:GetAttribute(("IsDisabled"))and _rwm<_rwe then
								 _rwe=_rwm _rwf=_rwl 
							end _rwi+=nil 
							if not(nil<=((0*22)-0))then
								 _rwn=(0xB5F7-0xB5F6)break 
							elseif _rwi>=nil then
								 continue 
							end break 
						end 
						if _rwn==(0x7A03-0x7A02)and _rwi<=nil then
							 
							repeat _rwk=_rwg _rwj=nil 
								while true do
									 _rwl=_rwd[_rwk]_rwm=(_rwl:GetPivot().Position-_rwc).Magnitude 
									if(not SelectedIsland or _rwl:IsDescendantOf(SelectedIsland))and not _rwl:GetAttribute(("IsDisabled"))and _rwm<_rwe then
										 _rwe=_rwm _rwf=_rwl 
									end _rwi+=nil 
									if not(nil<=(0x1E9A-0x1E9A))then
										 _rwj=((1*28)-27)break 
									elseif _rwi>=nil then
										 _rwk=_rwg continue 
									end break 
								end 
							until _rwj~=(64342-64341)or not(_rwi<=nil)
							if _rwf then
								 _tp(_rwf:GetPivot())
							end 
						elseif _rwf then
							 _tp(_rwf:GetPivot())
						end 
					end 
				end 
			end)
		end 
	end 
end)
end mysticIslandFullMoonSection:AddButton({Name=("Talk With Stone"),Callback=
function()
	local _rwo=replicated:WaitForChild(("Remotes")):WaitForChild(("CommF_"))_rwo:InvokeServer(("RaceV4Progress"),("Begin"))_rwo:InvokeServer(("RaceV4Progress"),("Check"))_rwo:InvokeServer(("RaceV4Progress"),("Teleport"))
end})mysticIslandFullMoonSection:AddToggle({Name=("Auto Look At Moon"),Default=false,Callback=
function(_rwp)_G.Auto_Mink=_rwp 
end})MoveCamtoMoon=
function()workspace.CurrentCamera.CFrame=CFrame.new(workspace.CurrentCamera.CFrame.Position,Lighting:GetMoonDirection()+workspace.CurrentCamera.CFrame.Position)plr.Character.HumanoidRootPart.CFrame=CFrame.new(plr.Character.HumanoidRootPart.Position,Lighting:GetMoonDirection()+plr.Character.HumanoidRootPart.CFrame.Position)
end do
	 _rc(
	function()
		while task.wait()do
			 
			if LookM then
				 MoveCamtoMoon()wait(0.1)replicated.Remotes.CommE:FireServer(("ActivateAbility"))
			end 
		end 
	end)
end do
	 mysticIslandFullMoonSection:AddToggle({Name=("Look Moon and Auto"),Default=false,Callback=
	function(_rwq)LookMV3=_rwq 
	end})
end MoveCamtoMoon=
function()
	local _rwr=Lighting:GetMoonDirection()workspace.CurrentCamera.CFrame=CFrame.new(workspace.CurrentCamera.CFrame.Position,workspace.CurrentCamera.CFrame.Position+_rwr)plr.Character.HumanoidRootPart.CFrame=CFrame.new(plr.Character.HumanoidRootPart.Position,plr.Character.HumanoidRootPart.Position+_rwr)
end _rc(
function()
	while task.wait(0.1)do
		 
		if LookMV3 then
			 MoveCamtoMoon()replicated.Remotes.CommE:FireServer(("ActivateAbility"))UIS:SendKeyEvent(true,("T"),true,game)wait(0.5)UIS:SendKeyEvent(false,("T"),true,game)
		end 
	end 
end)raceUpgradeSection=_r4.Race:CreateSection({Name=("Upgrade Races V2 And V3")})do
	 RaceMink=raceUpgradeSection:AddToggle({Name=("Auto Upgrade Mink"),Default=false,Callback=
	function(_rws)_G.Auto_Mink=_rws 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.Auto_Mink then
					 
					if replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))~=(2576-2574)then
						 
						if replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==((0*82)-0)then
							 replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("2"))
						elseif replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==((1*33)-32)then
							 
							local _rwt=plr.Backpack:FindFirstChild(("Flower 1"))
							if not _rwt then
								 _rwt=plr.Character:FindFirstChild(("Flower 1"))
							end 
							if _rwt then
								 
								local _rwu=plr.Backpack:FindFirstChild(("Flower 2"))
								if not _rwu then
									 _rwu=plr.Character:FindFirstChild(("Flower 2"))
								end 
								if not _rwu then
									 _tp(workspace.Flower2.CFrame)
								elseif not plr.Backpack:FindFirstChild(("Flower 3"))then
									 
									if not plr.Character:FindFirstChild(("Flower 3"))then
										 
										local _rwv=GetConnectionEnemies(("Swan Pirate"))
										if _rwv then
											 
											while true do
												 wait()_r1o.Kill(_rwv,_G.Auto_Mink)
												if GetBP(("Flower 3"))then
													 break 
												elseif not _rwv.Parent or _rwv.Humanoid.Health<=(0xF1E7-0xF1E7)or _G.Auto_Mink==false then
													 break 
												end 
											end 
										else _tp(CFrame.new(980.0985107421875,121.331298828125,1287.2093505859375))
									end 
								end 
							end 
						else _tp(workspace.Flower1.CFrame)
					end 
				elseif replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==((2*52)-102)then
					 replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("3"))
				end 
			elseif replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("1"))==(27189-27189)then
				 replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("2"))
			elseif replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("1"))==((1*64)-63)then
				 _G.AutoFarmChest=true 
			else _G.AutoFarmChest=false 
		end 
	end 
end)
end 
end)
end RaceHuman=raceUpgradeSection:AddToggle({Name=("Auto Upgrade Human"),Default=false,Callback=
function(_rww)_G.Auto_Human=_rww 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Auto_Human then
				 
				if replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))~=-(0xB1E9-0xB1E7)then
					 
					if replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==((0*56)-0)then
						 replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("2"))
					elseif replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==(25406-25405)then
						 
						local _rwx=plr.Backpack:FindFirstChild(("Flower 1"))
						if not _rwx then
							 _rwx=plr.Character:FindFirstChild(("Flower 1"))
						end 
						if _rwx then
							 
							local _rwy=plr.Backpack:FindFirstChild(("Flower 2"))
							if not _rwy then
								 _rwy=plr.Character:FindFirstChild(("Flower 2"))
							end 
							if not _rwy then
								 _tp(workspace.Flower2.CFrame)
							elseif not plr.Backpack:FindFirstChild(("Flower 3"))then
								 
								if not plr.Character:FindFirstChild(("Flower 3"))then
									 
									local _rwz=GetConnectionEnemies(("Swan Pirate"))
									if _rwz then
										 
										while true do
											 wait()_r1o.Kill(_rwz,_G.Auto_Human)
											if plr.Backpack:FindFirstChild(("Flower 3"))then
												 break 
											elseif not _rwz.Parent or _rwz.Humanoid.Health<=(0xBA71-0xBA71)or _G.Auto_Human==false then
												 break 
											end 
										end 
									else _tp(CFrame.new(980.0985107421875,121.331298828125,1287.2093505859375))
								end 
							end 
						end 
					else _tp(workspace.Flower1.CFrame)
				end 
			elseif replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==((2*88)-174)then
				 replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("3"))
			end 
		elseif replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("1"))==(54506-54506)then
			 replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("2"))
		elseif replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("1"))==(0xA929-0xA928)then
			 
			local _rx0=GetConnectionEnemies(_r1f[(0x1769-0x1768)])
			local _rx1 
			if _rx0 then
				 
				while true do
					 wait()_r1o.Kill(_rx0,_G.Auto_Human)
					if _rx0.Humanoid.Health<=((0*21)-0)then
						 break 
					elseif not _rx0.Parent or not _G.Auto_Human then
						 break 
					end 
				end _rx1=GetConnectionEnemies(_r1f[((2*20)-38)])
				if _rx1 then
					 
					while true do
						 wait()_r1o.Kill(_rx1,_G.Auto_Human)
						if _rx1.Humanoid.Health<=((0*17)-0)then
							 break 
						elseif not _rx1.Parent or not _G.Auto_Human then
							 break 
						end 
					end 
				else _tp(CFrame.new(2006.9261474609,448.95666503906,853.98284912109))
			end 
		else _tp(CFrame.new(-2172.7399902344,103.32216644287,-4015.025390625))_rx1=GetConnectionEnemies(_r1f[(0x67A6-0x67A4)])
		if _rx1 then
			 
			while true do
				 wait()_r1o.Kill(_rx1,_G.Auto_Human)
				if _rx1.Humanoid.Health<=(0x6A81-0x6A81)then
					 break 
				elseif not _rx1.Parent or not _G.Auto_Human then
					 break 
				end 
			end 
		else _tp(CFrame.new(2006.9261474609,448.95666503906,853.98284912109))
	end 
end 
local _rx2=GetConnectionEnemies(_r1f[(0xAFEA-0xAFE7)])
if _rx2 then
	 
	while true do
		 wait()_r1o.Kill(_rx2,_G.Auto_Human)
		if _rx2.Humanoid.Health<=(21635-21635)then
			 break 
		elseif not _rx2.Parent or not _G.Auto_Human then
			 break 
		end 
	end 
else _tp(CFrame.new(-1576.7166748047,198.59265136719,13.724286079407))
end 
end 
end 
end)
end 
end)RaceSky=raceUpgradeSection:AddToggle({Name=("Auto Upgrade Angel"),Default=false,Callback=
function(_rx3)_G.Auto_Skypiea=_rx3 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Auto_Skypiea then
				 
				if replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))~=-(0x1318-0x1316)then
					 
					if replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==(6642-6642)then
						 replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("2"))
					elseif replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==(49166-49165)then
						 
						local _rx4=plr.Backpack:FindFirstChild(("Flower 1"))
						if not _rx4 then
							 _rx4=plr.Character:FindFirstChild(("Flower 1"))
						end 
						if _rx4 then
							 
							local _rx5=plr.Backpack:FindFirstChild(("Flower 2"))
							if not _rx5 then
								 _rx5=plr.Character:FindFirstChild(("Flower 2"))
							end 
							if not _rx5 then
								 _tp(workspace.Flower2.CFrame)
							elseif not plr.Backpack:FindFirstChild(("Flower 3"))then
								 
								if not plr.Character:FindFirstChild(("Flower 3"))then
									 
									local _rx6=GetConnectionEnemies(("Swan Pirate"))
									if _rx6 then
										 
										while true do
											 wait()_r1o.Kill(_rx6,_G.Auto_Skypiea)
											if plr.Backpack:FindFirstChild(("Flower 3"))then
												 break 
											elseif not _rx6.Parent or _rx6.Humanoid.Health<=((0*44)-0)or _G.Auto_Skypiea==false then
												 break 
											end 
										end 
									else _tp(CFrame.new(980.0985107421875,121.331298828125,1287.2093505859375))
								end 
							end 
						end 
					else _tp(workspace.Flower1.CFrame)
				end 
			elseif replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==(0xB934-0xB932)then
				 replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("3"))
			end 
		elseif replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("1"))==((0*38)-0)then
			 replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("2"))
		elseif replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("1"))==(58901-58900)then
			 
			for _rx7,_rx8 in pairs(game.Players:GetChildren())do
				 
				if _rx8.Name~=plr.Name and tostring(_rx8.Data.Race.Value)==("Skypiea")then
					 
					while true do
						 task.wait()_tp(_rx8.HumanoidRootPart.CFrame*CFrame.new((0xB01-0xB01),(40845-40837),(0x3C2B-0x3C2B))*CFrame.Angles(math.rad(-(12956-12911)),(0xDB9F-0xDB9F),(0x591E-0x591E)))
						if _rx8.Humanoid.Health<=((0*43)-0)then
							 break 
						elseif _G.Auto_Skypiea==false then
							 break 
						end 
					end 
				end 
			end 
		end 
	end 
end)
end 
end)do
	 RaceFish=raceUpgradeSection:AddToggle({Name=("Auto Upgrade FishMan"),Default=false,Callback=
	function(_rx9)_G.Auto_Fish=_rx9 
	end})
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Auto_Fish then
				 
				if replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))~=-(0xDEC3-0xDEC1)then
					 
					if replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==(65321-65321)then
						 replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("2"))
					elseif replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==(0x74F8-0x74F7)then
						 
						local _rxa=plr.Backpack:FindFirstChild(("Flower 1"))
						if not _rxa then
							 _rxa=plr.Character:FindFirstChild(("Flower 1"))
						end 
						if _rxa then
							 
							local _rxb=plr.Backpack:FindFirstChild(("Flower 2"))
							if not _rxb then
								 _rxb=plr.Character:FindFirstChild(("Flower 2"))
							end 
							if not _rxb then
								 _tp(workspace.Flower2.CFrame)
							elseif not plr.Backpack:FindFirstChild(("Flower 3"))then
								 
								if not plr.Character:FindFirstChild(("Flower 3"))then
									 
									local _rxc=GetConnectionEnemies(("Swan Pirate"))
									if _rxc then
										 
										while true do
											 wait()_r1o.Kill(_rxc,_G.Auto_Fish)
											if plr.Backpack:FindFirstChild(("Flower 3"))then
												 break 
											elseif not _rxc.Parent or _rxc.Humanoid.Health<=(0xEC98-0xEC98)or _G.Auto_Fish==false then
												 break 
											end 
										end 
									else _tp(CFrame.new(980.0985107421875,121.331298828125,1287.2093505859375))
								end 
							end 
						end 
					else _tp(workspace.Flower1.CFrame)
				end 
			elseif replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("1"))==(17647-17645)then
				 replicated.Remotes.CommF_:InvokeServer(("Alchemist"),("3"))
			end 
		elseif replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("1"))==(54758-54758)then
			 replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("2"))
		elseif replicated.Remotes.CommF_:InvokeServer(("Wenlocktoad"),("1"))==(32437-32436)then
			 warn(("Sea Beast Soon"))
		end 
	end 
end)
end 
end)raceTrialsSection=_r4.Race:CreateSection({Name=("Trials Quest V4")})do
	 
	local _rxd=raceTrialsSection:AddLabel(("\194\143"))_rc(
	function()pcall(
		function()
			while wait(0.2)do
				 _rxd:Set(("Tiers - V4 : ")..(" ")..plr.Data.Race.C.Value)
			end 
		end)
	end)
end do
	 PullLv=raceTrialsSection:AddToggle({Name=("Auto Pull Lever"),Default=false,Callback=
	function(_rxe)_G.Lver=_rxe 
	end})
end _rc(
function()
	while wait(Sec)do
		 
		if _G.Lver then
			 pcall(
			function()
				for _rxf,_rxg in pairs(workspace.Map[("Temple of Time")]:GetDescendants())do
					 
					if _rxg.Name==("ProximityPrompt")then
						 fireproximityprompt(_rxg,math.huge)
					end 
				end 
			end)
		end 
	end 
end)do
	 Train=raceTrialsSection:AddToggle({Name=("Auto Train"),Default=false,Callback=
	function(_rxh)_G.AcientOne=_rxh 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.AcientOne then
					 
					local _rxi={("Reborn Skeleton"),("Living Zombie"),("Demonic Soul"),("Posessed Mummy")}
					local _rxj=#_rxi 
					local _rxk=(0xFBA9-0xFBA8)
					local _rxl=_rxj+((0*31)-0)
					local _rxm=((1*61)-60)-_rxk 
					local _rxn 
					for _rxo=((1*8)-7),_rxj do
						 
						if plr.Character:FindFirstChild(("RaceEnergy")).Value~=(54679-54678)then
							 
							if plr.Character:FindFirstChild(("RaceTransformed")).Value==false then
								 
								local _rxp=GetConnectionEnemies(_rxi)
								if not _rxp then
									 _tp(CFrame.new(-9495.6806640625,453.58624267578125,5977.3486328125))continue 
								end 
								while true do
									 wait()_r1o.Kill(_rxp,_G.AcientOne)
									if _G.AcientOne==false then
										 break 
									elseif _rxp.Humanoid.Health<=((0*6)-0)or not _rxp.Parent then
										 break 
									end 
								end 
							end continue 
						end 
						repeat VirtualInputService:SendKeyEvent(true,("Y"),true,game)replicated.Remotes.CommF_:InvokeServer(("UpgradeRace"),("Buy"))VirtualInputService:SendKeyEvent(false,("Y"),true,game)_tp(CFrame.new(-8987.041015625,215.862060546875,5886.71044921875))_rxn=nil 
							local _rxq 
							local _rxr,_rxs,_rxt 
							while true do
								 _rxm+=_rxk 
								if not(_rxk<=(0xE068-0xE068))then
									 _rxq=((1*63)-62)break 
								end 
								if not(_rxm>=_rxl)then
									 break 
								end _rxr=plr.Character 
								if _rxr:FindFirstChild(("RaceEnergy")).Value==((1*9)-8)then
									 _rxq=((2*29)-56)break 
								end _rxs=plr.Character 
								if _rxs:FindFirstChild(("RaceTransformed")).Value~=false then
									 continue 
								end _rxt=GetConnectionEnemies(_rxi)
								if not _rxt then
									 _rxq=(0x384C-0x3849)break 
								end 
								while true do
									 wait()_r1o.Kill(_rxt,_G.AcientOne)
									if _G.AcientOne==false then
										 break 
									elseif _rxt.Humanoid.Health<=(0x198A-0x198A)or not _rxt.Parent then
										 break 
									end 
								end 
							end 
							if _rxq==(0x96A-0x969)then
								 
								if _rxm<=_rxl then
									 
									while true do
										 _rxr=plr.Character 
										if _rxr:FindFirstChild(("RaceEnergy")).Value==((1*41)-40)then
											 _rxn=((1*59)-58)break 
										end _rxs=plr.Character 
										if _rxs:FindFirstChild(("RaceTransformed")).Value==false then
											 _rxt=GetConnectionEnemies(_rxi)
											if not _rxt then
												 _rxn=((2*68)-134)break 
											end 
											local _rxu 
											while true do
												 wait()_r1o.Kill(_rxt,_G.AcientOne)
												if _G.AcientOne==false then
													 break 
												elseif _rxt.Humanoid.Health<=(17655-17655)or not _rxt.Parent then
													 _rxu=(0x2889-0x2888)break 
												end 
											end 
											if _rxu==((1*70)-69)then
												 
												local _rxv 
												while true do
													 _rxm+=_rxk 
													if not(_rxk<=((0*33)-0))then
														 _rxv=((1*91)-90)break 
													end 
													if not(_rxm>=_rxl)then
														 break 
													end _rxr=plr.Character 
													if _rxr:FindFirstChild(("RaceEnergy")).Value==(60688-60687)then
														 _rxv=(40949-40947)break 
													end _rxs=plr.Character 
													if _rxs:FindFirstChild(("RaceTransformed")).Value~=false then
														 continue 
													end _rxt=GetConnectionEnemies(_rxi)
													if not _rxt then
														 _rxv=((3*92)-273)break 
													end 
													while true do
														 wait()_r1o.Kill(_rxt,_G.AcientOne)
														if _G.AcientOne==false then
															 break 
														elseif _rxt.Humanoid.Health<=((0*13)-0)or not _rxt.Parent then
															 break 
														end 
													end 
												end 
												if _rxv==(27064-27063)then
													 
													if _rxm<=_rxl then
														 continue 
													end 
												else 
												if _rxv==(60311-60309)then
													 _rxn=((1*28)-27)
												elseif _rxv==(5557-5554)then
													 _rxn=(0xB7FF-0xB7FD)
												end break 
											end 
										else 
										local _rxw 
										while true do
											 _rxm+=_rxk 
											if not(_rxk<=(65380-65380))then
												 _rxw=(0xBF66-0xBF65)break 
											end 
											if not(_rxm>=_rxl)then
												 break 
											end _rxr=plr.Character 
											if _rxr:FindFirstChild(("RaceEnergy")).Value==((1*36)-35)then
												 _rxw=(55344-55342)break 
											end _rxs=plr.Character 
											if _rxs:FindFirstChild(("RaceTransformed")).Value~=false then
												 continue 
											end _rxt=GetConnectionEnemies(_rxi)
											if not _rxt then
												 _rxw=(11757-11754)break 
											end 
											while true do
												 wait()_r1o.Kill(_rxt,_G.AcientOne)
												if _G.AcientOne==false then
													 break 
												elseif _rxt.Humanoid.Health<=(23683-23683)or not _rxt.Parent then
													 break 
												end 
											end 
										end 
										if _rxw==(62202-62201)then
											 
											if _rxm<=_rxl then
												 continue 
											end 
										else 
										if _rxw==(0x6A5C-0x6A5A)then
											 _rxn=(0x9088-0x9087)
										elseif _rxw==(0xA909-0xA906)then
											 _rxn=((2*30)-58)
										end break 
									end 
								end 
							else 
							local _rxx 
							while true do
								 _rxm+=_rxk 
								if not(_rxk<=((0*54)-0))then
									 _rxx=((1*25)-24)break 
								end 
								if not(_rxm>=_rxl)then
									 break 
								end _rxr=plr.Character 
								if _rxr:FindFirstChild(("RaceEnergy")).Value==((1*69)-68)then
									 _rxx=((2*41)-80)break 
								end _rxs=plr.Character 
								if _rxs:FindFirstChild(("RaceTransformed")).Value~=false then
									 continue 
								end _rxt=GetConnectionEnemies(_rxi)
								if not _rxt then
									 _rxx=(0xC8EF-0xC8EC)break 
								end 
								while true do
									 wait()_r1o.Kill(_rxt,_G.AcientOne)
									if _G.AcientOne==false then
										 break 
									elseif _rxt.Humanoid.Health<=(0xEAA6-0xEAA6)or not _rxt.Parent then
										 break 
									end 
								end 
							end 
							if _rxx==(31216-31215)then
								 
								if _rxm<=_rxl then
									 continue 
								end 
							else 
							if _rxx==(55730-55728)then
								 _rxn=((1*36)-35)
							elseif _rxx==(0x8584-0x8581)then
								 _rxn=(0x5865-0x5863)
							end break 
						end 
					end break 
				end 
			end 
		elseif _rxq==((2*16)-30)then
			 _rxn=((1*11)-10)
		elseif _rxq==(550-547)then
			 _rxn=(0x9F00-0x9EFE)
		end 
	until _rxn~=(13725-13724)
	if _rxn==((2*7)-12)then
		 _tp(CFrame.new(-9495.6806640625,453.58624267578125,5977.3486328125))continue 
	end break 
end 
end 
end)
end 
end)
end do
	 raceTrialsSection:AddButton({Name=("Teleport to Temple of Time"),Callback=
	function()
		if plr.Character then
			 
			if plr.Character:FindFirstChild(("HumanoidRootPart"))then
				 
				local _rxy=CFrame.new(-7754.033203125,2998.953857421875,-404.75357055664062)_tp(_rxy)
			end 
		end 
	end})
end raceTrialsSection:AddButton({Name=("Teleport to Ancient One"),Callback=
function()
	if plr.Character then
		 
		if plr.Character:FindFirstChild(("HumanoidRootPart"))then
			 
			local _rxz=CFrame.new(-5071.541015625,314.5412902832,-3151.1098632812)_tp(_rxz)
		end 
	end 
end})do
	 raceTrialsSection:AddButton({Name=("Teleport to Ancient Clock"),Callback=
	function()
		if plr.Character then
			 
			if plr.Character:FindFirstChild(("HumanoidRootPart"))then
				 
				local _ry0=CFrame.new(-12471.169921875,374.94024658203,-7551.677734375)_tp(_ry0)
			end 
		end 
	end})
end do
	 Doors=raceTrialsSection:AddToggle({Name=("Auto Teleport to Race Doors"),Default=false,Callback=
	function(_ry1)_G.TPDoor=_ry1 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.TPDoor then
					 
					if tostring(plr.Data.Race.Value)==("Mink")then
						 _tp(CFrame.new(29020.66015625,14889.4267578125,-379.26828002929688))
					elseif tostring(plr.Data.Race.Value)==("Fishman")then
						 _tp(CFrame.new(28224.056640625,14889.4267578125,-210.58720397949219))
					elseif tostring(plr.Data.Race.Value)==("Cyborg")then
						 _tp(CFrame.new(28492.4140625,14894.4267578125,-422.11001586914062))
					elseif tostring(plr.Data.Race.Value)==("Skypiea")then
						 _tp(CFrame.new(28967.408203125,14918.0751953125,234.31198120117188))
					elseif tostring(plr.Data.Race.Value)==("Ghoul")then
						 _tp(CFrame.new(28672.720703125,14889.1279296875,454.59616088867188))
					elseif tostring(plr.Data.Race.Value)==("Human")then
						 _tp(CFrame.new(29237.294921875,14889.4267578125,-206.94955444335938))
					end 
				end 
			end)
		end 
	end)
end Trials=raceTrialsSection:AddToggle({Name=("Auto Complete Trial Race"),Default=false,Callback=
function(_ry2)_G.Complete_Trials=_ry2 
end})GetSeaBeastTrial=
function()
	if not workspace.Map:FindFirstChild(("FishmanTrial"))then
		 
		return nil 
	end 
	if workspace._WorldOrigin.Locations:FindFirstChild(("Trial of Water"))then
		 FishmanTrial=workspace._WorldOrigin.Locations:FindFirstChild(("Trial of Water"))
	end 
	if FishmanTrial then
		 
		for _ry3,_ry4 in pairs(workspace.SeaBeasts:GetChildren())do
			 
			if _ry4:FindFirstChild(("HumanoidRootPart"))and(_ry4.HumanoidRootPart.Position-FishmanTrial.Position).Magnitude<=((1500*90)-133500)and _ry4.Health.Value>((0*57)-0)then
				 
				return _ry4 
			end 
		end 
	end 
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Complete_Trials and tostring(plr.Data.Race.Value)==("Mink")then
				 notween(workspace.Map.MinkTrial.Ceiling.CFrame*CFrame.new(((0*76)-0),-((20*71)-1400),((0*21)-0)))
			end 
		end)
	end 
end)do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.Complete_Trials and tostring(plr.Data.Race.Value)==("Fishman")and GetSeaBeastTrial()then
					 
					while true do
						 task.wait()_rc(
						function()_tp(CFrame.new(GetSeaBeastTrial().HumanoidRootPart.Position.X,game:GetService(("Workspace")).Map[("WaterBase-Plane")].Position.Y+(0xD2F-0xC03),GetSeaBeastTrial().HumanoidRootPart.Position.Z))
						end)MousePos=GetSeaBeastTrial().HumanoidRootPart.Position Useskills(("Melee"),("Z"))Useskills(("Melee"),("X"))Useskills(("Melee"),("C"))wait(0.1)Useskills(("Sword"),("Z"))Useskills(("Sword"),("X"))wait(0.1)Useskills(("Blox Fruit"),("Z"))Useskills(("Blox Fruit"),("X"))Useskills(("Blox Fruit"),("C"))wait(0.1)Useskills(("Gun"),("Z"))Useskills(("Gun"),("X"))
						if _G.Complete_Trials==false then
							 break 
						elseif not GetSeaBeastTrial()then
							 break 
						end 
					end 
				end 
			end)
		end 
	end)
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Complete_Trials and tostring(plr.Data.Race.Value)==("Cyborg")then
				 _tp(workspace.Map.CyborgTrial.Floor.CFrame*CFrame.new((15832-15832),(44836-44336),((0*89)-0)))
			end 
		end)
	end 
end)do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.Complete_Trials and tostring(plr.Data.Race.Value)==("Skypiea")then
					 notween(workspace.Map.SkyTrial.Model.FinishPart.CFrame)
				end 
			end)
		end 
	end)
end _rc(
function()
	while wait(0.1)do
		 pcall(
		function()
			if _G.Complete_Trials and(tostring(plr.Data.Race.Value)==("Human")or tostring(plr.Data.Race.Value)==("Ghoul"))then
				 
				local _ry5=GetConnectionEnemies({("Ancient Vampire"),("Ancient Zombie")})
				if _ry5 then
					 
					while true do
						 wait()_r1o.Kill(_ry5,_G.Complete_Trials)
						if _G.Complete_Trials==false then
							 break 
						elseif not _ry5.Parent or _ry5.Humanoid.Health<=((0*49)-0)then
							 break 
						end 
					end 
				end 
			end 
		end)
	end 
end)do
	 AutoKill=raceTrialsSection:AddToggle({Name=("Auto Kill Player After Trial"),Default=false,Callback=
	function(_ry6)_G.Defeating=_ry6 
	end})
end do
	 _rc(
	function()
		while task.wait(Sec)do
			 pcall(
			function()
				if _G.Defeating then
					 
					for _ry7,_ry8 in pairs(workspace.Characters:GetChildren())do
						 
						if _ry8.Name~=plr.Name and _ry8.Humanoid.Health>((0*21)-0)and _ry8:FindFirstChild(("HumanoidRootPart"))and _ry8.Parent and(Root.Position-_ry8.HumanoidRootPart.Position).Magnitude<=(0x34AA-0x33B0)then
							 
							while true do
								 task.wait()EquipWeapon(_G.SelectWeapon)_tp(_ry8.HumanoidRootPart.CFrame*CFrame.new(((0*72)-0),(0xFFDF-0xFFDF),((15*89)-1320)))sethiddenproperty(plr,("SimulationRadius"),math.huge)
								if _G.Defeating==false then
									 break 
								elseif _ry8.Humanoid.Health<=((0*4)-0)or not _ry8.Parent or not _ry8:FindFirstChild(("HumanoidRootPart"))or not _ry8:FindFirstChild(("Humanoid"))then
									 break 
								end 
							end 
						end 
					end 
				end 
			end)
		end 
	end)
end dojoQuestSection=_r4.Prehistoric:CreateSection({Name=("Dojo Quest")})do
	 dojoQuestSection:AddButton({Name=("Dojo Quest"),Callback=
	function()replicated.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(5661.5322265625,1013.0907592773438,-334.96499633789062))_tp(CFrame.new(5814.42724609375,1208.3267822265625,884.57855224609375))
	end})
end do
	 DojoQ=dojoQuestSection:AddToggle({Name=("Auto Dojo Trainer"),Default=false,Callback=
	function()
	end})
end do
	 printBeltName=
	function(_ry9)
		if type(_ry9)==("table")and _ry9.Quest.BeltName then
			 
			return _ry9.Quest.BeltName 
		end 
	end 
end _rc(
function()
	while wait(Sec)do
		 
		if _G.Dojoo then
			 pcall(
			function()
				local _rya=replicated.Modules.Net:FindFirstChild(("RF/InteractDragonQuest")):InvokeServer(unpack({{NPC=("Dojo Trainer"),Command=("RequestQuest")}}))
				local _ryb=printBeltName(_rya)
				if dojoStepStarted==false and not(_rya or _ryb)then
					 _tp(CFrame.new(5865.0234375,1208.3154296875,871.15185546875))dojoStepStarted=true 
				elseif dojoStepStarted==true and(CFrame.new(5865.0234375,1208.3154296875,871.15185546875).Position-plr.Character.HumanoidRootPart.Position).Magnitude<=((50*21)-1000)then
					 
					if _ryb==("White")then
						 
						local _ryc=GetConnectionEnemies(("Skull Slayer"))
						if _ryc then
							 
							while true do
								 task.wait()_r1o.Kill(_ryc,_G.Dojoo)
								if _rya then
									 
									if not _G.Dojoo or not _r1o.Alive(_ryc)then
										 break 
									end 
								else break 
							end 
						end 
					else _tp(CFrame.new(-16759.58984375,71.283767700195312,1595.3399658203125))
				end 
			elseif _ryb==("Yellow")then
				 
				while true do
					 task.wait()_G.SeaBeast1=true _G.TerrorShark=true _G.Shark=true _G.Piranha=true _G.MobCrew=true _G.FishBoat=true _G.SailBoats=true 
					if _G.Dojoo then
						 
						if not _rya then
							 break 
						end 
					else break 
				end 
			end _G.SeaBeast1=false _G.TerrorShark=false _G.Shark=false _G.Piranha=false _G.MobCrew=false _G.FishBoat=false _G.SailBoats=false 
		elseif _ryb==("Green")then
			 
			while true do
				 task.wait()_G.SailBoats=true 
				if _G.Dojoo then
					 
					if not _rya then
						 break 
					end 
				else break 
			end 
		end _G.SailBoats=false 
	elseif _ryb==("Purple")then
		 
		while true do
			 task.wait()_G.FarmEliteHunt=true 
			if _G.Dojoo then
				 
				if not _rya then
					 break 
				end 
			else break 
		end 
	end _G.FarmEliteHunt=false 
elseif _ryb==("Red")then
	 
	while true do
		 task.wait()_G.SailBoats=true _G.FishBoat=true 
		if _G.Dojoo then
			 
			if not _rya then
				 break 
			end 
		else break 
	end 
end _G.SailBoats=false _G.FishBoat=false 
elseif _ryb==("Black")then
	 
	repeat task.wait()
		local _ryd 
		if workspace.Map:FindFirstChild(("PrehistoricIsland"))then
			 _G.Prehis_Find=true _ryd=workspace.Map.PrehistoricIsland.Core.ActivationPrompt 
			if _ryd:FindFirstChild(("ProximityPrompt"),true)then
				 _G.Prehis_Skills=false _G.Prehis_Find=true 
			else _G.Prehis_Skills=true _G.Prehis_Find=false 
		end 
	elseif workspace._WorldOrigin.Locations:FindFirstChild(("Prehistoric Island"))then
		 _G.Prehis_Find=true _ryd=workspace.Map.PrehistoricIsland.Core.ActivationPrompt 
		if _ryd:FindFirstChild(("ProximityPrompt"),true)then
			 _G.Prehis_Skills=false _G.Prehis_Find=true 
		else _G.Prehis_Skills=true _G.Prehis_Find=false 
	end 
	if not _G.Dojoo or not _rya then
		 break 
	end 
else _G.Prehis_Find=true _G.Prehis_Skills=false 
end 
until not _G.Dojoo or not _rya _G.Prehis_Find=false _G.Prehis_Skills=false 
elseif _ryb==("Orange")or _ryb==("Blue")then
	 
	return nil 
end 
end 
if not _rya then
	 dojoStepStarted=false replicated.Modules.Net:FindFirstChild(("RF/InteractDragonQuest")):InvokeServer(unpack({{NPC=("Dojo Trainer"),Command=("ClaimQuest")}}))
end 
end)
end 
end 
end)do
	 BlazeEM=dojoQuestSection:AddToggle({Name=("Auto Dragon Hunter"),Default=false,Callback=
	function(_rye)_G.FarmBlazeEM=_rye 
	end})
end do
	 checkQuesta=
	function()
		local _ryf={{Context=("Check")}}
		local _ryg pcall(
		function()game:GetService(("ReplicatedStorage")):WaitForChild(("Modules")):WaitForChild(("Net")):WaitForChild(("RF/DragonHunter")):InvokeServer(unpack({{Context=("RequestQuest")}}))
		end)
		local _ryh=pcall(
		function()_ryg=game:GetService(("ReplicatedStorage")):WaitForChild(("Modules")):WaitForChild(("Net")):WaitForChild(("RF/DragonHunter")):InvokeServer(unpack(_ryf))
		end)
		local _ryi=false 
		local _ryj 
		local _ryk 
		local _ryl 
		if _ryg and _ryg.Text then
			 _ryi=true 
			local _rym=_ryg.Text 
			if string.find(tostring(_rym),("Defeat"))then
				 _ryl=(22497-22496)
				local _ryn=string.sub(tostring(_rym),((8*91)-720),(40820-40811))_ryj=tonumber(_ryn)
				for _ryo,_ryp in pairs({("Hydra Enforcer"),("Venomous Assailant")})do
					 
					if string.find(_rym,_ryp)then
						 _ryk=_ryp break 
					end 
				end 
			elseif string.find(tostring(_rym),("Destroy"))then
				 _ryj=(18731-18721)_ryl=(0x8D36-0x8D34)_ryk=nil 
			end 
		end 
		return _ryi,_ryk,_ryj,_ryl 
	end 
end BackTODoJo=
function()
	for _ryq,_ryr in pairs(game:GetService(("Players")).LocalPlayer.PlayerGui.Notifications:GetChildren())do
		 
		if _ryr.Name==("NotificationTemplate")and string.find(_ryr.Text,("Head back to the Dojo to complete more tasks"))then
			 
			return true 
		end 
	end 
	return false 
end DragonMobClear=
function(_rys,_ryt,_ryu)
	if workspace.Enemies:FindFirstChild(_ryt)then
		 
		for _ryv,_ryw in pairs(workspace.Enemies:GetChildren())do
			 
			if _ryw.Name==_ryt and _r1o.Alive(_ryw)and _rys then
				 _r1o.Kill(_ryw,_rys)
			end 
		end 
	else _tp(_ryu)
end 
end do
	 _rc(
	function()
		while wait()do
			 
			if _G.FarmBlazeEM then
				 pcall(
				function()
					local _ryx,_ryy,_ryz,_rz0=checkQuesta()
					if _ryx~=true or BackTODoJo()then
						 _tp(CFrame.new((0x77F4-0x613F),((1208*5)-4832),(0x3ED-0x79)))DragonMobClear(false,nil,nil)
					elseif _rz0==((1*52)-51)then
						 
						if _ryy==("Hydra Enforcer")or _ryy==("Venomous Assailant")then
							 
							while true do
								 wait()DragonMobClear(true,_ryy,CFrame.new(4620.61572265625,1002.2954711914062,399.08688354492188))
								if _G.FarmBlazeEM then
									 
									if BackTODoJo()then
										 break 
									end 
								else break 
							end 
						end 
					end 
				elseif _rz0==(10817-10815)then
					 
					if workspace.Map.Waterfall.IslandModel:FindFirstChild(("Meshes/bambootree"),true)then
						 
						repeat wait()_rc(
							function()_tp(workspace.Map.Waterfall.IslandModel:FindFirstChild(("Meshes/bambootree"),true).CFrame*CFrame.new(((4*52)-204),(25509-25509),(0x242F-0x242F)))
							end)
							if(workspace.Map.Waterfall.IslandModel:FindFirstChild(("Meshes/bambootree"),true).Position-Root.Position).Magnitude<=((200*14)-2600)then
								 MousePos=workspace.Map.Waterfall.IslandModel:FindFirstChild(("Meshes/bambootree"),true).Position Useskills(("Melee"),("Z"))Useskills(("Melee"),("X"))Useskills(("Melee"),("C"))wait(0.5)Useskills(("Sword"),("Z"))Useskills(("Sword"),("X"))wait(0.5)Useskills(("Blox Fruit"),("Z"))Useskills(("Blox Fruit"),("X"))Useskills(("Blox Fruit"),("C"))wait(0.5)Useskills(("Gun"),("Z"))Useskills(("Gun"),("X"))
							end 
						until not _G.FarmBlazeEM or BackTODoJo()
					end 
				end 
			end)
		end 
	end 
end)
end _rc(
function()
	while wait(0.1)do
		 
		if _G.FarmBlazeEM then
			 pcall(
			function()
				if workspace.EmberTemplate:FindFirstChild(("Part"))then
					 game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=workspace.EmberTemplate.Part.CFrame 
				end 
			end)
		end 
	end 
end)dragoTrialSection=_r4.Prehistoric:CreateSection({Name=("Drago Trial")})do
	 GetQuestDracoLevel=
	function()
		return replicated.Modules.Net:FindFirstChild(("RF/InteractDragonQuest")):InvokeServer(unpack({{NPC=("Dragon Wizard"),Command=("Upgrade")}}))
	end 
end Toggle=dragoTrialSection:AddToggle({Name=("Tween To Upgrade Droco Trial"),Default=false,Callback=
function(_rz1)_G.UPGDrago=_rz1 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.UPGDrago then
					 
					if GetQuestDracoLevel()==false then
						 
						return nil 
					end 
					if GetQuestDracoLevel()==true then
						 
						if(CFrame.new(5814.42724609375,1208.3267822265625,884.57855224609375).Position-Root.Position).Magnitude>=((300*13)-3600)then
							 _tp(CFrame.new(5814.42724609375,1208.3267822265625,884.57855224609375))
						else _tp(CFrame.new(5814.42724609375,1208.3267822265625,884.57855224609375))replicated.Modules.Net:FindFirstChild(("RF/InteractDragonQuest")):InvokeServer(unpack({{NPC=("Dragon Wizard"),Command=("Upgrade")}}))
					end 
				end 
			end 
		end)
	end 
end)
end do
	 Toggle=dragoTrialSection:AddToggle({Name=("Auto Drago (V1)"),Default=false,Callback=
	function(_rz2)_G.DragoV1=_rz2 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.DragoV1 and GetM(("Dragon Egg"))<=(0x7D78-0x7D78)then
					 
					while true do
						 wait()_G.Prehis_Find=true _G.Prehis_Skills=true _G.Prehis_DE=true 
						if _G.DragoV1 then
							 
							if GetM(("Dragon Egg"))>=(34525-34524)then
								 break 
							end 
						else break 
					end 
				end _G.Prehis_Find=false _G.Prehis_Skills=false _G.Prehis_DE=false 
			end 
		end)
	end 
end)
end do
	 fireflower=dragoTrialSection:AddToggle({Name=("Auto Drago (V2)"),Default=false,Callback=
	function(_rz3)_G.AutoFireFlowers=_rz3 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.AutoFireFlowers then
				 
				local _rz4=workspace:FindFirstChild(("FireFlowers"))
				local _rz5=GetConnectionEnemies(("Forest Pirate"))
				if _rz5 then
					 
					while true do
						 wait()_r1o.Kill(_rz5,_G.AutoFireFlowers)
						if _G.AutoFireFlowers then
							 
							if not _rz5.Parent or _rz5.Humanoid.Health<=(20490-20490)or _rz4 then
								 break 
							end 
						else break 
					end 
				end 
			else _tp(CFrame.new(-13206.452148438,425.89199829102,-7964.5537109375))
		end 
		if _rz4 then
			 
			for _rz6,_rz7 in pairs(_rz4:GetChildren())do
				 
				if _rz7:IsA(("Model"))and _rz7.PrimaryPart then
					 
					local _rz8=_rz7.PrimaryPart.Position 
					if(_rz8-game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude<=(32558-32458)then
						 VirtualInputService:SendKeyEvent(true,("E"),true,game)wait(1.5)VirtualInputService:SendKeyEvent(false,("E"),true,game)
					else _tp(CFrame.new(_rz8))
				end 
			end 
		end 
	end 
end 
end 
end)
end Toggle=dragoTrialSection:AddToggle({Name=("Auto Drago"),Default=false,Callback=
function(_rz9)_G.DragoV3=_rz9 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.DragoV3 then
					 
					repeat wait()_G.DangerSc=("Lv Infinite")_G.SailBoats=true _G.TerrorShark=true 
					until not _G.DragoV3 _G.DangerSc=("Lv 1")_G.SailBoats=false _G.TerrorShark=false 
				end 
			end)
		end 
	end)
end do
	 Toggle=dragoTrialSection:AddToggle({Name=("Auto Relic Drago Trial [Beta]"),Default=false,Callback=
	function(_rza)_G.Relic123=_rza 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.Relic123 then
				 pcall(
				function()
					if workspace.Map:FindFirstChild(("DracoTrial"))then
						 replicated.Remotes.DracoTrial:InvokeServer()wait(0.5)
						while true do
							 wait()_tp(CFrame.new(-39934.9765625,10685.359375,22999.34375))
							if _G.Relic123 then
								 
								if Root.Position==CFrame.new(-39934.9765625,10685.359375,22999.34375).Position then
									 break 
								end 
							else break 
						end 
					end 
					while true do
						 wait()_tp(CFrame.new(-40511.25390625,9376.4013671875,23458.37890625))
						if _G.Relic123 then
							 
							if Root.Position==CFrame.new(-40511.25390625,9376.4013671875,23458.37890625).Position then
								 break 
							end 
						else break 
					end 
				end wait(2.5)
				while true do
					 wait()_tp(CFrame.new(-39914.65625,10685.384765625,23000.177734375))
					if _G.Relic123 then
						 
						if Root.Position==CFrame.new(-39914.65625,10685.384765625,23000.177734375).Position then
							 break 
						end 
					else break 
				end 
			end 
			while true do
				 wait()_tp(CFrame.new(-40045.83203125,9376.3984375,22791.287109375))
				if _G.Relic123 then
					 
					if Root.Position==CFrame.new(-40045.83203125,9376.3984375,22791.287109375).Position then
						 break 
					end 
				else break 
			end 
		end wait(2.5)
		while true do
			 wait()_tp(CFrame.new(-39908.5,10685.4052734375,22990.04296875))
			if _G.Relic123 then
				 
				if Root.Position==CFrame.new(-39908.5,10685.4052734375,22990.04296875).Position then
					 break 
				end 
			else break 
		end 
	end 
	while true do
		 wait()_tp(CFrame.new(-39609.5,9376.400390625,23472.94335975))
		if _G.Relic123 then
			 
			if Root.Position==CFrame.new(-39609.5,9376.400390625,23472.94335975).Position then
				 break 
			end 
		else break 
	end 
end 
else 
local _rzb=workspace.Map.PrehistoricIsland:FindFirstChild(("TrialTeleport"))
if _rzb then
	 
	if _rzb:IsA(("Part"))then
		 _tp(CFrame.new(_rzb.Position))
	end 
end 
end 
end)
end 
end 
end)
end Toggle=dragoTrialSection:AddToggle({Name=("Auto Train Drago"),Default=false,Callback=
function(_rzc)_G.TrainDrago=_rzc 
end})do
	 
	local _rzd={("Venomous Assailant"),("Hydra Enforcer")}
	local _rze=CFrame.new(4620.61572265625,1002.2954711914062,399.08688354492188)_rc(
	function()
		while task.wait(Sec)do
			 
			if _G.TrainDrago then
				 pcall(
				function()
					local _rzf=plr.Character 
					local _rzg=_rzf and _rzf:FindFirstChild(("RaceEnergy"))
					local _rzh=_rzf and _rzf:FindFirstChild(("RaceTransformed"))
					if not _rzg or not _rzh then
						 
						return 
					end 
					if _rzg.Value==(0xF537-0xF536)then
						 VirtualInputService:SendKeyEvent(true,("Y"),true,game)VirtualInputService:SendKeyEvent(false,("Y"),true,game)replicated.Remotes.CommF_:InvokeServer(("UpgradeRace"),("Buy"),((2*70)-138))_tp(_rze)
					elseif not _rzh.Value then
						 
						local _rzi=GetConnectionEnemies(_rzd)
						if _rzi then
							 _r1o.Kill(_rzi,_G.TrainDrago)
						else _tp(_rze)
					end 
				end 
			end)
		end 
	end 
end)
end dragoTpVolcano=dragoTrialSection:AddToggle({Name=("Tween to Drago Trials"),Default=false,Callback=
function(_rzj)_G.TpDrago_Prehis=_rzj 
end})_rc(
function()
	while wait(Sec)do
		 
		if _G.TpDrago_Prehis then
			 
			local _rzk=workspace.Map.PrehistoricIsland:FindFirstChild(("TrialTeleport"))
			if _rzk and _rzk:IsA(("Part"))then
				 
				local _rzl 
				repeat _tp(CFrame.new(_rzk.Position))_rzl=nil 
					while wait(Sec)do
						 
						if _G.TpDrago_Prehis then
							 _rzk=workspace.Map.PrehistoricIsland:FindFirstChild(("TrialTeleport"))
							if _rzk and _rzk:IsA(("Part"))then
								 _rzl=((1*51)-50)break 
							end 
						end 
					end 
				until _rzl~=(36768-36767)
				return 
			end 
		end 
	end 
end)do
	 bdrago=dragoTrialSection:AddToggle({Name=("Swap Drago Race"),Default=false,Callback=
	function(_rzm)_G.BuyDrago=_rzm 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.BuyDrago then
				 pcall(
				function()
					if(CFrame.new(5814.42724609375,1208.3267822265625,884.57855224609375).Position-Root.Position).Magnitude>=(0xD5B4-0xD488)then
						 _tp(CFrame.new(5814.42724609375,1208.3267822265625,884.57855224609375))
					else _tp(CFrame.new(5814.42724609375,1208.3267822265625,884.57855224609375))replicated.Modules.Net:FindFirstChild(("RF/InteractDragonQuest")):InvokeServer(unpack({{NPC=("Dragon Wizard"),Command=("DragonRace")}}))
				end 
			end)
		end 
	end 
end)
end do
	 UpTalon=dragoTrialSection:AddToggle({Name=("Upgrade Dragon Talon With Uzoth"),Default=false,Callback=
	function(_rzn)_G.DT_Uzoth=_rzn 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.DT_Uzoth then
				 
				local _rzo=CFrame.new(5661.89014,1211.31909,864.836731,0.811413169,-1.36805838e-08,-0.584473014,4.75227395e-08,((1*16)-15),4.25682458e-08,0.584473014,-6.23161966e-08,0.811413169)_tp(_rzo)
				if(_rzo.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=((25*68)-1675)then
					 replicated.Modules.Net[("RF/InteractDragonQuest")]:InvokeServer({NPC=("Uzoth"),Command=("Upgrade")})
				end 
			end 
		end 
	end)
end volcanicCraftingSection=_r4.Prehistoric:CreateSection({Name=("Volcanic Crafting")})volcanicCraftingSection:AddButton({Name=("Craft Dragonheart"),Callback=
function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("Dragonheart"))
end})do
	 volcanicCraftingSection:AddButton({Name=("Craft Dragonstorm"),Callback=
	function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("Dragonstorm"))
	end})
end volcanicCraftingSection:AddButton({Name=("Craft Dino Hood"),Callback=
function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("DinoHood"))
end})do
	 volcanicCraftingSection:AddButton({Name=("Craft T-Rex Skull"),Callback=
	function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("TRexSkull"))
	end})
end prehistoricIslandSection=_r4.Prehistoric:CreateSection({Name=("Prehistoric Island")})do
	 
	local _rzp=prehistoricIslandSection:AddLabel(("\194\143"))_rc(
	function()
		while wait(0.2)do
			 
			if not workspace.Map:FindFirstChild(("PrehistoricIsland"))then
				 
				if not workspace._WorldOrigin.Locations:FindFirstChild(("Prehistoric Island"))then
					 _rzp:Set(("Prehistoric Island : False"))continue 
				end 
			end _rzp:Set(("Prehistoric Island : True"))
		end 
	end)
end do
	 prehistoricIslandSection:AddButton({Name=("Craft Volcanic Magnet"),Callback=
	function()replicated.Modules.Net[("RF/Craft")]:InvokeServer(("PossibleHardcode"),("Volcanic Magnet"))
	end})
end do
	 prehistoricIslandSection:AddToggle({Name=("Craft Volcanic Magnet"),Default=false,Callback=
	function(_rzq)_G.Prehis_Find=_rzq 
	end})
end do
	 _rc(
	function()
		local _rzr=game:GetService(("ReplicatedStorage")).Modules.Net[("RF/Craft")]
		while task.wait(0.3)do
			 
			if getgenv().AutoCraftVolcanic then
				 pcall(
				function()_rzr:InvokeServer(("PossibleHardcode"),("Volcanic Magnet"))
				end)getgenv().AutoCraftVolcanic=false 
			end 
		end 
	end)
end prehistoricIslandSection:AddToggle({Name=("Auto Find Prehistoric Island"),Default=false,Callback=
function(_rzs)_G.Prehis_Find=_rzs 
end})do
	 
	local _rzt _rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				if _G.Prehis_Find then
					 
					local _rzu=plr.Character 
					if not _rzu then
						 
						return 
					end 
					local _rzv=_rzu:FindFirstChild(("HumanoidRootPart"))
					local _rzw=_rzu:FindFirstChild(("Humanoid"))
					if not _rzv or not _rzw or _rzw.Health<=((0*14)-0)then
						 
						return 
					end 
					local _rzx=workspace._WorldOrigin.Locations:FindFirstChild(("Prehistoric Island"),true)
					if _rzx then
						 
						local _rzy=_rzx:FindFirstChild(("HeadTeleport"),true)or _rzx:FindFirstChild(("Teleport_Head"),true)or _rzx:FindFirstChild(("Head"),true)
						if _rzy then
							 
							local _rzz=_rzy.CFrame 
							local _r100=_rzz.Position-_rzz.LookVector*((40*92)-3640)+Vector3.new((57165-57165),((20*15)-280),(0xDE4C-0xDE4C))
							if(_r100-_rzv.Position).Magnitude>(16393-16363)then
								 _tp(CFrame.new(_r100))
							end 
						else 
						local _r101=_rzx.CFrame.Position _tp(CFrame.new(_r101-(_r101-_rzv.Position).Unit*(41489-41239)+Vector3.new(((0*85)-0),(52078-52018),(12761-12761))))
					end 
				else 
				local _r102=CheckBoat()
				if not _r102 then
					 
					local _r103=CFrame.new(-16927.451,9.086,433.864)TeleportToTarget(_r103)
					if(_r103.Position-_rzv.Position).Magnitude<=(59259-59249)then
						 replicated.Remotes.CommF_:InvokeServer(("BuyBoat"),_G.SelectedBoat or("Guardian"))
					end 
					return 
				end 
				if _rzw.Sit==false then
					 _tp(_r102.VehicleSeat.CFrame*CFrame.new(((0*43)-0),(0x3619-0x3618),(48200-48200)))
					return 
				end 
				local _r104=CFrame.new(-(10002073-2073),(0xFCDB-0xFCBC),37016.25)_rzt=_r104 
				if CheckEnemiesBoat()or CheckTerrorShark()or CheckPirateGrandBrigade()then
					 _tp(CFrame.new(-(0x98F6F3-0x6073),((150*79)-11700),37016.25))
				else _tp(_r104)
			end 
		end 
	end 
end)
end 
end)
end do
	 prehistoricIslandSection:AddToggle({Name=("Auto Start Prehistoric Event"),Default=false,Callback=
	function(_r105)_G.AutoStartPrehistoric=_r105 
	end})
end do
	 _rc(
	function()
		while wait()do
			 
			if _G.AutoStartPrehistoric then
				 pcall(
				function()
					if workspace._WorldOrigin.Locations:FindFirstChild(("Prehistoric Island"),true)then
						 
						if workspace.Map:FindFirstChild(("PrehistoricIsland"),true)then
							 
							local _r106=workspace.Map.PrehistoricIsland.Core:FindFirstChild(("ActivationPrompt"),true)
							if _r106 and _r106:FindFirstChild(("ProximityPrompt"))then
								 
								if plr:DistanceFromCharacter(_r106.CFrame.Position)<=((150*33)-4800)then
									 fireproximityprompt(_r106.ProximityPrompt,math.huge)VirtualInputService:SendKeyEvent(true,("E"),true,game)wait(1.5)VirtualInputService:SendKeyEvent(false,("E"),true,game)
								end _tp(_r106.CFrame)
							end 
						end 
					end 
				end)
			end 
		end 
	end)
end do
	 prehistoricIslandSection:AddToggle({Name=("Auto Patch Prehistoric Event"),Default=false,Callback=
	function(_r107)_G.Prehis_Skills=_r107 
	end})
end _rc(
function()
	while wait(0.3)do
		 
		if _G.Prehis_Skills then
			 pcall(
			function()
				local _r108=workspace.Map:FindFirstChild(("PrehistoricIsland"))
				if not _r108 then
					 
					return 
				end 
				for _r109,_r10a in pairs(_r108:GetDescendants())do
					 
					if _r10a:IsA(("BasePart"))or _r10a:IsA(("MeshPart"))then
						 
						if _r10a.Name:lower():find(("lava"))then
							 _r10a:Destroy()
						end 
					end 
				end 
				local _r10b=_r108:FindFirstChild(("Core"))
				if _r10b then
					 
					local _r10c=_r10b:FindFirstChild(("InteriorLava"))
					if _r10c then
						 _r10c:Destroy()
					end 
				end 
				local _r10d=_r108:FindFirstChild(("TrialTeleport"))
				for _r10e,_r10f in pairs(_r108:GetDescendants())do
					 
					if _r10f.Name==("TouchInterest")and(not _r10d or not _r10f:IsDescendantOf(_r10d))then
						 _r10f.Parent:Destroy()
					end 
				end 
			end)
		end 
	end 
end)_rc(
function()
	while wait(Sec)do
		 
		if _G.Prehis_Skills then
			 pcall(
			function()
				local _r10g=GetConnectionEnemies(("Lava Golem"))
				if _r10g and _r10g:FindFirstChild(("Humanoid"))then
					 
					while true do
						 wait(0.1)_r1o.Kill(_r10g,true)_r10g.Humanoid:ChangeState((22649-22634))
						if _G.Prehis_Skills then
							 
							if not _r10g.Parent or _r10g.Humanoid.Health<=(0x9CB7-0x9CB7)then
								 break 
							end 
						else break 
					end 
				end 
			end 
		end)
	end 
end 
end)do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.Prehis_Skills then
				 pcall(
				function()
					local _r10h=workspace.Map:FindFirstChild(("PrehistoricIsland"))
					if not _r10h then
						 
						return 
					end 
					local _r10i=_r10h:FindFirstChild(("Core"))
					if not _r10i then
						 
						return 
					end 
					local _r10j=_r10i:FindFirstChild(("VolcanoRocks"))
					if not _r10j then
						 
						return 
					end 
					for _r10k,_r10l in pairs(_r10j:GetChildren())do
						 
						local _r10m=_r10l:FindFirstChild(("VFXLayer"))
						local _r10n=_r10m and _r10m:FindFirstChild(("At0"))
						local _r10o=_r10n and _r10n:FindFirstChild(("Glow"))
						if _r10o and _r10o.Enabled then
							 
							repeat wait(0.1)_tp(_r10m.CFrame)
								if plr:DistanceFromCharacter(_r10m.CFrame.Position)<=(38389-38239)then
									 MousePos=_r10m.CFrame.Position Useskills(("Melee"),("Z"))wait(0.4)Useskills(("Melee"),("X"))wait(0.4)Useskills(("Melee"),("C"))wait(0.4)Useskills(("Blox Fruit"),("Z"))wait(0.4)Useskills(("Blox Fruit"),("X"))wait(0.4)Useskills(("Blox Fruit"),("C"))
								end 
							until not _G.Prehis_Skills or not _r10o.Enabled 
						end 
					end 
				end)
			end 
		end 
	end)
end Kaura=prehistoricIslandSection:AddToggle({Name=("Kill Aura"),Default=false,Callback=
function(_r10p)_G.KillAuraFull=_r10p 
end})_rc(
function()
	while task.wait((51937-51935))do
		 
		if _G.KillAuraFull then
			 
			local _r10q 
			repeat pcall(
				function()
					local _r10r=game.Players.LocalPlayer 
					local _r10s=_r10r.Character 
					local _r10t=_r10s and _r10s:FindFirstChild(("HumanoidRootPart"))
					if not _r10t then
						 
						return 
					end sethiddenproperty(_r10r,("SimulationRadius"),math.huge)
					for _r10u,_r10v in pairs(workspace.Enemies:GetChildren())do
						 
						if _r10v:FindFirstChild(("Humanoid"))and _r10v:FindFirstChild(("HumanoidRootPart"))and(_r10v.HumanoidRootPart.Position-_r10t.Position).Magnitude<=(25711-25211)and _r10v.Humanoid.Health>(0x624B-0x624B)then
							 _r10v.Humanoid.Health=(55855-55855)_r10v.HumanoidRootPart.CanCollide=false _r10v:BreakJoints()
						end 
					end 
				end)_r10q=nil 
				while task.wait(((2*94)-186))do
					 
					if _G.KillAuraFull then
						 _r10q=((1*60)-59)break 
					end 
				end 
			until _r10q~=(6344-6343)
			return 
		end 
	end 
end)Vocan=prehistoricIslandSection:AddToggle({Name=("Auto Collect Dino Bones"),Default=false,Callback=
function(_r10w)_G.Prehis_DB=_r10w 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Prehis_DB then
				 
				if workspace:FindFirstChild(("DinoBone"))then
					 
					for _r10x,_r10y in pairs(workspace:GetChildren())do
						 
						if _r10y.Name==("DinoBone")then
							 _tp(_r10y.CFrame)
						end 
					end 
				end 
			end 
		end)
	end 
end)do
	 Vocan=prehistoricIslandSection:AddToggle({Name=("Auto Collect Dragon Eggs"),Default=false,Callback=
	function(_r10z)_G.Prehis_DE=_r10z 
	end})
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Prehis_DE then
				 
				if workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:FindFirstChild(("DragonEgg"))then
					 _tp(workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs:FindFirstChild(("DragonEgg")).Molten.CFrame)fireproximityprompt(workspace.Map.PrehistoricIsland.Core.SpawnedDragonEggs.DragonEgg.Molten.ProximityPrompt,(0xFB00-0xFAE2))
				end 
			end 
		end)
	end 
end)do
	 Toggle=prehistoricIslandSection:AddToggle({Name=("Auto Reset When Complete Volcano"),Default=false,Callback=
	function(_r110)_G.ResetPH=_r110 
	end})
end _rc(
function()
	if wait(Sec)then
		 
		repeat pcall(
			function()
				if _G.ResetPH then
					 
					local _r111=workspace.Map.PrehistoricIsland:FindFirstChild(("TrialTeleport"))
					if _r111 and _r111:FindFirstChild(("TouchInterest"))then
						 plr.Character.Humanoid.Health=((0*63)-0)
					elseif workspace:FindFirstChild(("DinoBone"))then
						 
						for _r112,_r113 in pairs(workspace:GetChildren())do
							 
							if _r113.Name==("DinoBone")then
								 _tp(_r113.CFrame)
							end 
						end 
					end 
				end 
			end)
		until not wait(Sec)
	end 
end)seaEventSettingSailSection=_r4.SeaEvent:CreateSection({Name=("Sea Event / Setting Sail")})getgenv().SetSpeedBoat=(50029-49729)_rc(
function()_rf(game:GetService(("RunService")).RenderStepped,
	function()
		if getgenv().SpeedBoat then
			 
			local _r114=game:GetService(("Players")).LocalPlayer 
			if _r114.Character then
				 
				if _r114.Character:FindFirstChild(("Humanoid"))and _r114.Character.Humanoid.Sit then
					 
					for _r115,_r116 in pairs(game:GetService(("Workspace")).Boats:GetChildren())do
						 
						local _r117=_r116:FindFirstChildWhichIsA(("VehicleSeat"))
						if _r117 then
							 _r117.MaxSpeed=getgenv().SetSpeedBoat 
						end 
					end 
				end 
			end 
		end 
	end)
end)seaEventSettingSailSection:AddButton({Name=("Remove Lighting Effect"),Callback=
function()pcall(
	function()game.Lighting.BaseAtmosphere:Destroy()
	end)
end})do
	 seaEventSettingSailSection:AddToggle({Name=("Ship Speed Modifier"),Default=false,Callback=
	function(_r118)getgenv().SpeedBoat=_r118 
	end})
end seaEventSettingSailSection:AddSlider({Name=("Ship Speed"),Min=(21459-21459),Max=(0x195D-0x1575),Default=(0x2234-0x2108),Increment=(0x219E-0x219D),Callback=
function(_r119)getgenv().SetSpeedBoat=_r119 
end})do
	 seaEventSettingSailSection:AddToggle({Name=("Auto Press W"),Default=false,Callback=
	function(_r11a)getgenv().AutoPressW=_r11a 
	end})
end do
	 _rc(
	function()
		while wait()do
			 pcall(
			function()
				if getgenv().AutoPressW then
					 
					if game.Players.LocalPlayer.Character:WaitForChild(("Humanoid")).Sit==true then
						 game:GetService(("VirtualInputManager")):SendKeyEvent(true,("W"),true,game)task.wait(0.1)game:GetService(("VirtualInputManager")):SendKeyEvent(false,("W"),true,game)
					end 
				end 
			end)
		end 
	end)
end do
	 seaEventSettingSailSection:AddToggle({Name=("No Clip Ship"),Default=false,Callback=
	function(_r11b)getgenv().NoClipShip=_r11b 
	end})
end do
	 _rc(
	function()
		while wait()do
			 pcall(
			function()
				for _r11c,_r11d in pairs(game:GetService(("Workspace")).Boats:GetChildren())do
					 
					for _r11e,_r11f in pairs(_r11d:GetDescendants())do
						 
						if _r11f:IsA(("BasePart"))then
							 
							if getgenv().NoClipShip or getgenv().FindPrehistoric then
								 _r11f.CanCollide=false 
							else _r11f.CanCollide=true 
						end 
					end 
				end 
			end 
		end)
	end 
end)
end craftingItemsSection=_r4.SeaEvent:CreateSection({Name=("Crafting Items")})do
	 craftingItemsSection:AddButton({Name=("Craft SharkTooth"),Callback=
	function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("SharkTooth"))
	end})
end craftingItemsSection:AddButton({Name=("Craft TerrorJaw"),Callback=
function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("TerrorJaw"))
end})do
	 craftingItemsSection:AddButton({Name=("Craft SharkAnchor"),Callback=
	function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("SharkAnchor"))
	end})
end craftingItemsSection:AddButton({Name=("Craft LeviathanCrown"),Callback=
function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("LeviathanCrown"))
end})craftingItemsSection:AddButton({Name=("Craft LeviathanShield"),Callback=
function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("LeviathanShield"))
end})do
	 craftingItemsSection:AddButton({Name=("Craft LeviathanBoat"),Callback=
	function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("LeviathanBoat"))
	end})
end craftingItemsSection:AddButton({Name=("Craft LegendaryScroll"),Callback=
function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("LegendaryScroll"))
end})do
	 craftingItemsSection:AddButton({Name=("Craft MythicalScroll"),Callback=
	function()replicated.Remotes.CommF_:InvokeServer(("CraftItem"),("Craft"),("MythicalScroll"))
	end})
end chooseSeaEventSection=_r4.SeaEvent:CreateSection({Name=("Choose Sea Event")})do
	 Q=_rm(chooseSeaEventSection,{Name=("Select Boats"),Options={("Guardian"),("PirateGrandBrigade"),("MarineGrandBrigade"),("PirateBrigade"),("MarineBrigade"),("PirateSloop"),("MarineSloop"),("Beast Hunter")},Default=(0x6F78-0x6F77),Callback=
	function(_r11g)_G.SelectedBoat=_r11g 
	end})
end chooseSeaEventSection:AddButton({Name=("Buy Boats"),Callback=
function()replicated.Remotes.CommF_:InvokeServer(("BuyBoat"),_G.SelectedBoat)
end})Q=_rm(chooseSeaEventSection,{Name=("Select Sea Level"),Options={("Lv 1"),("Lv 2"),("Lv 3"),("Lv 4"),("Lv 5"),("Lv 6"),("Lv Infinite")},Default=(0xA4B9-0xA4B8),Callback=
function(_r11h)_G.DangerSc=_r11h 
end})Q=chooseSeaEventSection:AddToggle({Name=("Auto Sail Boat"),Default=false,Callback=
function(_r11i)_G.SailBoats=_r11i 
end})do
	 _rc(
	function()
		while wait()do
			 
			if _G.SailBoats then
				 pcall--[==[K9GPZCCDiApcOt0XKtKLYukzPZyZmEfRf9prhKoXwymcGA9AWKvxvP8iEIkxBc0mg4ZihlgrUTanK8XoomV4zP6OvDoRBPs3sxAi5Cu3QRB6Jhxplwtb2ROZL5wzzi3TBCEyHPFwztIC3slIj6lKeBMfEPq2HD0HPFLuVIlaC93gKkj3CaOvL9KefEyNR7buFU3g9921aH86itxUN2cYwhNP1paa5xPIWAIjt67m9XpYTnLZKFBErtcaC6FkMzHcMRcNo1PoI5va4RvntxiIKf0lbJMpviP0MUSbaRlKgWRxeL2UcKzKmRbfowME6DeoVMDuvyqxJ9esHloVfgw4K5WKzPjkVqDVV47RWGCoT5E1cYxgD3SPBrvfgeJcEU0a1fMQq3dE8MJKmJXfBD5gliYssplcGCS2cGj45mf2OjlEN2KEJmsRlAFOU0AgiF1lbG07rXd4RNeadRKOtcwTW2IMs18qMZ0d8FP75x7achF6mGeTrE5zJwPOERdRFCfK6sYXGxL0ROgfVXVRf3Nd8gwPAHDNdExd3aIsjyrkkk2fFcOt8UpyRwSTvyQpixSYIurXm9BfPcDuBD1xdTLRe1rVwlNlCRhSUCKVngRg1zqP0lMYFXJ0DVuZPiC8jlYtWvbbvbv1NjDEEzqy9JhMnwUCfxOkFdKJ94zAqlhUq323oHyWN4Huyr7pURMSKt5xhQhrDHJoIY7r03s7UNTtNZfniKRKtYYSbA25tcO00vUnN8o61z9e4FO5pRSjIE4jZcxjs0ie4yxc5EFSk1d8eBdBt83eeJvBFaIiGgFulxzfzOpt13gao1J7juwsFZFdyC9HLuWnmQP7gjxzBsUOtVfng59pbMi0QhGVpmdLms0tMXMnVOpD59BtLbfdkf86aeE36ZF39zg20uf4sSKb8fZH2cBksj5G5ThWCC8SUBR8QOFY43jVO5kiFRgMHmBlxU748WrbwoS5japMSmpeEhOqizNheF3wmVPZWVyLfioRkOMrD8jxQAu7tpyMtBMtCjxuUFMoe3eLa8yDUX4G3h63Fo0BVa3HOcwdrsP9uT18cLnXoPBa0tfFRJ7Zc6EHv1c44EMS87MMi8rstBkhlIoLx8wTjXfRD1TOvIrn44O452coLyPoc5XtSCFpTzilGFRRdy5sgwUaSss8IzVg7gfwktS6bTem24PEI1yqW8vqnTFmesu6Ucn3rCfpqSHvkRDpIZaDwLzSupcVjUwgYJVaOqNssV0PiqGfbInse7O2cCwkfNA1gtxSNQ7UbubzTRuMI0n9hZ0Ac3XUc9Nz3wWHuzT28txUAxGBRORk5EqeqNwinzc7UGS6Ed3O8Hzfuvz5ZaoGfGDWpjvaS6wE5xafz4nZihJ0yNVTSITIAaASW6XfyDBl2Zssh32XglIDRe7WWVcXd3liynz17ReCgYfOrwXIFWmTkkQwdXZko8vM2jFmGbIGMJYw84f4Gy8ylpxxPsqYnmVpFcpmNb07WjzEZq4NHzB8DnIFBGvAo9Wf3WCW3OuuVI8ZWudppXhKBRPH7oALg1okgP3T7aa0wf8sBHhUq8V3NQ4Lq5myhYhtq3mx6nUDyzE90kfhKq9vHPO4y6c90L79b3DjdfBrT6RosY3AhTykTMo6C5ovVqVg5JJrmUaAwiKrjwcJzZuGu9xInsfZSrgFCpREbT8ao15yc8z4fmi2ofs6cOqfmBoiYcLyeUAbDW7DGrL9FlWMCckxNJGCMyn9UyJNKUHG0x2SWSVl44rHyRIVB6zeZML29BQTXzfaOL6eQHfLi9QchlFQf8EfFnNcYQGw9lhA7B0LILtl]==] (
				function()
					local _r11j=CheckBoat()
					if _r11j then
						 
						if(not CheckShark()or not _G.Shark)and(not CheckTerrorShark()or not _G.TerrorShark)and(not CheckFishCrew()or not _G.MobCrew)then
							 
							if(not CheckPiranha()or not _G.Piranha)and(not CheckEnemiesBoat()or not _G.FishBoat)and(not CheckSeaBeast()or not _G.SeaBeast1)and(not _G.PGB or not CheckPirateGrandBrigade())and(not _G.HCM or not CheckHauntedCrew())and(not _G.Leviathan1 or not CheckLeviathan())then
								 
								if plr.Character.Humanoid.Sit==false then
									 _tp(_r11j.VehicleSeat.CFrame*CFrame.new((26148-26148),((1*6)-5),((0*30)-0)))
								else 
								if _G.DangerSc==("Lv 1")then
									 CFrameSelectedZone=CFrame.new(-21998.375,30.0006084,-682.309143)
								elseif _G.DangerSc==("Lv 2")then
									 CFrameSelectedZone=CFrame.new(-26779.5215,30.0005474,-822.858032)
								elseif _G.DangerSc==("Lv 3")then
									 CFrameSelectedZone=CFrame.new(-31171.957,30.0001011,-2256.93774)
								elseif _G.DangerSc==("Lv 4")then
									 CFrameSelectedZone=CFrame.new(-34054.6875,30.2187767,-2560.12012)
								elseif _G.DangerSc==("Lv 5")then
									 CFrameSelectedZone=CFrame.new(-38887.5547,30.0004578,-2162.99023)
								elseif _G.DangerSc==("Lv 6")then
									 CFrameSelectedZone=CFrame.new(-44541.7617,30.0003204,-1244.8584)
								elseif _G.DangerSc==("Lv Infinite")then
									 CFrameSelectedZone=CFrame.new(-((10000000*40)-390000000),(29978-29947),37016.25)
								end 
								while true do
									 wait()
									if(_G.FishBoat or not CheckEnemiesBoat())and(_G.PGB or not CheckPirateGrandBrigade())and(_G.TerrorShark or not CheckTerrorShark())then
										 _tp(CFrameSelectedZone)
									else _tp(CFrameSelectedZone*CFrame.new((0xF71-0xF71),(51047-50897),((0*43)-0)))
								end 
								if _G.SailBoats~=false and(not CheckShark()or not _G.Shark)and(not CheckTerrorShark()or not _G.TerrorShark)and(not CheckFishCrew()or not _G.MobCrew)and(not CheckPiranha()or not _G.Piranha)and(not CheckSeaBeast()or not _G.SeaBeast1)and(not CheckEnemiesBoat()or not _G.FishBoat)and(not _G.Leviathan1 or not CheckLeviathan())and(not _G.HCM or not CheckHauntedCrew())and(not _G.PGB or not CheckPirateGrandBrigade())then
									 
									if plr.Character:WaitForChild(("Humanoid")).Sit~=false then
										 continue 
									end 
								end break 
							end plr.Character.Humanoid.Sit=false 
						end 
					end 
				end 
			elseif(not CheckShark()or not _G.Shark)and(not CheckTerrorShark()or not _G.TerrorShark)and(not CheckFishCrew()or not _G.MobCrew)and(not CheckPiranha()or not _G.Piranha)and(not CheckEnemiesBoat()or not _G.FishBoat)and(not CheckSeaBeast()or not _G.SeaBeast1)and(not _G.PGB or not CheckPirateGrandBrigade())and(not _G.HCM or not CheckHauntedCrew())and(not _G.Leviathan1 or not CheckLeviathan())then
				 
				local _r11k=CFrame.new(-16927.451,9.086,433.864)TeleportToTarget(_r11k)
				if(_r11k.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(0xFF0B-0xFF01)then
					 replicated.Remotes.CommF_:InvokeServer(("BuyBoat"),_G.SelectedBoat)
				end 
			end 
		end)
	end 
end 
end)
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			for _r11l,_r11m in pairs(workspace.Boats:GetChildren())do
				 
				for _r11n,_r11o in pairs(_r11m:GetDescendants())do
					 
					if _r11o:IsA(("BasePart"))then
						 
						if _G.SailBoats or _G.Prehis_Find or _G.FindMirage or _G.SailBoat_Hydra or _G.AutofindKitIs then
							 _r11o.CanCollide=false 
						else _r11o.CanCollide=true 
					end 
				end 
			end 
		end 
	end)
end 
end)entitySeaEventSection=_r4.SeaEvent:CreateSection({Name=("Entity Sea Event")})entitySeaEventSection:AddToggle({Name=("Auto Shark"),Default=false,Callback=
function(_r11p)_G.Shark=_r11p 
end})entitySeaEventSection:AddToggle({Name=("Auto Piranha"),Default=false,Callback=
function(_r11q)_G.Piranha=_r11q 
end})entitySeaEventSection:AddToggle({Name=("Auto Terror Shark"),Default=false,Callback=
function(_r11r)_G.TerrorShark=_r11r 
end})entitySeaEventSection:AddToggle({Name=("Auto Fish Crew Member"),Default=false,Callback=
function(_r11s)_G.MobCrew=_r11s 
end})do
	 entitySeaEventSection:AddToggle({Name=("Auto Haunted Crew Member"),Default=false,Callback=
	function(_r11t)_G.HCM=_r11t 
	end})
end do
	 entitySeaEventSection:AddToggle({Name=("Auto Attack PirateGrandBrigade"),Default=false,Callback=
	function(_r11u)_G.PGB=_r11u 
	end})
end entitySeaEventSection:AddToggle({Name=("Auto Attack Fish Boat"),Default=false,Callback=
function(_r11v)_G.FishBoat=_r11v 
end})do
	 entitySeaEventSection:AddToggle({Name=("Auto Attack Sea Beast"),Default=false,Callback=
	function(_r11w)_G.SeaBeast1=_r11w 
	end})
end _rc(
function()
	while wait()do
		 pcall(
		function()
			if _G.Shark then
				 
				local _r11x={("Shark")}
				if CheckShark()then
					 
					for _r11y,_r11z in pairs(workspace.Enemies:GetChildren())do
						 
						if table.find(_r11x,_r11z.Name)and _r1o.Alive(_r11z)then
							 
							while true do
								 task.wait()_r1o.Kill(_r11z,_G.Shark)
								if _G.Shark==false then
									 break 
								elseif not _r11z.Parent or _r11z.Humanoid.Health<=((0*54)-0)then
									 break 
								end 
							end 
						end 
					end 
				end 
			end 
			if _G.TerrorShark then
				 
				local _r120={("Terrorshark")}
				if CheckTerrorShark()then
					 
					for _r121,_r122 in pairs(workspace.Enemies:GetChildren())do
						 
						if table.find(_r120,_r122.Name)and _r1o.Alive(_r122)then
							 
							while true do
								 task.wait()_r1o.KillSea(_r122,_G.TerrorShark)
								if _G.TerrorShark==false then
									 break 
								elseif not _r122.Parent or _r122.Humanoid.Health<=((0*23)-0)then
									 break 
								end 
							end 
						end 
					end 
				end 
			end 
			if _G.Piranha then
				 
				local _r123={("Piranha")}
				if CheckPiranha()then
					 
					for _r124,_r125 in pairs(workspace.Enemies:GetChildren())do
						 
						if table.find(_r123,_r125.Name)and _r1o.Alive(_r125)then
							 
							while true do
								 task.wait()_r1o.Kill(_r125,_G.Piranha)
								if _G.Piranha==false then
									 break 
								elseif not _r125.Parent or _r125.Humanoid.Health<=(0x1632-0x1632)then
									 break 
								end 
							end 
						end 
					end 
				end 
			end 
			if _G.MobCrew then
				 
				local _r126={("Fish Crew Member")}
				if CheckFishCrew()then
					 
					for _r127,_r128 in pairs(workspace.Enemies:GetChildren())do
						 
						if table.find(_r126,_r128.Name)and _r1o.Alive(_r128)then
							 
							while true do
								 task.wait()_r1o.Kill(_r128,_G.MobCrew)
								if _G.MobCrew==false then
									 break 
								elseif not _r128.Parent or _r128.Humanoid.Health<=(0x75B7-0x75B7)then
									 break 
								end 
							end 
						end 
					end 
				end 
			end 
			if _G.HCM then
				 
				local _r129={("Haunted Crew Member")}
				if CheckHauntedCrew()then
					 
					for _r12a,_r12b in pairs(workspace.Enemies:GetChildren())do
						 
						if table.find(_r129,_r12b.Name)and _r1o.Alive(_r12b)then
							 
							while true do
								 task.wait()_r1o.Kill(_r12b,_G.HCM)
								if _G.HCM==false then
									 break 
								elseif not _r12b.Parent or _r12b.Humanoid.Health<=(35764-35764)then
									 break 
								end 
							end 
						end 
					end 
				end 
			end 
			if _G.SeaBeast1 then
				 
				if workspace.SeaBeasts:FindFirstChild(("SeaBeast1"))then
					 
					for _r12c,_r12d in pairs(workspace.SeaBeasts:GetChildren())do
						 
						if _r12d:FindFirstChild(("HumanoidRootPart"))and _r12d:FindFirstChild(("Health"))and _r12d.Health.Value>(0x8920-0x8920)then
							 
							repeat task.wait()_rc(
								function()_tp(CFrame.new(_r12d.HumanoidRootPart.Position.X,game:GetService(("Workspace")).Map[("WaterBase-Plane")].Position.Y+((200*19)-3600),_r12d.HumanoidRootPart.Position.Z))
								end)
								if plr:DistanceFromCharacter(_r12d.HumanoidRootPart.CFrame.Position)<=(4482-3982)then
									 AitSeaSkill_Custom=_r12d.HumanoidRootPart.CFrame MousePos=AitSeaSkill_Custom.Position 
									if CheckF()then
										 weaponSc(("Blox Fruit"))Useskills(("Blox Fruit"),("Z"))Useskills(("Blox Fruit"),("X"))Useskills(("Blox Fruit"),("C"))
									else Useskills(("Melee"),("Z"))Useskills(("Melee"),("X"))Useskills(("Melee"),("C"))wait(0.1)Useskills(("Sword"),("Z"))Useskills(("Sword"),("X"))wait(0.1)Useskills(("Blox Fruit"),("Z"))Useskills(("Blox Fruit"),("X"))Useskills(("Blox Fruit"),("C"))wait(0.1)Useskills(("Gun"),("Z"))Useskills(("Gun"),("X"))
								end 
							end 
						until _G.SeaBeast1==false or not _r12d:FindFirstChild(("HumanoidRootPart"))or not _r12d.Parent or _r12d.Health.Value<=((0*11)-0)
					end 
				end 
			end 
		end 
		if _G.Leviathan1 then
			 
			if workspace.SeaBeasts:FindFirstChild(("Leviathan"))then
				 
				for _r12e,_r12f in pairs(workspace.SeaBeasts:GetChildren())do
					 
					if _r12f:FindFirstChild(("HumanoidRootPart"))and _r12f:FindFirstChild(("Leviathan Segment"))and _r12f:FindFirstChild(("Health"))and _r12f.Health.Value>(0x5B53-0x5B53)then
						 
						repeat task.wait()_rc(
							function()_tp(CFrame.new(_r12f.HumanoidRootPart.Position.X,game:GetService(("Workspace")).Map[("WaterBase-Plane")].Position.Y+(54678-54478),_r12f.HumanoidRootPart.Position.Z))
							end)
							if plr:DistanceFromCharacter(_r12f.HumanoidRootPart.CFrame.Position)<=((500*5)-2000)then
								 MousePos=_r12f:FindFirstChild(("Leviathan Segment")).Position 
								if CheckF()then
									 weaponSc(("Blox Fruit"))Useskills(("Blox Fruit"),("Z"))Useskills(("Blox Fruit"),("X"))Useskills(("Blox Fruit"),("C"))
								else Useskills(("Melee"),("Z"))Useskills(("Melee"),("X"))Useskills(("Melee"),("C"))wait(0.1)Useskills(("Sword"),("Z"))Useskills(("Sword"),("X"))wait(0.1)Useskills(("Blox Fruit"),("Z"))Useskills(("Blox Fruit"),("X"))Useskills(("Blox Fruit"),("C"))wait(0.1)Useskills(("Gun"),("Z"))Useskills(("Gun"),("X"))
							end 
						end 
					until _G.Leviathan1==false or not _r12f:FindFirstChild(("HumanoidRootPart"))or not _r12f.Parent or _r12f.Health.Value<=(46786-46786)
				end 
			end 
		end 
	end 
	if _G.FishBoat and CheckEnemiesBoat()then
		 
		for _r12g,_r12h in pairs(workspace.Enemies:GetChildren())do
			 
			if _r12h:FindFirstChild(("Health"))and _r12h.Health.Value>(9939-9939)and _r12h:FindFirstChild(("VehicleSeat"))then
				 
				repeat task.wait()_rc(
					function()
						if _r12h.Name==("FishBoat")then
							 _tp(_r12h.Engine.CFrame*CFrame.new((49796-49796),-((50*47)-2300),-((25*62)-1525)))
						end 
					end)
					if plr:DistanceFromCharacter(_r12h.Engine.CFrame.Position)<=(35258-35108)then
						 AitSeaSkill_Custom=_r12h.Engine.CFrame MousePos=AitSeaSkill_Custom.Position 
						if CheckF()then
							 weaponSc(("Blox Fruit"))Useskills(("Blox Fruit"),("Z"))Useskills(("Blox Fruit"),("X"))Useskills(("Blox Fruit"),("C"))
						else Useskills(("Melee"),("Z"))Useskills(("Melee"),("X"))Useskills(("Melee"),("C"))wait(0.1)Useskills(("Sword"),("Z"))Useskills(("Sword"),("X"))wait(0.1)Useskills(("Blox Fruit"),("Z"))Useskills(("Blox Fruit"),("X"))Useskills(("Blox Fruit"),("C"))wait(0.1)Useskills(("Gun"),("Z"))Useskills(("Gun"),("X"))
					end 
				end 
			until _G.FishBoat==false or not _r12h:FindFirstChild(("VehicleSeat"))or _r12h.Health.Value<=(25798-25798)
		end 
	end 
end 
if _G.PGB and CheckPirateGrandBrigade()then
	 
	for _r12i,_r12j in pairs(workspace.Enemies:GetChildren())do
		 
		if _r12j:FindFirstChild(("Health"))and _r12j.Health.Value>(0xE03A-0xE03A)and _r12j:FindFirstChild(("VehicleSeat"))then
			 
			repeat task.wait()_rc(
				function()
					if _r12j.Name==("PirateBrigade")then
						 _tp(_r12j.Engine.CFrame*CFrame.new((0xC65-0xC65),-((30*16)-450),-(8818-8808)))
					elseif _r12j.Name==("PirateGrandBrigade")then
						 _tp(_r12j.Engine.CFrame*CFrame.new((0x1F66-0x1F66),-(26718-26668),-(0xAE52-0xAE20)))
					end 
				end)
				if plr:DistanceFromCharacter(_r12j.Engine.CFrame.Position)<=((150*82)-12150)then
					 AitSeaSkill_Custom=_r12j.Engine.CFrame MousePos=AitSeaSkill_Custom.Position 
					if CheckF()then
						 weaponSc(("Blox Fruit"))Useskills(("Blox Fruit"),("Z"))Useskills(("Blox Fruit"),("X"))Useskills(("Blox Fruit"),("C"))
					else Useskills(("Melee"),("Z"))Useskills(("Melee"),("X"))Useskills(("Melee"),("C"))wait(0.1)Useskills(("Sword"),("Z"))Useskills(("Sword"),("X"))wait(0.1)Useskills(("Blox Fruit"),("Z"))Useskills(("Blox Fruit"),("X"))Useskills(("Blox Fruit"),("C"))wait(0.1)Useskills(("Gun"),("Z"))Useskills(("Gun"),("X"))
				end 
			end 
		until _G.PGB==false or not _r12j:FindFirstChild(("VehicleSeat"))or _r12j.Health.Value<=(13115-13115)
	end 
end 
end 
end)
end 
end)kitsuneIslandEventSection=_r4.SeaEvent:CreateSection({Name=("Kitsune Island / Event")})do
	 
	local _r12k=kitsuneIslandEventSection:AddLabel(("\194\143"))_rc(
	function()
		while wait(0.2)do
			 
			if not workspace.Map:FindFirstChild(("KitsuneIsland"))then
				 
				if not workspace._WorldOrigin.Locations:FindFirstChild(("Kitsune Island"))then
					 _r12k:Set(("Kitsune Island : False"))continue 
				end 
			end _r12k:Set(("Kitsune Island : True"))
		end 
	end)
end kitsuneIslandEventSection:AddToggle({Name=("Auto Find Kitsune Island"),Default=false,Callback=
function(_r12l)_G.AutofindKitIs=_r12l 
end})_rc(
function()
	while wait()do
		 
		if _G.AutofindKitIs then
			 pcall(
			function()
				if workspace._WorldOrigin.Locations:FindFirstChild(("Kitsune Island"),true)then
					 _tp(workspace._WorldOrigin.Locations:FindFirstChild(("Kitsune Island")).CFrame*CFrame.new(((0*23)-0),(27342-26842),(53933-53933)))
				else 
				local _r12m=CheckBoat()
				if _r12m then
					 
					if plr.Character.Humanoid.Sit==false then
						 _tp(_r12m.VehicleSeat.CFrame*CFrame.new((0x5F5B-0x5F5B),(27092-27091),(0xB33D-0xB33D)))
					else 
					local _r12n=CFrame.new(-(0x98A855-0x11D5),(0x3AAF-0x3A90),37016.25)
					while true do
						 wait()
						if CheckEnemiesBoat()or CheckTerrorShark()or CheckPirateGrandBrigade()then
							 _tp(CFrame.new(-((10000000*96)-950000000),(0x1E27-0x1D91),37016.25))
						else _tp(CFrame.new(-((10000000*43)-420000000),(1677-1646),37016.25))
					end 
					if _G.AutofindKitIs and not((_r12n.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(7861-7851))then
						 
						if not(workspace._WorldOrigin.Locations:FindFirstChild(("Kitsune Island"))or plr.Character.Humanoid.Sit==false)then
							 continue 
						end 
					end break 
				end plr.Character.Humanoid.Sit=false 
			end 
		else 
		local _r12o=CFrame.new(-16927.451,9.086,433.864)TeleportToTarget(_r12o)
		if(_r12o.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=((10*55)-540)then
			 replicated.Remotes.CommF_:InvokeServer(("BuyBoat"),_G.SelectedBoat)
		end 
	end 
end 
end)
end 
end 
end)do
	 kitsuneIslandEventSection:AddToggle({Name=("Auto Teleport to Shrine Actived"),Default=false,Callback=
	function(_r12p)_G.tweenShrine=_r12p 
	end})
end do
	 _rc(
	function()
		while wait(0.1)do
			 
			if _G.tweenShrine then
				 pcall(
				function()
					local _r12q=workspace.Map:FindFirstChild(("KitsuneIsland"))or game.Workspace._WorldOrigin.Locations:FindFirstChild(("Kitsune Island"))
					local _r12r=_r12q:FindFirstChild(("ShrineActive"))
					if _r12r then
						 
						for _r12s,_r12t in pairs(_r12r:GetDescendants())do
							 
							if _r12t:IsA(("BasePart"))then
								 
								if _r12t.Name:find(("NeonShrinePart"))then
									 replicated.Modules.Net:FindFirstChild(("RE/TouchKitsuneStatue")):FireServer()
									while true do
										 wait()_tp(_r12t.CFrame*CFrame.new((36618-36618),((2*83)-164),(17006-17006)))
										if _G.tweenShrine==false then
											 break 
										elseif not _r12q then
											 break 
										end 
									end 
								end 
							end 
						end 
					else _tp(workspace._WorldOrigin.Locations:FindFirstChild(("Kitsune Island")).CFrame*CFrame.new((0xDC65-0xDC65),(23915-23415),(0x6EEB-0x6EEB)))
				end 
			end)
		end 
	end 
end)
end do
	 kitsuneIslandEventSection:AddToggle({Name=("Auto Collect Azure Ember"),Default=false,Callback=
	function(_r12u)_G.Collect_Ember=_r12u 
	end})
end _rc(
function()
	while wait(0.1)do
		 
		if _G.Collect_Ember then
			 pcall(
			function()
				if workspace:WaitForChild(("AttachedAzureEmber"))then
					 notween(workspace:WaitForChild(("EmberTemplate")):FindFirstChild(("Part")).CFrame)
				else 
				if workspace:WaitForChild(("EmberTemplate"))then
					 notween(workspace:WaitForChild(("EmberTemplate")):FindFirstChild(("Part")).CFrame)
					return 
				end _tp(workspace._WorldOrigin.Locations:FindFirstChild(("Kitsune Island")).CFrame*CFrame.new((51762-51762),((500*85)-42000),(0x2401-0x2401)))replicated.Modules.Net[("RF/KitsuneStatuePray")]:InvokeServer()
			end 
		end)
	end 
end 
end)do
	 kitsuneIslandEventSection:AddToggle({Name=("Auto Trade Azure Ember"),Default=false,Callback=
	function(_r12v)_G.Trade_Ember=_r12v 
	end})
end do
	 _rc(
	function()
		while wait(0.1)do
			 
			if _G.Trade_Ember then
				 pcall(
				function()
					if workspace._WorldOrigin.Locations:FindFirstChild(("Kitsune Island"),true)then
						 replicated.Modules.Net:FindFirstChild(("RF/KitsuneStatuePray")):InvokeServer()
					end 
				end)
			end 
		end 
	end)
end kitsuneIslandEventSection:AddButton({Name=("Trade Items Azure"),Callback=
function()
	if replicated.Modules and replicated.Modules.Net then
		 
		local _r12w=replicated.Modules.Net:FindFirstChild(("RF/KitsuneStatuePray"))
		if _r12w then
			 _r12w:InvokeServer()
		end 
	end 
end})do
	 kitsuneIslandEventSection:AddButton({Name=("Talk with kitsune statue"),Callback=
	function()
		if replicated.Modules and replicated.Modules.Net then
			 
			local _r12x=replicated.Modules.Net:FindFirstChild(("RE/TouchKitsuneStatue"))
			if _r12x then
				 _r12x:FireServer()
			end 
		end 
	end})
end frozenDimensionEventSection=_r4.SeaEvent:CreateSection({Name=("Frozen Dimension Event")})do
	 
	local _r12y=frozenDimensionEventSection:AddLabel(("\194\143"))_rc(
	function()pcall(
		function()
			while wait(0.2)do
				 
				if workspace._WorldOrigin.Locations:FindFirstChild(("Frozen Dimension"))then
					 _r12y:Set(("Frozen Dimension : True"))
				else _r12y:Set(("Frozen Dimension : False"))
			end 
		end 
	end)
end)
end do
	 
	local _r12z=frozenDimensionEventSection:AddLabel(("\194\143"))_rc(
	function()
		while wait(0.2)do
			 pcall(
			function()
				local _r130=string.match(replicated.Remotes.CommF_:InvokeServer(("InfoLeviathan"),("1")),("%d+"))
				if _r130 then
					 _r12z:Set(("Spy Leviathan : ")..tostring(_r130))
					if tonumber(_r130)==(0x29D4-0x29CF)then
						 _r12z:Set(("Spy Leviathan : Already Done!!"))
					end 
				end 
			end)
		end 
	end)
end frozenDimensionEventSection:AddButton({Name=("Buy Spy"),Callback=
function()replicated.Remotes.CommF_:InvokeServer(("InfoLeviathan"),("2"))
end})frozenDimensionEventSection:AddToggle({Name=("Auto Teleport Frozen Dimension"),Default=false,Callback=
function(_r131)_G.FrozenTP=_r131 
end})_rc(
function()
	while wait(0.1)do
		 
		if _G.FrozenTP then
			 pcall(
			function()
				if workspace.Map:FindFirstChild(("LeviathanGate"))then
					 _tp(workspace.Map.LeviathanGate.CFrame)replicated:WaitForChild(("Remotes")):WaitForChild(("CommF_")):InvokeServer(("OpenLeviathanGate"))
				end 
			end)
		end 
	end 
end)do
	 frozenDimensionEventSection:AddToggle({Name=("Auto Drive To Hydra Island"),Default=false,Callback=
	function(_r132)_G.SailBoat_Hydra=_r132 
	end})
end _rc(
function()
	while wait()do
		 
		if _G.SailBoat_Hydra then
			 pcall(
			function()
				local _r133=CheckBoat()
				if _r133 then
					 
					if plr.Character.Humanoid.Sit==false then
						 _tp(_r133.VehicleSeat.CFrame*CFrame.new((30153-30153),(51663-51662),(0x3B68-0x3B68)))
					else 
					while true do
						 wait()
						if CheckEnemiesBoat()or CheckPirateGrandBrigade()or CheckTerrorShark()then
							 _tp(CFrame.new((54250-48817),((150*70)-10350),(0xDDE-0xCBC)))
						else _tp(CFrame.new((49917-44484),(16701-16666),(4725-4435)))
					end 
					if _G.SailBoat_Hydra~=false then
						 
						if plr.Character:WaitForChild(("Humanoid")).Sit~=false then
							 continue 
						end 
					end break 
				end plr.Character.Humanoid.Sit=false 
			end 
		else 
		local _r134=CFrame.new(-16927.451,9.086,433.864)TeleportToTarget(_r134)
		if(_r134.Position-plr.Character.HumanoidRootPart.Position).Magnitude<=(27730-27720)then
			 replicated.Remotes.CommF_:InvokeServer(("BuyBoat"),_G.SelectedBoat)
		end 
	end 
end)
end 
end 
end)do
	 frozenDimensionEventSection:AddToggle({Name=("Auto Attack Leviathan"),Default=false,Callback=
	function(_r135)_G.Leviathan1=_r135 
	end})
end espSection=_r4.Esp:CreateSection({Name=("Esp")})do
	 isnil=
	function(_r136)
		return _r136==nil 
	end 
end 
local 
function _r137(_r138)
	return math.floor(tonumber(_r138)+0.5)
end Number=math.random((0xC972-0xC971),((1000000*14)-13000000))
local _r139=game:GetService(("Players")).LocalPlayer 
local _r13a=game:GetService(("ReplicatedStorage"))
local _r13b=_r139.Team EspPly=
function()
	for _r13c,_r13d in pairs(game.Players:GetChildren())do
		 pcall(
		function()
			if not isnil(_r13d.Character)then
				 
				if PlayerEsp then
					 
					local _r13e=isnil(_r13d.Character.Head)
					if not _r13e then
						 _r13e=_r13d.Character.Head:FindFirstChild(("NameEsp")..Number)
					end 
					if _r13e then
						 
						if _r13d.Character.Head:FindFirstChild(("NameEsp")..Number)then
							 _r13d.Character.Head[("NameEsp")..Number].TextLabel.Text=_r13d.Name..(" | ").._r137((_r139.Character.Head.Position-_r13d.Character.Head.Position).Magnitude/(0x5BD5-0x5BD2))..(" M\010Health : ").._r137(_r13d.Character.Humanoid.Health*((100*26)-2500)/_r13d.Character.Humanoid.MaxHealth)..("%")
						end 
					else 
					local _r13f=Instance.new(("BillboardGui"),_r13d.Character.Head)_r13f.Name=("NameEsp")..Number _r13f.ExtentsOffset=Vector3.new((13497-13497),(0x928D-0x928C),(0x3E57-0x3E57))_r13f.Size=UDim2.new((34107-34106),((200*85)-16800),(50186-50185),(0x53BE-0x53A0))_r13f.Adornee=_r13d.Character.Head _r13f.AlwaysOnTop=true 
					local _r13g=Instance.new(("TextLabel"),_r13f)_r13g.Font=Enum.Font.Code _r13g.FontSize=("Size14")_r13g.TextWrapped=true _r13g.Text=_r13d.Name..(" \010").._r137((_r139.Character.Head.Position-_r13d.Character.Head.Position).Magnitude/((3*36)-105))..(" M")_r13g.Size=UDim2.new((0xB54E-0xB54D),((0*20)-0),((1*52)-51),(0xDF7B-0xDF7B))_r13g.TextYAlignment=("Top")_r13g.BackgroundTransparency=(11411-11410)_r13g.TextStrokeTransparency=0.5 
					if _r13d.Team==_r13b then
						 _r13g.TextColor3=Color3.fromRGB((46403-46233),(11381-11381),(23701-23446))
					else _r13g.TextColor3=Color3.new((7774-7519),((0*70)-0),(0xD001-0xD001))
				end 
			end 
		elseif _r13d.Character.Head:FindFirstChild(("NameEsp")..Number)then
			 _r13d.Character.Head:FindFirstChild(("NameEsp")..Number):Destroy()
		end 
	end 
end)
end 
end LocationEsp=
function()
	for _r13h,_r13i in pairs(workspace._WorldOrigin.Locations:GetChildren())do
		 pcall(
		function()
			if IslandESP then
				 
				if _r13i.Name~=("Sea")then
					 
					if _r13i:FindFirstChild(("NameEsp"))then
						 _r13i.NameEsp.TextLabel.Text=_r13i.Name..("   \010").._r137((_r139.Character.Head.Position-_r13i.Position).Magnitude/(49586-49583))..(" M")
					else 
					local _r13j=Instance.new(("BillboardGui"),_r13i)_r13j.Name=("NameEsp")_r13j.ExtentsOffset=Vector3.new((36713-36713),(0x3AF3-0x3AF2),((0*21)-0))_r13j.Size=UDim2.new(((1*42)-41),(0x8162-0x809A),(0x595B-0x595A),(0x48B2-0x4894))_r13j.Adornee=_r13i _r13j.AlwaysOnTop=true 
					local _r13k=Instance.new(("TextLabel"),_r13j)_r13k.Font=Enum.Font.Code _r13k.FontSize=("Size14")_r13k.TextWrapped=true _r13k.Size=UDim2.new(((1*47)-46),(0x771C-0x771C),(0xBAF2-0xBAF1),(0x3F2F-0x3F2F))_r13k.TextYAlignment=("Top")_r13k.BackgroundTransparency=(0x9382-0x9381)_r13k.TextStrokeTransparency=0.5 _r13k.TextColor3=Color3.fromRGB((33664-33409),(6659-6557),(60073-59895))_r13k.Text=_r13i.Name..("   \010").._r137((_r139.Character.Head.Position-_r13i.Position).Magnitude/(0x7FFA-0x7FF7))..(" M")
				end 
			end 
		elseif _r13i:FindFirstChild(("NameEsp"))then
			 _r13i:FindFirstChild(("NameEsp")):Destroy()
		end 
	end)
end 
end DevEsp=
function()
	for _r13l,_r13m in pairs(workspace:GetChildren())do
		 pcall(
		function()
			if DevilFruitESP then
				 
				if string.find(_r13m.Name,("Fruit"))then
					 
					if _r13m.Handle:FindFirstChild(("NameEsp")..Number)then
						 _r13m.Handle[("NameEsp")..Number].TextLabel.Text=("[").._r13m.Name..("]")..("   \010").._r137((_r139.Character.Head.Position-_r13m.Handle.Position).Magnitude/((3*37)-108))..(" M")
					else 
					local _r13n=Instance.new(("BillboardGui"),_r13m.Handle)_r13n.Name=("NameEsp")..Number _r13n.ExtentsOffset=Vector3.new((0x2D2F-0x2D2F),(0xAE03-0xAE02),(58717-58717))_r13n.Size=UDim2.new(((1*62)-61),(46937-46737),(0xE0DA-0xE0D9),((30*37)-1080))_r13n.Adornee=_r13m.Handle _r13n.AlwaysOnTop=true 
					local _r13o=Instance.new(("TextLabel"),_r13n)_r13o.Font=Enum.Font.Code _r13o.FontSize=("Size14")_r13o.TextWrapped=true _r13o.Size=UDim2.new((49380-49379),(32196-32196),((1*64)-63),(0xD486-0xD486))_r13o.TextYAlignment=("Top")_r13o.BackgroundTransparency=((1*53)-52)_r13o.TextStrokeTransparency=0.5 _r13o.TextColor3=Color3.fromRGB(((255*40)-9945),((255*38)-9435),((255*16)-3825))_r13o.Text=_r13m.Name..(" \010").._r137((_r139.Character.Head.Position-_r13m.Handle.Position).Magnitude/((3*85)-252))..(" M")
				end 
			end 
		elseif _r13m:FindFirstChild(("Handle"))then
			 
			if _r13m.Handle:FindFirstChild(("NameEsp")..Number)then
				 _r13m.Handle:FindFirstChild(("NameEsp")..Number):Destroy()
			end 
		end 
	end)
end 
end flowerEsp=
function()
	for _r13p,_r13q in pairs(workspace:GetChildren())do
		 pcall(
		function()
			if _r13q.Name==("Flower2")or _r13q.Name==("Flower1")then
				 
				if FlowerESP then
					 
					if _r13q:FindFirstChild(("NameEsp")..Number)then
						 _r13q[("NameEsp")..Number].TextLabel.Text=_r13q.Name..("   \010").._r137((_r139.Character.Head.Position-_r13q.Position).Magnitude/(38445-38442))..(" M")
					else 
					local _r13r=Instance.new(("BillboardGui"),_r13q)_r13r.Name=("NameEsp")..Number _r13r.ExtentsOffset=Vector3.new(((0*78)-0),((1*79)-78),((0*3)-0))_r13r.Size=UDim2.new((0x4F54-0x4F53),((200*4)-600),((1*91)-90),((30*52)-1530))_r13r.Adornee=_r13q _r13r.AlwaysOnTop=true 
					local _r13s=Instance.new(("TextLabel"),_r13r)_r13s.Font=Enum.Font.Code _r13s.FontSize=("Size14")_r13s.TextWrapped=true _r13s.Size=UDim2.new(((1*52)-51),((0*71)-0),((1*10)-9),(7183-7183))_r13s.TextYAlignment=("Top")_r13s.BackgroundTransparency=(60072-60071)_r13s.TextStrokeTransparency=0.5 _r13s.TextColor3=Color3.fromRGB(((255*10)-2295),(0xAFC9-0xAF63),(18480-18302))
					if _r13q.Name==("Flower1")then
						 _r13s.Text=("Blue Flower")..(" \010").._r137((_r139.Character.Head.Position-_r13q.Position).Magnitude/((3*11)-30))..(" M")
					elseif _r13q.Name==("Flower2")then
						 _r13s.Text=("Red Flower")..(" \010").._r137((_r139.Character.Head.Position-_r13q.Position).Magnitude/(0xF668-0xF665))..(" M")
					end 
				end 
			elseif _r13q:FindFirstChild(("NameEsp")..Number)then
				 _r13q:FindFirstChild(("NameEsp")..Number):Destroy()
			end 
		end 
	end)
end 
end EventIslandEsp=
function()
	for _r13t,_r13u in pairs(workspace._WorldOrigin.Locations:GetChildren())do
		 pcall(
		function()
			if EspEventIsland then
				 
				if _r13u.Name==("Mirage Island")or _r13u.Name==("Prehistoric Island")or _r13u.Name==("Kitsune Island")then
					 
					if _r13u:FindFirstChild(("NameEsp"))then
						 _r13u.NameEsp.TextLabel.Text=_r13u.Name..("   \010").._r137((_r139.Character.Head.Position-_r13u.Position).Magnitude/(0x78C1-0x78BE))..(" M")
					else 
					local _r13v=Instance.new(("BillboardGui"),_r13u)_r13v.Name=("NameEsp")_r13v.ExtentsOffset=Vector3.new((23239-23239),(41599-41598),(60376-60376))_r13v.Size=UDim2.new(((1*31)-30),((200*96)-19000),(7328-7327),(0x67F-0x661))_r13v.Adornee=_r13u _r13v.AlwaysOnTop=true 
					local _r13w=Instance.new(("TextLabel"),_r13v)_r13w.Font=("Code")_r13w.FontSize=("Size14")_r13w.TextWrapped=true _r13w.Size=UDim2.new((0xE21-0xE20),(53127-53127),(0x3934-0x3933),(48565-48565))_r13w.TextYAlignment=("Top")_r13w.BackgroundTransparency=((1*13)-12)_r13w.TextStrokeTransparency=0.5 _r13w.TextColor3=Color3.fromRGB(((255*37)-9180),((102*77)-7752),(0x5671-0x55BF))_r13w.Text=_r13u.Name..("   \010").._r137((_r139.Character.Head.Position-_r13u.Position).Magnitude/(0xC618-0xC615))..(" M")
				end 
			end 
		elseif _r13u:FindFirstChild(("NameEsp"))then
			 _r13u:FindFirstChild(("NameEsp")):Destroy()
		end 
	end)
end 
end gearEsp=
function()
	local _r13x=workspace.Map:FindFirstChild(("MysticIsland"))
	for _r13y,_r13z in pairs(_r13x:GetDescendants())do
		 pcall(
		function()
			if ESPGear then
				 
				if _r13z.Name==("Part")and _r13z.Material==Enum.Material.Neon then
					 
					if _r13z:FindFirstChild(("NameEsp"))then
						 _r13z.NameEsp.TextLabel.Text=("Gear")..("   \010").._r137((_r139.Character.Head.Position-_r13z.Position).Magnitude/(49054-49051))..(" M")
					else 
					local _r140=Instance.new(("BillboardGui"),_r13z)_r140.Name=("NameEsp")_r140.ExtentsOffset=Vector3.new(((0*80)-0),((1*50)-49),((0*76)-0))_r140.Size=UDim2.new(((1*11)-10),(0x9D39-0x9C71),((1*29)-28),(22928-22898))_r140.Adornee=_r13z _r140.AlwaysOnTop=true 
					local _r141=Instance.new(("TextLabel"),_r140)_r141.Font=("Code")_r141.FontSize=("Size14")_r141.TextWrapped=true _r141.Size=UDim2.new(((1*50)-49),--[[why are you reading through this buddy?]] (61071-61071),((1*37)-36),(0xC09-0xC09))_r141.TextYAlignment=("Top")_r141.BackgroundTransparency=(0xCA29-0xCA28)_r141.TextStrokeTransparency=0.5 _r141.TextColor3=Color3.fromRGB((65110-64855),((102*41)-4080),(0xC22D-0xC17B))_r141.Text=("Gear")..("   \010").._r137((_r139.Character.Head.Position-_r13z.Position).Magnitude/(0x7F3F-0x7F3C))..(" M")
				end 
			end 
		elseif _r13z:FindFirstChild(("NameEsp"))then
			 _r13z:FindFirstChild(("NameEsp")):Destroy()
		end 
	end)
end 
end AdvanFruitEsp=
function()
	if advanEsp then
		 
		for _r142,_r143 in pairs(_r13a.NPCs:GetChildren())do
			 
			if _r143.Name==("Advanced Fruit Dealer")then
				 
				if not workspace:FindFirstChild(("FruitDealerEsp"))then
					 FruitDealerMarker=Instance.new(("Part"))FruitDealerMarker.Name=("FruitDealerEsp")FruitDealerMarker.Transparency=(31101-31100)FruitDealerMarker.Size=Vector3.new((47332-47331),((1*22)-21),(4417-4416))FruitDealerMarker.Anchored=true FruitDealerMarker.CanCollide=false FruitDealerMarker.Parent=workspace FruitDealerMarker.CFrame=_r143.HumanoidRootPart.CFrame 
				elseif workspace:FindFirstChild(("FruitDealerEsp"))then
					 
					if FruitDealerMarker:FindFirstChild(("NameEsp"))then
						 FruitDealerMarker.NameEsp.TextLabel.Text=_r143.Name..("   \010").._r137((_r139.Character.Head.Position-_r143.HumanoidRootPart.Position).Magnitude/(0x481D-0x481A))..(" M")
					else 
					local _r144=Instance.new(("BillboardGui"),FruitDealerMarker)_r144.Name=("NameEsp")_r144.ExtentsOffset=Vector3.new((9465-9465),((1*78)-77),(0x8B1D-0x8B1D))_r144.Size=UDim2.new((38292-38291),((200*94)-18600),((1*70)-69),((30*81)-2400))_r144.Adornee=FruitDealerMarker _r144.AlwaysOnTop=true 
					local _r145=Instance.new(("TextLabel"),_r144)_r145.Font=("Code")_r145.FontSize=("Size14")_r145.TextWrapped=true _r145.Size=UDim2.new((44200-44199),(53582-53582),(35799-35798),(1197-1197))_r145.TextYAlignment=("Top")_r145.BackgroundTransparency=((1*80)-79)_r145.TextStrokeTransparency=0.5 _r145.TextColor3=Color3.fromRGB(((255*5)-1020),((102*83)-8364),(0xAF39-0xAE87))_r145.Text=_r143.Name..("   \010").._r137((_r139.Character.Head.Position-_r143.HumanoidRootPart.Position).Magnitude/(0xD30D-0xD30A))..(" M")
				end 
			end 
		end 
	end 
elseif workspace:FindFirstChild(("FruitDealerEsp"))then
	 workspace:FindFirstChild(("FruitDealerEsp")):Destroy()
end 
end HakiClorEsp=
function()
	if ColorEsp then
		 
		for _r146,_r147 in pairs(_r13a.NPCs:GetChildren())do
			 
			if _r147.Name==("Barista Cousin")then
				 
				if not workspace:FindFirstChild(("BaristaEsp"))then
					 BaristaMarker=Instance.new(("Part"))BaristaMarker.Name=("BaristaEsp")BaristaMarker.Transparency=((1*30)-29)BaristaMarker.Size=Vector3.new((0xC5D-0xC5C),(0xA8A3-0xA8A2),(0x7C4E-0x7C4D))BaristaMarker.Anchored=true BaristaMarker.CanCollide=false BaristaMarker.Parent=workspace BaristaMarker.CFrame=_r147.HumanoidRootPart.CFrame 
				elseif workspace:FindFirstChild(("BaristaEsp"))then
					 
					if BaristaMarker:FindFirstChild(("NameEsp"))then
						 BaristaMarker.NameEsp.TextLabel.Text=_r147.Name..("   \010").._r137((_r139.Character.Head.Position-_r147.HumanoidRootPart.Position).Magnitude/((3*45)-132))..(" M")
					else 
					local _r148=Instance.new(("BillboardGui"),BaristaMarker)_r148.Name=("NameEsp")_r148.ExtentsOffset=Vector3.new(((0*62)-0),((1*51)-50),(0x8B8B-0x8B8B))_r148.Size=UDim2.new(((1*30)-29),((200*20)-3800),((1*53)-52),(36233-36203))_r148.Adornee=BaristaMarker _r148.AlwaysOnTop=true 
					local _r149=Instance.new(("TextLabel"),_r148)_r149.Font=("Code")_r149.FontSize=("Size14")_r149.TextWrapped=true _r149.Size=UDim2.new((0xFD77-0xFD76),(22549-22549),((1*40)-39),(42920-42920))_r149.TextYAlignment=("Top")_r149.BackgroundTransparency=((1*73)-72)_r149.TextStrokeTransparency=0.5 _r149.TextColor3=Color3.fromRGB(((255*96)-24225),((102*44)-4386),(0x7E58-0x7DA6))_r149.Text=_r147.Name..("   \010").._r137((_r139.Character.Head.Position-_r147.HumanoidRootPart.Position).Magnitude/(0x1978-0x1975))..(" M")
				end 
			end 
		end 
	end 
elseif workspace:FindFirstChild(("BaristaEsp"))then
	 workspace:FindFirstChild(("BaristaEsp")):Destroy()
end 
end LegenSword=
function()
	if LegenS then
		 
		for _r14a,_r14b in pairs(_r13a.NPCs:GetChildren())do
			 
			if _r14b.Name==("Legendary Sword Dealer")then
				 
				if not workspace:FindFirstChild(("SwordDealerEsp"))then
					 SwordDealerMarker=Instance.new(("Part"))SwordDealerMarker.Name=("SwordDealerEsp")SwordDealerMarker.Transparency=(63013-63012)SwordDealerMarker.Size=Vector3.new((14067-14066),(0x7356-0x7355),((1*73)-72))SwordDealerMarker.Anchored=true SwordDealerMarker.CanCollide=false SwordDealerMarker.Parent=workspace SwordDealerMarker.CFrame=_r14b.HumanoidRootPart.CFrame 
				elseif workspace:FindFirstChild(("SwordDealerEsp"))then
					 
					if SwordDealerMarker:FindFirstChild(("NameEsp"))then
						 SwordDealerMarker.NameEsp.TextLabel.Text=_r14b.Name..("   \010").._r137((_r139.Character.Head.Position-_r14b.HumanoidRootPart.Position).Magnitude/(49778-49775))..(" M")
					else 
					local _r14c=Instance.new(("BillboardGui"),SwordDealerMarker)_r14c.Name=("NameEsp")_r14c.ExtentsOffset=Vector3.new(((0*58)-0),(0xD793-0xD792),((0*84)-0))_r14c.Size=UDim2.new((48600-48599),(27843-27643),(0xF1B0-0xF1AF),((30*48)-1410))_r14c.Adornee=SwordDealerMarker _r14c.AlwaysOnTop=true 
					local _r14d=Instance.new(("TextLabel"),_r14c)_r14d.Font=("Code")_r14d.FontSize=("Size14")_r14d.TextWrapped=true _r14d.Size=UDim2.new((5692-5691),((0*29)-0),(0x3F60-0x3F5F),(20984-20984))_r14d.TextYAlignment=("Top")_r14d.BackgroundTransparency=((1*15)-14)_r14d.TextStrokeTransparency=0.5 _r14d.TextColor3=Color3.fromRGB((0x6469-0x636A),((102*37)-3672),(62188-62010))_r14d.Text=_r14b.Name..("   \010").._r137((_r139.Character.Head.Position-_r14b.HumanoidRootPart.Position).Magnitude/(0x76F-0x76C))..(" M")
				end 
			end 
		end 
	end 
elseif workspace:FindFirstChild(("SwordDealerEsp"))then
	 workspace:FindFirstChild(("SwordDealerEsp")):Destroy()
end 
end do
	 ChestEsp=
	function()
		if ChestESP then
			 
			local _r14e=game:GetService(("CollectionService")):GetTagged(("_ChestTagged"))
			for _r14f,_r14g in ipairs(_r14e)do
				 pcall(
				function()
					local _r14h=(_r14g:GetPivot().Position-_r139.Character.Head.Position).Magnitude _r14g:GetFullName():gsub(("[^%w_]"),("_"))
					local _r14i=_r14g:FindFirstChild(("ChestEspAttachment"))
					if not _r14i then
						 
						local _r14j=Instance.new(("Attachment"))_r14j.Name=("ChestEspAttachment")_r14j.Parent=_r14g _r14j.Position=Vector3.new((0xAE50-0xAE50),(0xFAE1-0xFADE),(0x1AAC-0x1AAC))
						local _r14k=Instance.new(("BillboardGui"))_r14k.Name=("NameEsp")_r14k.Size=UDim2.new((2529-2529),((200*42)-8200),((0*68)-0),(18648-18618))_r14k.Adornee=_r14j _r14k.ExtentsOffset=Vector3.new((63251-63251),(58966-58965),(0x5CDC-0x5CDC))_r14k.AlwaysOnTop=true _r14k.Parent=_r14j 
						local _r14l=Instance.new(("TextLabel"))_r14l.Font=Enum.Font.Code _r14l.TextSize=(9971-9957)_r14l.TextWrapped=true _r14l.Size=UDim2.new(((1*28)-27),(0x2033-0x2033),(0xAE91-0xAE90),((0*62)-0))_r14l.TextYAlignment=Enum.TextYAlignment.Top _r14l.BackgroundTransparency=(11509-11508)_r14l.TextStrokeTransparency=0.5 _r14l.TextColor3=Color3.fromRGB(((255*86)-21675),((102*73)-7344),(0x4AE8-0x4A36))_r14l.Parent=_r14k 
					end 
					local _r14m=_r14i and _r14i:FindFirstChild(("NameEsp"))
					if _r14m then
						 
						local _r14n=math.floor(_r14h/(0xED9B-0xED98))_r14m.TextLabel.Text=string.format(("[%s] %d M"),_r14g.Name:gsub(("Label"),("\194\143")),_r14n)
					end 
				end)
			end 
		else 
		for _r14o,_r14p in ipairs(game:GetService(("CollectionService")):GetTagged(("_ChestTagged")))do
			 
			local _r14q=_r14p:FindFirstChild(("ChestEspAttachment"))
			if _r14q then
				 _r14q:Destroy()
			end 
		end 
	end 
end 
end berriesEsp=
function()
	if BerryEsp then
		 
		local _r14r=game:GetService(("CollectionService")):GetTagged(("BerryBush"))
		for _r14s,_r14t in ipairs(_r14r)do
			 pcall(
			function()
				local _r14u=_r14t.Parent:GetPivot().Position 
				for _r14v,_r14w in pairs(_r14t:GetAttributes())do
					 
					if _r14w then
						 
						local _r14x=("BerryEspPart_").._r14w..("_")..tostring(_r14u)
						local _r14y=workspace:FindFirstChild(_r14x)
						if not _r14y then
							 _r14y=Instance.new(("Part"))_r14y.Name=_r14x _r14y.Transparency=(0xCB53-0xCB52)_r14y.Size=Vector3.new((22024-22023),((1*66)-65),((1*19)-18))_r14y.Anchored=true _r14y.CanCollide=false _r14y.Parent=workspace _r14y.CFrame=CFrame.new(_r14u)
						end 
						if not _r14y:FindFirstChild(("NameEsp"))then
							 
							local _r14z=Instance.new(("BillboardGui"),_r14y)_r14z.Name=("NameEsp")_r14z.ExtentsOffset=Vector3.new((0xF9D-0xF9D),(0xD41A-0xD419),((0*9)-0))_r14z.Size=UDim2.new(((0*43)-0),(53576-53376),(32189-32189),(62592-62562))_r14z.Adornee=_r14y _r14z.AlwaysOnTop=true 
							local _r150=Instance.new(("TextLabel"),_r14z)_r150.Font=Enum.Font.Code _r150.TextSize=((14*50)-686)_r150.TextWrapped=true _r150.Size=UDim2.new(((1*50)-49),(0xD7EE-0xD7EE),(27140-27139),(1076-1076))_r150.TextYAlignment=Enum.TextYAlignment.Top _r150.BackgroundTransparency=((1*33)-32)_r150.TextStrokeTransparency=0.5 _r150.TextColor3=Color3.fromRGB((0x6C62-0x6B63),(0xBE2A-0xBDC4),(0x4628-0x4576))
						end 
						local _r151=_r14y:FindFirstChild(("NameEsp"))
						local _r152=(_r139.Character.Head.Position-_r14u).Magnitude/(58776-58773)
						if _r151 then
							 _r151.TextLabel.Text=("[").._r14w..("]")..(" ")..math.round(_r152)..(" M")
						end 
					end 
				end 
			end)
		end 
	else 
	for _r153,_r154 in ipairs(workspace:GetChildren())do
		 
		if _r154:IsA(("Part"))then
			 
			if _r154.Name:match(("BerryEspPart_.*"))then
				 _r154:Destroy()
			end 
		end 
	end 
end 
end do
	 espSection:AddToggle({Name=("Esp Berry"),Default=false,Callback=
	function(_r155)BerryEsp=_r155 
		if _r155 then
			 _rc(
			function()
				while BerryEsp do
					 berriesEsp()task.wait()
				end 
			end)
		else 
		for _r156,_r157 in ipairs(workspace:GetChildren())do
			 
			if _r157:IsA(("Part"))then
				 
				if _r157.Name:match(("BerryEspPart_.*"))then
					 _r157:Destroy()
				end 
			end 
		end 
	end 
end})
end espSection:AddToggle({Name=("Esp Player"),Default=false,Callback=
function(_r158)PlayerEsp=_r158 
	if _r158 then
		 _rc(
		function()
			while PlayerEsp do
				 EspPly()task.wait()
			end 
		end)
	else 
	for _r159,_r15a in pairs(game.Players:GetChildren())do
		 pcall(
		function()
			if not(isnil(_r15a.Character)or isnil(_r15a.Character.Head))then
				 
				if _r15a.Character.Head:FindFirstChild(("NameEsp")..Number)then
					 _r15a.Character.Head:FindFirstChild(("NameEsp")..Number):Destroy()
				end 
			end 
		end)
	end 
end 
end})espSection:AddToggle({Name=("Esp Chest"),Default=false,Callback=
function(_r15b)ChestESP=_r15b 
	if _r15b then
		 _rc(
		function()
			while ChestESP do
				 ChestEsp()task.wait()
			end 
		end)
	else 
	for _r15c,_r15d in ipairs(game:GetService(("CollectionService")):GetTagged(("_ChestTagged")))do
		 
		local _r15e=_r15d:FindFirstChild(("ChestEspAttachment"))
		if _r15e then
			 _r15e:Destroy()
		end 
	end 
end 
end})espSection:AddToggle({Name=("Esp Fruit"),Default=false,Callback=
function(_r15f)DevilFruitESP=_r15f 
	if _r15f then
		 _rc(
		function()
			while DevilFruitESP do
				 DevEsp()task.wait()
			end 
		end)
	else 
	for _r15g,_r15h in pairs(workspace:GetChildren())do
		 pcall(
		function()
			if _r15h:FindFirstChild(("Handle"))then
				 
				if _r15h.Handle:FindFirstChild(("NameEsp")..Number)then
					 _r15h.Handle:FindFirstChild(("NameEsp")..Number):Destroy()
				end 
			end 
		end)
	end 
end 
end})espSection:AddToggle({Name=("Esp Island"),Default=false,Callback=
function(_r15i)IslandESP=_r15i 
	if _r15i then
		 _rc(
		function()
			while IslandESP do
				 LocationEsp()task.wait()
			end 
		end)
	else 
	for _r15j,_r15k in pairs(workspace._WorldOrigin.Locations:GetChildren())do
		 pcall(
		function()
			if _r15k:FindFirstChild(("NameEsp"))then
				 _r15k:FindFirstChild(("NameEsp")):Destroy()
			end 
		end)
	end 
end 
end})do
	 espSection:AddToggle({Name=("Esp Flower"),Default=false,Callback=
	function(_r15l)FlowerESP=_r15l 
		if _r15l then
			 _rc(
			function()
				while FlowerESP do
					 flowerEsp()task.wait()
				end 
			end)
		else 
		for _r15m,_r15n in pairs(workspace:GetChildren())do
			 pcall(
			function()
				if(_r15n.Name==("Flower2")or _r15n.Name==("Flower1"))and _r15n:FindFirstChild(("NameEsp")..Number)then
					 _r15n:FindFirstChild(("NameEsp")..Number):Destroy()
				end 
			end)
		end 
	end 
end})
end do
	 espSection:AddToggle({Name=("Esp Legendary Sword"),Default=false,Callback=
	function(_r15o)LegenS=_r15o 
		if _r15o then
			 _rc(
			function()
				while LegenS do
					 LegenSword()task.wait()
				end 
			end)
		elseif workspace:FindFirstChild(("SwordDealerEsp"))then
			 workspace:FindFirstChild(("SwordDealerEsp")):Destroy()
		end 
	end})
end do
	 espSection:AddToggle({Name=("Esp Haki Color"),Default=false,Callback=
	function(_r15p)ColorEsp=_r15p 
		if _r15p then
			 _rc(
			function()
				while ColorEsp do
					 HakiClorEsp()task.wait()
				end 
			end)
		elseif workspace:FindFirstChild(("BaristaEsp"))then
			 workspace:FindFirstChild(("BaristaEsp")):Destroy()
		end 
	end})
end espSection:AddToggle({Name=("Esp Gear"),Default=false,Callback=
function(_r15q)ESPGear=_r15q 
	if _r15q then
		 _rc(
		function()
			while ESPGear do
				 gearEsp()task.wait()
			end 
		end)
	else 
	local _r15r=workspace.Map:FindFirstChild(("MysticIsland"))
	for _r15s,_r15t in pairs(_r15r:GetDescendants())do
		 pcall(
		function()
			if _r15t:FindFirstChild(("NameEsp"))then
				 _r15t:FindFirstChild(("NameEsp")):Destroy()
			end 
		end)
	end 
end 
end})do
	 espSection:AddToggle({Name=("Esp SeaEvent Island"),Default=false,Callback=
	function(_r15u)EspEventIsland=_r15u 
		if _r15u then
			 _rc(
			function()
				while EspEventIsland do
					 EventIslandEsp()task.wait()
				end 
			end)
		else 
		for _r15v,_r15w in pairs(workspace._WorldOrigin.Locations:GetChildren())do
			 pcall(
			function()
				if _r15w:FindFirstChild(("NameEsp"))then
					 _r15w:FindFirstChild(("NameEsp")):Destroy()
				end 
			end)
		end 
	end 
end})
end do
	 espSection:AddToggle({Name=("Esp Advanced Dealer"),Default=false,Callback=
	function(_r15x)advanEsp=_r15x 
		if _r15x then
			 _rc(
			function()
				while advanEsp do
					 AdvanFruitEsp()task.wait()
				end 
			end)
		elseif workspace:FindFirstChild(("FruitDealerEsp"))then
			 workspace:FindFirstChild(("FruitDealerEsp")):Destroy()
		end 
	end})
end fruitsOptionsSection=_r4.Raids:CreateSection({Name=("Fruits Options")})do
	 
	local 
	function _r15y(_r15z)
		local _r160=tostring(_r15z)
		local _r161 
		repeat _r160,_r161=_r160:gsub(("^(-?%d+)(%d%d%d)"),("%1,%2"))
		until _r161==((0*52)-0)
		return _r160 
	end 
	local 
	function _r162()
		local _r163=("Advance Fruit Stock\010")
		local _r164,_r165=pcall(
		function()
			return game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("GetFruits"),true)
		end)
		if _r164 and _r165 then
			 
			local _r166=false 
			for _r167,_r168 in pairs(_r165)do
				 
				if _r168.OnSale then
					 _r166=true _r163..=_r168.Name..(" - $").._r15y(_r168.Price)..("\010")
				end 
			end 
			if not _r166 then
				 _r163..=("- No fruit.\010")
			end 
		else _r163..=("- Error while retrieving data.\010")
	end 
	local _r169=_r163..("\010Normal Fruit Stock\010")
	local _r16a,_r16b=pcall(
	function()
		return game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("GetFruits"))
	end)
	if _r16a and _r16b then
		 
		local _r16c=false 
		for _r16d,_r16e in pairs(_r16b)do
			 
			if _r16e.OnSale then
				 _r16c=true _r169..=_r16e.Name..(" - $").._r15y(_r16e.Price)..("\010")
			end 
		end 
		if not _r16c then
			 _r169..=("- No fruit.\010")
		end 
	else _r169..=("- Error while retrieving data.\010")
end 
return _r169 
end 
local _r16f=fruitsOptionsSection:AddLabel(("Loading..."))_rc(
function()
	while task.wait((0xAF90-0xAF54))do
		 pcall(
		function()_r16f:Set(_r162())
		end)
	end 
end)pcall(
function()_r16f:Set(_r162())
end)
end do
	 RandomFF=fruitsOptionsSection:AddToggle({Name=("Auto Random Fruit"),Default=false,Callback=
	function(_r16g)_G.Random_Auto=_r16g 
	end})
end _rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Random_Auto then
				 _r13a.Remotes.CommF_:InvokeServer(("Cousin"),("Buy"))
			end 
		end)
	end 
end)do
	 DropF=fruitsOptionsSection:AddToggle({Name=("Auto Drop Fruit"),Default=false,Callback=
	function(_r16h)_G.DropFruit=_r16h 
	end})
end do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.DropFruit then
				 pcall(
				function()DropFruits()
				end)
			end 
		end 
	end)
end StoredF=fruitsOptionsSection:AddToggle({Name=("Auto Store Fruit"),Default=false,Callback=
function(_r16i)_G.StoreF=_r16i 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.StoreF then
				 pcall(
				function()UpdStFruit()
				end)
			end 
		end 
	end)
end TwF=fruitsOptionsSection:AddToggle({Name=("Auto Tween to Fruit"),Default=false,Callback=
function(_r16j)_G.TwFruits=_r16j 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.TwFruits then
				 pcall(
				function()
					for _r16k,_r16l in pairs(workspace:GetChildren())do
						 
						if string.find(_r16l.Name,("Fruit"))then
							 _tp(_r16l.Handle.CFrame)
						end 
					end 
				end)
			end 
		end 
	end)
end do
	 BringF=fruitsOptionsSection:AddToggle({Name=("Auto Collect Fruit"),Default=false,Callback=
	function(_r16m)_G.InstanceF=_r16m 
	end})
end _rc(
function()
	while wait(Sec)do
		 
		if _G.InstanceF then
			 pcall(
			function()collectFruits(_G.InstanceF)
			end)
		end 
	end 
end)do
	 _rm(fruitsOptionsSection,{Name=("Select Fruit Shop"),Options={("Rocket-Rocket"),("Spin-Spin"),("Blade-Blade"),("Spring-Spring"),("Bomb-Bomb"),("Smoke-Smoke"),("Spike-Spike"),("Flame-Flame"),("Ice-Ice"),("Sand-Sand"),("Dark-Dark"),("Eagle-Eagle"),("Diamond-Diamond"),("Light-Light"),("Rubber-Rubber"),("Ghost-Ghost"),("Magma-Magma"),("Quake-Quake"),("Buddha-Buddha"),("Love-Love"),("Creation-Creation"),("Spider-Spider"),("Sound-Sound"),("Phoenix-Phoenix"),("Portal-Portal"),("Lightning-Lightning"),("Pain-Pain"),("Blizzard-Blizzard"),("Gravity-Gravity"),("T-Rex-T-Rex"),("Mammoth-Mammoth"),("Dough-Dough"),("Shadow-Shadow"),("Venom-Venom"),("Gas-Gas"),("Control-Control"),("Spirit-Spirit"),("Leopard-Leopard"),("Yeti-Yeti"),("Kitsune-Kitsune"),("Dragon-Dragon")},Default=(24611-24610),Callback=
	function(_r16n)getgenv().SelectFruit=_r16n 
	end})
end fruitsOptionsSection:AddToggle({Name=("Auto Buy Fruit Shop"),Default=false,Callback=
function(_r16o)getgenv().AutoBuyFruitSniper=_r16o 
end})do
	 _rc(
	function()pcall(
		function()
			while wait()do
				 
				if getgenv().AutoBuyFruitSniper then
					 game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("GetFruits"))game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("PurchaseRawFruit"),getgenv().SelectFruit)
				end 
			end 
		end)
	end)
end dungeonEventRaidingSection=_r4.Raids:CreateSection({Name=("Dungeon Event / Raiding")})do
	 Q=_rm(dungeonEventRaidingSection,{Name=("Select Chip"),Options={("Flame"),("Ice"),("Quake"),("Light"),("Dark"),("String"),("Rumble"),("Magma"),("Human: Buddha"),("Sand"),("Bird: Phoenix"),("Dough")},Default=(0x7D21-0x7D20),Callback=
	function(_r16p)_G.SelectChip=_r16p 
	end})
end Q=dungeonEventRaidingSection:AddToggle({Name=("Auto Select Dungeon Chip"),Default=false,Callback=
function(_r16q)_G.AutoSelectDungeon=_r16q 
end})dungeonEventRaidingSection:AddToggle({Name=("Get Fruit In Inventory Below 1M"),Default=false,Callback=
function(_r16r)getgenv().AutoGetFruit=_r16r 
end})do
	 _rc(
	function()
		while wait()do
			 pcall(
			function()
				if getgenv().AutoGetFruit then
					 
					for _r16s,_r16t in ipairs({("Rocket-Rocket"),("Spin-Spin"),("Chop-Chop"),("Spring-Spring"),("Bomb-Bomb"),("Smoke-Smoke"),("Spike-Spike"),("Flame-Flame"),("Falcon-Falcon"),("Ice-Ice"),("Sand-Sand"),("Dark-Dark"),("Ghost-Ghost"),("Diamond-Diamond"),("Light-Light"),("Rubber-Rubber"),("Barrier-Barrier")})do
						 game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(unpack({("LoadFruit"),_r16t}))
					end 
				end 
			end)
		end 
	end)
end dungeonEventRaidingSection:AddButton({Name=("Buy Dungeon Chips [Beli]"),Callback=
function()
end})dungeonEventRaidingSection:AddButton({Name=("Buy Dungeon Chips [Devil Fruit]"),Callback=
function()
end})do
	 AutoChipBeli=dungeonEventRaidingSection:AddToggle({Name=("Auto Buy Chip [Beli]"),Default=false,Callback=
	function()
	end})
end do
	 _rc(
	function()
		while task.wait(((1*56)-55))do
			 
			if _G.AutoChipBeli then
				 pcall(
				function()
					if not GetBP(("Special Microchip"))then
						 _r13a.Remotes.CommF_:InvokeServer(("RaidsNpc"),("Select"),_G.SelectChip)
					end 
				end)
			end 
		end 
	end)
end AutoChipFruit=dungeonEventRaidingSection:AddToggle({Name=("Auto Buy Chip [Devil Fruit]"),Default=false,Callback=
function(_r16u)_G.AutoChipFruit=_r16u 
end})_rc(
function()
	while task.wait((0xBA45-0xBA44))do
		 
		if _G.AutoChipFruit then
			 pcall(
			function()
				if not GetBP(("Special Microchip"))then
					 
					local _r16v=_r13a.Remotes.CommF_:InvokeServer(("GetFruits"))
					local _r16w 
					for _r16x,_r16y in pairs(_r16v)do
						 
						if _r16y.Price<=(551100-61100)then
							 _r16w=_r16y.Name break 
						end 
					end 
					if _r16w then
						 _r13a.Remotes.CommF_:InvokeServer(("LoadFruit"),tostring(_r16w))_r13a.Remotes.CommF_:InvokeServer(("RaidsNpc"),("Select"),_G.SelectChip)
					end 
				end 
			end)
		end 
	end 
end)do
	 StartR=dungeonEventRaidingSection:AddToggle({Name=("Auto Start Raid"),Default=false,Callback=
	function(_r16z)_G.Auto_StartRaid=_r16z 
	end})
end do
	 _rc(
	function()
		while task.wait(Sec)do
			 
			if _G.Auto_StartRaid and _r139.PlayerGui.Main.TopHUDList.RaidTimer.Visible==false then
				 
				if GetBP(("Special Microchip"))then
					 
					if World2 then
						 _tp(CFrame.new(-6438.73535,250.645355,-4501.50684))fireclickdetector(workspace.Map.CircleIsland.RaidSummon2.Button.Main.ClickDetector)
					elseif World3 then
						 _tp(CFrame.new(-(0x7E65-0x6AAF),((314*54)-16642),-((2960*45)-130240)))task.wait(1.5)pcall(
						function()
							local _r170=workspace.Map[("Boat Castle")].RaidSummon2.Button.Main 
							if _r170 and _r170:FindFirstChild(("ClickDetector"))then
								 fireclickdetector(_r170.ClickDetector)
							end 
						end)
					end 
				end 
			end 
		end 
	end)
end Raiding=dungeonEventRaidingSection:AddToggle({Name=("Auto Raid + Next Island"),Default=false,Callback=
function(_r171)_G.Raiding=_r171 
end})_rc(
function()
	local _r172=workspace._WorldOrigin.Locations 
	local _r173={("Island 1"),("Island 2"),("Island 3"),("Island 4"),("Island 5")}
	local _r174 
	while task.wait(0.3)do
		 
		if _G.Raiding and _r139.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
			 
			local _r175=_r139.Character 
			if _r175 then
				 
				local _r176=_r175:FindFirstChild(("HumanoidRootPart"))
				local _r177=_r175:FindFirstChildOfClass(("Humanoid"))
				if _r176 and _r177 and not(_r177.Health<=((0*63)-0))and not(_r177.Sit or _r177.PlatformStand or not not _r176.Anchored)then
					 
					local _r178=(1014270-14271)
					for _r179,_r17a in ipairs(_r173)do
						 
						local _r17b=_r172:FindFirstChild(_r17a)
						if _r17b then
							 
							local _r17c=(_r176.Position-_r17b.Position).Magnitude 
							if _r17c<_r178 then
								 _r178=_r17c _r174=_r17a 
							end 
						end 
					end 
					if _r174 then
						 
						local _r17d=_r172:FindFirstChild(_r174)
						if _r17d then
							 
							local _r17e=false 
							for _r17f,_r17g in ipairs(workspace.Enemies:GetChildren())do
								 
								local _r17h=_r17g:FindFirstChild(("Humanoid"))
								local _r17i=_r17g:FindFirstChild(("HumanoidRootPart"))
								if _r17h and _r17i and _r17h.Health>((0*25)-0)and(_r17i.Position-_r17d.Position).Magnitude<(47446-46996)then
									 _r17e=true 
									while true do
										 task.wait()_r1o.Kill(_r17g,_G.Raiding)
										if _G.Raiding then
											 
											if not _r17g.Parent or _r17h.Health<=(16568-16568)then
												 break 
											end 
										else break 
									end 
								end 
							end 
						end 
						if not _r17e then
							 
							local _r17j=table.find(_r173,_r174)
							if _r17j and _r173[_r17j+(0x91F2-0x91F1)]then
								 
								local _r17k=_r172:FindFirstChild(_r173[_r17j+(45831-45830)])
								if _r17k then
									 _tp(_r17k.CFrame*CFrame.new((23290-23290),(22981-22936),(0x63A-0x5C2)))
								end _r174=_r173[_r17j+(18823-18822)]task.wait((40718-40717))
							end 
						end 
					end 
				end 
			end 
		end 
	end 
end 
end)dungeonEventRaidingSection:AddToggle({Name=("Auto Awakening"),Default=false,Callback=
function(_r17l)_G.Auto_Awakener=_r17l 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.Auto_Awakener then
				 _r13a.Remotes.CommF_:InvokeServer(("Awakener"),("Check"))_r13a.Remotes.CommF_:InvokeServer(("Awakener"),("Awaken"))
			end 
		end)
	end 
end)dungeonEventRaidingSection:AddToggle({Name=("Auto Teleport To Lab"),Default=false,Callback=
function(_r17m)_G.TpLab=_r17m 
	while _G.TpLab do
		 wait()
		if _G.TpLab then
			 
			if World2 and _G.TpLab then
				 _tp(CFrame.new(-6438.73535,250.645355,-4501.50684))
			elseif World3 and _G.TpLab then
				 _tp(CFrame.lookAt(Vector3.new(-((5046*84)-418818),((314*71)-21980),-((2960*7)-17760)),Vector3.new(-((5055*15)-70770),(0x8D2-0x798),-(0xEC1A-0xE08D))))
			end 
		end 
	end 
end})itemsLawOrderSwordSection=_r4.Raids:CreateSection({Name=("Items Law/Order Sword")})itemsLawOrderSwordSection:AddButton({Name=("Buy Microchip Law"),Callback=
function()
end})do
	 itemsLawOrderSwordSection:AddButton({Name=("Start Law Raids"),Callback=
	function()
	end})
end itemsLawOrderSwordSection:AddToggle({Name=("Auto Buy Microchip Law"),Default=false,Callback=
function(_r17n)_G.AutoLawKak=_r17n 
end})do
	 _rc(
	function()
		while task.wait((29824-29823))do
			 
			if getgenv().AutoBuyMicrochipLaw then
				 pcall(
				function()game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("BlackbeardReward"),("Microchip"),("2"))
				end)
			end 
		end 
	end)
end itemsLawOrderSwordSection:AddToggle({Name=("Auto Start Law Raids"),Default=false,Callback=
function(_r17o)getgenv().AutoStartLawRaids=_r17o 
end})do
	 _rc(
	function()
		while task.wait((64942-64941))do
			 
			if getgenv().AutoStartLawRaids then
				 pcall(
				function()fireclickdetector(workspace.Map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
				end)
			end 
		end 
	end)
end itemsLawOrderSwordSection:AddToggle({Name=("Auto Kill Law"),Default=false,Callback=
function(_r17p)_G.AutoLawKak=_r17p 
end})do
	 _rc(
	function()
		while wait(Sec)do
			 
			if _G.AutoLawKak then
				 pcall(
				function()
					local _r17q=GetConnectionEnemies(("Order"))
					if _r17q then
						 
						while--[==[fRQGBXq8NBKIkW4V4pw8fWDryBcMQdiXcnUb6DDkPjb5C485Ml4lnKUTKLMhW3YlocxB3b3r7VOiDpv1aU1Uk889ESlGjZva1tkuTbUu0WV0a3BVwvDuQOYfc7v4kqUp710dzOE18f6Ain2bAh91S2hBDIbRPnrfidFHtSb5sZx4KmgFC2ycRfUpMuSui2m4dNvwbFeOJlhb6t8j36lbo8J9eWpgxPwbKaseJEk9BlIRJJWc2IbP5gzGXV7BHn1fja2p0wmlMZIRtlktbfnQ3O9ueR34GuQaZ5KzzjFdJR7de476anTKYOIBjbX2BR490ewKjiT9iAREPRfTaUg0Tcia75VnRLzwoC2tVw3BSP3AHZJwjvo4F3WSJdhvBdr9VihfHzvN1iwFnSJeoDylUijWxkRXSypTTYrsgCAIUJdOxNZY2EV1tOHnJFaj7WzHCWlKxfND3cX2r2VnlZ3bqj3BRbn4edkoj3urIUOnUMgXc32sF5bDVglMTgyumdgGnqjOVbMAVYNU67OOC5A4lD2pVjRd7405nXwSL0xcxeeEvc4M1qH6bpeMZPKkSoZNmPfpHZoSTQHIJIVImfZ0kZU0SsJ0SIcRgi5KSaFDh1Kp9FdQKSuRSqdKKj14fFa2AVG7AmMFjPySUbZlOERl6bLBIq35d0ph1gDYAesYRqQQ4tEAo5oj9EAxEqIu8ADihhmdy1JMd3YwbQZOiloAFu65RRLFWBFnBvuuVXb2EvlrTv3Djk4d8YBasjy1hVO8bobIK71u8EHxqQpAQK4rgXjDX2bJOwY4hHxyNldN5LSZoKjAfBdpeuRRmOrnBkqCv3tbcRuAe5jNDxcOyEqZKa4SVRCeSZUyIh2FKVsPqeGdrGLhU5ma7hexDMYBj4YpBmWNVs3NS1y87AAltf4zQFcUpT5xwpJp5OrYPtbFX40SHr7bUpwDV2j0ZDSLJ70tQrbgDHl10isEbeW5tnNJzNVRj7WAL5HrSXQSXDYX7L2Etsck51v6zCwkG2KTH0kvGbJpea7PPShxkkZaMtkHQTbm4wCUUFgT2O5vGEcb7ZWQrGKHjdtIIM1YZvsEmiqTYaY2hG9suWoDNBTL81ylq26Gb0mC8adKyd53i09tjj6XJUtQ4fKjKljB7mZXKMvoVK8AN7UAWNSjxx2FLrU12ncvyvOvzfhhP5BX3Oj8dc33Olq3shWXKo5Angpsiw4oyjwKXzBmXYD2sui2KcbtTMzM0Nn9DwjZX4oXQI8KJK6SxhzYAIzOHMFQQ2J1nY7h3CHZsuYMIc4bWTapWjR8QGHGLLXHeZp5mcTsU0BUykVR5etX99mtdcSFYxvWJItq3RQ4FWRIIN2cbhfmuLzAqeDxcYYkYSR9dMW3asinfih84YdJihoDae2xDxdZ5fqpOWHO7SikbS4yZ5SkoA2r02HwaiwMmfvkJ3venj62biQyaTmKRoBeQPjvCUlirGqIjb1ZMkHHTExfsHxUgT20ttvsBg8m2yALYDUe68eEqBNQxRJjMNhpwNqKya0WzvP7AQuzNJNDUSR3RZ8qvcRmJJZ0HXrRbQiOIAutgBDC8ln9ZVXolE50hn96neRTQJTj9UzO5Tx2cQRNHZCLkWyEp8hCHs6cJ5ufi94yQ1kp9ZUSmV9bbswYJ5TJ37mGekPKAOUZgbfVpfogu3mWv2sd0SU5NLCPqLoK2wo8kDjkGiyJ7ShTePs0oncuKX6hFASacIDlEdY8pOst2QBFdRnUbapRTIbBodCh1lfikQJR7V7JVLoCoQDtdgKLf5sLLUCxVBSCvhoA48IPtyKdAqMR9LRP4imG]==] true do
							 task.wait()_r1o.Kill(_r17q,_G.AutoLawKak)
							if _G.AutoLawKak==false then
								 break 
							elseif not _r17q.Parent or _r17q.Humanoid.Health<=((0*82)-0)then
								 break 
							end 
						end 
					else _tp(CFrame.new(-6217.2021484375,28.047645568848,-5053.1357421875))
				end 
			end)
		end 
	end 
end)
end dungeonsSection=_r4.Raids:CreateSection({Name=("Raids Dungeons")})
local _r17r=game.Players.LocalPlayer do
	 
	local 
	function _r17s()
		local _r17t=_r17r.Character 
		return _r17t and _r17t:FindFirstChild(("HumanoidRootPart"))
	end dungeonsSection:AddToggle({Name=("Auto Farm Dungeon"),Default=false,Callback=
	function(_r17u)_G.AutoFarmDungeon=_r17u 
	end})_rc(
	function()
		while task.wait(0.15)do
			 
			if _G.AutoFarmDungeon then
				 pcall(
				function()
					local _r17v=game.Players.LocalPlayer.Character 
					local _r17w=_r17v and _r17v:FindFirstChild(("HumanoidRootPart"))
					local _r17x=_r17v and _r17v:FindFirstChildOfClass(("Humanoid"))
					if not _r17w or not _r17x or _r17x.Health<=(0xB0C-0xB0C)then
						 
						return 
					end 
					for _r17y,_r17z in pairs(workspace.Enemies:GetChildren())do
						 
						if not _G.AutoFarmDungeon then
							 break 
						end 
						local _r180=_r17z:FindFirstChild(("Humanoid"))
						local _r181=_r17z:FindFirstChild(("HumanoidRootPart"))
						if _r180 and _r181 and _r180.Health>(0x478-0x478)and(_r181.Position-_r17w.Position).Magnitude<=(64439-59439)then
							 
							while true do
								 task.wait()_r1o.Kill(_r17z,true)
								if _G.AutoFarmDungeon then
									 
									if not _r17z.Parent or _r180.Health<=(17171-17171)then
										 break 
									end 
								else break 
							end 
						end 
					end 
				end 
			end)
		end 
	end 
end)dungeonsSection:AddToggle({Name=("TP Exit (1)"),Default=false,Callback=
function(_r182)_G.TPFloor1=_r182 
end})
local _r183=false 
local 
function _r184()
	local _r185=_r17s()
	if not _r185 then
		 
		return 
	end 
	for _r186,_r187 in pairs(workspace.Map.Dungeon:GetChildren())do
		 
		local _r188=_r187:FindFirstChild(("ExitTeleporter"))
		if _r188 and _r188:FindFirstChild(("Root"))and(_r185.Position-_r188.Root.Position).Magnitude<((200*11)-2000)then
			 
			return _r188.Root 
		end 
	end 
end _rc(
function()
	while task.wait(0.3)do
		 
		if _G.TPFloor1 then
			 
			if not _r183 then
				 
				local _r189=_r184()
				if _r189 then
					 
					local _r18a=_r189.CFrame*CFrame.new((0x29F0-0x29F0),((3*24)-69),(11830-11830))_r17s().CFrame=_r18a _r183=true 
				end 
			end 
		else _r183=false 
	end 
end 
end)dungeonsSection:AddToggle({Name=("TP Exit (2)"),Default=false,Callback=
function(_r18b)_G.TPFloor2=_r18b 
end})
local _r18c=false _rc(
function()
	while task.wait(0.3)do
		 
		if _G.TPFloor2 then
			 
			if not _r18c then
				 
				local _r18d=_r17s()
				if _r18d then
					 
					for _r18e,_r18f in pairs(workspace.Map.Dungeon:GetChildren())do
						 
						local _r18g=_r18f:FindFirstChild(("EntranceTeleporter"))
						local _r18h=_r18f:FindFirstChild(("ExitTeleporter"))
						if _r18g and _r18h and _r18g:FindFirstChild(("Root"))and _r18h:FindFirstChild(("Root"))and(_r18d.Position-_r18g.Root.Position).Magnitude<(49346-49246)then
							 _r18d.CFrame=_r18h.Root.CFrame*CFrame.new((5719-5719),((3*53)-156),((0*3)-0))_r18c=true break 
						end 
					end 
				end 
			end 
		else _r18c=false 
	end 
end 
end)dungeonsSection:AddToggle({Name=("TP Exit (3)"),Default=false,Callback=
function(_r18i)_G.TPFloor3=_r18i 
end})
local _r18j=false 
local 
function _r18k()
	local _r18l 
	for _r18m,_r18n in pairs(workspace.Map.Dungeon:GetChildren())do
		 
		local _r18o=tonumber(_r18n.Name)
		if _r18o and(not _r18l or tonumber(_r18l.Name)<_r18o)then
			 _r18l=_r18n 
		end 
	end 
	return _r18l 
end _rc(
function()
	while task.wait(0.3)do
		 
		if _G.TPFloor3 then
			 
			if not _r18j then
				 
				local _r18p=_r18k()
				if _r18p and _r18p:FindFirstChild(("ExitTeleporter"))then
					 
					if _r18p.ExitTeleporter:FindFirstChild(("Root"))then
						 _r17s().CFrame=_r18p.ExitTeleporter.Root.CFrame*CFrame.new((42050-42050),((3*68)-201),(4256-4256))_r18j=true 
					end 
				end 
			end 
		else _r18j=false 
	end 
end 
end)dungeonsSection:AddToggle({Name=("TP Exit (4)"),Default=false,Callback=
function(_r18q)_G.TPFloor4=_r18q 
end})
local _r18r=false 
local 
function _r18s()
	local _r18t=_r17s()
	if not _r18t then
		 
		return 
	end 
	local _r18u 
	local _r18v=math.huge 
	for _r18w,_r18x in pairs(workspace.Map.Dungeon:GetChildren())do
		 
		local _r18y=_r18x:FindFirstChild(("ExitTeleporter"))
		if _r18y and _r18y:FindFirstChild(("Root"))then
			 
			local _r18z=(_r18t.Position-_r18y.Root.Position).Magnitude 
			if _r18z<_r18v then
				 _r18v=_r18z _r18u=_r18y.Root 
			end 
		end 
	end 
	return _r18u 
end _rc(
function()
	while task.wait(0.3)do
		 
		if _G.TPFloor4 then
			 
			if not _r18r then
				 
				local _r190=_r18s()
				if _r190 then
					 _r17s().CFrame=_r190.CFrame*CFrame.new((0xB3EF-0xB3EF),((3*57)-168),((0*68)-0))_r18r=true 
				end 
			end 
		else _r18r=false 
	end 
end 
end)
end aimBotSection=_r4.Combat:CreateSection({Name=("Combat / AimBot")})do
	 
	local _r191=aimBotSection:AddLabel(("\194\143"))_rc(
	function()
		while wait(Sec)do
			 pcall(
			function()
				local _r192=#game:GetService(("Players")):GetPlayers()
				if _r192==(0xC146-0xC13A)then
					 _r191:Set(("All Players : ").._r192..(" / 12 [Max]"))
				else _r191:Set(("All Players : ").._r192..(" / 12"))
			end 
		end)
	end 
end)
end do
	 
	local _r193=aimBotSection:AddLabel(("\194\143"))Checking_AimStatus=
	function()
		if _G.AimCam then
			 
			return("Aimbot Camera")
		end 
		if _G.AimbotGun then
			 
			return("Aimbot Guns")
		end 
		return("\194\143")
	end _rc(
	function()
		while wait(0.2)do
			 pcall(
			function()
				if _G.AimMethod then
					 
					if _G.AimCam or _G.AimbotGun then
						 _r193:Set(("Aimbot - ")..Checking_AimStatus()..(" : True"))
					else _r193:Set(("Aimbot - Skills : True"))
				end 
			else _r193:Set(("Aimbot - Skills : False"))
		end 
	end)
end 
end)
end do
	 
	local _r194={}
	local _r195=game:GetService(("Players"))
	for _r196,_r197 in pairs(_r195:GetChildren())do
		 table.insert(_r194,_r197.Name)
	end _rm(aimBotSection,{Name=("Select Players"),Options=_r194,Default=((1*12)-11),Callback=
	function(_r198)_G.PlayersList=_r198 
	end})
end aimBotSection:AddToggle({Name=("Teleport To Select Players"),Default=false,Callback=
function(_r199)_G.TpPly=_r199 _rc(
	function()pcall(
		function()
			while _G.TpPly do
				 wait()_tp(game:GetService(("Players"))[_G.PlayersList].Character.HumanoidRootPart.CFrame)
			end 
		end)
	end)
end})aimBotSection:AddToggle({Name=("Spectate Select Players"),Default=false,Callback=
function(_r19a)SpectatePlys=_r19a _rc(
	function()
		repeat task.wait(0.1)
			if _G.PlayersList then
				 
				if game:GetService(("Players")):FindFirstChild(_G.PlayersList)then
					 workspace.Camera.CameraSubject=game:GetService(("Players")):FindFirstChild(_G.PlayersList).Character.Humanoid 
				end 
			end 
		until not SpectatePlys workspace.Camera.CameraSubject=_r17r.Character.Humanoid 
	end)
end})do
	 _rm(aimBotSection,{Name=("Select Aim Method"),Options={("Aim Player"),("Nearest Aim")},Default=((1*84)-83),Callback=
	function(_r19b)ABmethod=_r19b 
	end})
end aimBotSection:AddToggle({Name=("Aimbot Method Skills"),Default=false,Callback=
function(_r19c)_G.AimMethod=_r19c 
end})_rc(
function()
	while wait()do
		 pcall(
		function()
			if _G.AimMethod and ABmethod==("Aim Player")then
				 
				local _r19d=_ron:FindFirstChild(getgenv().PlayersList)
				if _r19d and _r19d.Character then
					 
					if _r19d.Character:FindFirstChild(("HumanoidRootPart"))and _r19d.Team~=_r17r.Team then
						 MousePos=_r19d.Character.HumanoidRootPart.Position 
					end 
				end 
			end 
		end)
	end 
end)do
	 _rc(
	function()
		while wait()do
			 pcall(
			function()
				if _G.AimMethod and ABmethod==("Nearest Aim")then
					 
					local _r19e=math.huge 
					for _r19f,_r19g in pairs(_ron:GetPlayers())do
						 
						if _r19g~=_r17r and _r19g.Team~=_r17r.Team and _r19g.Character then
							 
							if _r19g.Character:FindFirstChild(("HumanoidRootPart"))then
								 
								local _r19h=(_r19g.Character.HumanoidRootPart.Position-_r17r.Character.HumanoidRootPart.Position).Magnitude 
								if _r19h<_r19e then
									 _r19e=_r19h MousePos=_r19g.Character.HumanoidRootPart.Position 
								end 
							end 
						end 
					end 
				end 
			end)
		end 
	end)
end do
	 aimBotSection:AddToggle({Name=("Aimbot Camera Closet Players"),Default=false,Callback=
	function(_r19i)_G.AimCam=_r19i 
	end})
end _rc(
function()
	while task.wait(Sec)do
		 pcall(
		function()
			if _G.AimCam then
				 
				local _r19j=workspace.CurrentCamera closestplayer=
				function()
					local _r19k=math.huge 
					local _r19l 
					for _r19m,_r19n in pairs(ply:GetPlayers())do
						 
						if _r19n~=_r17r and _r19n.Character then
							 
							if _r19n.Character:FindFirstChild(("Head"))and _G.AimCam and _r19n.Character.Humanoid.Health>(23163-23163)then
								 
								local _r19o=(_r19n.Character.Head.Position-_r17r.Character.Head.Position).Magnitude 
								if _r19o<_r19k then
									 _r19k=_r19o _r19l=_r19n 
								end 
							end 
						end 
					end 
					return _r19l 
				end 
				while true do
					 task.wait()_r19j.CFrame=CFrame.new(_r19j.CFrame.Position,closestplayer().Character.HumanoidRootPart.Position)
					if _G.AimCam==false then
						 break 
					elseif dist<Mag then
						 break 
					end 
				end 
			end 
		end)
	end 
end)questsPlayersSection=_r4.Combat:CreateSection({Name=("Quests Players")})do
	 questsPlayersSection:AddButton({Name=("Get player quests"),Callback=
	function()
	end})
end do
	 questsPlayersSection:AddToggle({Name=("Auto Get PlayerQuest"),Default=false,Callback=
	function(_r19p)_G.AutoReceivePlayerQuest=_r19p 
	end})
end _rc(
function()
	while task.wait((37801-37800))do
		 
		if _G.AutoReceivePlayerQuest then
			 
			local _r19q 
			repeat pcall(
				function()game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("PlayerHunter"))
				end)_r19q=nil 
				while task.wait((0x68ED-0x68EC))do
					 
					if _G.AutoReceivePlayerQuest then
						 _r19q=(0x9370-0x936F)break 
					end 
				end 
			until _r19q~=((1*53)-52)
			return 
		end 
	end 
end)do
	 questsPlayersSection:AddToggle({Name=("Auto Kill Player Quest"),Default=false,Callback=
	function(_r19r)_G.AutoPlayerHunter=_r19r 
	end})
end _rc(
function()
	while task.wait()do
		 
		if _G.AutoPlayerHunter then
			 
			if game.Players.LocalPlayer.PlayerGui.Main.Quest.Visible==false then
				 task.wait(0.5)game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("PlayerHunter"))
			else 
			for _r19s,_r19t in pairs(game:GetService(("Workspace")).Characters:GetChildren())do
				 
				if string.find(game.Players.LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,_r19t.Name)then
					 
					repeat task.wait()
						if AutoHaki then
							 AutoHaki()
						end 
						if EquipWeapon then
							 EquipWeapon(_G.SelectWeapon)
						end Useskill=true _tp(_r19t.HumanoidRootPart.CFrame*CFrame.new((0x589B-0x589A),((7*93)-644),(0xFDF8-0xFDF5)))_r19t.HumanoidRootPart.Size=Vector3.new((0x39A9-0x396D),(0x627E-0x6242),(48920-48860))game:GetService(("VirtualUser")):CaptureController()game:GetService(("VirtualUser")):Button1Down(Vector2.new(((1280*72)-90880),(19418-18746)))
					until _G.AutoPlayerHunter==false or _r19t.Humanoid.Health<=((0*93)-0)Useskill=false game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("AbandonQuest"))
				end 
			end 
		end 
	end 
end 
end)do
	 questsPlayersSection:AddToggle({Name=("Auto Enable PvP"),Default=false,Callback=
	function(_r19u)_G.AutoPvP=_r19u 
	end})
end _rc(
function()
	while task.wait(0.5)do
		 
		if _G.AutoPvP then
			 
			local _r19v=game.Players.LocalPlayer.PlayerGui 
			if _r19v and _r19v.Main then
				 
				if _r19v.Main:FindFirstChild(("PvpDisabled"))and _r19v.Main.PvpDisabled.Visible then
					 pcall(
					function()game:GetService(("ReplicatedStorage")).Remotes.CommF_:InvokeServer(("EnablePvp"))
					end)
				end 
			end 
		end 
	end 
end)do
	 questsPlayersSection:AddToggle({Name=("Auto Safe Mode"),Default=false,Callback=
	function(_r19w)_G.SafeMode=_r19w 
	end})
end _rc(
function()
	while task.wait(0.1)do
		 
		if _G.SafeMode then
			 
			local _r19x=game.Players.LocalPlayer.Character 
			if _r19x then
				 
				local _r19y 
				repeat 
					local _r19z=_r19x:FindFirstChild(("HumanoidRootPart"))_r19y=nil 
					while true do
						 
						if _r19z then
							 _tp(_r19z.CFrame*CFrame.new(((0*42)-0),((1000*55)-54000),(0xA75E-0xA75E)))
						end 
						local _r1a0 
						while task.wait(0.1)do
							 
							if _G.SafeMode then
								 _r1a0=(0x3EF1-0x3EF0)break 
							end 
						end 
						if _r1a0~=(0xE5F1-0xE5F0)then
							 break 
						end _r19x=game.Players.LocalPlayer.Character _r19z=_r19x 
						if _r19z then
							 _r19y=(0xC02F-0xC02E)break 
						end 
					end 
				until _r19y~=(3915-3914)
				return 
			end 
		end 
	end 
end)localPlayerSettingsSection=_r4.Combat:CreateSection({Name=("LocalPlayer Settings")})do
	 
	local _r1a1=game:GetService(("Players"))game:GetService(("UserInputService"))
	local _r1a2=game:GetService(("RunService"))
	local _r1a3=_r1a1.LocalPlayer 
	local _r1a4=false 
	local _r1a5=((50*4)-150)
	local _r1a6 
	local _r1a7={f=((0*59)-0),b=(20633-20633),l=((0*80)-0),r=((0*73)-0)}
	local _r1a8 
	local _r1a9 
	local 
	function _r1aa()
		local 
		function _r1ab()
			local _r1ac=_r1a3.Character 
			if not _r1ac then
				 
				return 
			end 
			local _r1ad=_r1ac:FindFirstChildOfClass(("Humanoid"))
			if not _r1ad then
				 
				return 
			end 
			local _r1ae=_r1ad.MoveDirection _r1a7.f=(0xA879-0xA879)_r1a7.b=((0*40)-0)_r1a7.l=((0*45)-0)_r1a7.r=(12666-12666)
			if _r1ae.Z<-0.1 then
				 _r1a7.f=(37389-37388)
			elseif _r1ae.Z>0.1 then
				 _r1a7.b=(32454-32453)
			end 
			if _r1ae.X<-0.1 then
				 _r1a7.l=(0x4194-0x4193)
			elseif _r1ae.X>0.1 then
				 _r1a7.r=(0xCAB7-0xCAB6)
			end 
		end 
		local _r1af _r1af=_rf(_r1a2.Heartbeat,
		function()
			if _r1a4 then
				 _r1ab()
			elseif _r1af then
				 _r1af:Disconnect()
			end 
		end)
	end 
	local 
	function _r1ag(_r1ah)_r1a4=_r1ah 
		if _r1a4 then
			 
			if not _r1a3.Character then
				 
				return 
			end 
			local _r1ai=_r1a3.Character:FindFirstChildOfClass(("Humanoid"))
			local _r1aj 
			if _r1a3.Character:FindFirstChild(("Torso"))then
				 _r1aj=_r1a3.Character.Torso 
			else _r1aj=_r1a3.Character.UpperTorso 
		end 
		if not _r1ai or not _r1aj then
			 
			return 
		end 
		for _r1ak,_r1al in ipairs(_r1a3.Character:GetDescendants())do
			 
			if _r1al:IsA(("BasePart"))then
				 _r1al.CanCollide=false _r1al.Massless=true 
			end 
		end _rf(_r1a3.Character.DescendantAdded,
		function(_r1am)
			if _r1a4 and _r1am:IsA(("BasePart"))then
				 _r1am.CanCollide=false _r1am.Massless=true 
			end 
		end)_r1a8=Instance.new(("BodyGyro"),_r1aj)_r1a8.P=((90000*81)-7200000)_r1a8.maxTorque=Vector3.new(9e9,9e9,9e9)_r1a8.cframe=_r1aj.CFrame _r1a9=Instance.new(("BodyVelocity"),_r1aj)_r1a9.velocity=Vector3.new((0x9EEF-0x9EEF),(27904-27904),(59404-59404))_r1a9.maxForce=Vector3.new(9e9,9e9,9e9)_r1ai.PlatformStand=true _r1aa()_r1a6=_rf(_r1a2.Heartbeat,
		function()
			if not _r1a4 or not _r1a3.Character then
				 
				return 
			end 
			for _r1an,_r1ao in ipairs(_r1a3.Character:GetDescendants())do
				 
				if _r1ao:IsA(("BasePart"))and _r1ao.CanCollide then
					 _r1ao.CanCollide=false 
				end 
			end 
			if _r1a7.l+_r1a7.r==((0*17)-0)and _r1a7.f+_r1a7.b==((0*46)-0)then
				 _r1a9.velocity=Vector3.new((0x1D08-0x1D08),(0x8FA2-0x8FA2),((0*32)-0))
			else _r1a9.velocity=(workspace.CurrentCamera.CoordinateFrame.lookVector*(_r1a7.f+_r1a7.b)+(workspace.CurrentCamera.CoordinateFrame*CFrame.new(_r1a7.l+_r1a7.r,(_r1a7.f+_r1a7.b)*0.2,(0xAC11-0xAC11)).p-workspace.CurrentCamera.CoordinateFrame.p))*_r1a5 
		end _r1a8.cframe=workspace.CurrentCamera.CoordinateFrame 
	end)
else 
if _r1a6 then
	 _r1a6:Disconnect()_r1a6=nil 
end 
if _r1a3.Character then
	 
	local _r1ap=_r1a3.Character:FindFirstChildOfClass(("Humanoid"))
	if _r1ap then
		 _r1ap.PlatformStand=false 
	end 
	for _r1aq,_r1ar in ipairs(_r1a3.Character:GetDescendants())do
		 
		if _r1ar:IsA(("BasePart"))then
			 _r1ar.CanCollide=true _r1ar.Massless=false 
		end 
	end 
	if _r1a8 then
		 _r1a8:Destroy()
	end 
	if _r1a9 then
		 _r1a9:Destroy()
	end 
end _r1a7={f=(5323-5323),b=((0*22)-0),l=((0*16)-0),r=((0*70)-0)}
end 
end 
local 
function _r1as(_r1at)_r1a5=_r1at 
end localPlayerSettingsSection:AddToggle({Name=("Enable Fly"),Default=false,Callback=
function(_r1au)_r1ag(_r1au)
end})localPlayerSettingsSection:AddSlider({Name=("Speed Fly Mode"),Min=(0x3EBC-0x3EB2),Max=(3606-3406),Default=((50*36)-1750),Increment=((1*71)-70),Callback=
function(_r1av)_r1as(_r1av)
end})
end localPlayerSettingsSection:AddToggle({Name=("Dash No Cooldown"),Default=false,Callback=
function(_r1aw)getgenv().DodgeNoCD=_r1aw 
end})do
	 
	local 
	function _r1ax()
		local _r1ay=game.Players.LocalPlayer.Character:WaitForChild(("Dodge"))
		for _r1az,_r1b0 in pairs(getgc())do
			 
			if typeof(_r1b0)==("function")and getfenv(_r1b0).script==_r1ay then
				 
				for _r1b1,_r1b2 in pairs(getupvalues(_r1b0))do
					 
					if tostring(_r1b2)==("0.4")then
						 setupvalue(_r1b0,_r1b1,((0*83)-0))
					end 
				end 
			end 
		end 
	end 
end do
	 localPlayerSettingsSection:AddToggle({Name=("Instant Mink V3"),Default=false,Callback=
	function(_r1b3)InfAblities=_r1b3 
	end})
end _rc(
function()
	while wait(0.2)do
		 pcall(
		function()
			if InfAblities then
				 
				if not _r17r.Character.HumanoidRootPart:FindFirstChild(("Agility"))then
					 
					local _r1b4=_r13a.FX.Agility:Clone()_r1b4.Name=("Agility")_r1b4.Parent=_r17r.Character.HumanoidRootPart 
				end 
			else _r17r.Character.HumanoidRootPart.Agility:Destroy()
		end 
	end)
end 
end)do
	 localPlayerSettingsSection:AddToggle({Name=("Instant Energy"),Default=false,Callback=
	function(_r1b5)infEnergy=_r1b5 
		if _r1b5 then
			 getInfinity_Ability(("Energy"),infEnergy)
		end 
	end})
end localPlayerSettingsSection:AddToggle({Name=("Instant Soru"),Default=false,Callback=
function(_r1b6)_G.InfSoru=_r1b6 
	if _r1b6 then
		 getInfinity_Ability(("Soru"),_G.InfSoru)
	end 
end})do
	 localPlayerSettingsSection:AddToggle({Name=("Instant Observation Range"),Default=false,Callback=
	function(_r1b7)_G.InfiniteObRange=_r1b7 
		if _r1b7 then
			 getInfinity_Ability(("Observation"),_G.InfiniteObRange)
		end 
	end})
end localPlayerSettingsSection:AddToggle({Name=("Ignore Same Teams"),Default=false,Callback=
function(_r1b8)_G.NoAimTeam=_r1b8 
end})do
	 localPlayerSettingsSection:AddToggle({Name=("Accept Allies"),Default=false,Callback=
	function(_r1b9)_G.AcceptAlly=_r1b9 
	end})
end _rc(
function()
	while wait(Sec)do
		 
		if _G.AcceptAlly then
			 pcall(
			function()
				for _r1ba,_r1bb in pairs(ply:GetChildren())do
					 
					if _r1bb.Name~=_r17r.Name and _r1bb:FindFirstChild(("Humanoid"))and _r1bb:FindFirstChild(("HumanoidRootPart"))then
						 _r13a:WaitForChild(("Remotes")):WaitForChild(("CommF_")):InvokeServer(("AcceptAlly"),_r1bb.Name)
					end 
				end 
			end)
		end 
	end 
end)travelSeaSection=_r4.Travel:CreateSection({Name=("Travel - Worlds")})do
	 travelSeaSection:AddButton({Name=("Travel East Blue (World 1)"),Callback=
	function()
	end})
end do
	 travelSeaSection:AddButton({Name=("Travel Dressrosa (World 2)"),Callback=
	function()
	end})
end do
	 travelSeaSection:AddButton({Name=("Travel Zou (World 3)"),Callback=
	function()
	end})
end travelIslandSection=_r4.Travel:CreateSection({Name=("Travel - Island")})Location={}
for _r1bc,_r1bd in pairs(workspace._WorldOrigin.Locations:GetChildren())do
	 table.insert(Location,_r1bd.Name)
end do
	 Travelllll=_rm(travelIslandSection,{Name=("Select Travelling"),Options=Location,Default=(0xA9D0-0xA9CF),Callback=
	function(_r1be)_G.Island=_r1be 
	end})
end do
	 GoIsland=travelIslandSection:AddToggle({Name=("Auto Travel"),Default=false,Callback=
	function(_r1bf)_G.Teleport=_r1bf 
		if _r1bf then
			 
			for _r1bg,_r1bh in pairs(workspace._WorldOrigin.Locations:GetChildren())do
				 
				if _r1bh.Name==_G.Island then
					 
					while true do
						 wait()_tp(_r1bh.CFrame*CFrame.new((0x6397-0x6397),((30*91)-2700),(0x87CA-0x87CA)))
						if _G.Teleport then
							 
							if Root.CFrame==_r1bh.CFrame then
								 break 
							end 
						else break 
					end 
				end 
			end 
		end 
	end 
end})
end travelPortalSection=_r4.Travel:CreateSection({Name=("Travel - Portal")})
if World1 then
	 Location_Portal={("Sky"),("UnderWater")}
elseif World2 then
	 Location_Portal={("SwanRoom"),("Cursed Ship")}
elseif World3 then
	 Location_Portal={("Castle On The Sea"),("Mansion Cafe"),("Hydra Teleport"),("Canvendish Room"),("Temple of Time")}
end PortalTP=_rm(travelPortalSection,{Name=("Select Portal"),Options=Location_Portal,Default=((1*27)-26),Callback=
function(_r1bi)_G.Island_PT=_r1bi 
end})do
	 travelPortalSection:AddButton({Name=("requestEntrance"),Callback=
	function()
	end})
end travelNpcSection=_r4.Travel:CreateSection({Name=("Travel - NPCs")})
for _r1bj,_r1bk in pairs(_r13a.NPCs:GetChildren())do
	 table.insert(NPCList,_r1bk.Name)
end do
	 NPCsPos=_rm(travelNpcSection,{Name=("Select NPCs"),Options=NPCList,Default=(31027-31026),Callback=
	function(_r1bl)_G.TPNpc_Selected=_r1bl 
	end})
end do
	 GoNPCs=travelNpcSection:AddToggle({Name=("Auto Tween to NPC"),Default=false,Callback=
	function(_r1bm)_G.TPNpc=_r1bm 
	end})
end _rc(
function()
	while wait(Sec)do
		 
		if _G.TPNpc then
			 pcall(
			function()
				for _r1bn,_r1bo in pairs(_r13a.NPCs:GetChildren())do
					 
					if _r1bo.Name==(_G.TPNpc_Selected or NPClist)then
						 _tp(_r1bo.HumanoidRootPart.CFrame)
					end 
				end 
			end)
		end 
	end 
end)optionsSection=_r4.Shop:CreateSection({Name=("Shop Options")})optionsSection:AddButton({Name=("Buy Buso"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyHaki"),("Buso"))
end})do
	 optionsSection:AddButton({Name=("Buy Geppo"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyHaki"),("Geppo"))
	end})
end optionsSection:AddButton({Name=("Buy Soru"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyHaki"),("Soru"))
end})optionsSection:AddButton({Name=("Buy Ken"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("KenTalk"),("Buy"))
end})fightingStyleSection=_r4.Shop:CreateSection({Name=("Fighting - Style")})do
	 fightingStyleSection:AddButton({Name=("Buy Black Leg"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyBlackLeg"))
	end})
end fightingStyleSection:AddButton({Name=("Buy Electro"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyElectro"))
end})fightingStyleSection:AddButton({Name=("Buy Fishman Karate"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyFishmanKarate"))
end})do
	 fightingStyleSection:AddButton({Name=("Buy DragonClaw"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BlackbeardReward"),("DragonClaw"),("2"))
	end})
end do
	 fightingStyleSection:AddButton({Name=("Buy Superhuman"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuySuperhuman"))
	end})
end fightingStyleSection:AddButton({Name=("Buy Death Step"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyDeathStep"))
end})do
	 fightingStyleSection:AddButton({Name=("Buy Sharkman Karate"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuySharkmanKarate"))
	end})
end do
	 fightingStyleSection:AddButton({Name=("Buy ElectricClaw"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyElectricClaw"))
	end})
end fightingStyleSection:AddButton({Name=("Buy DragonTalon"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyDragonTalon"))
end})fightingStyleSection:AddButton({Name=("Buy Godhuman"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyGodhuman"))
end})fightingStyleSection:AddButton({Name=("Buy SanguineArt"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuySanguineArt"))
end})accessorySection=_r4.Shop:CreateSection({Name=("Accessory")})do
	 accessorySection:AddButton({Name=("Buy Tomoe Ring"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Tomoe Ring"))
	end})
end accessorySection:AddButton({Name=("Buy Black Cape"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Black Cape"))
end})do
	 accessorySection:AddButton({Name=("Buy Swordsman Hat"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Swordsman Hat"))
	end})
end accessorySection:AddButton({Name=("Buy Bizarre Rifle"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("Ectoplasm"),("Buy"),((1*39)-38))
end})do
	 accessorySection:AddButton({Name=("Buy Ghoul Mask"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("Ectoplasm"),("Buy"),((2*22)-42))
	end})
end firstSeaWeaponsSection=_r4.Shop:CreateSection({Name=("Weapon World1")})do
	 firstSeaWeaponsSection:AddButton({Name=("Buy Cutlass"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Cutlass"))
	end})
end firstSeaWeaponsSection:AddButton({Name=("Buy Katana"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Katana"))
end})do
	 firstSeaWeaponsSection:AddButton({Name=("Buy Iron Mace"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Iron Mace"))
	end})
end do
	 firstSeaWeaponsSection:AddButton({Name=("Buy Duel Katana"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Duel Katana"))
	end})
end do
	 firstSeaWeaponsSection:AddButton({Name=("Buy Triple Katana"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Triple Katana"))
	end})
end firstSeaWeaponsSection:AddButton({Name=("Buy Pipe"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Pipe"))
end})do
	 firstSeaWeaponsSection:AddButton({Name=("Buy Dual-Headed Blade"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Dual-Headed Blade"))
	end})
end do
	 firstSeaWeaponsSection:AddButton({Name=("Buy Bisento"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Bisento"))
	end})
end firstSeaWeaponsSection:AddButton({Name=("Buy Soul Cane"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Soul Cane"))
end})do
	 firstSeaWeaponsSection:AddButton({Name=("Buy Slingshot"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Slingshot"))
	end})
end do
	 firstSeaWeaponsSection:AddButton({Name=("Buy Musket"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Musket"))
	end})
end firstSeaWeaponsSection:AddButton({Name=("Buy Dual Flintlock"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Dual Flintlock"))
end})do
	 firstSeaWeaponsSection:AddButton({Name=("Buy Flintlock"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Flintlock"))
	end})
end do
	 firstSeaWeaponsSection:AddButton({Name=("Buy Refined Flintlock"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Refined Flintlock"))
	end})
end firstSeaWeaponsSection:AddButton({Name=("Buy Cannon"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BuyItem"),("Cannon"))
end})firstSeaWeaponsSection:AddButton({Name=("Buy Kabucha"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BlackbeardReward"),("Slingshot"),("2"))
end})fragmentsShopSection=_r4.Shop:CreateSection({Name=("Fragments shop")})fragmentsShopSection:AddButton({Name=("Buy Refund Stats"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("BlackbeardReward"),("Refund"),("2"))
end})do
	 fragmentsShopSection:AddButton({Name=("Buy Reroll Race"),Callback=
	function()_r13a.Remotes.CommF_:InvokeServer(("BlackbeardReward"),("Reroll"),("2"))
	end})
end fragmentsShopSection:AddButton({Name=("Buy Ghoul Race"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("Ectoplasm"),(" Change"),(0xB30A-0xB306))
end})fragmentsShopSection:AddButton({Name=("Buy Cyborg Race (2.5k)"),Callback=
function()_r13a.Remotes.CommF_:InvokeServer(("CyborgTrainer"),(" Buy"))
end})fragmentsShopSection:AddButton({Name=("Buy Draco Race"),Callback=
function()_rc(
	function()_tp(CFrame.new(5814.42724609375,1208.3267822265625,884.57855224609375))
		local _r1bp=Vector3.new(5814.42724609375,1208.3267822265625,884.57855224609375)
		while true do
			 task.wait()
			if not _r17r.Character then
				 continue 
			end 
			if _r17r.Character.HumanoidRootPart and(_r17r.Character.HumanoidRootPart.Position-_r1bp).Magnitude<(0x7A4C-0x7A4B)then
				 break 
			end 
		end _r13a.Modules.Net:FindFirstChild(("RF/InteractDragonQuest")):InvokeServer(unpack({{NPC=("Dragon Wizard"),Command=("DragonRace")}}))
	end)
end})serverFunctionSection=_r4.Misc:CreateSection({Name=("Server - Function")})serverFunctionSection:AddButton({Name=("Redeem All Codes"),Callback=
function()
	local _r1bq={("LIGHTNINGABUSE"),("1LOSTADMIN"),("ADMINFIGHT"),("GIFTING_HOURS"),("NOMOREHACK"),("BANEXPLOIT"),("WildDares"),("BossBuild"),("GetPranked"),("EARN_FRUITS"),("SUB2GAMERROBOT_RESET1"),("KITT_RESET"),("Bignews"),("CHANDLER"),("Fudd10"),("fudd10_v2"),("Sub2UncleKizaru"),("FIGHT4FRUIT"),("kittgaming"),("TRIPLEABUSE"),("Sub2CaptainMaui"),("Sub2Fer999"),("Enyu_is_Pro"),("Magicbus"),("JCWK"),("Starcodeheo"),("Bluxxy"),("SUB2GAMERROBOT_EXP1"),("Sub2NoobMaster123"),("Sub2Daigrock"),("Axiore"),("TantaiGaming"),("StrawHatMaine"),("Sub2OfficialNoobie"),("TheGreatAce"),("JULYUPDATE_RESET"),("ADMINHACKED"),("SEATROLLING"),("24NOADMIN"),("ADMIN_TROLL"),("NEWTROLL"),("SECRET_ADMIN"),("staffbattle"),("NOEXPLOIT"),("NOOB2ADMIN"),("CODESLIDE"),("fruitconcepts"),("krazydares")}
	local _r1br=game:GetService(("ReplicatedStorage")):WaitForChild(("Remotes")):FindFirstChild(("Redeem"))
	if not _r1br then
		 
		return 
	end 
	for _r1bs,_r1bt in ipairs(_r1bq)do
		 task.wait((0xB70A-0xB70A))pcall(
		function()
			if _r1br.InvokeServer then
				 _r1br:InvokeServer(_r1bt)
			else _r1br:FireServer(_r1bt)
		end 
	end)
end 
end})serverFunctionSection:AddButton({Name=("Rejoin Server"),Callback=
function()game:GetService(("TeleportService")):Teleport(game.PlaceId,game.Players.LocalPlayer)
end})serverFunctionSection:AddButton({Name=("Hop Server"),Callback=
function()_rc(
	function()
		local _r1bu=game:GetService(("HttpService"))
		local _r1bv=game:GetService(("TeleportService"))
		local _r1bw=game:GetService(("Players"))
		local _r1bx,_r1by=pcall(
		function()
			local _r1bz=game:HttpGet(("https://games.roblox.com/v1/games/")..game.PlaceId..("/servers/Public?sortOrder=Asc&limit=100"))
			return _r1bu:JSONDecode(_r1bz).data 
		end)
		if _r1bx and _r1by then
			 
			local _r1c0 
			for _r1c1,_r1c2 in pairs(_r1by)do
				 
				if _r1c2.playing<_r1c2.maxPlayers then
					 _r1c0=_r1c2.id 
				end 
			end 
			if _r1c0 then
				 pcall(
				function()_r1bv:TeleportToPlaceInstance(game.PlaceId,_r1c0,_r1bw.LocalPlayer)
				end)
			end 
		end 
	end)
end})serverFunctionSection:AddButton({Name=("Hop to Lowest Players"),Callback=
function()
	local _r1c3=game:GetService(("HttpService"))
	local _r1c4=game:GetService(("TeleportService"))
	local _r1c5=("https://games.roblox.com/v1/games/")..game.PlaceId..("/servers/Public?sortOrder=Asc&limit=100")
	local 
	function _r1c6(_r1c7)
		local _r1c8=game:HttpGet(_r1c5..(_r1c7 and("&cursor=").._r1c7 or("\194\143")))
		return _r1c3:JSONDecode(_r1c8)
	end 
	local _r1c9 
	local _r1ca 
	repeat 
		local _r1cb=_r1c6(_r1c9)_r1ca=_r1cb.data[((1*45)-44)]_r1c9=_r1cb.nextPageCursor 
	until _r1ca _r1c4:TeleportToPlaceInstance(game.PlaceId,_r1ca.id,_r17r)
end})
local _r1cc=game:GetService(("ReplicatedStorage"))serverFunctionSection:AddButton({Name=("Hop to Lowest Pings Server"),Callback=
function()
	local _r1cd=game:GetService(("HttpService"))
	local _r1ce=game:GetService(("TeleportService"))
	local _r1cf=game:GetService(("Stats"))
	local 
	function _r1cg(_r1ch,_r1ci)
		local _r1cj=string.format(("https://games.roblox.com/v1/games/%d/servers/Public?limit=%d"),_r1ch,_r1ci)
		local _r1ck,_r1cl=pcall(
		function()
			return _r1cd:JSONDecode(game:HttpGet(_r1cj))
		end)
		if _r1ck and _r1cl and _r1cl.data then
			 
			return _r1cl.data 
		end 
		return nil 
	end 
	local _r1cm=_r1cg(game.PlaceId,(0x3B27-0x3AC3))
	if not _r1cm then
		 
		return 
	end 
	local _r1cn=_r1cm[((1*60)-59)]
	for _r1co,_r1cp in pairs(_r1cm)do
		 
		if _r1cp.ping<_r1cn.ping and _r1cp.playing<_r1cp.maxPlayers then
			 _r1cn=_r1cp 
		end 
	end 
	if tonumber(_r1cf.Network.ServerStatsItem[("Data Ping")]:GetValueString():match(("(%d+)")))>=((100*32)-3100)then
		 _r1ce:TeleportToPlaceInstance(game.PlaceId,_r1cn.id)
	end 
end})do
	 serverFunctionSection:AddInput({Name=("Input Job Id"),Default=("\194\143"),Placeholder=("Job ID"),Callback=
	function(_r1cq)_G.Rechat=_r1cq 
	end})
end serverFunctionSection:AddButton({Name=("Teleport [Job ID]"),Callback=
function()
	if _G.Rechat and _G.Rechat~=("\194\143")then
		 game:GetService(("TeleportService")):TeleportToPlaceInstance(game.PlaceId,_G.Rechat,_r17r)
	end 
end})do
	 serverFunctionSection:AddButton({Name=("Copy JobID"),Callback=
	function()setclipboard(tostring(game.JobId))
	end})
end playerGuiOthersSection=_r4.Misc:CreateSection({Name=("Player Gui / Others")})playerGuiOthersSection:AddButton({Name=("Open Awakenings Expert"),Callback=
function()_r17r.PlayerGui.Main.AwakeningToggler.Visible=true 
end})playerGuiOthersSection:AddButton({Name=("Open Title Selection"),Callback=
function()_r1cc.Remotes.CommF_:InvokeServer(("getTitles"),true)_r17r.PlayerGui.Main.Titles.Visible=true 
end})DisbleChat=playerGuiOthersSection:AddToggle({Name=("Disable Chat GUI"),Default=false,Callback=
function(_r1cr)_G.Rechat=_r1cr 
	if _G.Rechat==true then
		 game:GetService(("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.Chat,false)
	elseif _G.Rechat==false then
		 game:GetService(("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.Chat,true)
	end 
end})do
	 DisbleLeaderB=playerGuiOthersSection:AddToggle({Name=("Disable Leader Board GUI"),Default=false,Callback=
	function(_r1cs)ReLeader=_r1cs 
		if ReLeader==true then
			 game:GetService(("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,false)
		elseif ReLeader==false then
			 game:GetService(("StarterGui")):SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList,true)
		end 
	end})
end playerGuiOthersSection:AddButton({Name=("Set Pirate Team"),Callback=
function()_r1cc.Remotes.CommF_:InvokeServer(("SetTeam"),("Pirates"))
end})do
	 playerGuiOthersSection:AddButton({Name=("Set Marine Team"),Callback=
	function()_r1cc.Remotes.CommF_:InvokeServer(("SetTeam"),("Marines"))
	end})
end UnPortal=playerGuiOthersSection:AddToggle({Name=("Unlock All Portals"),Default=false,Callback=
function(_r1ct)_G.PortalUnLock=_r1ct 
end})_rc(
function()
	while wait(Sec)do
		 pcall(
		function()
			if _G.PortalUnLock then
				 
				if _r1o.Pos(CstlePos_Miti,(0x5932-0x592A))then
					 _r1cc.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(-12471.169921875,374.94024658203,-7551.677734375))
				elseif _r1o.Pos(Man3Pos_Miti,((8*31)-240))then
					 _r1cc.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(-5072.08984375,314.5412902832,-3151.1098632812))
				elseif _r1o.Pos(HydraPos_Miti,((8*36)-280))then
					 _r1cc.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(5748.7587890625,610.44982910156,-267.81704711914))
				elseif _r1o.Pos(HydratoCastle,((8*81)-640))then
					 _r1cc.Remotes.CommF_:InvokeServer(("requestEntrance"),Vector3.new(-5072.08984375,314.5412902832,-3151.1098632812))
				end 
			end 
		end)
	end 
end)graphicsHakiStatsSection=_r4.Misc:CreateSection({Name=("Graphics / Haki Stats")})HakiSt={("State 0"),("State 1"),("State 2"),("State 3"),("State 4"),("State 5")}HakiStat=_rm(graphicsHakiStatsSection,{Name=("Select Haki States"),Options=HakiSt,Default=((1*79)-78),Callback=
function(_r1cu)_G.SelectStateHaki=_r1cu 
end})do
	 graphicsHakiStatsSection:AddButton({Name=("ChangeBusoStage"),Callback=
	function()
		if _G.SelectStateHaki==("State 0")then
			 _r1cc.Remotes.CommF_:InvokeServer(("ChangeBusoStage"),(0x81A0-0x81A0))
		elseif _G.SelectStateHaki==("State 1")then
			 _r1cc.Remotes.CommF_:InvokeServer(("ChangeBusoStage"),((1*35)-34))
		elseif _G.SelectStateHaki==("State 2")then
			 _r1cc.Remotes.CommF_:InvokeServer(("ChangeBusoStage"),(40019-40017))
		elseif _G.SelectStateHaki==("State 3")then
			 _r1cc.Remotes.CommF_:InvokeServer(("ChangeBusoStage"),((3*93)-276))
		elseif _G.SelectStateHaki==("State 4")then
			 _r1cc.Remotes.CommF_:InvokeServer(("ChangeBusoStage"),((4*14)-52))
		elseif _G.SelectStateHaki==("State 5")then
			 _r1cc.Remotes.CommF_:InvokeServer(("ChangeBusoStage"),(58297-58292))
		end 
	end})
end do
	 rtxM=graphicsHakiStatsSection:AddToggle({Name=("RTX Mode"),Default=false,Callback=
	function(_r1cv)_G.RTXMode=_r1cv 
		for _r1cw,_r1cx in pairs(game.Lighting:GetChildren())do
			 
			if _r1cx.Name==("RTXColorCorrection")or _r1cx.Name==("RTXTint")then
				 _r1cx:Destroy()
			end 
		end 
		if _G.RTXMode then
			 
			local _r1cy=Instance.new(("ColorCorrectionEffect"),game.Lighting)_r1cy.Name=("RTXColorCorrection")
			local _r1cz=Instance.new(("ColorCorrectionEffect"),game.Lighting)_r1cz.Name=("RTXTint")OldAmbient=game.Lighting.Ambient OldBrightness=game.Lighting.Brightness OldColorShift_Top=game.Lighting.ColorShift_Top OldBrightnessc=_r1cy.Brightness OldContrastc=_r1cy.Contrast OldTintColorc=_r1cy.TintColor OldTintColore=_r1cz.TintColor _r1cy.Brightness=0.176 _r1cy.Contrast=0.39 _r1cy.TintColor=Color3.fromRGB((0x11D5-0x10FC),((145*44)-6235),((57*7)-342))_r1cz.TintColor=Color3.fromRGB((6756-6539),((145*60)-8555),((57*31)-1710))game.Lighting.FogEnd=(38244-37245)_rc(
			function()
				while _G.RTXMode do
					 wait()game.Lighting.Ambient=Color3.fromRGB((0x35FE-0x35DD),(16397-16364),(0x4BF4-0x4BD3))game.Lighting.Brightness=0.3 
					if not _G.RTXMode then
						 break 
					end 
					if _r17r.Character then
						 
						if _r17r.Character:FindFirstChild(("HumanoidRootPart"))then
							 
							if not _r17r.Character.HumanoidRootPart:FindFirstChild(("RTXPointLight"))then
								 
								local _r1d0=Instance.new(("PointLight"))_r1d0.Name=("RTXPointLight")_r1d0.Parent=_r17r.Character.HumanoidRootPart _r1d0.Range=((15*85)-1260)_r1d0.Color=Color3.fromRGB(((217*72)-15407),(47662-47517),((57*19)-1026))
							end 
						end 
					end 
				end 
			end)
		else pcall(
		function()
			if OldAmbient then
				 game.Lighting.Ambient=OldAmbient 
			end 
			if OldBrightness then
				 game.Lighting.Brightness=OldBrightness 
			end 
			if OldColorShift_Top then
				 game.Lighting.ColorShift_Top=OldColorShift_Top 
			end game.Lighting.FogEnd=((2500*56)-137500)
		end)
		for _r1d1,_r1d2 in pairs(game.Lighting:GetChildren())do
			 
			if _r1d2.Name==("RTXColorCorrection")or _r1d2.Name==("RTXTint")then
				 _r1d2:Destroy()
			end 
		end 
		if _r17r.Character then
			 
			if _r17r.Character:FindFirstChild(("HumanoidRootPart"))then
				 
				local _r1d3=_r17r.Character.HumanoidRootPart:FindFirstChild(("RTXPointLight"))
				if _r1d3 then
					 _r1d3:Destroy()
				end 
			end 
		end 
	end 
end})
end graphicsHakiStatsSection:AddButton({Name=("Fast Mode"),Callback=
function()
	for _r1d4,_r1d5 in pairs(workspace:GetDescendants())do
		 
		if table.find(_r1d,_r1d5.ClassName)then
			 _r1d5.Material=("Plastic")
		end 
	end 
end})graphicsHakiStatsSection:AddButton({Name=("Low CPU"),Callback=
function()LowCpu()
end})do
	 graphicsHakiStatsSection:AddButton({Name=("increase Boats"),Callback=
	function()
		for _r1d6,_r1d7 in pairs(workspace.Boats:GetChildren())do
			 
			if tostring(_r1d7.Owner.Value)==tostring(_r17r.Name)then
				 
				for _r1d8,_r1d9 in pairs(_r1d7:GetDescendants())do
					 
					if _r1d9:IsA(("VehicleSeat"))then
						 _r1d9.MaxSpeed=(0xAA7-0x949)_r1d9.Torque=0.2 _r1d9.TurnSpeed=(32048-32043)_r1d9.HeadsUpDisplay=true 
					end 
				end 
			end 
		end 
	end})
end graphicsHakiStatsSection:AddButton({Name=("Remove Sky Fog"),Callback=
function()
	for _r1da,_r1db in pairs(game.Lighting:GetChildren())do
		 
		if _r1db.Name==("Sky")or _r1db.Name==("LightingLayers")or _r1db.Name==("SeaTerrorCC")or _r1db.Name==("FantasySky")then
			 _r1db:Destroy()
		end 
	end 
end})configureGodSection=_r4.Misc:CreateSection({Name=("Configure - God")})configureGodSection:AddButton({Name=("Rain Fruits (Client)"),Callback=
function()
	if _r1cc:FindFirstChild(("Assets"))then
		 
		if _r1cc.Assets:FindFirstChild(("Models"))then
			 
			local _r1dc=_r1cc.Assets.Models:GetChildren()
			for _r1dd,_r1de in pairs(_r1dc)do
				 
				if _r1de:IsA(("Model"))and _r1de.Name~=("IceSpikes4")then
					 
					local _r1df=_r1de:Clone()_r1df.Parent=workspace 
					if _r1df:FindFirstChild(("Float"))then
						 _r1df.Float:Destroy()
					end _r1df:SetPrimaryPartCFrame(CFrame.new(_r17r.Character.HumanoidRootPart.Position+Vector3.new(math.random(-(0xEB2E-0xEAFC),(42288-42238)),((100*68)-6700),math.random(-((50*66)-3250),(0xDFA7-0xDF75)))))
				end 
			end 
		end 
	end 
end})fullBrightToggle=configureGodSection:AddToggle({Name=("Full Bright"),Default=false,Callback=
function(_r1dg)_G.SelectDN=_r1dg 
end})DayN=_rm(configureGodSection,{Name=("Select Time"),Options={("Day"),("Night")},Default=((1*87)-86),Callback=
function(_r1dh)_G.SelectDN=_r1dh 
end})dayornight=configureGodSection:AddToggle({Name=("Time"),Default=false,Callback=
function(_r1di)_G.daylightN=_r1di 
end})do
	 _rc(
	function()
		while task.wait()do
			 
			if _G.daylightN then
				 
				if _G.SelectDN==("Day")then
					 Lighting.ClockTime=(19501-19489)
				elseif _G.SelectDN==("Night")then
					 Lighting.ClockTime=(48229-48229)
				end 
			end 
		end 
	end)
end walkWater=configureGodSection:AddToggle({Name=("Walk on Water"),Default=true,Callback=
function(_r1dj)_G.WalkWater_Part=_r1dj pcall(
	function()
		local _r1dk=game:GetService(("Workspace")):WaitForChild(("Map"),(38679-38674))_r1dk=_r1dk and _r1dk:WaitForChild(("WaterBase-Plane"),(0x8624-0x861F))
		if not _r1dk then
			 
			return 
		end 
		local _r1dl=game.Players.LocalPlayer.Character 
		local _r1dm=_r1dl and _r1dl:FindFirstChild(("HumanoidRootPart"))
		if _r1dm then
			 
			local _r1dn=_r1dm.Position.Y 
			local _r1do=_r1dk.Position.Y 
			if math.abs(_r1dn-_r1do)<(0xA44B-0xA3D3)then
				 
				return 
			end 
		end 
		if _G.WalkWater_Part then
			 _r1dk.Size=Vector3.new((0xF245-0xEE5D),((112*29)-3136),(0x4C3-0xDB))
		else _r1dk.Size=Vector3.new(((1000*87)-86000),(2382-2302),((1000*27)-26000))
	end 
end)
end})_rc(
function()task.wait((0xA83B-0xA838))
	for _r1dp=(35083-35082),(29521-29461)do
		 
		if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild(("HumanoidRootPart"))then
			 break 
		end task.wait(0.5)
	end pcall(
	function()
		if _G.WalkWater_Part==nil then
			 _G.WalkWater_Part=true 
		end 
		local _r1dq=workspace:FindFirstChild(("Map"))and workspace.Map:FindFirstChild(("WaterBase-Plane"))
		if not _r1dq then
			 
			return 
		end 
		local _r1dr=game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild(("HumanoidRootPart"))
		if _r1dr and math.abs(_r1dr.Position.Y-_r1dq.Position.Y)<(0xC526-0xC4AE)then
			 
			return 
		end _r1dq.Size=Vector3.new(((1000*68)-67000),_G.WalkWater_Part and(0xDFED-0xDF7D)or(0x7277-0x7227),(0xDCD7-0xD8EF))
	end)
end)do
	 iceWalk=configureGodSection:AddToggle({Name=("Ice Walk"),Default=false,Callback=
	function(_r1ds)_G.WalkWater=_r1ds 
	end})
end do
	 _rc(
	function()
		while task.wait()do
			 
			if _G.WalkWater then
				 pcall(
				function()
					if _r17r.Character then
						 
						if _r17r.Character:FindFirstChild(("LeftFoot"))then
							 
							local _r1dt=_r1cc.Assets.Models.IceSpikes4:Clone()_r1dt.Parent=workspace _r1dt.Size=Vector3.new(((3*55)-162)+math.random((0x8CA0-0x8C96),(0x2BF1-0x2BE5)),1.7,(43777-43774)+math.random(((10*4)-30),(26385-26373)))_r1dt.Color=Color3.fromRGB((19516-19388),(0xD084-0xCFC9),(0x653B-0x6460))_r1dt.CFrame=CFrame.new(_r17r.Character.Head.Position.X,-3.8,_r17r.Character.Head.Position.Z)*CFrame.Angles((math.random()-0.5)*0.06,math.random()*(29735-29728),(math.random()-0.5)*0.07)
							local _r1du={Size=Vector3.new((0x829F-0x829F),0.3,(29527-29527))}
							local _r1dv=TW:Create(_r1dt,TweenInfo.new((0x6CC3-0x6CC1),Enum.EasingStyle.Quad,Enum.EasingDirection.In),_r1du)_rf(_r1dv.Completed,
							function()_r1dt:Destroy()
							end)_r8[_r1dv]=true _r1dv:Play()
						end 
					end 
				end)
			end 
		end 
	end)
end do
	 
	local _r1dw=game.Players.LocalPlayer 
	local 
	function _r1dx(_r1dy)
		if not _r1dy then
			 
			return false 
		end 
		local _r1dz=_r1dy:FindFirstChild(("Humanoid"))
		return _r1dz and _r1dz.Health>(53995-53995)
	end 
	local 
	function _r1e0(_r1e1,_r1e2)
		local _r1e3=game:GetService(("Workspace")).Enemies:GetChildren()
		local _r1e4=game:GetService(("Players")):GetPlayers()
		local _r1e5={}
		local _r1e6=_r1e1:GetPivot().Position 
		for _r1e7,_r1e8 in ipairs(_r1e3)do
			 
			local _r1e9=_r1e8:FindFirstChild(("HumanoidRootPart"))
			if _r1e9 and _r1dx(_r1e8)and(_r1e9.Position-_r1e6).Magnitude<=_r1e2 then
				 table.insert(_r1e5,_r1e8)
			end 
		end 
		for _r1ea,_r1eb in ipairs(_r1e4)do
			 
			if _r1eb~=_r1dw and _r1eb.Character then
				 
				local _r1ec=_r1eb.Character:FindFirstChild(("HumanoidRootPart"))
				if _r1ec and _r1dx(_r1eb.Character)and(_r1ec.Position-_r1e6).Magnitude<=_r1e2 then
					 table.insert(_r1e5,_r1eb.Character)
				end 
			end 
		end 
		return _r1e5 
	end AttackNoCoolDown=
	function()
		local _r1ed=game:GetService(("Players")).LocalPlayer 
		local _r1ee=_r1ed.Character 
		if not _r1ee then
			 
			return 
		end 
		local _r1ef 
		for _r1eg,_r1eh in ipairs(_r1ee:GetChildren())do
			 
			if _r1eh:IsA(("Tool"))then
				 _r1ef=_r1eh break 
			end 
		end 
		if not _r1ef then
			 
			return 
		end 
		local _r1ei=_r1e0(_r1ee,(0xCFCC-0xCF90))
		if#_r1ei==(0x9649-0x9649)then
			 
			return 
		end 
		local _r1ej=game:GetService(("ReplicatedStorage"))
		local _r1ek=_r1ej:FindFirstChild(("Modules"))
		if not _r1ek then
			 
			return 
		end 
		local _r1el=_r1ej:WaitForChild(("Modules")):WaitForChild(("Net")):WaitForChild(("RE/RegisterAttack"))
		local _r1em=_r1ej:WaitForChild(("Modules")):WaitForChild(("Net")):WaitForChild(("RE/RegisterHit"))
		if not _r1el or not _r1em then
			 
			return 
		end 
		local _r1en={}
		local _r1eo 
		for _r1ep,_r1eq in ipairs(_r1ei)do
			 
			if not _r1eq:GetAttribute(("IsBoat"))then
				 
				local _r1er={("RightLowerArm"),("RightUpperArm"),("LeftLowerArm"),("LeftUpperArm"),("RightHand"),("LeftHand")}
				local _r1es=_r1eq:FindFirstChild(_r1er[math.random(#_r1er)])or _r1eq.PrimaryPart 
				if _r1es then
					 table.insert(_r1en,{_r1eq,_r1es})_r1eo=_r1es 
				end 
			end 
		end 
		if not _r1eo then
			 
			return 
		end _r1el:FireServer((0x74CA-0x74CA))
		local _r1et=_r1ed:FindFirstChild(("PlayerScripts"))
		if not _r1et then
			 
			return 
		end 
		local _r1eu=_r1et:FindFirstChildOfClass(("LocalScript"))
		while not _r1eu do
			 _r1et.ChildAdded:Wait()_r1eu=_r1et:FindFirstChildOfClass(("LocalScript"))
		end 
		local _r1ev 
		if getsenv then
			 
			local _r1ew,_r1ex=pcall(getsenv,_r1eu)
			if _r1ew and _r1ex then
				 _r1ev=_r1ex._G.SendHitsToServer 
			end 
		end 
		local _r1ey,_r1ez=pcall(
		function()
			return require(_r1ek.Flags).COMBAT_REMOTE_THREAD or false 
		end)
		if _r1ey and _r1ez and _r1ev then
			 _r1ev(_r1eo,_r1en)
		elseif _r1ey and not _r1ez then
			 _r1em:FireServer(_r1eo,_r1en)
		end 
	end 
end CameraShakerR=require(game.ReplicatedStorage.Util.CameraShaker)CameraShakerR:Stop()do
	 get_Monster=
	function()
		for _r1f0,_r1f1 in pairs(workspace.Enemies:GetChildren())do
			 
			local _r1f2=_r1f1:FindFirstChild(("UpperTorso"))or _r1f1:FindFirstChild(("Head"))
			if _r1f1:FindFirstChild(("HumanoidRootPart"),true)and _r1f2 and(_r1f1.Head.Position-_r17r.Character.HumanoidRootPart.Position).Magnitude<=(0xE2DB-0xE2A9)then
				 
				return true,_r1f2.Position 
			end 
		end 
		for _r1f3,_r1f4 in pairs(workspace.SeaBeasts:GetChildren())do
			 
			if _r1f4:FindFirstChild(("HumanoidRootPart"))and _r1f4:FindFirstChild(("Health"))and _r1f4.Health.Value>(22971-22971)then
				 
				return true,_r1f4.HumanoidRootPart.Position 
			end 
		end 
		for _r1f5,_r1f6 in pairs(workspace.Enemies:GetChildren())do
			 
			if _r1f6:FindFirstChild(("Health"))and _r1f6.Health.Value>((0*4)-0)and _r1f6:FindFirstChild(("VehicleSeat"))then
				 
				return true,_r1f6.Engine.Position 
			end 
		end 
	end 
end do
	 Actived=
	function()
		local _r1f7=game.Players.LocalPlayer.Character:FindFirstChildOfClass(("Tool"))
		for _r1f8,_r1f9 in pairs(getconnections(_r1f7.Activated))do
			 
			if typeof(_r1f9.Function)==("function")then
				 getupvalues(_r1f9.Function)
			end 
		end 
	end 
end do
	 _rc(
	function()_rf(RunSer.Heartbeat,
		function()pcall(
			function()
				if not(_G.Seriality and shouldTween)then
					 
					return 
				end AttackNoCoolDown()
				local _r1fa=game.Players.LocalPlayer.Character:FindFirstChildOfClass(("Tool"))
				local _r1fb=_r1fa.ToolTip 
				local _r1fc=get_Monster()
				if _r1fb==("Blox Fruit")and _r1fc then
					 
					local _r1fd=_r1fa:FindFirstChild(("LeftClickRemote"))
					if _r1fd then
						 Actived()_r1fd:FireServer(Vector3.new(0.01,-(0x40BC-0x3EC8),0.01),(0x200B-0x200A),true)_r1fd:FireServer(false)
					end 
				end 
			end)
		end)
	end)
end 
local _r1fe=game:GetService(("Players"))
local _r1ff=game:GetService(("RunService"))
local _r1fg=game:GetService(("ReplicatedStorage"))
local _r1fh=game:GetService(("Workspace"))
local _r1fi=_r1fe.LocalPlayer 
if not _r1fi.Character then
	 _r1fi.CharacterAdded:Wait()
end 
local 
function _r1fj(_r1fk,_r1fl)
	local _r1fm,_r1fn=pcall(
	function()
		return _r1fk:WaitForChild(_r1fl)
	end)
	return _r1fn 
end 
local _r1fo=_r1fj(_r1fh,("Enemies"))
local _r1fp=_r1fj(_r1fh,("Characters"))
local _r1fq=_r1fj(_r1fg,("Modules"))
local _r1fr=_r1fj(_r1fq,("Net"))
local _r1fs={Rate=2e-09,Enabled=true,IsAlive=
function(_r1ft)
	local _r1fu=_r1ft:FindFirstChild(("Humanoid"))
	if _r1fu and _r1fu.Health>((0*94)-0)then
		 
		return true 
	end 
	return false 
end,GetNearbyTargets=
function(_r1fv,_r1fw)
	local _r1fx=_r1fv:GetPivot().Position 
	local _r1fy={}
	local _r1fz=_r1fw:GetChildren()
	for _r1g0=(24606-24605),#_r1fz do
		 
		local _r1g1=_r1fz[_r1g0]
		local _r1g2=_r1g1:FindFirstChild(("Humanoid"))
		local _r1g3=_r1g1:FindFirstChild(("HumanoidRootPart"))
		if _r1g2 and _r1g3 and _r1g2.Health>(45809-45809)and(_r1g3.Position-_r1fx).Magnitude<=((60*11)-600)then
			 table.insert(_r1fy,_r1g1)
		end 
	end 
	return _r1fy 
end}
local 
function _r1g4(_r1g5)
	local _r1g6={}
	for _r1g7=((1*92)-91),#_r1g5 do
		 
		local _r1g8=_r1g5[_r1g7]
		local _r1g9=_r1g8:FindFirstChild(("Head"))or _r1g8.PrimaryPart 
		if _r1g9 then
			 table.insert(_r1g6,{_r1g8,_r1g9})
		end 
	end 
	return _r1g6 
end _r1fs.GetTargetParts=_r1g4 _r1fs.GetAllTargets=
function(_r1ga)
	local _r1gb=_r1fs.GetNearbyTargets(_r1ga,_r1fo)
	local _r1gc=_r1fs.GetNearbyTargets(_r1ga,_r1fp)
	local _r1gd={}
	for _r1ge=((1*58)-57),#_r1gb do
		 table.insert(_r1gd,_r1gb[_r1ge])
	end 
	for _r1gf=(0x24BE-0x24BD),#_r1gc do
		 table.insert(_r1gd,_r1gc[_r1gf])
	end 
	return _r1gd 
end _r1fs.ExecuteFastAttack=
function()
	local _r1gg=_r1fi.Character 
	if not _r1gg then
		 
		return 
	end 
	if not _r1gg:FindFirstChildOfClass(("Tool"))then
		 
		return 
	end 
	local _r1gh=_r1fs.GetAllTargets(_r1gg)
	if#_r1gh<((1*16)-15)then
		 
		return 
	end 
	local _r1gi=_r1fs.GetTargetParts(_r1gh)
	if#_r1gi<((1*80)-79)then
		 
		return 
	end 
	local _r1gj=_r1fr[("RE/RegisterHit")]_r1fr[("RE/RegisterAttack")]:FireServer(_r1fs.Rate)_r1gj:FireServer(_r1gi[(0xFEBB-0xFEBA)][((2*44)-86)],_r1gi)
end 
local _r1gk 
local _r1gl 
local 
function _r1gm()
	for _r1gn,_r1go in ipairs({_r1fg.Util,_r1fg.Common,_r1fg.Remotes,_r1fg.Assets,_r1fg.FX})do
		 
		local _r1gp=_r1go:GetChildren()
		for _r1gq,_r1gr in ipairs(_r1gp)do
			 
			if _r1gr:IsA(("RemoteEvent"))and _r1gr:GetAttribute(("Id"))then
				 _r1gk=_r1gr _r1gl=_r1gr:GetAttribute(("Id"))
			end 
		end _rf(_r1go.ChildAdded,
		function(_r1gs)
			if _r1gs:IsA(("RemoteEvent"))and _r1gs:GetAttribute(("Id"))then
				 _r1gk=_r1gs _r1gl=_r1gs:GetAttribute(("Id"))
			end 
		end)
	end 
end _r1gm()
local _r1gt={Execute=
function()
	local _r1gu=_r1fi.Character 
	if not _r1gu then
		 
		return 
	end 
	local _r1gv=_r1gu:FindFirstChild(("HumanoidRootPart"))
	if not _r1gv then
		 
		return 
	end 
	local _r1gw={}
	local 
	function _r1gx(_r1gy)
		local _r1gz=_r1gy:GetChildren()
		for _r1h0=(17365-17364),#_r1gz do
			 
			local _r1h1=_r1gz[_r1h0]
			local _r1h2=_r1h1:FindFirstChild(("Humanoid"))
			local _r1h3=_r1h1:FindFirstChild(("HumanoidRootPart"))
			if _r1h2 and _r1h3 and _r1h2.Health>((0*74)-0)and _r1h1~=_r1gu and(_r1h3.Position-_r1gv.Position).Magnitude<=((60*65)-3840)then
				 
				local _r1h4=_r1h1:GetChildren()
				for _r1h5,_r1h6 in ipairs(_r1h4)do
					 
					if _r1h6:IsA(("BasePart"))then
						 table.insert(_r1gw,{_r1h1,_r1h6})
					end 
				end 
			end 
		end 
	end _r1gx(_r1fo)_r1gx(_r1fp)
	local _r1h7=_r1gu:FindFirstChildOfClass(("Tool"))
	if#_r1gw>(3527-3527)and _r1h7 and(_r1h7:GetAttribute(("WeaponType"))==("Melee")or _r1h7:GetAttribute(("WeaponType"))==("Sword"))then
		 
		local _r1h8=_r1fq.Net.seed:InvokeServer()
		local _r1h9=_r1fr[("RE/RegisterHit")]_r1fr[("RE/RegisterAttack")]:FireServer()
		local _r1ha=_r1gw[(0x2A33-0x2A32)][(0xFA15-0xFA14)]:FindFirstChild(("Head"))
		if not _r1ha then
			 
			return 
		end _r1h9:FireServer(_r1ha,_r1gw,{})
		if _r1gk then
			 
			local _r1hb=math.floor(_r1fh:GetServerTimeNow()/(6454-6444)%((10*84)-830))+((1*18)-17)
			local _r1hc=string.gsub(("RE/RegisterHit"),("."),
			function(_r1hd)
				return string.char(bit32.bxor(string.byte(_r1hd),_r1hb))
			end)
			local _r1he=bit32.bxor(_r1gl+(973683-64593),_r1h8*(45302-45300))cloneref(_r1gk):FireServer(_r1hc,_r1he,_r1ha,_r1gw)
		end 
	end 
end}
local 
function _r1hf()require(_r1fg.Util.CameraShaker):Stop()
end do
	 
	local 
	function _r1hg()_rc(
		function()
			while task.wait(_G.Seriality and _r1fs.Rate or 0.4)do
				 
				if _G.Seriality and shouldTween then
					 _r1fs.ExecuteFastAttack()
				end 
			end 
		end)_rf(_r1ff.Heartbeat,
		function()
			if _G.Seriality and shouldTween then
				 pcall(_r1gt.Execute)
			end 
		end)
	end _r1hg()
end pcall(
function()
	if _G.__AuroraWipeFlags then
		 _G.__AuroraWipeFlags()
	end shouldTween=false getgenv().OnFarm=false _G.WasOnFarm=false 
	if _G.TweenCache then
		 pcall(
		function()_G.TweenCache:Cancel()
		end)_G.TweenCache=nil 
	end 
	local _r1hh=plr.Character 
	if _r1hh then
		 
		local _r1hi=_r1hh:FindFirstChild(("HumanoidRootPart"))
		if _r1hi then
			 
			local _r1hj=_r1hi:FindFirstChild(("BodyClip"))
			if _r1hj then
				 _r1hj:Destroy()
			end _r1hi.Anchored=false _r1hi.Velocity=Vector3.new((0xF563-0xF563),(0x3C83-0x3C83),(23632-23632))_r1hi.RotVelocity=Vector3.new((0xABF1-0xABF1),(0x5D-0x5D),(0x5170-0x5170))
		end 
		local _r1hk=_r1hh:FindFirstChild(("highlight"))
		if _r1hk then
			 _r1hk:Destroy()
		end 
		for _r1hl,_r1hm in pairs(_r1hh:GetDescendants())do
			 
			if _r1hm:IsA(("BasePart"))then
				 _r1hm.CanCollide=true _r1hm.Massless=false 
			end 
		end 
		local _r1hn=_r1hh:FindFirstChildOfClass(("Humanoid"))
		if _r1hn then
			 _r1hn.PlatformStand=false _r1hn.AutoRotate=true _r1hn.WalkSpeed=(0x6FFA-0x6FEA)_r1hn.JumpPower=(0x8E52-0x8E20)_r1hn.JumpHeight=7.2 _r1hn.UseJumpPower=true 
		end 
	end 
end)
return _r3 --[[protected build - integrity checks active]] --[==[CbB7jZSMU3TfcRKLiaQ4yBZWkdRpRFtB1dn18zs3NpQEsSUApdivdAB8xjPes7Ft5XA7JLCYobxq0re09VbfRp6eZWModok2aYplTjdHf4yeo02AqkoZC6M7NqWRGCeEw97VqGSB6qoGBSSRFwvTchHeBAStL0XNom7zwC137KgDmilZQLKma2RafJ4ouvSm6o34AumFq4m3FmbE3DaeBxJqJ4NWS7ftKcyZg2krNaZJ3yzdZYD0RkDVUbdt7lgrL2gpLuDfhJi9a6VnX3H2pUlmKaFjIJCRDrXqalMDmoRpsklNczgaXXn6iUOLpxERdnIEo14Ud6QzPdliXAE5uFGfmAK8ae0eFTvW9jWV6Y0bRuijBy7oxhbyVHN7WC7U5PhpgzQKH5i0DAtDFZKOKXcpI9M4pBo1kSl3s8DXbnQhgkwaHREoNde29iRU6UlRmWqgNoE9nu8pLaz6gdUXAFU8cB5ZX07Qv89G7nEMWrXsksDP021r5VHxXJtywclC2iQFAuBzgOIiF8ejhrLKEC44Dz5JO8T5hSS89AB86biHSksnPBqo9XTUR1T4Nw27MZi1G2LTfVm5RmVx9HLUaRRcL9cFuIDp1zjhxLFX3xNYkeFSNY6WI5SjyLSiLKWXogT9fFC1Obx4bInXSPg8tfwbfEuizKHhnFvO2f76hiOMWbYYRDWLtsDXVHc2cOIRW8N07p9G0LET3DXuyCbHWgEqo6y1G7iyUU4wkflgwHxMIVCz0cA455jGCRGe5sYTPEStmsErVFGjUddRaWtTrkvQ3CUc6uKXMlemO3QIYgQzw1qj4b2FNXhw9WcXYigDSXJN8Y7EQPKzprHaxgrfN3jhR3gBtvvLcI22x1zhXwXV0UiwgUjmbjZvLA6qSYqDxslkwAowvd2r6ldutaaqDljJcyqKuW38OSTUBxtv5kGSKt13Q1zUYWtcjq7PDcdgBCWfakg9JLt7OYBAdJN3zbzAMtBD9VBwL6nULQZk6OMxkkmkQQ7LDH7y3K1w2yMLVXOBT9OSRC2dH66BPWjcrsDu6WjPxHKluPZmkt4ik2CWpd3fbICNnRaKAhdrJoXpZeVAbuVDb2vktBdvjw3ICGR8btxj8iURjVJugmRc0ZHF183jkL4G2OupRlHjHcOwJv0v7MT0I5QBI6swkheKQfdIGel2S2ZEQ86QmLaNiQHpvGwjal0oUQyCNOWSsLVADaCiyIaFiSlbdBXO0cYzJsj9Phc9dWuzpejU27xe88JpHkxA4PCanmtFR2p4GopKxGt9WhgxWAujTQKYB0gOOmltGPLzwPeScoJNylwcqQ8w8x1DszbPihgbnZSmDJmkMtQWbc0Npu4lXu78wepq7AkqOcGanONzlS3O5VFgWkM96lDlqdyOXaaxXK2MWMdjlipLhxSbC0h93v2Kbalpv7QTgHPHxIhk5lWjjReJR7zpMKJFAVz6xcZQznNvEhUG3XzkETyg9VXMf0d7AvpobcKOt7LVy9kMLjaN1dO0sTN4XGney528GFLibZES3Pgq4tb2wSNfpw1STXUq3470fwbaJrTAXUvA95VWsvffulAHpCbeMQgc4YxEh2OJVmw6sDn944cG50QtqTknzdS3Cmb1HPCQhG1QWIOkOUU63jMuxYmucP7P7oE7MeEgF6DBRcMf99gnejUfgjrpWxK7OMSDG2yMQNN4efqGKzXLKP4lz2wbZxHNQMdZfatLzvHuHIUgO7pOWtB989bc8HNIjs8SQ8r4bWrvKk8AV7q89lLZCHs3LRgIEqfi2yFmhRpehfafYgyngJgxrX5mRgi8hfxDBojs]==]