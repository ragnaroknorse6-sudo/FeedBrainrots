--!strict
-- The login streak rules (step 6.1a). Pure: the caller passes the UTC day.
--
-- The streak goes up on the next day once the reward was claimed. An
-- unclaimed reward waits: the player stays on that day, so nothing in the
-- calendar is skipped. Missing a whole day puts the streak back to 1.

local Types = require(script.Parent.Parent.Types)

type LoginState = Types.LoginState

local SECONDS_PER_DAY = 86400

local Login = {}

function Login.dayOf(unixSeconds: number): number
	return unixSeconds // SECONDS_PER_DAY
end

function Login.canClaim(state: LoginState): boolean
	return state.streak > 0 and state.claimedDay ~= state.lastDay
end

-- The reward day (1..length) a streak is on.
function Login.rewardDay(streak: number, length: number): number
	return (math.max(streak, 1) - 1) % length + 1
end

-- The state on `today`, or nil if nothing changes (same day, or a clock that
-- went back).
function Login.advance(state: LoginState, today: number, minSaveStreak: number): LoginState?
	if today <= state.lastDay then
		return nil
	end
	local next = if state.streak < 1
		then 1
		elseif state.claimedDay == state.lastDay then state.streak + 1
		else state.streak
	local missed = state.streak > 0 and today > state.lastDay + 1
	return {
		lastDay = today,
		streak = if missed then 1 else next,
		claimedDay = state.claimedDay,
		lostStreak = if missed and next >= minSaveStreak then next else 0,
	}
end

-- The state after a Streak Saver, or nil if there is no streak to save. The
-- restored day can be claimed even if today's day 1 already was.
function Login.restore(state: LoginState): LoginState?
	if state.lostStreak < 1 then
		return nil
	end
	return { lastDay = state.lastDay, streak = state.lostStreak, claimedDay = 0, lostStreak = 0 }
end

return Login
