local LOADER = {
	Games = {
		[120105249098353] = {
			Name      = "Mar de Cola",
			ScriptUrl = "https://api.jnkie.com/api/v1/luascripts/public/981986010b220965205f1edd371a63c6e5ffc08f084c2a9417979e135b204c68/download",
		},
		[189707] = {
			Name       = "Desastres Naturais",
			Identifier = "49090",
			ScriptUrl  = "https://api.jnkie.com/api/v1/luascripts/public/94db7ae138d22f3b71735705ca99891334b986225be39e153434f79e5b30bb3e/download",
		},
		[131088854031226] = {
			Name       = "Kasbah",
			Service    = "Valorant",
			Identifier = "49661",
			ScriptUrl = "https://api.jnkie.com/api/v1/luascripts/public/b1344222c0f72a85d091ec06f728f0be776865d04fca55449811c7323a3833ef/download",
		},
		[108525579874146] = {
			Name       = "Kasbah (Ascensão)",
			Service    = "Valorant",
			Identifier = "49661",
			ScriptUrl ="https://api.jnkie.com/api/v1/luascripts/public/b1344222c0f72a85d091ec06f728f0be776865d04fca55449811c7323a3833ef/download",
		},
		[126053292546368] = {
			Name       = "Kasbah (Lobby)",
			Service    = "Valorant",
			Identifier = "49661",
			ScriptUrl ="https://api.jnkie.com/api/v1/luascripts/public/b1344222c0f72a85d091ec06f728f0be776865d04fca55449811c7323a3833ef/download",
		},
	},
	Universes = {
		[10768266283] = {
			Name       = "Kasbah",
			Service    = "Valorant",
			Identifier = "49661",
			ScriptUrl ="https://api.jnkie.com/api/v1/luascripts/public/b1344222c0f72a85d091ec06f728f0be776865d04fca55449811c7323a3833ef/download",
		},
	},
	Service   = "Kobura",
	Identifier = "1237623",
	Provider   = "34466",

	SdkUrl     = "https://jnkie.com/sdk/library.lua",
	KeyFile    = "Kobura/key.txt",

	Title      = "Kobura",
	Subtitle   = "Mar de Cola",
	LogoFile   = "Kobura/logo_alpha_v1.png",
}

local GAME = LOADER.Games[game.PlaceId] or LOADER.Universes[game.GameId]

local LOGO_B64 ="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"

local C = {
	Window  = Color3.fromRGB(10, 10, 12),
	Panel   = Color3.fromRGB(0, 0, 0),
	Card    = Color3.fromRGB(23, 23, 26),
	Row     = Color3.fromRGB(34, 34, 38),
	Input   = Color3.fromRGB(13, 13, 15),
	Line    = Color3.fromRGB(38, 38, 43),
	Off     = Color3.fromRGB(46, 46, 52),
	Text    = Color3.fromRGB(245, 245, 247),
	SubText = Color3.fromRGB(122, 122, 130),
	Accent  = Color3.fromRGB(235, 235, 238),
	Warn    = Color3.fromRGB(235, 190, 90),
	Bad     = Color3.fromRGB(235, 90, 90),
	Good    = Color3.fromRGB(110, 214, 140),
}
local ICONS_URL = "https://raw.githubusercontent.com/SiriusSoftwareLtd/Rayfield/refs/heads/main/icons.lua"
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local TextService      = game:GetService("TextService")
local CoreGui          = game:GetService("CoreGui")
local Players          = game:GetService("Players")
local LocalPlayer      = Players.LocalPlayer

local EASE_OUT  = TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local EASE_BACK = TweenInfo.new(0.55, Enum.EasingStyle.Back,  Enum.EasingDirection.Out)
local EASE_FAST = TweenInfo.new(0.15, Enum.EasingStyle.Quad,  Enum.EasingDirection.Out)

local function tween(obj, info, props)
	local t = TweenService:Create(obj, info, props)
	t:Play()
	return t
