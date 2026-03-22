--[[
	Primo-style menu — Luau port of examples/example_win32_directx9/main.cpp layout.
	Single LocalScript: parent to PlayerGui, or use gethui()/CoreGui where your executor allows.

	Logo PNG bytes (primo_logo from bgs.h) are embedded as Base64; assign CONFIG.LogoAssetId after
	uploading primo_logo.png to Roblox for ImageLabel display (runtime PNG→Image is not supported).
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

-- Embedded primo_logo PNG (3887 bytes) as Base64
local LOGO_PNG_BASE64 =
	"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"

local CONFIG = {
	LogoAssetId = "", -- e.g. "rbxassetid://123" after uploading decoded PNG
	BackgroundAssetId = "", -- full-screen bg (bg_one JPEG); leave empty for gradient fallback
}

local Theme = {
	MainBg = Color3.fromRGB(29, 29, 29),
	BarGray = Color3.fromRGB(41, 41, 41),
	SideGray = Color3.fromRGB(34, 34, 34),
	Shadow1 = Color3.fromRGB(41, 41, 41),
	Shadow2 = Color3.fromRGB(23, 23, 23),
	Accent = Color3.fromRGB(193, 154, 164),
	Outline = Color3.fromRGB(41, 41, 41),
	TabSelectedBg = Color3.fromRGB(48, 48, 48),
	TabTextOn = Color3.fromRGB(230, 230, 230),
	TabTextOff = Color3.fromRGB(127, 127, 127),
	SubTabGradLeft = Color3.fromRGB(46, 46, 46),
	SubTabGradRight = Color3.fromRGB(34, 34, 34),
	SubTextOn = Color3.fromRGB(230, 230, 230),
	SubTextOff = Color3.fromRGB(140, 140, 140),
	SearchIcon = Color3.fromRGB(127, 127, 127),
	SearchPh = Color3.fromRGB(89, 89, 89),
	MenuChildBg = Color3.fromRGB(34, 34, 34),
	MenuChildHeader = Color3.fromRGB(41, 41, 41),
	MenuChildTitle = Color3.fromRGB(200, 200, 200),
	MenuChildBorder = Color3.fromRGB(41, 41, 41),
	MenuChildInner = Color3.fromRGB(23, 23, 23),
	CheckBg = Color3.fromRGB(60, 60, 60),
	CheckOn = Color3.fromRGB(193, 154, 164),
	SliderTrack = Color3.fromRGB(50, 50, 50),
	SliderFill = Color3.fromRGB(193, 154, 164),
	TextBody = Color3.fromRGB(220, 220, 220),
}

local MENU_W, MENU_H = 863, 610
local WIN_W, WIN_H = 876, 623

local function getGuiParent(): ScreenGui
	local ok, hui = pcall(function()
		return (gethui and gethui()) or nil
	end)
	if ok and hui then
		local sg = Instance.new("ScreenGui")
		sg.Name = "PrimoMenu"
		sg.ResetOnSpawn = false
		sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		sg.IgnoreGuiInset = true
		sg.Parent = hui
		return sg
	end
	local ok2, cg = pcall(function()
		return game:GetService("CoreGui")
	end)
	if ok2 and cg then
		local s, e = pcall(function()
			local sg = Instance.new("ScreenGui")
			sg.Name = "PrimoMenu"
			sg.ResetOnSpawn = false
			sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			sg.IgnoreGuiInset = true
			sg.Parent = cg
			return sg
		end)
		if s and e then
			return e
		end
	end
	local lp = Players.LocalPlayer or Players.PlayerAdded:Wait()
	local pg = lp:WaitForChild("PlayerGui")
	local sg = Instance.new("ScreenGui")
	sg.Name = "PrimoMenu"
	sg.ResetOnSpawn = false
	sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	sg.IgnoreGuiInset = true
	sg.Parent = pg
	return sg
end

local function new(class: string, props: { [string]: any }?)
	local inst = Instance.new(class)
	if props then
		for k, v in props do
			if k ~= "Parent" then
				(inst :: any)[k] = v
			end
		end
		if props.Parent then
			inst.Parent = props.Parent
		end
	end
	return inst
end

--- Drag any frame by a handle (or the whole frame if handle is nil)
local function setDraggable(frame: GuiObject, handle: GuiObject?)
	local region = handle or frame
	local dragging = false
	local dragStart: Vector2
	local startPos: UDim2

	region.InputBegan:Connect(function(input: InputObject)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		dragging = true
		dragStart = input.Position
		startPos = frame.Position
	end)

	UserInputService.InputEnded:Connect(function(input: InputObject)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)

	UserInputService.InputChanged:Connect(function(input: InputObject)
		if not dragging then
			return
		end
		if input.UserInputType ~= Enum.UserInputType.MouseMovement and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		local delta = input.Position - dragStart
		frame.Position = UDim2.new(
			startPos.X.Scale,
			startPos.X.Offset + delta.X,
			startPos.Y.Scale,
			startPos.Y.Offset + delta.Y
		)
	end)
end

local function corner(r: number)
	local c = Instance.new("UICorner")
	c.CornerRadius = UDim.new(0, r)
	return c
end

-- MenuChild: matches imgui_widgets beginchildex (border=false): 218x130 sample
function createMenuChild(parent: Instance, title: string, size: Vector2): Frame
	local root = new("Frame", {
		Size = UDim2.fromOffset(size.X, size.Y),
		BackgroundColor3 = Theme.MenuChildBg,
		BackgroundTransparency = 0,
		BorderSizePixel = 0,
		Parent = parent,
	})
	corner(10).Parent = root

	local header = new("Frame", {
		Size = UDim2.new(1, 0, 0, 31),
		Position = UDim2.fromOffset(0, 5),
		BackgroundColor3 = Theme.MenuChildHeader,
		BorderSizePixel = 0,
		Parent = root,
	})
	corner(10).Parent = header

	-- Separator line at y=36 local to child window space (approx)
	new("Frame", {
		Size = UDim2.new(1, 0, 0, 1),
		Position = UDim2.fromOffset(0, 36),
		BackgroundColor3 = Theme.Accent,
		BorderSizePixel = 0,
		ZIndex = 2,
		Parent = root,
	})

	new("UIStroke", {
		Color = Theme.MenuChildBorder,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = root,
	})

	new("TextLabel", {
		Size = UDim2.new(1, -20, 0, 20),
		Position = UDim2.fromOffset(10, 12),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 14,
		TextColor3 = Theme.MenuChildTitle,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = title,
		ZIndex = 3,
		Parent = root,
	})

	local content = new("ScrollingFrame", {
		Size = UDim2.new(1, -16, 1, -48),
		Position = UDim2.fromOffset(8, 44),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		Parent = root,
	})
	new("UIPadding", {
		PaddingTop = UDim.new(0, 4),
		PaddingBottom = UDim.new(0, 4),
		Parent = content,
	})
	new("UIListLayout", {
		SortOrder = Enum.SortOrder.LayoutOrder,
		Padding = UDim.new(0, 6),
		Parent = content,
	})

	return root
end

function createCheckbox(parent: Instance, label: string, get: () -> boolean, set: (boolean) -> ()): Frame
	local row = new("Frame", {
		Size = UDim2.new(1, 0, 0, 22),
		BackgroundTransparency = 1,
		Parent = parent,
	})
	local box = new("Frame", {
		Size = UDim2.fromOffset(16, 16),
		Position = UDim2.fromOffset(0, 3),
		BackgroundColor3 = Theme.CheckBg,
		BorderSizePixel = 0,
		Parent = row,
	})
	corner(4).Parent = box
	local mark = new("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		Font = Enum.Font.GothamBold,
		TextSize = 14,
		TextColor3 = Theme.CheckOn,
		Parent = box,
	})
	local function refresh()
		local on = get()
		mark.Text = on and "✓" or ""
		box.BackgroundColor3 = on and Theme.CheckOn or Theme.CheckBg
	end
	refresh()
	local btn = new("TextButton", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "",
		Parent = row,
	})
	btn.MouseButton1Click:Connect(function()
		set(not get())
		refresh()
	end)
	new("TextLabel", {
		Size = UDim2.new(1, -24, 1, 0),
		Position = UDim2.fromOffset(22, 0),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 14,
		TextColor3 = Theme.TextBody,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = label,
		Parent = row,
	})
	return row
