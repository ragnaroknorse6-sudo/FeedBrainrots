--!strict
-- The two timing bars of an ultimate: the four rounds with coloured zones, and
-- the clash bar where the higher tick wins. The tick runs by itself from the
-- server's numbers (Math/Arena); a tap only stops it.
--
--   ArenaBars.build(); ArenaBars.set(payload.bar, tier); ArenaBars.step(now)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Arena = require(ReplicatedStorage.Shared.Math.Arena)
local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)
local HudScale = require(script.Parent.HudScale)
local Kit = require(script.Parent.Kit)
local Skin = require(script.Parent.Skin)

local UI = Config.ArenaUi
local LOOK = UI.Bars
local COLORS = UI.Colors
local TEXT = UI.Text
local ROUNDS = Config.Arena.Ultimate.Rounds

local ArenaBars = {}

local gui: ScreenGui
local heading: TextLabel
local bar: Frame
local fill: UIGradient
local tick: Frame
local value: TextLabel
local theirs: Frame
local theirValue: TextLabel
local results: { Frame } = {}
local zones: { Frame } = {}

local current: Types.DuelBarView? = nil
local path: { number }? = nil
local pathKey = ""
local tappedAt: number? = nil -- shown at once, before the server answers

local function drawZones(round: number, tier: number)
	for _, zone in zones do
		zone:Destroy()
	end
	table.clear(zones)
	local list = Arena.zones(round, tier)
	for i = #list, 1, -1 do -- the widest first, the middle on top
		local zone = Kit.frame(
			bar,
			UDim2.fromScale(list[i].reach * 2, 1),
			(COLORS.Zones :: { [string]: Color3 })[list[i].id],
			UDim.new(0, 6)
		)
		zone.AnchorPoint = Vector2.new(0.5, 0)
		zone.Position = UDim2.fromScale(0.5, 0)
		zone.ZIndex = 2 + #list - i
		table.insert(zones, zone)
	end
end

function ArenaBars.build()
	gui = Kit.gui("ArenaBars", UI.Order + 2)
	gui.Enabled = false
	local root = Kit.frame(gui, UDim2.fromOffset(LOOK.Size.X, 220))
	root.AnchorPoint = Vector2.new(0.5, 0.5)
	root.Position = UDim2.fromScale(0.5, 0.42)
	HudScale.attach(root, 0.8)
	heading = Kit.label(root, UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 40), 34)
	heading.TextXAlignment = Enum.TextXAlignment.Center
	bar = Kit.frame(root, UDim2.new(1, 0, 0, LOOK.Size.Y), COLORS.Bar, UDim.new(0, 12))
	bar.Position = UDim2.fromOffset(0, 58)
	Skin.border(bar, COLORS.Dark, 4)
	fill = Instance.new("UIGradient")
	fill.Enabled = false
	fill.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, COLORS.Clash[1]),
		ColorSequenceKeypoint.new(0.65, COLORS.Clash[2]),
		ColorSequenceKeypoint.new(1, COLORS.Clash[3]),
	})
	fill.Parent = bar
	local function newTick(color: Color3): (Frame, TextLabel)
		local made = Kit.frame(bar, UDim2.new(0, LOOK.Tick, 1, 18), color, UDim.new(0, 4))
		made.AnchorPoint = Vector2.new(0.5, 0.5)
		made.Position = UDim2.fromScale(0, 0.5)
		made.ZIndex = 8
		Skin.border(made, COLORS.Dark, 2)
		local text = Kit.label(made, UDim2.new(0.5, 0, 1, 4), UDim2.fromOffset(110, 30), 26, color)
		text.AnchorPoint = Vector2.new(0.5, 0)
		text.TextXAlignment = Enum.TextXAlignment.Center
		return made, text
	end
	theirs, theirValue = newTick(COLORS.Red)
	theirValue.Position = UDim2.new(0.5, 0, 0, -34)
	tick, value = newTick(COLORS.Tick)
	for i = 1, ROUNDS do
		local dot = Kit.frame(root, UDim2.fromOffset(LOOK.Results, LOOK.Results), COLORS.Dark)
		dot.AnchorPoint = Vector2.new(0.5, 0)
		dot.Position = UDim2.new(0.5, (i - (ROUNDS + 1) / 2) * (LOOK.Results + 12), 0, 162)
		Skin.border(dot, COLORS.Ink, 2)
		results[i] = dot
	end
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local function colorOfCut(cut: number): Color3
	for _, zone in Config.Arena.Ultimate.Zones do
		if cut >= zone.cut then
			return (COLORS.Zones :: { [string]: Color3 })[zone.id]
		end
	end
	return COLORS.Red
end

function ArenaBars.set(view: Types.DuelBarView?, tier: number)
	gui.Enabled = view ~= nil
	local before = current
	current = view
	if view == nil then
		path, pathKey, tappedAt = nil, "", nil
		return
	end
	local isClash = view.kind == "Clash"
	if before == nil or before.startedAt ~= view.startedAt or before.kind ~= view.kind then
		tappedAt = nil
		fill.Enabled = isClash
		bar.BackgroundColor3 = if isClash then Color3.new(1, 1, 1) else COLORS.Bar
		bar.Size = UDim2.new(1, 0, 0, if isClash then LOOK.Clash.Y else LOOK.Size.Y)
		heading.Text = if isClash
			then TEXT.Clash
			elseif view.kind == "Defend" then TEXT.Defend
			else TEXT.Attack
		if isClash then
			for _, zone in zones do
				zone:Destroy()
			end
			table.clear(zones)
		else
			drawZones(view.round, tier)
		end
	end
	if isClash then
		local key = `{view.seed}_{view.startedAt}`
		if key ~= pathKey then
			pathKey = key
			path = Arena.clashPath(view.seed or 0, view.jitter or 0, view.speed or 1, view.seconds)
		end
		if view.won ~= nil then
			heading.Text = if view.won then "YOU WIN THE CLASH!" else "THEY WIN THE CLASH!"
		end
	end
	for i, dot in results do
		local cut = view.results[i]
		dot.Visible = view.kind == "Defend"
		dot.BackgroundColor3 = if cut then colorOfCut(cut) else COLORS.Dark
	end
	theirs.Visible = view.theirs ~= nil
	if view.theirs then
		theirs.Position = UDim2.fromScale(view.theirs, 0.5)
		theirValue.Text = `{math.floor(view.theirs * 1000 + 0.5) / 10}%`
	end
end

local function at(view: Types.DuelBarView, now: number): number
	local elapsed = math.clamp(now - view.startedAt, 0, view.seconds)
	if view.kind == "Clash" then
		return if path then Arena.clashAt(path, elapsed) else 0
	end
	return Arena.sweep(elapsed, view.sweep or 1)
end

-- Stops the tick where it is now. False if there is nothing to stop.
function ArenaBars.tap(now: number): boolean
	local view = current
	if view == nil or view.tapped or tappedAt or now < view.startedAt then
		return false
	end
	tappedAt = at(view, now)
	return true
end

function ArenaBars.isOpen(): boolean
	return current ~= nil
end

function ArenaBars.step(now: number)
	local view = current
	if view == nil then
		return
	end
	local stopped = view.tapped or tappedAt
	local position = stopped or at(view, now)
	tick.Position = UDim2.fromScale(position, 0.5)
	value.Visible = stopped ~= nil
	if stopped then
		value.Text = if view.kind == "Clash" then `{math.floor(stopped * 1000 + 0.5) / 10}%` else ""
	end
end

return ArenaBars