end
local function new(class, props, children)
	local inst = Instance.new(class)
	for k, v in pairs(props or {}) do inst[k] = v end
	for _, ch in ipairs(children or {}) do ch.Parent = inst end
	return inst
end
local function corner(r) return new("UICorner", { CornerRadius = UDim.new(0, r) }) end
local function hairline(parent, color)
	return new("UIStroke", {
		Thickness = 1, Color = color or C.Line, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = parent,
	})
end

local atlas, atlasFailed, atlasWaiters = nil, false, {}
local function applyIcon(img, placeholder, name)
	local entry = atlas[name]
	if not (entry and entry[1] and entry[2] and entry[3]) then
		warn(("[Kobura Loader] Icone Lucide '%s' nao existe no atlas."):format(name))
		return
	end
	img.Image = "rbxassetid://" .. tostring(entry[1])
	img.ImageRectSize = Vector2.new(entry[2][1], entry[2][2])
	img.ImageRectOffset = Vector2.new(entry[3][1], entry[3][2])
	img.ScaleType = Enum.ScaleType.Fit
	placeholder:Destroy()
end
task.spawn(function()
	local ok, result = pcall(function() return loadstring(game:HttpGet(ICONS_URL))() end)
	if ok and type(result) == "table" then
		atlas = result["48px"] or result["24px"] or result
		for _, w in ipairs(atlasWaiters) do
			if w.img.Parent then applyIcon(w.img, w.placeholder, w.name) end
		end
	else
		atlasFailed = true
		warn("[Kobura Loader] Falha ao carregar atlas Lucide: " .. tostring(result))
	end
	atlasWaiters = {}
end)
local function icon(name, size, color, parent)
	local img = new("ImageLabel", {
		Name = "Icon_" .. name, BackgroundTransparency = 1,
		Size = UDim2.fromOffset(size, size), Image = "", ImageColor3 = color, Parent = parent,
	})
	local placeholder = new("Frame", {
		Name = "Placeholder", BackgroundColor3 = color, BackgroundTransparency = 0.7,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromScale(0.6, 0.6), Parent = img,
	}, { corner(size) })
	if atlas then
		applyIcon(img, placeholder, name)
	elseif not atlasFailed then
		table.insert(atlasWaiters, { img = img, placeholder = placeholder, name = name })
	end
	return img
end

