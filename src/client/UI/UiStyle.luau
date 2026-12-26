--!strict
-- Restyles the whole UI while it runs (Config.UiStyles). Every piece is built in
-- the Classic colours. This remembers those and shows the chosen style's instead,
-- also for pieces made later and colours set later. Classic puts all of it back.
--
--   UiStyle.set("LunchTray"); UiStyle.current(); UiStyle.Changed

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local HudScale = require(script.Parent.HudScale)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local StyleDecor = require(script.Parent.StyleDecor)
local UiPaint = require(ReplicatedStorage.Shared.Math.UiPaint)

local STYLES = Config.UiStyles
local CHOSEN = STYLES.Chosen
local FLAT = ColorSequence.new(Color3.new(1, 1, 1))
local UNSET = Color3.fromRGB(163, 162, 165) -- a frame nobody coloured

type Look = UiPaint.Look
-- source: what the game set; out: what is shown instead.
type Record = { source: { [string]: any }, out: { [string]: any } }

local UiStyle = {}

UiStyle.Changed = Signal.new() :: Signal.Signal<>

local byId: { [string]: typeof(STYLES.List[1]) } = {}
for _, style in STYLES.List do
	byId[style.id] = style
end
local skip: { [string]: boolean } = {}
for _, name in STYLES.Skip do
	skip[name] = true
end

local chosen = byId.Classic
local look: Look? = nil
local started = false
local records: { [Instance]: Record } = {}
local dressed: { [Instance]: () -> () } = {}
local painted: { [Color3]: Color3 } = {} -- of this style
local turn = 0 -- a newer switch stops an older one
local queue: { Instance } = {}
local queued = false
local playerGui: PlayerGui

local function back(color: Color3, now: Look): Color3
	local known = painted[color]
	if known == nil then
		known = UiPaint.back(color, now)
		painted[color] = known
	end
	return known
end

local function put(object: Instance, record: Record, property: string, value: any)
	record.out[property] = value;
	(object :: any)[property] = value
end

-- Shows the source value again.
local function restore(object: Instance, record: Record)
	for property, value in record.source do
		put(object, record, property, value)
	end
	local gradient = object:FindFirstChild("StyleGradient")
	if gradient then
		gradient:Destroy()
	end
end

-- A piece can hang outside its parent, like the place name under the map.
local function covers(under: GuiObject, object: GuiObject): boolean
	local size = under.AbsoluteSize
	if under == object or size.X < 1 or object.AbsoluteSize.X < 1 then
		return true -- not laid out: most likely inside
	end
	local at = object.AbsolutePosition + object.AbsoluteSize / 2 - under.AbsolutePosition
	return at.X >= 0 and at.Y >= 0 and at.X <= size.X and at.Y <= size.Y
end

-- The styled colour behind `object`; nil over the world.
local function behind(object: GuiObject, now: Look): Color3?
	local at: Instance? = object
	while at and at:IsA("GuiObject") do
		if at.BackgroundTransparency < 0.5 and covers(at, object) then
			local record = records[at]
			local color = record and record.source.BackgroundColor3
			return back(color or at.BackgroundColor3, now)
		end
		at = at.Parent
	end
	return nil
end

local function isWindow(object: Instance): boolean
	return (object.Name == "Window" or object.Name == "Box")
		and object:FindFirstChild("Side") ~= nil
end

local function isChosen(color: Color3): boolean
	local h, s, v = color:ToHSV()
	local hue = h * 360
	return hue >= CHOSEN.Hue.X
		and hue <= CHOSEN.Hue.Y
		and s > CHOSEN.Saturation
		and v > CHOSEN.Value
end

-- px of the border `object` shows now.
local function borderOf(stroke: UIStroke, record: Record, now: Look): number
	local parent = stroke.Parent
	if parent and isWindow(parent) and record.source.Thickness >= STYLES.WindowStroke then
		return now.windowBorder
	elseif now.border == "none" and not isChosen(record.source.Color) then
		return 0
	end
	return record.source.Thickness * now.borderFactor
