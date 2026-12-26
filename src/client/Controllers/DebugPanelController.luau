--!strict
-- Tiny Studio debug panel (minimal 7.4a). Built only after the server sends
-- AdminAccess with debug = true, which DebugService does only in Studio.
-- The buttons just send DebugCommand intents; the server checks and acts.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DuelTest = require(script.Parent.Parent.UI.DuelTest)

type RarityId = Types.RarityId

local PANEL_WIDTH = 170
local ROW_HEIGHT = 24
local PADDING = 4
local TOP = 8
local LEFT_OF_MAP = -540 -- px from the right edge, clear of the money
local BOTTOM_MARGIN = 8

local DebugPanelController = {}

local built = false
local statusLabel: TextLabel? = nil

local function shortNumber(n: number): string
	if n >= 1e9 then
		return `{n // 1e9}B`
	elseif n >= 1e6 then
		return `{n // 1e6}M`
	elseif n >= 1e3 then
		return `{n // 1e3}K`
	end
	return tostring(n)
end

local function setStatus(text: string)
	if statusLabel then
		statusLabel.Text = text
	end
end

local function makeButton(
	parent: Instance,
	order: number,
	text: string,
	color: Color3,
	onClick: () -> ()
)
	local button = Instance.new("TextButton")
	button.LayoutOrder = order
	button.Size = UDim2.new(1, 0, 0, ROW_HEIGHT)
	button.BackgroundColor3 = color
	button.TextColor3 = Color3.new(0, 0, 0)
	button.Font = Enum.Font.GothamBold
	button.TextSize = 14
	button.Text = text
	button.Activated:Connect(onClick)
	button.Parent = parent
end

local function makeLabel(parent: Instance, order: number, text: string): TextLabel
	local label = Instance.new("TextLabel")
	label.LayoutOrder = order
	label.Size = UDim2.new(1, 0, 0, ROW_HEIGHT)
	label.BackgroundTransparency = 1
	label.TextColor3 = Color3.new(1, 1, 1)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 14
	label.Text = text
	label.Parent = parent
	return label
end

