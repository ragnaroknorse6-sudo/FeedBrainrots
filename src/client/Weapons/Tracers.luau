--!strict
-- Short neon lines for shots, from a fixed pool of parts.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local BLASTER = Config.Weapons.Blaster
local MAX_PART_SIZE = 2048 -- Roblox's limit

local Tracers = {}

local parts: { BasePart } = {}
local uses: { number } = {} -- how often each part has been used
local nextIndex = 0

local function build()
	local folder = Instance.new("Folder")
	folder.Name = "Tracers"
	for i = 1, BLASTER.TracerPool do
		local part = Instance.new("Part")
		part.Name = "Tracer"
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.CastShadow = false
		part.Material = Enum.Material.Neon
		part.Color = BLASTER.TracerColor
		part.Transparency = 1
		part.Parent = folder
		parts[i] = part
		uses[i] = 0
	end
	folder.Parent = Workspace
end

function Tracers.show(from: Vector3, to: Vector3)
	if #parts == 0 then
		build()
	end
	local length = (to - from).Magnitude
	if length < 1e-3 then
		return
	end
	-- A miss flies further than a part can be long: draw the end at the gun.
	if length > MAX_PART_SIZE then
		to = from + (to - from) * (MAX_PART_SIZE / length)
		length = MAX_PART_SIZE
	end
	nextIndex = nextIndex % #parts + 1
	local index = nextIndex
	local part = parts[index]
	uses[index] += 1
	local use = uses[index]
	part.Size = Vector3.new(BLASTER.TracerWidth, BLASTER.TracerWidth, length)
	part.CFrame = CFrame.lookAt((from + to) / 2, to)
	part.Transparency = 0.2
	task.delay(BLASTER.TracerTime, function()
		if uses[index] == use then
			part.Transparency = 1
		end
	end)
end

return Tracers
