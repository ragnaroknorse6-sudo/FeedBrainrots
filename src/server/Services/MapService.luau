--!strict
-- Reads the world's markers at server start (step W3): parts tagged
-- PlotSocket (attribute RidgeId) and GeneratorSpawnPoint (attribute
-- ClusterId). Bad markers are skipped with a warning, sockets are counted per
-- ridge against Config.World, and the socket order is shuffled.
--
-- PlotService (W4) hands getSockets() to shared/Math/PlotAllocator.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local WORLD = Config.World

export type Socket = { read ridgeId: number, read part: BasePart }

type Marker = { id: number, part: BasePart }

local MapService = {}

local sockets: { Socket } = {}
local generatorPoints: { [number]: { BasePart } } = {}

-- Every valid marker with `tag` in Workspace.
local function collect(tag: string, attribute: string): { Marker }
	local markers: { Marker } = {}
	for _, instance in CollectionService:GetTagged(tag) do
		-- Templates kept in storage are not part of the map.
		if not instance:IsDescendantOf(Workspace) then
			continue
		end
		local path = instance:GetFullName()
		if not instance:IsA("BasePart") then
			warn(`[MapService] {path} is tagged {tag} but is not a part; skipped`)
			continue
		end
		local id = instance:GetAttribute(attribute)
		if typeof(id) ~= "number" or id < 1 or id % 1 ~= 0 then
			warn(`[MapService] {path} needs a whole number attribute {attribute}; skipped`)
			continue
		end
		if not instance.Anchored or instance.CanCollide then
			warn(`[MapService] {path} should be Anchored with CanCollide off`)
		end
		table.insert(markers, { id = id, part = instance })
	end
	return markers
end

local function countById(markers: { Marker }): { [number]: number }
	local counts: { [number]: number } = {}
	for _, marker in markers do
		counts[marker.id] = (counts[marker.id] or 0) + 1
	end
	return counts
end

-- Warns unless ids 1..ArenaBearingsDegrees each have `expected` markers and no
-- other id appears. Returns "1=8, 2=8, 3=8".
local function checkCounts(label: string, counts: { [number]: number }, expected: number): string
	local ids: { number } = {}
	for id = 1, #WORLD.ArenaBearingsDegrees do
		table.insert(ids, id)
	end
	for id in counts do
		if table.find(ids, id) == nil then
			table.insert(ids, id)
		end
	end
	table.sort(ids)

	local parts: { string } = {}
	for _, id in ids do
		local count = counts[id] or 0
		local wanted = if id <= #WORLD.ArenaBearingsDegrees then expected else 0
		if count ~= wanted then
			warn(`[MapService] {label} {id} has {count} markers, expected {wanted}`)
		end
		table.insert(parts, `{id}={count}`)
	end
	return table.concat(parts, ", ")
end

-- API -------------------------------------------------------------------------

-- Every plot socket, in this server's shuffled order.
function MapService.getSockets(): { Socket }
	return sockets
end

-- Sockets per RidgeId.
function MapService.getRidgeCounts(): { [number]: number }
	local counts: { [number]: number } = {}
	for _, socket in sockets do
		counts[socket.ridgeId] = (counts[socket.ridgeId] or 0) + 1
	end
	return counts
end

function MapService.getGeneratorPoints(clusterId: number): { BasePart }
	return generatorPoints[clusterId] or {}
end

-- Lifecycle -------------------------------------------------------------------

function MapService.init()
	local socketMarkers = collect(WORLD.PlotSocketTag, WORLD.RidgeIdAttribute)
	for _, marker in socketMarkers do
		table.insert(sockets, table.freeze({ ridgeId = marker.id, part = marker.part }))
	end
	Random.new():Shuffle(sockets)
	table.freeze(sockets)

	local pointMarkers = collect(WORLD.GeneratorPointTag, WORLD.ClusterIdAttribute)
	for _, marker in pointMarkers do
		generatorPoints[marker.id] = generatorPoints[marker.id] or {}
		table.insert(generatorPoints[marker.id], marker.part)
	end

	local ridges = checkCounts("ridge", countById(socketMarkers), WORLD.PlotsPerArena)
	local clusters = checkCounts("cluster", countById(pointMarkers), WORLD.GeneratorPointsPerArena)
	print(`[MapService] {#sockets} plot sockets (ridge {ridges})`)
	print(`[MapService] {#pointMarkers} generator points (cluster {clusters})`)
end

return MapService