local function build()
	if built then
		return
	end
	built = true

	local gui = Instance.new("ScreenGui")
	gui.Name = "DebugPanel"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = 100

	-- Scrolls on short screens.
	local frame = Instance.new("ScrollingFrame")
	frame.AnchorPoint = Vector2.new(1, 0)
	frame.Position = UDim2.new(1, LEFT_OF_MAP, 0, TOP + ROW_HEIGHT + PADDING)
	frame.Size = UDim2.new(0, PANEL_WIDTH, 1, -(TOP + ROW_HEIGHT + PADDING + BOTTOM_MARGIN))
	frame.CanvasSize = UDim2.new()
	frame.AutomaticCanvasSize = Enum.AutomaticSize.Y
	frame.ScrollingDirection = Enum.ScrollingDirection.Y
	frame.Visible = false -- the DEBUG button opens it
	frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	frame.BackgroundTransparency = 0.2
	frame.Parent = gui

	local toggle = Instance.new("TextButton")
	toggle.Name = "Toggle"
	toggle.AnchorPoint = Vector2.new(1, 0)
	toggle.Position = UDim2.new(1, LEFT_OF_MAP, 0, TOP)
	toggle.Size = UDim2.fromOffset(PANEL_WIDTH / 2, ROW_HEIGHT)
	toggle.BackgroundColor3 = frame.BackgroundColor3
	toggle.TextColor3 = Color3.new(1, 1, 1)
	toggle.Font = Enum.Font.GothamBold
	toggle.TextSize = 14
	toggle.Text = "DEBUG"
	toggle.Activated:Connect(function()
		frame.Visible = not frame.Visible
	end)
	toggle.Parent = gui

	local padding = Instance.new("UIPadding")
	padding.PaddingTop = UDim.new(0, PADDING)
	padding.PaddingBottom = UDim.new(0, PADDING)
	padding.PaddingLeft = UDim.new(0, PADDING)
	padding.PaddingRight = UDim.new(0, PADDING)
	padding.Parent = frame

	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, PADDING)
	layout.Parent = frame

	local order = 0
	local function nextOrder(): number
		order += 1
		return order
	end

	makeLabel(frame, nextOrder(), "DEBUG (Studio)")

	for _, amount in Config.Gameplay.DebugCashButtons do
		makeButton(
			frame,
			nextOrder(),
			`+{shortNumber(amount)} cash`,
			Color3.fromRGB(120, 220, 120),
			function()
				Net.send("DebugCommand", { cmd = "GiveCash", args = { amount } })
				setStatus(`Sent +{shortNumber(amount)} cash`)
			end
		)
	end

	makeLabel(frame, nextOrder(), "Base")

	makeButton(frame, nextOrder(), "Buy +2 slots", Color3.fromRGB(120, 200, 255), function()
		Net.send("DebugCommand", { cmd = "UpgradeSlots", args = {} })
		setStatus("Sent slot upgrade")
	end)

	local creatureIds: { string } = {}
	for id in Config.Creatures do
		table.insert(creatureIds, id)
	end
	makeButton(frame, nextOrder(), "Give random creature", Color3.fromRGB(255, 170, 220), function()
		local id = creatureIds[math.random(#creatureIds)]
		Net.send("DebugCommand", { cmd = "GiveCreature", args = { id } })
		setStatus(`Sent {id}`)
	end)

	local foodColor = Color3.fromRGB(255, 225, 160)
	makeButton(frame, nextOrder(), "Give 20 Bread Crumbs", foodColor, function()
		Net.send("DebugCommand", { cmd = "GiveFood", args = { "BreadCrumb" } })
		setStatus("Sent bread crumbs")
	end)
	makeButton(frame, nextOrder(), "Give 20 Tacos", foodColor, function()
		Net.send("DebugCommand", { cmd = "GiveFood", args = { "Taco" } })
		setStatus("Sent tacos")
	end)
	makeButton(frame, nextOrder(), "Give 20 Golden Burgers", foodColor, function()
		Net.send("DebugCommand", { cmd = "GiveFood", args = { "GoldenBurger" } })
		setStatus("Sent burgers")
	end)
	makeButton(frame, nextOrder(), "Give 20 Ice Creams", foodColor, function()
		Net.send("DebugCommand", { cmd = "GiveFood", args = { "IceCream" } })
		setStatus("Sent ice creams")
	end)
	makeButton(frame, nextOrder(), "Give 20 Hot Sauces", foodColor, function()
		Net.send("DebugCommand", { cmd = "GiveFood", args = { "HotSauce" } })
		setStatus("Sent hot sauces")
	end)

	-- Each press picks the next mutation; feed a creature to a new level to see it.
	local mutationIds: { string } = {}
	for id in Config.Mutations do
		table.insert(mutationIds, id)
	end
	table.sort(mutationIds)
	local mutationIndex = 0
	makeButton(frame, nextOrder(), "Force next mutation", Color3.fromRGB(230, 170, 255), function()
		mutationIndex = mutationIndex % #mutationIds + 1
		local id = mutationIds[mutationIndex]
		Net.send("DebugCommand", { cmd = "ForceMutation", args = { id } })
		setStatus(`Next level-up: {id}`)
	end)

	makeLabel(frame, nextOrder(), "Daily")

	local dailyColor = Color3.fromRGB(190, 235, 160)
	makeButton(frame, nextOrder(), "Next login day", dailyColor, function()
		Net.send("DebugCommand", { cmd = "SkipDays", args = { 1 } })
		setStatus("Sent next day")
	end)
	makeButton(frame, nextOrder(), "Miss a login day", dailyColor, function()
		Net.send("DebugCommand", { cmd = "SkipDays", args = { 2 } })
		setStatus("Sent missed day")
	end)
	makeButton(
		frame,
		nextOrder(),
		`Away for {Config.Offline.DebugAwayHours} h`,
		dailyColor,
		function()
			Net.send("DebugCommand", { cmd = "SkipAway", args = {} })
			setStatus("Sent time away")
		end
	)

	makeButton(frame, nextOrder(), "Earn a free spin", dailyColor, function()
		Net.send("DebugCommand", { cmd = "EarnSpin", args = {} })
		setStatus("Sent spin")
	end)
	makeButton(frame, nextOrder(), "Skip to next gift", dailyColor, function()
		Net.send("DebugCommand", { cmd = "NextGift", args = {} })
		setStatus("Sent gift skip")
	end)
	makeButton(frame, nextOrder(), "Finish rebirth chapter", dailyColor, function()
		Net.send("DebugCommand", { cmd = "FinishChapter", args = {} })
		setStatus("Sent chapter finish")
	end)
	makeButton(frame, nextOrder(), "Start God Mode", dailyColor, function()
		Net.send("DebugCommand", { cmd = "FillHype", args = {} })
		setStatus("Sent God Mode")
	end)
	makeButton(frame, nextOrder(), "Finish all quests", dailyColor, function()
		Net.send("DebugCommand", { cmd = "FinishQuests", args = {} })
		setStatus("Sent quest finish")
	end)
	makeButton(frame, nextOrder(), "New daily quests", dailyColor, function()
		Net.send("DebugCommand", { cmd = "SkipQuests", args = { 1 } })
		setStatus("Sent quest day")
	end)
	makeButton(frame, nextOrder(), "New weekly quests", dailyColor, function()
		Net.send("DebugCommand", { cmd = "SkipQuests", args = { 7 } })
		setStatus("Sent quest week")
	end)
	makeButton(frame, nextOrder(), "Find all creatures", dailyColor, function()
		Net.send("DebugCommand", { cmd = "FindAll", args = {} })
		setStatus("Sent index")
	end)

	makeButton(frame, nextOrder(), "Level all creatures up", dailyColor, function()
		Net.send("DebugCommand", { cmd = "LevelAll", args = {} })
		setStatus("Sent level up")
	end)

	makeLabel(frame, nextOrder(), "Money")
	local function list(rows: { [string]: any }, cmd: string, prefix: string)
		local ids: { string } = {}
		for id in rows do
			table.insert(ids, id)
		end
		table.sort(ids)
		for _, id in ids do
			makeButton(
				frame,
				nextOrder(),
				`{prefix} {id}`,
				Color3.fromRGB(140, 230, 190),
				function()
					Net.send("DebugCommand", { cmd = cmd, args = { id } })
					setStatus(`Sent {id}`)
				end
			)
		end
	end
	list(Config.Passes.Passes, "GivePass", "Pass:")
	list(Config.Monetization.Consumables, "UseBoost", "Use:")
	list(Config.Offers.Moments, "ShowOffer", "Offer:")

	makeLabel(frame, nextOrder(), "Plots")

	local plotColor = Color3.fromRGB(255, 205, 120)
	makeButton(frame, nextOrder(), "Fill my arena", plotColor, function()
		Net.send("DebugCommand", { cmd = "FillPlots", args = { "ridge" } })
		setStatus("Sent arena fill")
	end)

	makeButton(frame, nextOrder(), "Fill all plots", plotColor, function()
		Net.send("DebugCommand", { cmd = "FillPlots", args = { "all" } })
		setStatus("Sent server fill")
	end)

	makeButton(frame, nextOrder(), "Clear dummy plots", plotColor, function()
		Net.send("DebugCommand", { cmd = "ClearPlots", args = {} })
		setStatus("Sent clear")
	end)

	makeLabel(frame, nextOrder(), "Bubbles")

	makeButton(frame, nextOrder(), "Wave now", Color3.fromRGB(170, 225, 255), function()
		Net.send("DebugCommand", { cmd = "BubbleWaveNow", args = {} })
		setStatus("Sent wave now")
	end)

	makeButton(frame, nextOrder(), "Toggle Bubble Storm", Color3.fromRGB(150, 160, 255), function()
		Net.send("DebugCommand", { cmd = "BubbleStorm", args = {} })
		setStatus("Sent storm toggle")
	end)

	-- Server events (3.4e): each press starts the next event in the list.
	local eventIds = {}
	for id in Config.Events.Events do
		table.insert(eventIds, id)
	end
	table.sort(eventIds)
	local eventIndex = 0
	makeButton(frame, nextOrder(), "Start next event", Color3.fromRGB(255, 230, 140), function()
		eventIndex = eventIndex % #eventIds + 1
		local id = eventIds[eventIndex]
		Net.send("DebugCommand", { cmd = "ForceEvent", args = { id } })
		setStatus(`Sent event {id}`)
	end)
	makeButton(frame, nextOrder(), "End event", Color3.fromRGB(230, 200, 140), function()
		Net.send("DebugCommand", { cmd = "EndEvent", args = {} })
		setStatus("Sent end event")
	end)

	makeButton(frame, nextOrder(), "Feed boss 25%", Color3.fromRGB(255, 170, 110), function()
		Net.send("DebugCommand", { cmd = "FeedBoss", args = {} })
		setStatus("Sent feed boss")
	end)

	for _, row in
		{
			{ "Duel: dummy fights", "fight" },
			{ "Duel: dummy idle", "idle" },
			{ "Duel: idle, short", "short" },
		}
	do
		makeButton(frame, nextOrder(), row[1], Color3.fromRGB(190, 170, 255), function()
			Net.send("DebugCommand", { cmd = "StartDuel", args = { row[2] } })
			setStatus("Sent duel start")
		end)
	end
	makeButton(frame, nextOrder(), "Stop duel", Color3.fromRGB(190, 170, 255), function()
		Net.send("DebugCommand", { cmd = "StopDuel", args = {} })
		setStatus("Sent duel stop")
	end)
	DuelTest.build(gui)

	local popColor = Color3.fromRGB(255, 190, 230)
	makeButton(frame, nextOrder(), "Pop nearest bubble", popColor, function()
		Net.send("DebugCommand", { cmd = "PopNearest", args = {} })
		setStatus("Sent pop (see Output)")
	end)

	makeButton(frame, nextOrder(), "Give Sky Bow", popColor, function()
		Net.send("DebugCommand", { cmd = "GiveWeapon", args = { "SkyBow" } })
		setStatus("Sent Sky Bow")
	end)

	makeLabel(frame, nextOrder(), "Force next rarity")

	local rarityIds: { RarityId } = {}
	for id in Config.Rarities do
		table.insert(rarityIds, id)
	end
	table.sort(rarityIds, function(a, b)
		return Config.Rarities[a].order < Config.Rarities[b].order
	end)
	for _, id in rarityIds do
		local def = Config.Rarities[id]
		makeButton(frame, nextOrder(), def.displayName, def.color, function()
			Net.send("DebugCommand", { cmd = "ForceRarity", args = { id } })
			setStatus(`Next: {def.displayName}`)
		end)
	end

	statusLabel = makeLabel(frame, nextOrder(), "")

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function DebugPanelController.init()
	Net.listen("AdminAccess", function(payload: any)
		if typeof(payload) == "table" and payload.debug == true then
			build()
		end
	end)
end

function DebugPanelController.start() end

return DebugPanelController