end

local function paintBorder(stroke: UIStroke, record: Record, now: Look)
	local source = record.source
	if stroke.Name == "Edge" then
		put(stroke, record, "Enabled", source.Enabled and now.bevel)
		return
	end
	local parent = stroke.Parent
	if parent and parent.Name == STYLES.Ringed then
		put(stroke, record, "Color", now.light)
		return
	end
	local width = borderOf(stroke, record, now)
	local gold = isChosen(source.Color)
	put(stroke, record, "Thickness", width)
	put(stroke, record, "Enabled", source.Enabled and width > 0)
	local light = stroke:FindFirstChildOfClass("UIGradient")
	local gradient = if light then now.borderGradient else nil
	if gold then
		put(stroke, record, "Color", if gradient then Color3.new(1, 1, 1) else source.Color)
	else
		put(stroke, record, "Color", if gradient then Color3.new(1, 1, 1) else now.borderColor)
	end
	local kept = light and records[light]
	if light and kept then
		put(light, kept, "Color", if gradient and not gold then gradient else FLAT)
	end
end

local function paintText(object: any, record: Record, now: Look)
	local source = record.source
	local text = UiPaint.text(source.TextColor3, now, behind(object, now))
	put(object, record, "TextColor3", text)
	local limit = object:FindFirstChildOfClass("UITextSizeConstraint")
	local size = if limit then limit.MaxTextSize else object.TextSize
	local big = size >= STYLES.TitleFrom
	if source.Font == Enum.Font.FredokaOne then
		put(object, record, "Font", if big then now.titleFont else now.bodyFont)
	end
	local light = UiPaint.isLight(text, now)
	local edged = false
	for _, child in object:GetChildren() do
		local kept = records[child]
		if
			kept
			and child:IsA("UIStroke")
			and child.ApplyStrokeMode == Enum.ApplyStrokeMode.Contextual
		then
			edged = true
			put(child, kept, "Enabled", light)
			put(child, kept, "Color", now.edge)
			put(child, kept, "Thickness", kept.source.Thickness * now.edgeFactor)
		end
	end
	local gradient = object:FindFirstChild("StyleGradient")
	-- Without an edge the gradient would be hard to read.
	local wanted = if big and edged and text == now.light then now.titleGradient else nil
	if wanted == nil then
		if gradient then
			gradient:Destroy()
		end
	elseif gradient then
		gradient.Color = wanted
	elseif object:FindFirstChildOfClass("UIGradient") == nil then
		local made = Instance.new("UIGradient")
		made.Name = "StyleGradient"
		made.Rotation = 90
		made.Color = wanted
		made.Parent = object
	end
end

local function isWide(object: GuiObject): boolean
	local size = object.AbsoluteSize
	if size.X < 1 then
		return object.Size.X ~= object.Size.Y -- not laid out yet
	end
	return size.X > size.Y * STYLES.PillShape
end

local function paintCorner(corner: UICorner, record: Record, now: Look)
	local radius: UDim = record.source.CornerRadius
	local parent = corner.Parent
	if radius.Offset > 0 then
		local px = math.min(radius.Offset * now.corner, now.cornerMax)
		put(corner, record, "CornerRadius", UDim.new(radius.Scale, px))
	elseif
		now.pill
		and parent
		and (parent:IsA("GuiButton") or parent:IsA("TextLabel"))
		and isWide(parent)
	then
		put(corner, record, "CornerRadius", UDim.new(0, now.pill))
	else
		put(corner, record, "CornerRadius", radius)
	end
end