end

function createSlider(parent: Instance, label: string, minV: number, maxV: number, get: () -> number, set: (number) -> ()): Frame
	local row = new("Frame", {
		Size = UDim2.new(1, 0, 0, 36),
		BackgroundTransparency = 1,
		Parent = parent,
	})
	local title = new("TextLabel", {
		Size = UDim2.new(1, 0, 0, 16),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 13,
		TextColor3 = Theme.TextBody,
		TextXAlignment = Enum.TextXAlignment.Left,
		Text = label,
		Parent = row,
	})
	local track = new("Frame", {
		Size = UDim2.new(1, 0, 0, 6),
		Position = UDim2.fromOffset(0, 22),
		BackgroundColor3 = Theme.SliderTrack,
		BorderSizePixel = 0,
		Parent = row,
	})
	corner(3).Parent = track
	local fill = new("Frame", {
		Size = UDim2.fromScale(0.4, 1),
		BackgroundColor3 = Theme.SliderFill,
		BorderSizePixel = 0,
		Parent = track,
	})
	corner(3).Parent = fill

	local function sync()
		local v = get()
		local t = (v - minV) / math.max(1e-6, maxV - minV)
		fill.Size = UDim2.fromScale(math.clamp(t, 0, 1), 1)
		title.Text = string.format("%s: %d", label, math.floor(v + 0.5))
	end
	sync()

	local dragging = false
	local function posToValue(px: number)
		local abs = track.AbsolutePosition.X
		local w = track.AbsoluteSize.X
		local t = math.clamp((px - abs) / w, 0, 1)
		set(minV + t * (maxV - minV))
		sync()
	end
	local hit = new("TextButton", {
		Size = UDim2.new(1, 0, 1, 8),
		Position = UDim2.fromOffset(0, 18),
		BackgroundTransparency = 1,
		Text = "",
		Parent = row,
	})
	hit.InputBegan:Connect(function(input: InputObject)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = true
			posToValue(input.Position.X)
		end
	end)
	UserInputService.InputEnded:Connect(function(input: InputObject)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
		end
	end)
	UserInputService.InputChanged:Connect(function(input: InputObject)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			posToValue(input.Position.X)
		end
	end)
	return row
