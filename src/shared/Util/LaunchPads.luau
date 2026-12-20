--!strict
-- Finding launch pads: the Models tagged Config.Drop.Launch.PadTag. Used by
-- both sides.

local CollectionService = game:GetService("CollectionService")

local Config = require(script.Parent.Parent.Config)

local LAUNCH = Config.Drop.Launch

local LaunchPads = {}

-- The pad a character's root is standing on or jumping off, if any. `margin`
-- widens the test on every side.
function LaunchPads.under(position: Vector3, margin: number): Model?
	for _, pad in CollectionService:GetTagged(LAUNCH.PadTag) do
		if not pad:IsA("Model") then
			continue
		end
		local box, size = pad:GetBoundingBox()
		local off = position - box.Position
		local above = off.Y - size.Y / 2
		local radius = math.min(size.X, size.Z) / 2 + LAUNCH.PadMargin + margin
		if
			Vector3.new(off.X, 0, off.Z).Magnitude <= radius
			and above >= LAUNCH.MinAbovePad - margin
			and above <= LAUNCH.MaxAbovePad + margin
		then
			return pad
		end
	end
	return nil
end

return LaunchPads