local function paintShadow(shadow: UIShadow, record: Record, now: Look)
	local parent = shadow.Parent :: GuiObject
	local stroke = parent:FindFirstChild("Border")
	local kept = stroke and records[stroke]
	if stroke and stroke:IsA("UIStroke") and kept then
		local width = borderOf(stroke, kept, now)
		put(shadow, record, "Spread", UDim2.fromOffset(width, width))
	end
	if shadow.Name == "Side" then
		local own = if isWindow(parent) then now.windowSide else nil
		local fill = behind(parent, now) or now.panel
		put(shadow, record, "Color", own or fill:Lerp(Color3.new(), STYLES.SideShade))
	end
end

local function paintIcon(icon: ImageLabel, record: Record, now: Look)
	local size: UDim2, position: UDim2 = record.source.Size, record.source.Position
	local more = now.icons - 1
	local grown = UDim2.new(
		size.X.Scale * more,
		size.X.Offset * more,
		size.Y.Scale * more,
		size.Y.Offset * more
	)
	put(icon, record, "Size", size + grown)
	-- It grows from its middle, whatever its anchor.
	local x, y = icon.AnchorPoint.X - 0.5, icon.AnchorPoint.Y - 0.5
	put(
		icon,
		record,
		"Position",
		position
			+ UDim2.new(
				grown.X.Scale * x,
				grown.X.Offset * x,
				grown.Y.Scale * y,
				grown.Y.Offset * y
			)
	)
end

local function paint(object: Instance, record: Record)
	local now = look
	if now == nil then
		restore(object, record)
		return
	end
	local source = record.source
	if source.BackgroundColor3 then
		put(object, record, "BackgroundColor3", back(source.BackgroundColor3, now))
	end
	if source.TextColor3 then
		paintText(object, record, now)
	elseif object:IsA("UIStroke") then
		if object.ApplyStrokeMode == Enum.ApplyStrokeMode.Border then
			paintBorder(object, record, now)
		else
			local parent = object.Parent
			local kept = parent and records[parent]
			if parent and kept and kept.source.TextColor3 then
				paintText(parent, kept, now)
			end
		end
	elseif object:IsA("UICorner") then
		paintCorner(object, record, now)
	elseif object:IsA("UIShadow") then
		paintShadow(object, record, now)
	elseif object:IsA("ImageLabel") then
		if object.Name == "Texture" then
			put(object, record, "ImageColor3", now.texture)
			put(object, record, "ImageTransparency", now.textureTransparency)
		elseif source.Size then
			paintIcon(object, record, now)
		end
	end
end

local function repaintText(parent: Instance)
	for _, child in parent:GetDescendants() do
		local record = records[child]
		if record and record.source.TextColor3 then
			paint(child, record)
		end
	end
end

-- Keeps the source up to date when the game sets a property itself.
local function follow(object: Instance, record: Record, property: string)
	object:GetPropertyChangedSignal(property):Connect(function()
		local value = (object :: any)[property]
		if value == record.out[property] then
			return
		end
		local before = record.out[property]
		record.source[property] = value
		paint(object, record)
		local now = look
		if property == "BackgroundColor3" and now then
			local after = record.out[property]
			if before and UiPaint.isLight(before, now) ~= UiPaint.isLight(after, now) then
				repaintText(object)
			end
		end
	end)
end

local function isFixed(object: Instance): boolean
	local at: Instance? = object
	while at and at ~= playerGui do
		if at:GetAttribute(STYLES.FixedAttribute) then
			return true
		elseif at.Parent == playerGui then
			return skip[at.Name] == true
		end
		at = at.Parent
	end
	return at == nil -- gone already
end