end

function createSubTabsSimple(
	parent: Instance,
	names: { string },
	getSel: () -> number,
	setSel: (number) -> (),
	yFromTop: number
): Frame
	local holder = new("Frame", {
		Size = UDim2.new(0, 130, 0, #names * 30),
		Position = UDim2.fromOffset(12, yFromTop),
		BackgroundTransparency = 1,
		Parent = parent,
	})
	local layout = new("UIListLayout", { Padding = UDim.new(0, 8), Parent = holder })

	local rows = {}

	local function paint()
		local sel = getSel()
		for i, row in rows do
			local on = i == sel
			row.accent.Visible = on
			row.grad.BackgroundTransparency = on and 0 or 0.4
			row.lbl.TextColor3 = on and Theme.SubTextOn or Theme.SubTextOff
		end
	end

	for i, name in names do
		local row = new("Frame", {
			Size = UDim2.new(1, 0, 0, 26),
			BackgroundTransparency = 1,
			Parent = holder,
		})
		local accent = new("Frame", {
			Size = UDim2.fromOffset(2, 22),
			Position = UDim2.fromOffset(0, 2),
			BackgroundColor3 = Theme.Accent,
			Visible = false,
			Parent = row,
		})
		local grad = new("Frame", {
			Size = UDim2.new(1, -4, 1, 0),
			Position = UDim2.fromOffset(4, 0),
			BackgroundColor3 = Theme.SubTabGradLeft,
			BorderSizePixel = 0,
			Parent = row,
		})
		local ug = Instance.new("UIGradient")
		ug.Color = ColorSequence.new(Theme.SubTabGradLeft, Theme.SubTabGradRight)
		ug.Parent = grad

		local lbl = new("TextLabel", {
			Size = UDim2.new(1, -12, 1, 0),
			Position = UDim2.fromOffset(10, 0),
			BackgroundTransparency = 1,
			Font = Enum.Font.GothamMedium,
			TextSize = 14,
			Text = name,
			TextColor3 = Theme.SubTextOff,
			TextXAlignment = Enum.TextXAlignment.Left,
			Parent = row,
		})
		local btn = new("TextButton", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = 1,
			Text = "",
			Parent = row,
		})
		btn.MouseButton1Click:Connect(function()
			setSel(i)
			paint()
		end)
		table.insert(rows, { accent = accent, grad = grad, lbl = lbl })
	end
	paint()
	return holder
