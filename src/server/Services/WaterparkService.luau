--!strict
-- Gives the inflatable tubes real physics: they float, drift, bump, and tip when someone climbs on.
-- A hidden rope keeps each one near its place. Without the island in Workspace it does nothing.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config).Waterpark
local Flow = require(ReplicatedStorage.Shared.Util.WaterparkFlow)

local WATER = Config.Origin.Y + Config.WaterHeight

local WaterparkService = {}

type Point = { at: Attachment, lift: VectorForce }
type Tube = { body: BasePart, points: { Point } }
local tubes: { Tube } = {}

local function release(island: Instance, body: MeshPart)
	local stem = string.gsub(body.Name, "_COL$", "")
	local look = island:FindFirstChild(stem .. "__Palette", true)
	if not look or not look:IsA("BasePart") then
		return
	end
	local home = Instance.new("Part")
	home.Name, home.Size, home.Transparency = "TubeHome", Vector3.one, 1
	home.Anchored, home.CanCollide, home.CanQuery, home.CanTouch = true, false, false, false
	home.Position = Vector3.new(body.Position.X, WATER, body.Position.Z)
	home.Parent = body.Parent
	local a, b = Instance.new("Attachment"), Instance.new("Attachment")
	a.Parent, b.Parent = home, body
	local rope = Instance.new("RopeConstraint")
	rope.Attachment0, rope.Attachment1, rope.Length, rope.Visible = a, b, Config.TubeRope, false
	rope.Parent = body
	local weld = Instance.new("WeldConstraint")
	weld.Part0, weld.Part1 = body, look
	weld.Parent = body
	look.Massless = true
	body.CustomPhysicalProperties =
		PhysicalProperties.new(Config.TubeDensity, Config.TubeFriction, Config.TubeBounce)
	local points: { Point } = {}
	for i = 0, 3 do
		local turn = CFrame.Angles(0, i * math.pi / 2, 0)
		local at, lift = Instance.new("Attachment"), Instance.new("VectorForce")
		at.Position = turn * Vector3.new(Config.TubeReach, 0, 0)
		at.Parent = body
		lift.Attachment0, lift.RelativeTo = at, Enum.ActuatorRelativeTo.World
		lift.Force = Vector3.zero
		lift.Parent = body
		table.insert(points, { at = at, lift = lift })
	end
	-- its ripples travel with it
	local effects = island:FindFirstChild("WATERPARK_EFFECTS")
	for _, ripple in if effects then effects:GetDescendants() else {} do
		if
			ripple:IsA("BasePart")
			and ripple.Name == "FLOAT_RIPPLE"
			and (ripple.Position - home.Position).Magnitude < 3
		then
			local hold = Instance.new("WeldConstraint")
			hold.Part0, hold.Part1 = body, ripple
			hold.Parent = ripple
			ripple.Massless, ripple.CanCollide, ripple.Anchored = true, false, false
		end
	end
	look.Anchored, body.Anchored = false, false
	-- the server moves it, so every player sees it in the same place
	body:SetNetworkOwner(nil)
	table.insert(tubes, { body = body, points = points })
end

local clock = 0
local function float(step: number)
	clock += step
	for i = #tubes, 1, -1 do
		local tube = tubes[i]
		local body = tube.body
		if not body:IsDescendantOf(Workspace) then
			table.remove(tubes, i)
			continue
		end
		local share = body.AssemblyMass / #tube.points
		local go = (Flow.at(body.Position) - body.AssemblyLinearVelocity) * Config.TubePull
		for _, point in tube.points do
			local place = point.at.WorldPosition
			local deep = WATER + Config.TubeHeight + Flow.wave(place.X, place.Z, clock) - place.Y
			local up = Workspace.Gravity
				+ Config.TubeStiffness * deep
				- Config.TubeDamping * body:GetVelocityAtPosition(place).Y
			point.lift.Force = Vector3.new(go.X, math.max(up, 0), go.Z) * share
		end
	end
end

function WaterparkService.start()
	local island = Workspace:FindFirstChild(Config.Folder)
	if island == nil then
		return
	end
	for _, item in island:GetDescendants() do
		if item:IsA("MeshPart") and string.find(item.Name, "OBBY_INFLATABLE_TUBE_V01.*_COL$") then
			release(island, item)
		end
	end
	RunService.PreSimulation:Connect(float)
end

return WaterparkService
