--!strict
-- The mystery capsule a popped bubble drops (step C4). Server: CapsuleService.
-- Client: CapsuleController.
--
-- RULE: nothing here may depend on rarity, except through the aura styles
-- (Config.Pop.AuraStyles).

return {
	ClaimSeconds = 5, -- only the popper (or the last carrier) may pick it up
	DespawnSeconds = 45, -- unclaimed this long and it is gone
	CheckSeconds = 0.1, -- how often the server looks for pickups
	PickupRadius = 5, -- studs from the capsule to the character's root

	FallSpeed = 30, -- studs per second under its parachute
	HoverHeight = 2, -- its centre above the ground once landed
	-- The capsule lands this far from where the bubble popped, if there is
	-- ground there.
	ScatterMin = 8, -- studs
	ScatterMax = 30,
	ScatterTries = 6,
	-- Aura glow on a capsule, as a fraction of the bubble's own light.
	GlowBrightnessScale = 0.25,
	GlowRangeScale = 0.5,
	-- With no ground under the pop, it drifts towards the generator in this
	-- many steps until there is.
	DriftSteps = 20,
	ClearStepStuds = 4, -- moving out from under a generator, per step

	-- Look (client).
	Size = 2.4,
	Color = Color3.fromRGB(245, 245, 255),
	BandColor = Color3.fromRGB(120, 90, 200),
	CanopyColor = Color3.fromRGB(255, 105, 170),
	CanopySize = Vector3.new(5, 1.6, 5),
	CanopyHeight = 4,
	CordThickness = 0.1,
	CordColor = Color3.fromRGB(66, 58, 92),
	SwayDegrees = 8,
	SwaySeconds = 2,
	SpinDegreesPerSecond = 30, -- once landed
	LabelSize = UDim2.fromOffset(150, 30),
	LabelHeight = 3, -- studs above the canopy
	LabelDistance = 120,
	CarryOffset = CFrame.new(0, 0, -1.6), -- from the carrier's root
	CarryScale = 0.6,
}