end

function createSearchBox(parent: Instance, getText: () -> string, setText: (string) -> ()): Frame
	local box = new("Frame", {
		Size = UDim2.fromOffset(167, 28),
		Position = UDim2.new(1, -180, 0, 18),
		BackgroundColor3 = Theme.BarGray,
		BorderSizePixel = 0,
		Parent = parent,
	})
	corner(6).Parent = box
	local icon = new("TextLabel", {
		Size = UDim2.fromOffset(22, 22),
		Position = UDim2.fromOffset(6, 3),
		BackgroundTransparency = 1,
		Text = "🔍",
		Font = Enum.Font.GothamMedium,
		TextSize = 14,
		TextColor3 = Theme.SearchIcon,
		Parent = box,
	})
	local tb = new("TextBox", {
		Size = UDim2.new(1, -36, 1, -4),
		Position = UDim2.fromOffset(28, 2),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 14,
		TextColor3 = Theme.TextBody,
		Text = "",
		ClearTextOnFocus = false,
		PlaceholderText = "Search...",
		PlaceholderColor3 = Theme.SearchPh,
		Parent = box,
	})
	tb:GetPropertyChangedSignal("Text"):Connect(function()
		setText(tb.Text)
	end)
	return box
end

-- ——— Build main UI ———

local guiParent = getGuiParent()

local screen = guiParent :: ScreenGui

local backdrop = new("Frame", {
	Size = UDim2.fromScale(1, 1),
	BackgroundColor3 = Color3.fromRGB(15, 15, 20),
	BackgroundTransparency = 0,
	BorderSizePixel = 0,
	Parent = screen,
})

if CONFIG.BackgroundAssetId ~= "" then
	local bg = new("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Image = CONFIG.BackgroundAssetId,
		ScaleType = Enum.ScaleType.Crop,
		Parent = backdrop,
	})
else
	local g = Instance.new("UIGradient")
	g.Color = ColorSequence.new(Color3.fromRGB(25, 22, 28), Color3.fromRGB(12, 12, 16))
	g.Rotation = 90
	g.Parent = backdrop
end

local main = new("Frame", {
	Name = "MainPanel",
	Size = UDim2.fromOffset(WIN_W, WIN_H),
	Position = UDim2.new(0.5, -WIN_W / 2, 0.5, -WIN_H / 2),
	BackgroundTransparency = 1,
	Parent = screen,
})

local inner = new("Frame", {
	Size = UDim2.fromOffset(MENU_W, MENU_H),
	Position = UDim2.new(0.5, -MENU_W / 2, 0.5, -MENU_H / 2),
	BackgroundColor3 = Theme.MainBg,
	BorderSizePixel = 0,
	Parent = main,
})
corner(10).Parent = inner
new("UIStroke", { Color = Theme.Outline, Thickness = 1, Parent = inner })

-- Top bar
local topBar = new("Frame", {
	Size = UDim2.new(1, 0, 0, 55),
	BackgroundColor3 = Theme.BarGray,
	BorderSizePixel = 0,
	Parent = inner,
})
local topC = corner(10)
topC.Parent = topBar
-- Pink line under header
new("Frame", {
	Size = UDim2.new(1, 0, 0, 1),
	Position = UDim2.fromOffset(0, 55),
	BackgroundColor3 = Theme.Accent,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = inner,
})

