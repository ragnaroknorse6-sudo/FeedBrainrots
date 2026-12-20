--!strict
-- Ammo and reload. Pure: the server keeps one per player, and the client keeps
-- its own to predict it. `now` is any clock in seconds.

export type State = {
	ammo: number,
	reloadedAt: number?, -- when the running reload ends
}

local Magazine = {}

function Magazine.new(size: number): State
	return { ammo = size, reloadedAt = nil }
end

-- Finishes a reload that is due.
function Magazine.update(state: State, now: number, size: number)
	if state.reloadedAt and now >= state.reloadedAt then
		state.ammo = size
		state.reloadedAt = nil
	end
end

-- Starts a reload. False if one is running or the magazine is full.
function Magazine.reload(state: State, now: number, size: number, reloadTime: number): boolean
	Magazine.update(state, now, size)
	if state.reloadedAt or state.ammo >= size then
		return false
	end
	state.reloadedAt = now + reloadTime
	return true
end

-- Spends a round, starting the reload after the last one. A reload ending
-- within `slack` counts as done.
function Magazine.take(
	state: State,
	now: number,
	size: number,
	reloadTime: number,
	slack: number
): boolean
	Magazine.update(state, now + slack, size)
	if state.reloadedAt or state.ammo < 1 then
		return false
	end
	state.ammo -= 1
	if state.ammo == 0 then
		state.reloadedAt = now + reloadTime
	end
	return true
end

return Magazine
