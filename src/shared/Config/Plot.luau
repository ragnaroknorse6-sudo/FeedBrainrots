--!strict
-- Player plots (steps W4, W5): the plot's size, where creatures roam and
-- the vacant sign. The template's front (gate, sign) is -Z. Positions marked
-- "template studs" are relative to the template's pivot, before Scale.

return {
	TemplateName = "BaseTemplate", -- in ServerStorage

	-- The 60x60 template scaled to 108x108 (Config.World.SocketSize matches).
	Scale = 1.8,
	FloorHeight = 0.8, -- template studs: top of the floor tiles

	-- Creatures wander freely inside this rectangle. It stops short of the gate
	-- items at the front and the launch pad on the +X side
	-- (Config.World.BasePadOffset).
	Roam = {
		Tag = "RoamingCreature",
		SeedAttribute = "RoamSeed",
		OriginAttribute = "RoamOrigin", -- the plot's floor centre
		OffsetAttribute = "RoamOffset", -- ground point to model pivot, at RoamScale
		ScaleAttribute = "RoamScale", -- the size the server built it at
		MinX = -17, -- template studs; the incubator corner is left of this
		MaxX = 14,
		MinZ = -15,
		MaxZ = 25,

		LegSeconds = 6, -- one walk and rest
		WalkFraction = 0.7, -- of a leg spent walking
		Jitter = 6, -- studs a stop may stray from the drifting centre
		DriftSecondsX = 97, -- how long the centre takes to cross and come back
		DriftSecondsZ = 71,

		TurnSpeed = 6, -- radians per second
		HopHeight = 0.6, -- creatures with no walk animation hop instead
		HopsPerSecond = 2.5,
		UpdateRange = 250, -- studs from the camera; further plots stand still
		WalkState = "walk", -- Config.CreatureAnimations state while moving
	},

	SpawnHeight = 3.5, -- HumanoidRootPart above the SpawnPoint
	StreamTimeoutSeconds = 5, -- wait for a plot to stream in before spawning there

	VacantSignText = "Empty Base", -- sign on a plot nobody owns

	DebugDummyName = "Test Player", -- Studio fill commands
}