local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local B64_LOOKUP = {}
for i = 1, 64 do B64_LOOKUP[string.byte(B64, i)] = i - 1 end
local function b64decode(s)
	s = (s:gsub("[^%w%+/=]", ""))
	local out = {}
	for i = 1, #s, 4 do
		local a, b, c, d = string.byte(s, i, i + 3)
		local v = (B64_LOOKUP[a] or 0) * 262144 + (B64_LOOKUP[b] or 0) * 4096 + (B64_LOOKUP[c] or 0) * 64 + (B64_LOOKUP[d] or 0)
		local b1, b2, b3 = v // 65536, (v // 256) % 256, v % 256
		if c == 61 then out[#out + 1] = string.char(b1)
		elseif d == 61 then out[#out + 1] = string.char(b1, b2)
		else out[#out + 1] = string.char(b1, b2, b3) end
	end
	return table.concat(out)
end

local function loadLogo(img)
	task.spawn(function()
		if not (writefile and isfile and getcustomasset) then
			warn("[Kobura Loader] Executor sem writefile/isfile/getcustomasset: logo desativada.")
			return
		end
		pcall(function() if makefolder and isfolder and not isfolder("Kobura") then makefolder("Kobura") end end)
		if not isfile(LOADER.LogoFile) then
			local data = b64decode(LOGO_B64)
			if data:sub(1, 4) ~= "\137PNG" then
				warn("[Kobura Loader] LOGO_B64 invalido (nao e PNG).")
				return
			end
			writefile(LOADER.LogoFile, data)
		end
		local ok, asset = pcall(getcustomasset, LOADER.LogoFile)
		if ok and img.Parent then img.Image = asset
		else warn("[Kobura Loader] getcustomasset falhou: " .. tostring(asset)) end
	end)
end

local env = getgenv()

local function readSavedKey()
	if env.SCRIPT_KEY and env.SCRIPT_KEY ~= "" then return tostring(env.SCRIPT_KEY) end
	if isfile and readfile and isfile(LOADER.KeyFile) then
		local ok, content = pcall(readfile, LOADER.KeyFile)
		if ok and type(content) == "string" then return (content:gsub("%s+", "")) end
	end
	return ""
end
local function saveKey(key)
	if not writefile then return end
	pcall(function() if makefolder and isfolder and not isfolder("Kobura") then makefolder("Kobura") end end)
	pcall(writefile, LOADER.KeyFile, key)
end

local Junkie = nil

local parentGui = (gethui and gethui()) or CoreGui
local old = parentGui:FindFirstChild("KoburaLoader")
if old then old:Destroy() end
local gui = new("ScreenGui", {
	Name = "KoburaLoader", ResetOnSpawn = false, IgnoreGuiInset = true,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100,
})
if not pcall(function() gui.Parent = parentGui end) then gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local conns = {}
gui.Destroying:Connect(function()
	for _, c in ipairs(conns) do c:Disconnect() end
end)

local WIDTH, HEIGHT = 400, 300
local borderGradient = new("UIGradient", {
	Rotation = 90,
	Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(0.5, 0.88), NumberSequenceKeypoint.new(1, 0.8),
	}),
})
local main = new("Frame", {
	Name = "Main", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(WIDTH, HEIGHT), BackgroundColor3 = C.Window, BackgroundTransparency = 0.02,
	ClipsDescendants = true, Parent = gui,
}, {
	corner(22),
	new("UIScale", { Name = "Scale", Scale = 0.88 }),
	new("UIStroke", {
		Name = "Border", Thickness = 1.2, Color = Color3.new(1, 1, 1), ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	}, { borderGradient }),
})
local scale = main.Scale
local body = new("CanvasGroup", {
	Name = "Body", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), GroupTransparency = 1, Parent = main,
}, { corner(22) })

local header = new("Frame", {
	Name = "Header", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 96), Parent = body,
})
local LOGO_BASE_Y = 14
local snake = new("ImageLabel", {
	Name = "Logo", BackgroundTransparency = 1, Position = UDim2.fromOffset(20, LOGO_BASE_Y),
	Size = UDim2.fromOffset(66, 66), Image = "", ScaleType = Enum.ScaleType.Fit,
	ImageTransparency = 1, Parent = header,
})
local snakeScale = new("UIScale", { Scale = 0.6, Parent = snake })
local dim = Color3.fromRGB(120, 120, 126)
local sweep = new("UIGradient", {
	Rotation = 0, Offset = Vector2.new(-1, 0), Parent = snake,
	Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(1, 1, 1)),
		ColorSequenceKeypoint.new(0.55, dim), ColorSequenceKeypoint.new(1, dim),
	}),
})
loadLogo(snake)
local title = new("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(94, 26), Size = UDim2.fromOffset(200, 22),
	Text = LOADER.Title, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = C.Text,
	Font = Enum.Font.GothamBold, TextSize = 18, TextTransparency = 1, Parent = header,
})
local subtitle = new("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(94, 49), Size = UDim2.fromOffset(200, 16),
	Text = GAME and GAME.Name or LOADER.Subtitle, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = C.SubText,
	Font = Enum.Font.Gotham, TextSize = 12, TextTransparency = 1, Parent = header,
})
local closeBtn = new("TextButton", {
	Text = "", AutoButtonColor = false, BackgroundColor3 = C.Row, AnchorPoint = Vector2.new(1, 0),
	Position = UDim2.new(1, -16, 0, 16), Size = UDim2.fromOffset(28, 28), Parent = header,
}, { corner(14) })
local closeIcon = icon("x", 14, C.SubText, closeBtn)
closeIcon.AnchorPoint = Vector2.new(0.5, 0.5); closeIcon.Position = UDim2.fromScale(0.5, 0.5)
local divider = new("Frame", {
	BackgroundColor3 = C.Line, BorderSizePixel = 0, Position = UDim2.fromOffset(0, 95), Size = UDim2.new(0, 0, 0, 1),
	Parent = header,
})

