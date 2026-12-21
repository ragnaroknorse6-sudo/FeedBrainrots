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
	-- Mystery Parachute Egg, built from parts (no mesh asset imported yet).
	Size = 2.4,
	Color = Color3.fromRGB(40, 200, 230), -- turquoise upper shell
	LowerColor = Color3.fromRGB(255, 200, 40), -- yellow lower shell
	BandColor = Color3.fromRGB(255, 80, 150), -- pink trim
	MetalColor = Color3.fromRGB(110, 120, 160),
	GoldColor = Color3.fromRGB(255, 200, 40),
	TagColor = Color3.fromRGB(90, 190, 255),
	CanopyColors = {
		Color3.fromRGB(40, 200, 230),
		Color3.fromRGB(255, 80, 150),
		Color3.fromRGB(150, 80, 230),
		Color3.fromRGB(255, 205, 40),
	},
	CanopyPanels = 6,
	CanopySize = Vector3.new(5.5, 1.8, 5.5), -- width, rise, depth
	CanopyHeight = 4,
	CanopyThickness = 0.25,
	CordThickness = 0.1,
	CordColor = Color3.fromRGB(235, 225, 200),
	SwayDegrees = 8,
	SwaySeconds = 2,
	SpinDegreesPerSecond = 30, -- once landed
	LabelSize = UDim2.fromOffset(150, 30),
	LabelHeight = 3, -- studs above the canopy
	LabelDistance = 120,
	CarryOffset = CFrame.new(0, 0, -1.6), -- from the carrier's root
	CarryScale = 0.6,
}
