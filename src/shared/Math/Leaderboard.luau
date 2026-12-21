--!strict
-- Leaderboard ranking (step 6.6e). Pure: scores in, ordered rows out.

local Leaderboard = {}

export type Entry = { userId: number, score: number }

-- A whole, positive score no larger than maxScore, or nil when the value is
-- not worth ranking (nan, infinite, zero or negative).
function Leaderboard.toScore(value: number, maxScore: number): number?
	if value ~= value or value == math.huge or value == -math.huge then
		return nil
	end
	local whole = math.floor(math.min(value, maxScore))
	if whole <= 0 then
		return nil
	end
	return whole
end

-- Best score per user, highest first, ties to the lower user id, cut to count.
function Leaderboard.rank(entries: { Entry }, count: number): { Entry }
	local best: { [number]: Entry } = {}
	for _, entry in entries do
		local held = best[entry.userId]
		if held == nil or entry.score > held.score then
			best[entry.userId] = entry
		end
	end
	local list: { Entry } = {}
	for _, entry in best do
		table.insert(list, entry)
	end
	table.sort(list, function(a: Entry, b: Entry): boolean
		if a.score ~= b.score then
			return a.score > b.score
		end
		return a.userId < b.userId
	end)
	while #list > count do
		table.remove(list)
	end
	return list
end

return Leaderboard
