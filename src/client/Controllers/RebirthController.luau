--!strict
-- The rebirth panel (step 2.13b): what you lose, what you gain, the price, and
-- a button that needs a second tap. It only sends the intent; the server
-- checks the cash and does the rebirth.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Rebirth = require(ReplicatedStorage.Shared.Math.Rebirth)
local Types = require(ReplicatedStorage.Shared.Types)

local LOOK = Config.RebirthFx.Panel
local ROWS = LOOK.Rows
local THEME = Config.UiTheme

local RebirthController = {}

local panel: Panel.Panel
local confirm: Button.Button
local header: TextLabel
local loseList: TextLabel
local gainList: TextLabel
local creatureCount = 0
local sureUntil = 0

local function attribute(name: string): number
	local value = Players.LocalPlayer:GetAttribute(name)
	return if typeof(value) == "number" then value else 0
end

local function multAt(rebirths: number): number
	local row = Config.Rebirths[rebirths]
	return if row then row.incomeMult else 1
end

local function loseLines(): string
	local tier = attribute(Config.Speed.TierAttribute)
	local kept = Rebirth.keptTier(tier, Config.Speed.Ladder.RebirthKeep, 0)
	local lines = {
		`All your cash (${Format.abbreviate(attribute("Cash"))})`,
		`Every creature on your base ({creatureCount}) and in the stash`,
		"Slot, base lock and carry speed upgrades",
	}
	if kept < tier then
		-- Tiers bought with Robux are never lost, so this is the worst case.
		table.insert(lines, `Speed tier {tier} drops to {kept} (bought tiers stay)`)
	end
	return table.concat(lines, "\n")
end

local function gainLines(row: Types.RebirthDef, rebirths: number): string
	local lines = { `{row.incomeMult}x income for good (now {multAt(rebirths)}x)` }
	if row.slots > 0 then
		table.insert(lines, `+{row.slots} starting slots`)
	end
	if row.baseSkin then
		table.insert(lines, `{row.baseSkin} base skin`)
	end
	local creature = if row.creatureId then Config.Creatures[row.creatureId] else nil
	if creature then
		table.insert(lines, `Exclusive creature: {creature.displayName}`)
	end
	if row.title then
		table.insert(lines, `Title: {row.title}`)
	end
	return table.concat(lines, "\n")
end

local function refresh()
	if not panel:IsOpen() then
		return
	end
	local rebirths = attribute("Rebirths")
	local row = Config.Rebirths[rebirths + 1]
	if row == nil then
		header.Text = LOOK.MaxText
		loseList.Text, gainList.Text = "", ""
		confirm.Instance.Visible = false
		return
	end
	local cash = attribute("Cash")
	header.Text =
		`Rebirth {rebirths + 1}: ${Format.abbreviate(cash)} / ${Format.abbreviate(row.cash)}`
	loseList.Text = loseLines()
	gainList.Text = gainLines(row, rebirths)
	confirm:SetEnabled(cash >= row.cash)
	confirm:SetText(if os.clock() < sureUntil then LOOK.SureText else LOOK.ConfirmText)
end

local function onConfirm()
	if os.clock() < sureUntil then
		sureUntil = 0
		Net.send("Rebirth", { from = attribute("Rebirths") })
		panel:Close()
		return
	end
	sureUntil = os.clock() + LOOK.SureSeconds
	refresh()
	task.delay(LOOK.SureSeconds, refresh)
end

local function text(parent: Instance, position: UDim2, size: UDim2, color: Color3): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = THEME.Fonts.Title
	made.TextColor3 = color
	made.TextScaled = true
	made.Parent = parent
	-- Shrinks on small screens, never grows past the set size.
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = LOOK.LineTextSize
	limit.Parent = made
	return made
end

local function column(x: number, title: string, color: Color3): TextLabel
	local heading = text(
		panel.Content,
		UDim2.fromScale(x, ROWS.HeadingY),
		UDim2.fromScale(ROWS.ColumnWidth, ROWS.HeadingHeight),
		color
	)
	heading.Text = title
	local list = text(
		panel.Content,
		UDim2.fromScale(x, ROWS.ListY),
		UDim2.fromScale(ROWS.ColumnWidth, ROWS.ListHeight),
		THEME.Colors.TextDark
	)
	list.TextWrapped = true
	list.TextYAlignment = Enum.TextYAlignment.Top
	return list
end

local function build()
	panel = Panel.new({ Name = "Rebirth", Title = LOOK.Title, Size = LOOK.Size })
	header = text(
		panel.Content,
		UDim2.new(),
		UDim2.fromScale(1, ROWS.HeaderHeight),
		THEME.Colors.TextDark
	)
	loseList = column(0, LOOK.LoseTitle, LOOK.LoseColor)
	gainList = column(1 - ROWS.ColumnWidth, LOOK.GainTitle, LOOK.GainColor)

	local keep = text(
		panel.Content,
		UDim2.fromScale(0, ROWS.KeepY),
		UDim2.fromScale(1, ROWS.KeepHeight),
		THEME.Colors.TextDark
	)
	keep.TextWrapped = true
	keep.Text = LOOK.KeepText

	confirm = Button.new({
		Text = LOOK.ConfirmText,
		Color = LOOK.ButtonColor,
		Size = UDim2.new(0, LOOK.ConfirmSize.X, ROWS.ConfirmHeight, 0),
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.fromScale(0.5, 1),
		OnClick = onConfirm,
		Parent = panel.Content,
	})
	local confirmLimit = Instance.new("UISizeConstraint")
	confirmLimit.MaxSize = LOOK.ConfirmSize
	confirmLimit.Parent = confirm.Instance

	local hud = Instance.new("ScreenGui")
	hud.Name = "RebirthHud"
	hud.ResetOnSpawn = false
	hud.DisplayOrder = LOOK.HudOrder
	Button.new({
		Text = LOOK.ButtonText,
		Color = LOOK.ButtonColor,
		Size = LOOK.ButtonSize,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = LOOK.ButtonPosition,
		OnClick = function()
			panel:Toggle()
		end,
		Parent = hud,
	})
	hud.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function RebirthController.start()
	build()
	panel.Opened:Connect(function()
		sureUntil = 0
		refresh()
	end)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.creatures then
			creatureCount = #delta.creatures
			refresh()
		end
	end)
	local player = Players.LocalPlayer
	for _, name in { "Cash", "Rebirths", Config.Speed.TierAttribute } do
		player:GetAttributeChangedSignal(name):Connect(refresh)
	end
end

return RebirthController
