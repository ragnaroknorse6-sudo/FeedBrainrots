--!strict
-- Bubble Catch (part 1). Cannons in the plaza fire bubbles, each holding a
-- creature. A bubble arcs out of its cannon, then drifts and bobs at
-- catching height until its lifetime ends. Which rarity a bubble holds uses
-- Config.Rarities spawnWeight. Path maths: shared/Math/BubblePath.
return {
	SpawnInterval = 1, -- seconds between shots, cannons take turns
	MaxLive = 20, -- a shot is skipped while this many bubbles are out

	-- Cannons: Workspace parts with this tag (muzzle = part position, aim =
	-- LookVector). With none, placeholder cannons are built in a ring
	-- around the plaza centre, aiming outward.
	CannonTag = "BubbleCannon",
	CannonCount = 4,
	CannonRingRadius = 12,
	CannonRingCenter = Vector3.new(0, 4, 0), -- Y = muzzle height
	CannonAngleOffsetDegrees = 22.5, -- aim between the plots (plot 1 is at 0)
	CannonSize = Vector3.new(2.5, 2.5, 5),
	CannonColor = Color3.fromRGB(70, 74, 88),

	-- Path, read by BubblePath (see that module for what each number does).
	Path = {
		ArcTime = 2.5, -- seconds from the muzzle to drift height
		ArcDistance = 40, -- studs travelled out during the arc
		ArcDistanceJitter = 0.15, -- +/- fraction of ArcDistance per bubble
		ArcHeight = 22, -- studs the arc bulges above a straight line
		ArcHeightJitter = 0.2, -- +/- fraction of ArcHeight per bubble
		SpreadDegrees = 25, -- +/- turn away from the cannon's aim
		DriftHeight = 6, -- world Y the bubble floats at
		DriftTime = 20, -- seconds of drifting before it expires
		DriftSpeedMin = 0.4, -- studs/s, slow wander in a random direction
		DriftSpeedMax = 1.2,
		GlideDecay = 2, -- 1/s: how fast the arc's speed fades into the drift
		BobAmplitude = 0.75, -- studs up and down
		BobPeriod = 3, -- seconds per bob
	},

	-- Look (placeholders until the bubble art step).
	BubbleDiameter = 6,
	BubbleColor = Color3.fromRGB(170, 220, 255),
	BubbleTransparency = 0.55,
	PlaceholderCreatureSize = Vector3.new(2.5, 2.5, 2.5), -- block in rarity colour
}
