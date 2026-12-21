--!strict
-- Weapon skin colour maths (step E3). Pure.

local Skins = {}

-- Pulls `original` toward `skin` by `strength` (0 = unchanged, 1 = the skin
-- colour), so a weapon keeps its shading. Strength is clamped to 0..1.
function Skins.tint(original: Color3, skin: Color3, strength: number): Color3
	local t = math.clamp(strength, 0, 1)
	return original:Lerp(skin, t)
end

return Skins
