--!strict
-- The Expeditions window (Config.Expeditions): the creatures that are away, then
-- those in the stash with a button for each trip. The server keeps the time.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local OrderController = require(script.Parent.OrderController)
local Button = require(script.Parent.Parent.UI.Components.Button)
local Kit = require(script.Parent.Parent.UI.Kit)
local Menu = require(script.Parent.Parent.UI.Menu)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local RowList = require(script.Parent.Parent.UI.RowList)

local EXPEDITIONS = Config.Expeditions
local LOOK = EXPEDITIONS.Panel

local ExpeditionController = {}

local panel: Panel.Panel
local list: RowList.RowList
local empty: TextLabel
local entry: Menu.Entry
local stash: { Types.CreatureRecord } = {}
local away: { Types.ExpeditionRecord } = {}
local notes: { TextLabel } = {}
local backCount = 0

local function clock(seconds: number): string
	local whole = math.max(0, math.ceil(seconds))
	return string.format("%d:%02d:%02d", whole // 3600, whole // 60 % 60, whole % 60)
end

local function nameOf(record: Types.CreatureRecord): string
	local name = Config.Creatures[record.id].displayName
	return if record.mutation then `{record.mutation} {name}` else name
end

local function colorOf(record: Types.CreatureRecord): Color3
	return Config.Rarities[Config.Creatures[record.id].rarity].color
end

local function awayNote(expedition: Types.ExpeditionRecord): string
	local left = expedition.endsAt - Workspace:GetServerTimeNow()
	return if left > 0 then string.format(LOOK.AwayText, clock(left)) else LOOK.BackText
end

local function countBack(): number
	local now, count = Workspace:GetServerTimeNow(), 0
	for _, expedition in away do
		if now >= expedition.endsAt then
			count += 1
		end
	end
	return count
end

local function refresh()
	backCount = countBack()
	entry:SetBadge(backCount)
	if not panel:IsOpen() then
		return
	end
	local now = Workspace:GetServerTimeNow()
	local rows: { RowList.Row } = {}
	for _, expedition in away do
		table.insert(rows, {
			name = nameOf(expedition.creature),
			note = awayNote(expedition),
			dot = colorOf(expedition.creature),
			actions = {
				{
					text = LOOK.ClaimText,
					color = "Green",
					enabled = now >= expedition.endsAt,
					onClick = function()
						Net.send("Expedition", { action = "Claim", uid = expedition.creature.uid })
					end,
				},
			},
		})
	end
	for _, record in stash do
		local actions: { RowList.Action } = {}
		for _, trip in EXPEDITIONS.Trips do
			table.insert(actions, {
				text = trip.name,
				color = "Blue",
				enabled = #away < EXPEDITIONS.MaxOut,
				onClick = function()
					Net.send("Expedition", { action = "Send", uid = record.uid, trip = trip.id })
				end,
			})
		end
		table.insert(rows, {
			name = nameOf(record),
			note = LOOK.StashText,
			dot = colorOf(record),
			actions = actions,
		})
	end
	notes = list:Set(rows)
	panel.Title.Text = if #away > 0
		then string.format(LOOK.TitleCount, #away, EXPEDITIONS.MaxOut)
		else LOOK.Title
	empty.Visible = #rows == 0
end

-- Counts the open window down, and marks the menu when a creature is back.
local function tick()
	if #away == 0 then
		return
	end
	if countBack() ~= backCount then
		refresh()
	elseif panel:IsOpen() then
		for index, expedition in away do
			local note = notes[index]
			if note then
				note.Text = awayNote(expedition)
			end
		end
	end
end

function ExpeditionController.start()
	panel = Panel.new({ Name = "Expeditions", Title = LOOK.Title, Size = LOOK.Size })
	local strip = Config.Orders.Panel.OpenHeight
	Button.new({
		Text = Config.Orders.Panel.OpenText,
		Color = Config.Orders.Panel.OpenColor,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0, strip / 2 - 2),
		Size = UDim2.fromOffset(Config.Orders.Panel.OpenWidth, strip - 10),
		OnClick = OrderController.open,
		Parent = panel.Content,
	})
	list = RowList.new(panel.Content, UDim2.fromOffset(0, strip), UDim2.new(1, 0, 1, -strip))
	empty = Kit.label(
		panel.Content,
		UDim2.fromScale(0.1, 0.4),
		UDim2.fromScale(0.8, 0.2),
		Config.Hud.Window.TextSize,
		Config.Hud.Colors.Muted
	)
	empty.TextXAlignment = Enum.TextXAlignment.Center
	empty.Text = LOOK.EmptyText
	entry = Menu.button("Expeditions", function()
		panel:Toggle()
	end)
	panel.Opened:Connect(refresh)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		stash = delta.stash or stash
		away = delta.expeditions or away
		if delta.stash or delta.expeditions then
			refresh()
		end
	end)
	task.spawn(function()
		while true do
			task.wait(LOOK.RefreshSeconds)
			tick()
		end
	end)
end

return ExpeditionController
