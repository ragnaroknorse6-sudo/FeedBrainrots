--!strict
-- Carrying an item: a mystery capsule now, a stolen creature later (X1).
-- One carried item per player. Server: CarryService.

return {
	-- Character attributes, set while carrying.
	Attribute = "CarryKind",
	AuraAttribute = "CarryAura",

	SpeedFactor = 0.85, -- walking and flying across the ground
	SinkFactor = 1.6, -- downwards under an open parachute

	CheckSeconds = 0.1, -- how often carriers are checked
	SafeProbeStuds = 6, -- ground this far below the root counts as standing
	VoidMargin = 10, -- at or below Config.World.CloudSeaHeight + this is a fall

	-- Delivering on your own collect pad.
	PadMargin = 1, -- studs past the pad's edge that still count
	PadHeight = 8, -- the root may be this far above the pad's top
	RetrySeconds = 3, -- after a refused delivery (base and stash full)
}
