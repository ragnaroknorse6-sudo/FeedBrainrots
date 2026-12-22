--!strict
-- Rules for redeeming a code (step 4.7b).

local Types = require(script.Parent.Parent.Types)

export type Code = { reward: Types.Reward, expiresAt: number? }
export type Status = "Ok" | "Unknown" | "Expired" | "Used"

local Codes = {}

-- How a typed code is compared: no spaces, capitals.
function Codes.normalize(text: string): string
	return string.upper((string.gsub(text, "%s+", "")))
end

-- `id` is a normalized code.
function Codes.check(
	list: { [string]: Code },
	redeemed: { [string]: boolean },
	id: string,
	now: number
): Status
	local code = list[id]
	if code == nil then
		return "Unknown"
	end
	if redeemed[id] then
		return "Used"
	end
	if code.expiresAt and now >= code.expiresAt then
		return "Expired"
	end
	return "Ok"
end

return Codes
