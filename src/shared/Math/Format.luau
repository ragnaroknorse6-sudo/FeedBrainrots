--!strict
-- Short numbers for the HUD: 1.2K, 3.4M, 5.6B. Rounds down, so it never shows
-- more than there is.

local SUFFIXES = { "K", "M", "B", "T", "Qa", "Qi" }

local Format = {}

function Format.abbreviate(value: number): string
	local n = math.max(value, 0)
	if n < 1000 then
		return tostring(math.floor(n))
	end
	local tier = 0
	while n >= 1000 and tier < #SUFFIXES do
		n /= 1000
		tier += 1
	end
	local tenths = math.floor(n * 10 + 1e-6) / 10
	local text = if tenths % 1 == 0
		then string.format("%d", tenths)
		else string.format("%.1f", tenths)
	return text .. SUFFIXES[tier]
end

return Format
