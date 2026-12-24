--!strict
-- The row of running boosts at the top centre: a round icon, its name and the
-- time left. Empty and out of the way while none runs.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local HudScale = require(script.Parent.HudScale)
local Icon = require(script.Parent.Icon)
local Kit = require(script.Parent.Kit)
local Net = require(ReplicatedStorage.Shared.Net)
local Skin = require(script.Parent.Skin)
local Types = require(ReplicatedStorage.Shared.Types)

local LOOK = Config.HudPanels.Buffs
local COLORS = Config.Hud.Colors

export type BuffRow = { frame: Frame, count: number, changed: (() -> ())? }

type Buff = { pill: Frame, time: TextLabel, left: () -> number }

local BuffRow = {}

local function untilOf(source: Instance, attribute: string): number
	local value = source:GetAttribute(attribute)
	return if typeof(value) == "number" then value else 0
end

local function build(parent: Frame, order: number, icon: string, text: string): (Frame, TextLabel)
	local pill = Kit.frame(parent, UDim2.fromOffset(LOOK.Width, LOOK.Height), LOOK.Fill)
	pill.LayoutOrder = order
	pill.Visible = false
	Skin.border(pill, LOOK.Border)
	local circle = Kit.frame(pill, UDim2.fromOffset(LOOK.Icon, LOOK.Icon), LOOK.CircleColors[icon])
	circle.AnchorPoint = Vector2.new(0, 0.5)
	circle.Position = UDim2.new(0, -4, 0.5, 0)
	Skin.border(circle, LOOK.Border)
	local image = Icon.new(icon, UDim2.fromScale(0.74, 0.74), circle)
	image.AnchorPoint = Vector2.new(0.5, 0.5)
	image.Position = UDim2.fromScale(0.5, 0.5)
	local x = LOOK.Icon + 6
	Kit.label(pill, UDim2.fromOffset(x, 5), UDim2.new(1, -x - 10, 0, 18), 15).Text = text
	local time =
		Kit.label(pill, UDim2.fromOffset(x, 23), UDim2.new(1, -x - 10, 0, 16), 13, COLORS.Muted)
	return pill, time
end

-- `plain`: inside a window that is already scaled to the screen.
function BuffRow.new(parent: Instance, plain: boolean?): BuffRow
	local frame = Kit.frame(parent, UDim2.fromOffset(0, LOOK.Height))
	frame.Name = "Buffs"
	frame.AnchorPoint = Vector2.new(0.5, 0)
	frame.AutomaticSize = Enum.AutomaticSize.X
	if not plain then
		HudScale.attach(frame)
	end
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, LOOK.Gap)
	layout.Parent = frame
	local row: BuffRow = { frame = frame, count = 0, changed = nil }

	local player = Players.LocalPlayer
	local cashUntil = 0
	local buffs: { Buff } = {}
	local function add(icon: string, text: string, left: () -> number)
		local pill, time = build(frame, #buffs + 1, icon, text)
		table.insert(buffs, { pill = pill, time = time, left = left })
	end
	add("speed", LOOK.SpeedText, function()
		return untilOf(player, Config.Speed.BoostAttribute) - os.time()
	end)
	add("cash", LOOK.CashText, function()
		return cashUntil - Workspace:GetServerTimeNow()
	end)
	add("star", LOOK.LuckText, function()
		return untilOf(ReplicatedStorage, Config.Boosts.LuckAttribute)
			- Workspace:GetServerTimeNow()
	end)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.boosts then
			cashUntil = delta.boosts[Config.Income.BoostKey] or 0
		end
	end)

	task.spawn(function()
		while true do
			local count = 0
			for _, buff in buffs do
				local left = math.ceil(buff.left())
				buff.pill.Visible = left > 0
				if left > 0 then
					count += 1
					buff.time.Text = string.format("(%d:%02d)", left // 60, left % 60)
				end
			end
			if count ~= row.count then
				row.count = count
				if row.changed then
					row.changed()
				end
			end
			task.wait(LOOK.RefreshSeconds)
		end
	end)
	return row
end

return BuffRow
