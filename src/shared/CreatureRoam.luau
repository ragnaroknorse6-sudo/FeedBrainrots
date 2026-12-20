--!strict
-- RoamPath with the numbers from Config.Plot.Roam. The server uses it to put a
-- creature down; clients use it to walk it.

local Config = require(script.Parent.Config)
local RoamPath = require(script.Parent.Math.RoamPath)

local PLOT = Config.Plot
local ROAM = PLOT.Roam

local CreatureRoam = {}

CreatureRoam.params = table.freeze({
	minX = ROAM.MinX * PLOT.Scale,
	maxX = ROAM.MaxX * PLOT.Scale,
	minZ = ROAM.MinZ * PLOT.Scale,
	maxZ = ROAM.MaxZ * PLOT.Scale,
	legSeconds = ROAM.LegSeconds,
	walkFraction = ROAM.WalkFraction,
	jitter = ROAM.Jitter,
	driftSecondsX = ROAM.DriftSecondsX,
	driftSecondsZ = ROAM.DriftSecondsZ,
}) :: RoamPath.Params

-- The yaw that turns a model (front -Z) along (dx, dz).
function CreatureRoam.yaw(dx: number, dz: number): number
	return math.atan2(-dx, -dz)
end

return CreatureRoam
