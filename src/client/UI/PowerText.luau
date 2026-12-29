--!strict
-- What a battle power does, in a few words.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local Types = require(ReplicatedStorage.Shared.Types)

local EFFECTS = Config.Duel.Effects

local PowerText = {}

local function percent(share: number): string
	return `{math.round(share * 100)}%`
end

function PowerText.effect(power: Types.PowerDef): string
	if Duel.isEmpty(power) then
		return "Coming soon"
	end
	local words = {}
	if power.effect == "Burn" then
		table.insert(words, `Burns {percent(EFFECTS.Burn.PerSecond * EFFECTS.Burn.Seconds)} HP`)
	elseif power.effect == "Stun" then
		table.insert(words, `Stuns {power.seconds or EFFECTS.Stun.Seconds}s`)
	elseif power.effect == "Shield" then
		table.insert(words, `Shield {percent(power.share or EFFECTS.Shield.Share)} HP`)
	elseif power.effect == "Heal" then
		table.insert(words, `Heals {percent(power.share or EFFECTS.Heal.Share)} HP`)
	end
	if power.cleanse then
		table.insert(words, "Ends burn")
	end
	if power.once then
		table.insert(words, "Once a match")
	end
	return table.concat(words, ". ")
end

return PowerText