local function group(y, h)
	return new("CanvasGroup", {
		BackgroundTransparency = 1, Position = UDim2.fromOffset(0, y + 16), Size = UDim2.fromOffset(WIDTH, h),
		GroupTransparency = 1, Parent = body,
	})
end
local FIELD_Y, STATUS_Y, BUTTON_Y = 110, 188, 222
local gField  = group(FIELD_Y, 72)
local gStatus = group(STATUS_Y, 22)
local gButton = group(BUTTON_Y, 48)

new("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(24, 0), Size = UDim2.fromOffset(120, 14),
	Text = "KEY DE ACESSO", TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = C.SubText,
	Font = Enum.Font.GothamMedium, TextSize = 10, Parent = gField,
})
local field = new("Frame", {
	BackgroundColor3 = C.Input, Position = UDim2.fromOffset(24, 20), Size = UDim2.fromOffset(WIDTH - 48, 46), Parent = gField,
}, { corner(12) })
local fieldStroke = hairline(field)
local keyIcon = icon("key-round", 18, C.SubText, field)
keyIcon.AnchorPoint = Vector2.new(0, 0.5); keyIcon.Position = UDim2.new(0, 14, 0.5, 0)
local keyBox = new("TextBox", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(44, 0), Size = UDim2.new(1, -56, 1, 0),
	Text = readSavedKey(), PlaceholderText = "Cole sua key aqui", PlaceholderColor3 = C.SubText,
	TextColor3 = C.Text, Font = Enum.Font.GothamMedium, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
	ClearTextOnFocus = false, TextTruncate = Enum.TextTruncate.AtEnd, Parent = field,
})
keyBox.Focused:Connect(function()
	tween(fieldStroke, EASE_FAST, { Color = C.Accent })
	tween(keyIcon, EASE_FAST, { ImageColor3 = C.Text })
end)
keyBox.FocusLost:Connect(function()
	tween(fieldStroke, EASE_FAST, { Color = C.Line })
	tween(keyIcon, EASE_FAST, { ImageColor3 = C.SubText })
end)

local statusDot = new("Frame", {
	AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 24, 0.5, 0), Size = UDim2.fromOffset(8, 8),
	BackgroundColor3 = C.SubText, Parent = gStatus,
}, { corner(4) })
local dotScale = new("UIScale", { Scale = 1, Parent = statusDot })
local status = new("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1, -64, 1, 0),
	Text = "", TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = C.SubText, Font = Enum.Font.Gotham,
	TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd, Parent = gStatus,
})
local statusSeq = 0
local function setStatus(text, kind)
	statusSeq += 1
	local mine = statusSeq
	local color = ({ good = C.Good, warn = C.Warn, bad = C.Bad })[kind] or C.SubText
	tween(statusDot, EASE_FAST, { BackgroundColor3 = color })
	tween(dotScale, TweenInfo.new(0.12), { Scale = 1.5 }).Completed:Connect(function()
		tween(dotScale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 })
	end)
	tween(status, TweenInfo.new(0.08), { TextTransparency = 1 }).Completed:Connect(function()
		if mine ~= statusSeq then return end
		status.Text = text
		status.Position = UDim2.fromOffset(40, 5)
		status.TextColor3 = kind and color or C.SubText
		tween(status, EASE_OUT, { TextTransparency = 0, Position = UDim2.fromOffset(40, 0) })
	end)
end

