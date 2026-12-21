--!strict
-- A weapon's tank, in shots. The first shot from full starts a window: a tank
-- not emptied by its end is filled again. An emptied tank takes `recharge`
-- seconds to fill, and holds nothing until then. Pure: the server keeps one
-- per player, and the client keeps its own copy to predict the next shot.

export type State = {
	charge: number, -- shots left
	refillAt: number, -- time the tank is full again; 0 while it is full
}

export type Tank = {
	MaxCharge: number,
	ReloadWindow: number,
	RechargeTime: number,
}

local Charge = {}

function Charge.new(tank: Tank): State
	return { charge = tank.MaxCharge, refillAt = 0 }
end

function Charge.update(state: State, now: number, tank: Tank)
	if state.refillAt > 0 and now >= state.refillAt then
		state.charge = tank.MaxCharge
		state.refillAt = 0
	end
end

-- Spends one shot. One up to `slack` seconds before a refill is taken too.
function Charge.take(state: State, now: number, tank: Tank, slack: number): boolean
	Charge.update(state, now, tank)
	if state.charge < 1 then
		Charge.update(state, now + slack, tank)
		if state.charge < 1 then
			return false
		end
	end
	if state.refillAt == 0 then
		state.refillAt = now + tank.ReloadWindow
	end
	state.charge -= 1
	if state.charge < 1 then
		state.refillAt = now + tank.RechargeTime
	end
	return true
end

return Charge