-- Bottom bar
local botBar = new("Frame", {
	Size = UDim2.new(1, 0, 0, 70),
	Position = UDim2.new(0, 0, 1, -70),
	BackgroundColor3 = Theme.BarGray,
	BorderSizePixel = 0,
	Parent = inner,
})
corner(10).Parent = botBar
new("Frame", {
	Size = UDim2.new(1, 0, 0, 1),
	Position = UDim2.fromOffset(0, 0),
	BackgroundColor3 = Theme.Accent,
	BorderSizePixel = 0,
	ZIndex = 2,
	Parent = botBar,
})

-- Sidebar
local side = new("Frame", {
	Size = UDim2.new(0, 144, 1, -125),
	Position = UDim2.fromOffset(0, 56),
	BackgroundColor3 = Theme.SideGray,
	BorderSizePixel = 0,
	Parent = inner,
})
new("Frame", {
	Size = UDim2.fromOffset(1, 1),
	Position = UDim2.new(1, -3, 0, 0),
	BackgroundColor3 = Theme.Shadow1,
	BorderSizePixel = 0,
	Parent = side,
})
new("Frame", {
	Size = UDim2.fromOffset(1, 1),
	Position = UDim2.new(1, -1, 0, 0),
	BackgroundColor3 = Theme.Shadow2,
	BorderSizePixel = 0,
	Parent = side,
})

-- Logo
local logoFrame = new("Frame", {
	Size = UDim2.fromOffset(147, 38),
	Position = UDim2.fromOffset(11, 8),
	BackgroundTransparency = 1,
	Parent = inner,
})
local logoImg = new("ImageLabel", {
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = CONFIG.LogoAssetId == "" and 0 or 1,
	BackgroundColor3 = Theme.BarGray,
	Image = CONFIG.LogoAssetId ~= "" and CONFIG.LogoAssetId or "",
	ScaleType = Enum.ScaleType.Fit,
	Parent = logoFrame,
})
if CONFIG.LogoAssetId == "" then
	local hint = new("TextLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 16,
		TextColor3 = Theme.TabTextOn,
		Text = "PRIMO",
		Parent = logoFrame,
	})
end

-- Content area (right of sidebar)
local contentRoot = new("Frame", {
	Size = UDim2.new(1, -152, 1, -125),
	Position = UDim2.fromOffset(152, 56),
	BackgroundTransparency = 1,
	Parent = inner,
})

-- State (matches options.hpp ragebot[0] used in legit())
local state = {
	tab = 1,
	subtab = 1,
	search = "",
	ragebot = {
		enabled = true,
		silent = false,
		priority = 0,
	},
}

local searchBox = createSearchBox(inner, function()
	return state.search
end, function(s)
	state.search = s
end)

-- Bottom tabs (reimplemented cleanly)
local tabDefs = {
	{ name = "Aimbot", icon = "a" },
	{ name = "Antiaim", icon = "b" },
	{ name = "Visuals", icon = "c" },
	{ name = "Misc", icon = "d" },
	{ name = "Skins", icon = "e" },
	{ name = "Scripts", icon = "f" },
}

local tabBar = new("Frame", {
	Size = UDim2.new(1, -24, 0, 48),
	Position = UDim2.new(0, 12, 1, -58),
	BackgroundTransparency = 1,
	Parent = inner,
})
local tabLayout = new("UIListLayout", {
	FillDirection = Enum.FillDirection.Horizontal,
	HorizontalAlignment = Enum.HorizontalAlignment.Center,
	Padding = UDim.new(0, 2),
	Parent = tabBar,
})

local tabCells: { Frame } = {}

local function updateTabVisual()
	for i, cell in tabCells do
		local pill = cell:FindFirstChild("Pill") :: Frame?
		local btn = cell:FindFirstChild("Click") :: TextButton?
		if pill and btn then
			local on = i == state.tab
			pill.Visible = on
			for _, lab in btn:GetChildren() do
				if lab:IsA("TextLabel") then
					lab.TextColor3 = on and Theme.TabTextOn or Theme.TabTextOff
				end
			end
		end
	end
end