local canGetLink = LOADER.Service ~= nil and LOADER.Identifier ~= nil
local primaryW = canGetLink and 206 or (WIDTH - 48)
local primary = new("TextButton", {
	Text = "", AutoButtonColor = false, BackgroundColor3 = C.Accent, ClipsDescendants = true,
	Position = UDim2.fromOffset(24, 0), Size = UDim2.fromOffset(primaryW, 46), Parent = gButton,
}, { corner(12) })
local primaryScale = new("UIScale", { Scale = 1, Parent = primary })
local primaryIcon = icon("log-in", 16, C.Window, primary)
primaryIcon.AnchorPoint = Vector2.new(0, 0.5)
local spinner = icon("loader-circle", 16, C.SubText, primary)
spinner.AnchorPoint = Vector2.new(0.5, 0.5); spinner.ImageTransparency = 1
local doneIcon = icon("check", 16, C.Window, primary)
doneIcon.AnchorPoint = Vector2.new(0.5, 0.5); doneIcon.ImageTransparency = 1
local doneScale = new("UIScale", { Scale = 0.3, Parent = doneIcon })
local primaryLabel = new("TextLabel", {
	BackgroundTransparency = 1, Text = "Entrar", TextColor3 = C.Window,
	Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, Parent = primary,
})
local function setPrimaryText(text)
	primaryLabel.Text = text
	local textW = TextService:GetTextSize(text, 14, Enum.Font.GothamBold, Vector2.new(400, 30)).X
	local startX = (primaryW - (16 + 8 + textW)) / 2
	primaryIcon.Position = UDim2.new(0, startX, 0.5, 0)
	spinner.Position = UDim2.new(0, startX + 8, 0.5, 0)
	doneIcon.Position = UDim2.new(0, startX + 8, 0.5, 0)
	primaryLabel.Position = UDim2.fromOffset(startX + 24, 0)
	primaryLabel.Size = UDim2.new(1, -(startX + 24), 1, 0)
end
setPrimaryText("Entrar")

local linkBtn
if canGetLink then
	linkBtn = new("TextButton", {
		Text = "", AutoButtonColor = false, BackgroundColor3 = C.Row,
		Position = UDim2.fromOffset(24 + primaryW + 12, 0), Size = UDim2.fromOffset(WIDTH - 48 - primaryW - 12, 46),
		Parent = gButton,
	}, { corner(12) })
	hairline(linkBtn)
	new("UIScale", { Name = "Press", Scale = 1, Parent = linkBtn })
	local li = icon("link", 16, C.Text, linkBtn)
	li.AnchorPoint = Vector2.new(0, 0.5); li.Position = UDim2.new(0, 16, 0.5, 0)
	new("TextLabel", {
		BackgroundTransparency = 1, Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1, -44, 1, 0),
		Text = "Copiar link", TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = C.Text,
		Font = Enum.Font.GothamMedium, TextSize = 13, Parent = linkBtn,
	})
end

local function interactive(btn, press, normal, over)
	btn.MouseEnter:Connect(function() if btn.Active then tween(btn, EASE_FAST, { BackgroundColor3 = over }) end end)
	btn.MouseLeave:Connect(function()
		tween(btn, EASE_FAST, { BackgroundColor3 = normal })
		tween(press, EASE_FAST, { Scale = 1 })
	end)
	btn.MouseButton1Down:Connect(function() tween(press, TweenInfo.new(0.08), { Scale = 0.96 }) end)
	btn.MouseButton1Up:Connect(function() tween(press, EASE_BACK, { Scale = 1 }) end)
end
local primaryNormal = C.Accent
interactive(primary, primaryScale, C.Accent, Color3.fromRGB(255, 255, 255))
interactive(closeBtn, new("UIScale", { Scale = 1, Parent = closeBtn }), C.Row, C.Off)
if linkBtn then interactive(linkBtn, linkBtn.Press, C.Row, C.Off) end

local closed = false
local function closeGui()
	if closed then return end
	closed = true
	tween(scale, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Scale = 0.9 })
	tween(body, TweenInfo.new(0.3), { GroupTransparency = 1 })
	task.delay(0.35, function() gui:Destroy() end)
end
closeBtn.MouseButton1Click:Connect(closeGui)