-- The properties of `object` a style changes; the second list is watched too.
local function propertiesOf(object: Instance): ({ string }?, { string }?)
	if table.find(STYLES.Shades, object.Name) then
		return nil, nil
	elseif object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
		return { "BackgroundColor3", "TextColor3", "Font" }, { "BackgroundColor3", "TextColor3" }
	elseif object:IsA("ImageLabel") and object.Name == "Texture" then
		return { "ImageColor3", "ImageTransparency" }, nil
	elseif object:IsA("ImageLabel") and object.Name == "Icon" then
		local parent = object.Parent
		if
			parent
			and parent:FindFirstChildWhichIsA("UIGridStyleLayout") == nil
			and object:FindFirstAncestor(STYLES.NoGrowIn) == nil
		then
			return { "Size", "Position" }, { "Size", "Position" }
		end
	elseif object:IsA("GuiObject") then
		if object.BackgroundTransparency < 1 or object.BackgroundColor3 ~= UNSET then
			return { "BackgroundColor3" }, { "BackgroundColor3" }
		end
	elseif object:IsA("UIStroke") then
		return { "Color", "Thickness", "Enabled" }, { "Color" }
	elseif object:IsA("UICorner") then
		return { "CornerRadius" }, { "CornerRadius" }
	elseif object:IsA("UIShadow") and (object.Name == "Side" or object.Name == "Lip") then
		return if object.Name == "Side" then { "Spread", "Color" } else { "Spread" }, nil
	elseif
		object:IsA("UIGradient")
		and object.Parent
		and object.Parent:IsA("UIStroke")
		and object.Parent.Name == "Border"
	then
		return { "Color", "Rotation" }, nil
	end
	return nil, nil
end

local function remember(object: Instance): Record?
	local known = records[object]
	if known then
		return known
	end
	local kept, watched = propertiesOf(object)
	if kept == nil or isFixed(object) then
		return nil
	end
	local record: Record = { source = {}, out = {} }
	for _, property in kept do
		record.source[property] = (object :: any)[property]
	end
	records[object] = record
	for _, property in watched or {} do
		follow(object, record, property)
	end
	object.Destroying:Once(function()
		records[object] = nil
		local undress = dressed[object]
		if undress then
			dressed[object] = nil
			undress()
		end
	end)
	return record
end

local function dress(object: Instance)
	local now = look
	if
		now
		and now.decor
		and object:IsA("GuiObject")
		and dressed[object] == nil
		and isWindow(object)
	then
		dressed[object] = StyleDecor.add(object, now)
	end
end

-- First all are remembered, so a piece can look at its parent and children.
local function restyle(objects: { Instance }, mine: number)
	local from = os.clock()
	local function breathe(): boolean
		if os.clock() - from > STYLES.FrameSeconds then
			task.wait()
			from = os.clock()
		end
		return turn == mine
	end
	for _, object in objects do
		remember(object)
		if not breathe() then
			return
		end
	end
	for _, object in objects do
		local record = records[object]
		if record then
			paint(object, record)
		end
		if not breathe() then
			return
		end
	end
	for _, object in objects do
		if records[object] then
			dress(object)
		end
		if not breathe() then
			return
		end
	end
end

local function flush()
	queued = false
	local list = queue
	queue = {}
	-- New pieces are few: no waiting, or they would show in the old colours.
	for _, object in list do
		remember(object)
	end
	for _, object in list do
		local record = records[object]
		if record then
			paint(object, record)
		end
	end
	for _, object in list do
		if records[object] then
			dress(object)
		end
	end
end

local function start()
	started = true
	playerGui = Players.LocalPlayer:WaitForChild("PlayerGui") :: PlayerGui
	playerGui.DescendantAdded:Connect(function(object: Instance)
		table.insert(queue, object)
		if not queued then
			queued = true
			task.defer(flush)
		end
	end)
end

function UiStyle.current(): string
	return chosen.id
end

function UiStyle.set(id: string)
	local style = byId[id]
	if style == nil or style == chosen then
		return
	end
	chosen = style
	look = style.look
	table.clear(painted)
	HudScale.setStyle(if look then look.hud or 1 else 1)
	turn += 1
	if not started then
		start()
	end
	for object, undress in dressed do
		dressed[object] = nil
		undress()
	end
	task.spawn(restyle, playerGui:GetDescendants(), turn)
	UiStyle.Changed:Fire()
end

return UiStyle
