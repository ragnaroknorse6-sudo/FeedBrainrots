--!strict
-- The Orders window (Config.Orders), opened from the Trips window. It shows
-- which creatures an order would take; a second tap sends it. The server
-- chooses them again itself.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Orders = require(ReplicatedStorage.Shared.Math.Orders)
local Types = require(ReplicatedStorage.Shared.Types)
local Kit = require(script.Parent.Parent.UI.Kit)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local RowList = require(script.Parent.Parent.UI.RowList)

local ORDERS = Config.Orders
local LOOK = ORDERS.Panel
local WINDOW = Config.Hud.Window

local OrderController = {}

local panel: Panel.Panel
local header: TextLabel
local list: RowList.RowList
local stash: { Types.CreatureRecord } = {}
local filled: Types.OrdersRecord = { period = 0, done = {} }
local shownPeriod = -1
local confirming: string? = nil

local function namesOf(records: { Types.CreatureRecord }): string
	local names: { string } = {}
	for _, record in records do
		table.insert(names, Config.Creatures[record.id].displayName)
	end
	return table.concat(names, ", ")
end

local function refresh()
	if not panel:IsOpen() then
		return
	end
	local period = Orders.period(Workspace:GetServerTimeNow())
	shownPeriod = period
	local rows: { RowList.Row } = {}
	for _, order in Orders.set(period) do
		local done = filled.period == period and filled.done[order.id] == true
		local takes = Orders.takes(order, stash)
		local ready = not done and #takes >= order.count
		local asking = ready and confirming == order.id
		local color = if order.rarity then Config.Rarities[order.rarity].color else nil
		for _, team in Config.Teams.Teams do
			if team.id == order.team then
				color = team.color
			end
		end
		table.insert(rows, {
			name = order.text,
			note = if asking
				then string.format(LOOK.TakesText, namesOf(takes))
				else string.format(LOOK.NoteText, order.reward, #takes, order.count),
			dot = color,
			actions = {
				{
					text = if done
						then LOOK.DoneButton
						elseif asking then LOOK.ConfirmText
						else LOOK.FillText,
					color = if asking then "Red" else "Green",
					enabled = ready,
					onClick = function()
						if confirming == order.id then
							confirming = nil
							Net.send("FillOrder", { id = order.id, period = period })
						else
							confirming = order.id
							refresh()
						end
					end,
				},
			},
		})
	end
	list:Set(rows)
end

local function countDown()
	local period, endsAt = Orders.period(Workspace:GetServerTimeNow())
	local left = math.max(0, math.ceil(endsAt - Workspace:GetServerTimeNow()))
	header.Text = string.format(LOOK.HeaderText, left // 3600, left // 60 % 60, left % 60)
	if period ~= shownPeriod then
		confirming = nil
		refresh()
	end
end

-- Toggle closes the Trips window, which would cover this one.
function OrderController.open()
	panel:Toggle()
end

function OrderController.start()
	panel = Panel.new({ Name = "Orders", Title = LOOK.Title, Size = LOOK.Size })
	header = Kit.label(
		panel.Content,
		UDim2.new(),
		UDim2.new(1, 0, 0, LOOK.HeaderHeight),
		WINDOW.SmallTextSize,
		Config.Hud.Colors.Butter
	)
	header.TextXAlignment = Enum.TextXAlignment.Center
	list = RowList.new(
		panel.Content,
		UDim2.fromOffset(0, LOOK.HeaderHeight),
		UDim2.new(1, 0, 1, -LOOK.HeaderHeight)
	)
	panel.Opened:Connect(function()
		confirming = nil
		refresh()
		countDown()
	end)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		stash = delta.stash or stash
		filled = delta.orders or filled
		if delta.stash or delta.orders then
			confirming = nil
			refresh()
		end
	end)
	task.spawn(function()
		while true do
			task.wait(1)
			if panel:IsOpen() then
				countDown()
			end
		end
	end)
end

return OrderController
