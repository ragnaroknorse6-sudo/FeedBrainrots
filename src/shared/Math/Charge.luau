--!strict
-- A weapon's tank, in shots. While it is not full, one shot comes back every
-- `RefillTime` seconds, counted from the first shot spent; firing again does
-- not restart the wait. Pure: the server keeps one per player, and the client
-- keeps its own copy to predict the next shot.

export type State = {
	charge: number, -- shots left
	refillAt: number, -- time the next shot comes back; 0 while full
}

export type Tank = {
	MaxCharge: number,
	RefillTime: number,
}

local Charge = {}

function Charge.new(tank: Tank): State
	return { charge = tank.MaxCharge, refillAt = 0 }
end

function Charge.update(state: State, now: number, tank: Tank)
	while state.refillAt > 0 and now >= state.refillAt do
		state.charge += 1
		if state.charge >= tank.MaxCharge then
			state.charge = tank.MaxCharge
			state.refillAt = 0
		else
			state.refillAt += tank.RefillTime
		end
	end
end

-- Spends one shot. One up to `slack` seconds before it is back is taken too.
function Charge.take(state: State, now: number, tank: Tank, slack: number): boolean
	Charge.update(state, now, tank)
	if state.charge < 1 then
		Charge.update(state, now + slack, tank)
		if state.charge < 1 then
			return false
		end
	end
	state.charge -= 1
	if state.refillAt == 0 then
		state.refillAt = now + tank.RefillTime
	end
	return true
end

return Charge
