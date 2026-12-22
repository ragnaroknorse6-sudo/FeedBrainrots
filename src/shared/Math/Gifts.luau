--!strict
-- Playtime gift rules (step 6.4), shared by the server and the gift bar. Pure.
-- `claimed` holds one bit per claimed gift; `played` is seconds this session.

local Gifts = {}

type Timed = { minutes: number }

local SECONDS_PER_MINUTE = 60

function Gifts.isClaimed(claimed: number, index: number): boolean
	return bit32.btest(claimed, bit32.lshift(1, index - 1))
end

function Gifts.withClaimed(claimed: number, index: number): number
	return bit32.bor(claimed, bit32.lshift(1, index - 1))
end

-- Seconds until gift `index` unlocks; 0 once it has.
function Gifts.secondsLeft(gifts: { any }, index: number, played: number): number
	return math.max((gifts[index] :: Timed).minutes * SECONDS_PER_MINUTE - played, 0)
end

function Gifts.canClaim(gifts: { any }, claimed: number, index: number, played: number): boolean
	return gifts[index] ~= nil
		and not Gifts.isClaimed(claimed, index)
		and Gifts.secondsLeft(gifts, index, played) <= 0
end

function Gifts.anyReady(gifts: { any }, claimed: number, played: number): boolean
	for index in gifts do
		if Gifts.canClaim(gifts, claimed, index, played) then
			return true
		end
	end
	return false
end

-- The first gift still locked, or nil when all are unlocked.
function Gifts.nextLocked(gifts: { any }, played: number): number?
	for index in gifts do
		if Gifts.secondsLeft(gifts, index, played) > 0 then
			return index
		end
	end
	return nil
end

-- How far play time has come from the gift before `index` to it, 0 to 1.
function Gifts.progress(gifts: { any }, index: number, played: number): number
	local from = if index > 1 then gifts[index - 1].minutes * SECONDS_PER_MINUTE else 0
	local to = gifts[index].minutes * SECONDS_PER_MINUTE
	return math.clamp((played - from) / (to - from), 0, 1)
end

return Gifts
