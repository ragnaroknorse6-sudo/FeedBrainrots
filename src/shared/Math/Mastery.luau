--!strict
-- The rebirth skill rules (Config.Mastery). Pure. Tokens aren't saved: they are
-- what the rebirths gave less the levels bought.

local Config = require(script.Parent.Parent.Config)

local MASTERY = Config.Mastery

local Mastery = {}

local perLevel: { [string]: number } = {}
for _, skill in MASTERY.Skills do
	perLevel[skill.id] = skill.perLevel
end

function Mastery.tokens(rebirths: number, levels: { [string]: number }): number
	local spent = 0
	for _, level in levels do
		spent += level
	end
	return math.max(rebirths * MASTERY.TokensPerRebirth - spent, 0)
end

function Mastery.canBuy(rebirths: number, levels: { [string]: number }, id: string): boolean
	return perLevel[id] ~= nil
		and (levels[id] or 0) < MASTERY.MaxLevel
		and Mastery.tokens(rebirths, levels) > 0
end

-- The skill's bonus as a share: 0.1 = 10%. 0 for a skill not bought.
function Mastery.bonus(levels: { [string]: number }, id: string): number
	return (perLevel[id] or 0) * (levels[id] or 0)
end

return Mastery