do
	local dragging, dragStart, startPos
	header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging, dragStart, startPos = true, input.Position, main.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	conns[#conns + 1] = UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local d = input.Position - dragStart
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end)
end

local busy = false
conns[#conns + 1] = RunService.Heartbeat:Connect(function(dt)
	local t = os.clock()
	borderGradient.Rotation = 90 + (t * 28) % 360
	snake.Position = UDim2.fromOffset(20, LOGO_BASE_Y + math.sin(t * 1.6) * 2)
	if busy then spinner.Rotation = (spinner.Rotation + dt * 420) % 360 end
end)

tween(scale, EASE_BACK, { Scale = 1 })
tween(body, EASE_OUT, { GroupTransparency = 0 })
task.spawn(function()
	task.wait(0.15)
	tween(divider, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.new(1, 0, 0, 1) })
	tween(snakeScale, EASE_BACK, { Scale = 1 })
	title.Position = UDim2.fromOffset(80, 26); subtitle.Position = UDim2.fromOffset(80, 49)
	tween(title, EASE_OUT, { TextTransparency = 0, Position = UDim2.fromOffset(94, 26) })
	task.wait(0.08)
	tween(subtitle, EASE_OUT, { TextTransparency = 0, Position = UDim2.fromOffset(94, 49) })
	for i, g in ipairs({ { gField, FIELD_Y }, { gStatus, STATUS_Y }, { gButton, BUTTON_Y } }) do
		task.wait(0.09)
		tween(g[1], EASE_OUT, { GroupTransparency = 0, Position = UDim2.fromOffset(0, g[2]) })
	end
	local waited = 0
	while snake.Image == "" and waited < 8 and gui.Parent do task.wait(0.1); waited += 0.1 end
	if snake.Image == "" or not gui.Parent then return end
	tween(snake, TweenInfo.new(0.4), { ImageTransparency = 0 })
	task.wait(0.35)
	tween(sweep, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), { Offset = Vector2.new(1, 0) }).Completed:Wait()
	sweep.Enabled = false
end)

local function shake()
	task.spawn(function()
		local base = main.Position
		for _, dx in ipairs({ -9, 8, -6, 4, -2, 0 }) do
			if closed then return end
			tween(main, TweenInfo.new(0.045, Enum.EasingStyle.Quad), {
				Position = UDim2.new(base.X.Scale, base.X.Offset + dx, base.Y.Scale, base.Y.Offset),
			})
			task.wait(0.045)
		end
	end)
	fieldStroke.Color = C.Bad
	tween(fieldStroke, TweenInfo.new(0.9), { Color = C.Line })
end

local function setBusy(on, text)
	busy = on
	setPrimaryText(text or "Entrar")
	tween(primary, EASE_FAST, { BackgroundColor3 = on and C.Off or primaryNormal })
	primary.Active = not on
	primaryLabel.TextColor3 = on and C.SubText or C.Window
	tween(primaryIcon, EASE_FAST, { ImageTransparency = on and 1 or 0 })
	tween(spinner, EASE_FAST, { ImageTransparency = on and 0 or 1 })
end

local function celebrate()
	busy = false
	setPrimaryText("Pronto")
	primaryLabel.TextColor3 = C.Window
	tween(primary, EASE_FAST, { BackgroundColor3 = C.Good })
	tween(spinner, EASE_FAST, { ImageTransparency = 1 })
	tween(doneIcon, EASE_FAST, { ImageTransparency = 0 })
	tween(doneScale, EASE_BACK, { Scale = 1 })
	tween(primaryScale, TweenInfo.new(0.12), { Scale = 1.04 }).Completed:Connect(function()
		tween(primaryScale, EASE_BACK, { Scale = 1 })
	end)
end

local supported = GAME ~= nil

