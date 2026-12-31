--!strict
-- Which creature's effects a model uses: the first half of its AnimationSet
-- ("Cometclaw_Baby" -> "Cometclaw"), or nil if that creature has none.

local Config = require(script.Parent.Config)

local CreatureFxName = {}

function CreatureFxName.of(instance: Instance): string?
	local set = instance:GetAttribute(Config.CreatureAnimations.SetAttribute)
	local name = if typeof(set) == "string" then string.match(set, "^(.-)_") else nil
	return if name and Config.CreatureFx.Creatures[name] then name else nil
end

return CreatureFxName
