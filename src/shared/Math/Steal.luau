--!strict
-- Raid rules (step X1). Pure: every fact is passed in, so the rules are
-- unit-tested without a server.

export type Facts = {
	thiefIsOwner: boolean,
	thiefCarrying: boolean,
	now: number, -- seconds, any steady clock
	thiefReadyAt: number, -- the thief's next raid
	victimReadyAt: number, -- the plot's next raid
	protectedUntil: number, -- server time; 0 = never
	serverNow: number,
	locked: boolean,
	isSecret: boolean,
	creatureAge: number, -- seconds since the owner got it
	secretProtectSeconds: number,
	creatureTaken: boolean, -- already being carried
	isLastSafe: boolean, -- the owner's only creature, and a cheap one
}

local Steal = {}

-- nil if the raid may go ahead, else a short reason for the thief.
function Steal.refusal(facts: Facts): string?
	if facts.thiefIsOwner then
		return "That's your own creature."
	elseif facts.thiefCarrying then
		return "You're already carrying something."
	elseif facts.creatureTaken then
		return "Someone is already stealing it."
	elseif facts.locked then
		return "That base is locked."
	elseif facts.serverNow < facts.protectedUntil then
		return "That player is new and protected."
	elseif facts.isSecret and facts.creatureAge < facts.secretProtectSeconds then
		return "A new Secret creature can't be stolen yet."
	elseif facts.isLastSafe then
		return "It's their only creature. Leave them that one!"
	elseif facts.now < facts.thiefReadyAt then
		return "You need a moment before the next raid."
	elseif facts.now < facts.victimReadyAt then
		return "That base was just raided."
	end
	return nil
end

-- Is `position` within `range` + `margin` studs of `target`?
function Steal.inRange(position: Vector3, target: Vector3, range: number, margin: number): boolean
	return (position - target).Magnitude <= range + margin
end

-- Did a hold last long enough (with a little slack for lag)?
function Steal.heldLongEnough(held: number, required: number, slack: number): boolean
	return held >= required - slack
end

-- Whole seconds a thief gets to carry a creature `distance` studs home.
function Steal.carrySeconds(distance: number, perStud: number, min: number, max: number): number
	return math.floor(math.clamp(distance * perStud, min, max))
end

return Steal
