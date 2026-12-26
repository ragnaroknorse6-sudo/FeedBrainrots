--!strict
-- One photo card: a creature's picture with its name, rarity and income in its
-- rarity's colour (Config.PhotoCard).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local CreaturePicture = require(script.Parent.CreaturePicture)
local Kit = require(script.Parent.Kit)
local Skin = require(script.Parent.Skin)

local LOOK = Config.PhotoCard
local COLORS = Config.Hud.Colors
local PAD = 12

export type Facts = {
	creatureId: string,
	level: number?, -- for its growth stage; 1 if left out
	line: string, -- under the name: rarity, mutation, odds
	income: string,
	owner: string,
}

local PhotoCard = {}

function PhotoCard.new(parent: Instance, facts: Facts): Frame
	local def = Config.Creatures[facts.creatureId]
	local color = Config.Rarities[def.rarity].color
	local card = Kit.frame(
		parent,
		UDim2.fromOffset(LOOK.Size.X, LOOK.Size.Y),
		color:Lerp(COLORS.Card, LOOK.FillBlend),
		LOOK.Corner
	)
	card.Name = "PhotoCard"
	Skin.border(card, color)
	Skin.depth(card)

	local inside = Skin.inside(LOOK.Corner, PAD)
	local stage = Kit.frame(
		card,
		UDim2.new(1, -PAD * 2, 0, LOOK.Picture),
		LOOK.StageColor:Lerp(color, LOOK.StageBlend),
		inside
	)
	stage.Position = UDim2.fromOffset(PAD, PAD)
	Skin.texture(stage, inside, color)
	CreaturePicture.new(stage):Set(facts.creatureId, facts.level)

	local function line(
		y: number,
		height: number,
		text: string,
		textColor: Color3?,
		font: Enum.Font?
	)
		local made = Kit.label(
			card,
			UDim2.fromOffset(PAD, y),
			UDim2.new(1, -PAD * 2, 0, height),
			height,
			textColor,
			font
		)
		made.TextXAlignment = Enum.TextXAlignment.Center
		made.Text = text
	end
	local y = PAD + LOOK.Picture + 6
	line(y, 32, def.displayName, nil, Config.Hud.TitleFont)
	line(y + 33, 20, facts.line, color:Lerp(COLORS.Ink, LOOK.LineBlend))
	line(y + 55, 20, facts.income, LOOK.IncomeColor)
	line(y + 78, 17, facts.owner, COLORS.Muted)
	return card
end

return PhotoCard
