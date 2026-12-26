--!strict
-- Scales HUD pieces to the screen height, and says when the phone layout is on.
--
--   HudScale.attach(frame)                 -- a UIScale that follows the screen
--   HudScale.observe(function(compact, scale) ... end)  -- now and on a change

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local SCALE = Config.Hud.Scale

type Observer = (compact: boolean, scale: number) -> ()

local HudScale = {}

local observers: { Observer } = {}
local compact = false
local scale = 1
local started = false
local styleFactor = 1
local sizeChanged: RBXScriptConnection? = nil

local function refresh()
	local camera = Workspace.CurrentCamera
	if camera == nil or camera.ViewportSize.Y <= 1 then
		return -- not laid out yet
	end
	local height = camera.ViewportSize.Y
	local nowCompact = height <= Config.CompactHud.MaxHeight
	local reference = if nowCompact then SCALE.PhoneReference else SCALE.Reference
	local nowScale = math.clamp(height / reference, SCALE.Min, SCALE.Max)
		* (if nowCompact then 1 else styleFactor)
	if nowCompact == compact and nowScale == scale then
		return
	end
	compact, scale = nowCompact, nowScale
	for _, observer in observers do
		observer(compact, scale)
	end
end

local function start()
	started = true
	local function watch()
		if sizeChanged then
			sizeChanged:Disconnect()
			sizeChanged = nil
		end
		local camera = Workspace.CurrentCamera
		if camera then
			sizeChanged = camera:GetPropertyChangedSignal("ViewportSize"):Connect(refresh)
		end
		refresh()
	end
	Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watch)
	watch()
end

-- For the whole session: there is no disconnect.
function HudScale.observe(observer: Observer)
	if not started then
		start()
	end
	table.insert(observers, observer)
	observer(compact, scale)
end

-- A bigger or smaller HUD for a UI style (UI/UiStyle). Phones have no room for it.
function HudScale.setStyle(factor: number)
	styleFactor = factor
	refresh()
end

function HudScale.attach(object: GuiObject, phoneFactor: number?)
	local made = Instance.new("UIScale")
	made.Name = "HudScale"
	made.Parent = object
	HudScale.observe(function(nowCompact: boolean, nowScale: number)
		made.Scale = nowScale * (if nowCompact then phoneFactor or 1 else 1)
	end)
end

-- Keeps `object` in a corner or on an edge of the screen: `anchor` is 0, 0.5 or
-- 1 for each axis, `offset` the scaled pixels in from there.
function HudScale.place(
	object: GuiObject,
	anchor: Vector2,
	offset: Vector2,
	phoneFactor: number?,
	phoneOffset: Vector2?
)
	object.AnchorPoint = anchor
	HudScale.attach(object, phoneFactor)
	HudScale.observe(function(nowCompact: boolean, nowScale: number)
		local at = (if nowCompact then phoneOffset or offset else offset) * nowScale
		object.Position = UDim2.new(
			anchor.X,
			if anchor.X == 1 then -at.X else at.X,
			anchor.Y,
			if anchor.Y == 1 then -at.Y else at.Y
		)
	end)
end

-- Shows a whole ScreenGui only on tall screens.
function HudScale.notOnPhones(gui: ScreenGui)
	HudScale.observe(function(nowCompact: boolean)
		gui.Enabled = not nowCompact
	end)
end

-- Puts something small over the middle of the item bar, `above` pixels up.
function HudScale.dock(object: GuiObject, above: number)
	local bar = Config.Hud.Hotbar
	object.AnchorPoint = Vector2.new(0.5, 1)
	HudScale.attach(object)
	HudScale.observe(function(nowCompact: boolean, nowScale: number)
		local slot = if nowCompact then bar.PhoneSlot else bar.Slot
		local bottom = if nowCompact then bar.PhoneBottom else bar.Bottom
		local top = bottom + (slot * bar.SelectedScale + above) * nowScale
		object.Position = UDim2.new(0.5, 0, 1, -top)
	end)
end

return HudScale