for i, def in tabDefs do
	local cell = new("Frame", {
		Size = UDim2.fromOffset(68, 44),
		BackgroundTransparency = 1,
		Name = "Tab_" .. def.name,
		Parent = tabBar,
	})
	local pill = new("Frame", {
		Name = "Pill",
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Theme.TabSelectedBg,
		BorderSizePixel = 0,
		Visible = i == state.tab,
		Parent = cell,
	})
	corner(10).Parent = pill
	local btn = new("TextButton", {
		Name = "Click",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Text = "",
		Parent = cell,
	})
	new("TextLabel", {
		Size = UDim2.new(1, 0, 0, 16),
		Position = UDim2.fromOffset(0, 2),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamBold,
		TextSize = 13,
		Text = def.icon,
		TextColor3 = i == state.tab and Theme.TabTextOn or Theme.TabTextOff,
		Parent = btn,
	})
	new("TextLabel", {
		Size = UDim2.new(1, 0, 0, 18),
		Position = UDim2.fromOffset(0, 20),
		BackgroundTransparency = 1,
		Font = Enum.Font.GothamMedium,
		TextSize = 11,
		Text = def.name,
		TextColor3 = i == state.tab and Theme.TabTextOn or Theme.TabTextOff,
		Parent = btn,
	})
	btn.MouseButton1Click:Connect(function()
		state.tab = i
		updateTabVisual()
		-- swap content
		for _, c in contentRoot:GetChildren() do
			if string.sub(c.Name, 1, 4) == "Page" then
				c.Visible = false
			end
		end
		local page = contentRoot:FindFirstChild("Page" .. tostring(i))
		if page then
			page.Visible = true
		end
	end)
	table.insert(tabCells, cell)
end

-- Pages
local pageAim = new("Frame", {
	Name = "Page1",
	Size = UDim2.fromScale(1, 1),
	BackgroundTransparency = 1,
	Visible = true,
	Parent = contentRoot,
})

createSubTabsSimple(pageAim, { "Viewmodel", "Cosmetics" }, function()
	return state.subtab
end, function(v)
	state.subtab = v
	for _, ch in pageAim:GetChildren() do
		if ch.Name == "Legit0" then
			ch.Visible = (state.subtab == 1)
		end
	end
end, 16)

local legit0 = new("Frame", {
	Name = "Legit0",
	Size = UDim2.new(1, -8, 1, -8),
	Position = UDim2.fromOffset(4, 48),
	BackgroundTransparency = 1,
	Visible = state.subtab == 1,
	Parent = pageAim,
})

local child = createMenuChild(legit0, "Primary", Vector2.new(218, 130))
child.Position = UDim2.fromOffset(10, 4)

local scroll = child:FindFirstChildWhichIsA("ScrollingFrame")
if scroll then
	createCheckbox(scroll, "Autofire", function()
		return state.ragebot.enabled
	end, function(v)
		state.ragebot.enabled = v
	end)
	createCheckbox(scroll, "Silent Aim", function()
		return state.ragebot.silent
	end, function(v)
		state.ragebot.silent = v
	end)
	createSlider(scroll, "Silent Aim", 0, 5, function()
		return state.ragebot.priority
	end, function(v)
		state.ragebot.priority = math.floor(v + 0.5)
	end)
end

for i = 2, 6 do
	new("Frame", {
		Name = "Page" .. i,
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Visible = false,
		Parent = contentRoot,
	})
end

-- Drag main panel from top bar + optional drag whole inner
setDraggable(main, topBar)

local PrimoGui = {
	Theme = Theme,
	CONFIG = CONFIG,
	LOGO_PNG_BASE64 = LOGO_PNG_BASE64,
	setDraggable = setDraggable,
	createMenuChild = createMenuChild,
	createCheckbox = createCheckbox,
	createSlider = createSlider,
	createSearchBox = createSearchBox,
	createSubTabsSimple = createSubTabsSimple,
	screen = screen,
	main = main,
	inner = inner,
	state = state,
}

_G.PrimoGui = PrimoGui
-- If this file is a ModuleScript, add: return PrimoGui