task.spawn(function()
	task.wait(1)
	if not supported then
		keyBox.TextEditable = false
		keyBox.PlaceholderText = "Indisponível neste jogo"
		primary.Active = false
		setPrimaryText("Indisponível")
		tween(primary, EASE_FAST, { BackgroundColor3 = C.Off })
		primaryLabel.TextColor3 = C.SubText
		primaryIcon.ImageColor3 = C.SubText
		setStatus("Ainda não temos suporte para este jogo", "bad")
		return
	end
	setStatus("Conectando à JNKIE…")
	local ok, result = pcall(function() return loadstring(game:HttpGet(LOADER.SdkUrl))() end)
	if ok and type(result) == "table" and type(result.check_key) == "function" then
		Junkie = result
		local service = GAME.Service or LOADER.Service
		if service then Junkie.service = service end
		local identifier = GAME.Identifier or LOADER.Identifier
		if identifier then Junkie.identifier = identifier end
		if LOADER.Provider then Junkie.provider = LOADER.Provider end
		setStatus("Pronto. Digite sua key e entre.")
	else
		setStatus("Não consegui carregar o SDK da JNKIE", "bad")
		warn("[Kobura Loader] SDK: " .. tostring(result))
	end
end)

local function submit()
	if busy or closed then return end
	if not supported then setStatus("Ainda não temos suporte para este jogo", "bad"); shake(); return end
	if GAME.ScriptUrl == nil or GAME.ScriptUrl == "" then
		setStatus("Script de " .. GAME.Name .. " ainda não publicado (ScriptUrl vazia)", "warn"); shake(); return
	end
	local key = (keyBox.Text or ""):gsub("%s+", "")
	if key == "" then setStatus("Digite sua key primeiro", "warn"); shake(); return end
	if not Junkie then setStatus("SDK da JNKIE ainda não carregou", "warn"); return end
	if LOADER.Service == nil or LOADER.Identifier == nil then
		setStatus("Service/Identifier não configurados: não dá para validar a key", "warn"); shake(); return
	end

	setBusy(true, "Verificando…")
	task.spawn(function()
		do
			setStatus("Verificando a key…")
			local ok, res = pcall(Junkie.check_key, key)
			if not ok then
				setBusy(false); setStatus("Erro ao verificar: " .. tostring(res), "bad"); shake(); return
			end
			if type(res) ~= "table" or not res.valid then
				setBusy(false)
				setStatus("Key inválida" .. ((type(res) == "table" and res.error) and (" (" .. tostring(res.error) .. ")") or ""), "bad")
				shake()
				return
			end
		end

		env.SCRIPT_KEY = key
		saveKey(key)

		setBusy(true, "Carregando…")
		setStatus("Carregando o script…")
		local ok, err = pcall(function()
			local fn, compileErr = loadstring(game:HttpGet(GAME.ScriptUrl))
			if not fn then error(compileErr or "loadstring falhou", 0) end
			fn()
		end)
		if not ok then
			setBusy(false); setStatus("Falha ao carregar: " .. tostring(err), "bad"); shake(); return
		end
		setStatus("Script carregado", "good")
		celebrate()
		task.wait(1)
		closeGui()
	end)
end

primary.MouseButton1Click:Connect(submit)
keyBox.FocusLost:Connect(function(enterPressed) if enterPressed then submit() end end)

if linkBtn then
	local linkBusy = false
	linkBtn.MouseButton1Click:Connect(function()
		if not Junkie then setStatus("SDK da JNKIE ainda não carregou", "warn"); return end
		if linkBusy then return end
		linkBusy = true
		setStatus("Gerando o link da key…")
		task.spawn(function()
			local ok, link, err = pcall(Junkie.get_key_link)
			linkBusy = false
			if not ok then setStatus("Erro: " .. tostring(link), "bad"); shake(); return end
			if type(link) ~= "string" then setStatus("Sem link: " .. tostring(err), "bad"); shake(); return end
			local copy = setclipboard or toclipboard
			if copy and pcall(copy, link) then
				setStatus("Link copiado: cole no navegador", "good")
			else
				setStatus(link, "good")
				warn("[Kobura Loader] Link da key: " .. link)
			end
		end)
	end)
end
