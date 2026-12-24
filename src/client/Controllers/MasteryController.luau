--!strict
-- The rebirth skills window (Config.Mastery), opened from the Rebirth window.
-- It sends the skill to buy; the server checks the tokens.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Mastery = require(ReplicatedStorage.Shared.Math.Mastery)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local Kit = require(script.Parent.Parent.UI.Kit)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local RowList = require(script.Parent.Parent.UI.RowList)

local MASTERY = Config.Mastery
local LOOK = MASTERY.Panel
local WINDOW = Config.Hud.Window
local PERCENT = 100

local MasteryController = {}

local panel: Panel.Panel
local tokensLabel: TextLabel
local list: RowList.RowList
local levels: { [string]: number } = {}

local function rebirths(): number
	local value = Players.LocalPlayer:GetAttribute("Rebirths")
	return if typeof(value) == "number" then value else 0
end

function MasteryController.tokens(): number
	return Mastery.tokens(rebirths(), levels)
end

local function refresh()
	if not panel:IsOpen() then
		return
	end
	tokensLabel.Text = string.format(LOOK.TokensText, MasteryController.tokens())
	local rows: { RowList.Row } = {}
	for _, skill in MASTERY.Skills do
		local level = levels[skill.id] or 0
		local isMax = level >= MASTERY.MaxLevel
		local shown = if isMax then level else level + 1
		local effect = string.format(skill.text, math.round(skill.perLevel * shown * PERCENT))
		table.insert(rows, {
			name = string.format(LOOK.NameText, skill.name, level, MASTERY.MaxLevel),
			note = if isMax then effect else string.format(LOOK.NextText, effect),
			icon = skill.icon,
			actions = {
				{
					text = if isMax then LOOK.MaxText else LOOK.BuyText,
					color = "Green",
					enabled = Mastery.canBuy(rebirths(), levels, skill.id),
					onClick = function()
						Net.send("BuyMastery", { id = skill.id })
					end,
				},
			},
		})
	end
	list:Set(rows)
end

-- Toggle, not Open: it closes the Rebirth window, which would cover this one.
function MasteryController.open()
	panel:Toggle()
end

function MasteryController.start()
	panel = Panel.new({ Name = "Mastery", Title = LOOK.Title, Size = LOOK.Size })
	tokensLabel = Kit.label(
		panel.Content,
		UDim2.new(),
		UDim2.new(1, 0, 0, LOOK.HeaderHeight),
		WINDOW.TextSize,
		Config.Hud.Colors.Butter,
		Config.Hud.TitleFont
	)
	tokensLabel.TextXAlignment = Enum.TextXAlignment.Center
	local hint = Kit.label(
		panel.Content,
		UDim2.fromOffset(0, LOOK.HeaderHeight),
		UDim2.new(1, 0, 0, LOOK.HintHeight),
		WINDOW.SmallTextSize,
		Config.Hud.Colors.Muted
	)
	hint.TextXAlignment = Enum.TextXAlignment.Center
	hint.Text = string.format(LOOK.HintText, MASTERY.TokensPerRebirth)
	local top = LOOK.HeaderHeight + LOOK.HintHeight + WINDOW.RowGap
	list = RowList.new(panel.Content, UDim2.fromOffset(0, top), UDim2.new(1, 0, 1, -top))
	panel.Opened:Connect(refresh)
	Players.LocalPlayer:GetAttributeChangedSignal("Rebirths"):Connect(refresh)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.mastery then
			levels = delta.mastery
			refresh()
		end
	end)
end

return MasteryController
