--!strict
-- Makes the map's furniture work: climbable trusses on the Waterpark ladders,
-- seats with a "Sit" prompt on its benches, and solid tree trunks.
-- Placements are in Config.Waterpark.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local PARK = require(ReplicatedStorage.Shared.Config).Waterpark

local FixtureService = {}

local function hidden(part: BasePart, parent: Instance)
	part.Anchored = true
	part.Transparency = 1
	part.CastShadow = false
	part.Parent = parent
end

local function ladders(folder: Folder)
	for _, ladder in PARK.Ladders do
		local truss = Instance.new("TrussPart")
		truss.Name = "Ladder"
		truss.Size = Vector3.new(2, ladder[2] :: number, 2)
		truss.Position = ladder[1] :: Vector3
		hidden(truss, folder)
	end
end

local function sit(seat: Seat, player: Player)
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if humanoid and humanoid.Health > 0 and not humanoid.Sit and seat.Occupant == nil then
		seat:Sit(humanoid)
	end
end

local function benches(folder: Folder)
	for _, bench in PARK.Benches do
		local middle = CFrame.new(bench.at) * CFrame.Angles(0, math.rad(bench.yaw), 0)
		for _, place in bench.seats do
			local seat = Instance.new("Seat")
			seat.Name = "BenchSeat"
			seat.Size = PARK.SeatSize
			seat.CFrame = middle
				* CFrame.new(place[1], -PARK.SeatSize.Y / 2, place[2])
				* CFrame.Angles(0, math.rad(place[3]), 0)
			seat.CanCollide = false
			seat.CanTouch = false -- only the prompt seats anyone
			hidden(seat, folder)
			local prompt = Instance.new("ProximityPrompt")
			prompt.ActionText = PARK.SitText
			prompt.MaxActivationDistance = PARK.SitDistance
			prompt.RequiresLineOfSight = false
			prompt.Parent = seat
			prompt.Triggered:Connect(function(player: Player)
				sit(seat, player)
			end)
			seat:GetPropertyChangedSignal("Occupant"):Connect(function()
				prompt.Enabled = seat.Occupant == nil
			end)
		end
	end
end

local function solidTrunks()
	for _, item in Workspace:GetDescendants() do
		local parent = item.Parent
		if
			item:IsA("BasePart")
			and parent
			and parent.Name == PARK.SolidFolder
			and string.find(item.Name, PARK.SolidName)
		then
			item.CanCollide = true
			item.CanQuery = true
		end
	end
end

function FixtureService.start()
	solidTrunks()
	if Workspace:FindFirstChild(PARK.Folder) == nil then
		return
	end
	local folder = Instance.new("Folder")
	folder.Name = "Fixtures"
	ladders(folder)
	benches(folder)
	folder.Parent = Workspace
end

return FixtureService
