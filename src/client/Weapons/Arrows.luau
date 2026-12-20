--!strict
-- Draws arrows in flight from a fixed pool of parts, along the same arc the
-- server tests. Cosmetic only.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local ArrowPath = require(ReplicatedStorage.Shared.Math.ArrowPath)
local Config = require(ReplicatedStorage.Shared.Config)

local BOW = Config.Weapons.Bow

type Slot = {
	part: BasePart,
	key: string?, -- nil = free
	start: number,
	origin: Vector3,
	velocity: Vector3,
}

local Arrows = {}

local slots: { Slot } = {}
local nextIndex = 0

local function hide(slot: Slot)
	slot.key = nil
	slot.part.Transparency = 1
end

local function place(slot: Slot, t: number)
	local at = ArrowPath.position(slot.origin, slot.velocity, BOW.Gravity, t)
	local heading = slot.velocity - Vector3.yAxis * (BOW.Gravity * t)
	slot.part.CFrame = CFrame.lookAlong(at, heading)
end

local function step()
	local now = Workspace:GetServerTimeNow()
	for _, slot in slots do
		if slot.key then
			local t = now - slot.start
			-- Range is a path length; the straight speed is near enough to it.
			if t >= BOW.MaxFlight or t * slot.velocity.Magnitude >= BOW.Range then
				hide(slot)
			else
				place(slot, t)
			end
		end
	end
end

local function build()
	local folder = Instance.new("Folder")
	folder.Name = "Arrows"
	for i = 1, BOW.ArrowPool do
		local part = Instance.new("Part")
		part.Name = "Arrow"
		part.Size = BOW.ArrowSize
		part.Color = BOW.ArrowColor
		part.Material = Enum.Material.Neon
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.CastShadow = false
		part.Transparency = 1
		part.Parent = folder
		slots[i] =
			{ part = part, key = nil, start = 0, origin = Vector3.zero, velocity = Vector3.zero }
	end
	folder.Parent = Workspace
	-- Lives as long as the client: the pool is built once.
	RunService.PreRender:Connect(step)
end

function Arrows.fire(key: string, origin: Vector3, velocity: Vector3, start: number)
	if #slots == 0 then
		build()
	end
	nextIndex = nextIndex % #slots + 1
	local slot = slots[nextIndex]
	slot.key = key
	slot.origin = origin
	slot.velocity = velocity
	slot.start = start
	place(slot, 0)
	slot.part.Transparency = 0
end

function Arrows.stop(key: string)
	for _, slot in slots do
		if slot.key == key then
			hide(slot)
		end
	end
end

return Arrows
