--!strict
-- Slides each arena's plot sockets along the plot ring so no base overlaps an
-- edge pond, keeping every plot as near its even spot (so the ponds stay as
-- close to the bases as they can be). Radius stays Config.World.PlotRadius, so
-- the ring road does not change. Run in Studio in Edit mode (command bar) after
-- scenery_setup.luau (it builds the ponds) and before paths_setup.luau. Safe to
-- run again: every plot starts from its even spot.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local configCopy = ReplicatedStorage.Shared.Config:Clone()
configCopy.Name = "ConfigForArrange"
configCopy.Parent = ReplicatedStorage.Shared
local Config = require(configCopy)
configCopy:Destroy()
local World = Config.World
local half = World.SocketSize.X / 2
local reachOfPond = World.Ponds.BridgeOverhang + 9 -- planting runs ~R + 18 from a pond's middle
local STEP = math.rad(0.5)
local MAX = math.rad(World.PlotMaxShiftDegrees)

type Pond = { x: number, z: number, radius: number }

local report: { string } = {}
for arena in World.ArenaBearingsDegrees do
	local folder = workspace.World:FindFirstChild(`Arena{arena}`)
	assert(folder, "run studio_setup.luau first")
	local centre = (folder :: any).GeneratorPoints.GeneratorPoint.Position :: Vector3

	local ponds: { Pond } = {}
	for _, pool in (workspace :: any).Scenery.Pools:GetChildren() do
		local ripples = pool:FindFirstChild("Ripples") :: BasePart?
		if ripples == nil or math.abs(ripples.Position.Y - centre.Y) > 6 then
			continue
		end
		local dx, dz = ripples.Position.X - centre.X, ripples.Position.Z - centre.Z
		if math.sqrt(dx * dx + dz * dz) < 900 then
			table.insert(ponds, { x = dx, z = dz, radius = ripples.Size.X })
		end
	end

	local function around(angle: number): (number, number)
		return math.cos(angle) * World.PlotRadius, -math.sin(angle) * World.PlotRadius
	end
	local function fits(angle: number, placed: { number }): boolean
		local px, pz = around(angle)
		local radial = Vector3.new(px, 0, pz).Unit
		local side = Vector3.yAxis:Cross(radial)
		for _, pond in ponds do
			local ox, oz = pond.x - px, pond.z - pz
			local u = ox * radial.X + oz * radial.Z
			local v = ox * side.X + oz * side.Z
			local gapU, gapV = math.max(math.abs(u) - half, 0), math.max(math.abs(v) - half, 0)
			local need = pond.radius + reachOfPond + World.PlotPondClearance
			if math.sqrt(gapU * gapU + gapV * gapV) < need then
				return false
			end
		end
		for _, other in placed do
			local qx, qz = around(other)
			local across = math.sqrt((qx - px) ^ 2 + (qz - pz) ^ 2)
			if across < World.SocketSize.X + World.PlotMinGap then
				return false
			end
		end
		return true
	end

	local sockets = (folder :: any).PlotSockets:GetChildren() :: { BasePart }
	table.sort(sockets, function(a, b)
		return a.Name < b.Name
	end)
	local placed: { number } = {}
	local moved: { string } = {}
	for index, socket in sockets do
		local even = (index - 1) / #sockets * 2 * math.pi
		local chosen: number? = nil
		local shift = 0.0
		while shift <= MAX do
			for _, sign in { 1, -1 } do
				if chosen == nil and fits(even + sign * shift, placed) then
					chosen = even + sign * shift
				end
			end
			if chosen ~= nil then
				break
			end
			shift += STEP
		end
		local angle = chosen
		if angle == nil then
			angle = even
			table.insert(moved, `{socket.Name} NO CLEAR SPOT`)
		elseif angle ~= even then
			table.insert(moved, `{socket.Name} {math.round(math.deg(angle - even) * 10) / 10}deg`)
		end
		table.insert(placed, angle :: number)

		local x, z = around(angle :: number)
		local position = Vector3.new(centre.X + x, socket.Position.Y, centre.Z + z)
		socket.Size = World.SocketSize
		socket.CFrame = CFrame.lookAt(position, Vector3.new(centre.X, position.Y, centre.Z))
	end
	table.insert(report, `Arena{arena}: {#ponds} ponds; shifted {if #moved > 0 then table.concat(moved, ", ") else "none"}`)
end
game:GetService("ChangeHistoryService"):SetWaypoint("Arrange plots around ponds")
return table.concat(report, "\n")
