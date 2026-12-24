--!strict
-- Launch pad flight (server). The owner's client flies its character
-- (DropController); this checks its intents on the Flight remote, marks the
-- character so everyone can pose it, and gives it the parachute backpack for
-- the length of the flight.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local LaunchPads = require(ReplicatedStorage.Shared.Util.LaunchPads)

local DROP = Config.Drop
local CHUTE = DROP.Chute
local CHECK = DROP.ServerCheck

local DropService = {}

local function piece(name: string, size: Vector3, cframe: CFrame, color: Color3): Part
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.CFrame = cframe
	part.Color = color
	part.Material = Enum.Material.SmoothPlastic
	part.Massless = true
	part.CanCollide = false
	part.CanTouch = false
	part.CanQuery = false
	part.CastShadow = false
	return part
end

local function weld(part: BasePart, to: BasePart)
	local constraint = Instance.new("WeldConstraint")
	constraint.Part0 = to
	constraint.Part1 = part
	constraint.Parent = part
end

-- An arc of panels over the player's head, with a cord down from each end.
local function buildParachute(root: BasePart): Model
	local model = Instance.new("Model")
	model.Name = "Parachute"
	local centre = root.CFrame * CFrame.new(0, CHUTE.Height, 0)
	local step = math.rad(CHUTE.ArcDegrees) / (CHUTE.Panels - 1)
	local first = -math.rad(CHUTE.ArcDegrees) / 2
	for index = 1, CHUTE.Panels do
		local angle = first + step * (index - 1)
		local cframe = centre * CFrame.Angles(0, 0, -angle) * CFrame.new(0, CHUTE.Radius, 0)
		local color = CHUTE.Colors[(index - 1) % #CHUTE.Colors + 1]
		local panel = piece("Canopy", CHUTE.PanelSize, cframe, color)
		weld(panel, root)
		panel.Parent = model

		if index == 1 or index == CHUTE.Panels then
			local from = root.Position
			local to = cframe.Position
			local thickness = CHUTE.CordThickness
			local cord = piece(
				"Cord",
				Vector3.new(thickness, thickness, (to - from).Magnitude),
				CFrame.lookAt((from + to) / 2, to),
				CHUTE.CordColor
			)
			weld(cord, root)
			cord.Parent = model
		end
	end
	return model
end

-- The centre and size of an R6 Torso, or of R15's two torso parts together.
local function torsoBox(character: Model): (BasePart?, CFrame, Vector3)
	local torso = character:FindFirstChild("Torso")
	if torso and torso:IsA("BasePart") then
		return torso, torso.CFrame, torso.Size
	end
	local upper = character:FindFirstChild("UpperTorso")
	local lower = character:FindFirstChild("LowerTorso")
	if upper and upper:IsA("BasePart") and lower and lower:IsA("BasePart") then
		local top = upper.Size.Y / 2
		local bottom = upper.CFrame:PointToObjectSpace(lower.Position).Y - lower.Size.Y / 2
		local size = Vector3.new(upper.Size.X, top - bottom, upper.Size.Z)
		return upper, upper.CFrame * CFrame.new(0, (top + bottom) / 2, 0), size
	end
	return nil, CFrame.new(), Vector3.zero
end

-- Puts the backpack on the character. The pack and harness stretch to the
-- torso; the canopy, cords and bones keep their shape. False if there is no
-- model. The model's RootPart sits at the torso's centre and holds the bones,
-- with a Motor6D to every mesh.
local function wearBackpack(character: Model): Model?
	local template = ServerStorage:FindFirstChild(CHUTE.ModelName)
	local torso, centre, size = torsoBox(character)
	if template == nil or not template:IsA("Model") or torso == nil then
		return nil
	end
	local model = template:Clone()
	model.Name = "Parachute"
	model:SetAttribute(CHUTE.SkinnedAttribute, true)
	local root = model:FindFirstChild(CHUTE.ReferencePart)
	assert(root and root:IsA("BasePart"), "[DropService] parachute needs a root part")

	local fit = size / CHUTE.ReferenceSize
	local even = Vector3.one * fit.Y
	for _, item in model:GetDescendants() do
		if item:IsA("Bone") then
			item.CFrame = item.CFrame.Rotation + item.CFrame.Position * fit.Y
		end
	end
	for _, part in model:GetChildren() do
		if part:IsA("BasePart") and part ~= root then
			local joint = part:FindFirstChildOfClass("Motor6D")
			assert(joint, "[DropService] parachute mesh without a joint")
			local pack = part.Name ~= CHUTE.CordsName
				and part.Name:sub(1, #CHUTE.CanopyPrefix) ~= CHUTE.CanopyPrefix
			local scale = if pack then fit else even
			part.Size *= scale
			part.Transparency = if pack then 0 else 1 -- each client shows the canopy
			joint.C0 = joint.C0.Rotation + joint.C0.Position * scale
			part.Anchored = false
		end
	end
	root.CFrame = centre
	root.Anchored = false
	weld(root, torso)
	model.Parent = character
	return model
end

-- Ends the flight, if there is one. The backpack stays while the canopy folds.
local function land(character: Model)
	if character:GetAttribute(DROP.FlyingAttribute) == nil then
		return
	end
	character:SetAttribute(DROP.FlyingAttribute, nil)
	character:SetAttribute(DROP.OpenAttribute, nil)
	for _, name in { "Parachute", "ParachutePlaceholder" } do
		local worn = character:FindFirstChild(name)
		if worn then
			task.delay(CHUTE.FoldSeconds, worn.Destroy, worn)
		end
	end
end

-- Ends a flight whose client never says it landed. A real flight only sinks
-- once the climb is over; without this, a cheater could keep the flight's
-- higher speed limit on foot or hover with it.
local function watchFlight(character: Model, root: BasePart, startTime: number)
	local function flying(): boolean
		return character.Parent ~= nil and character:GetAttribute(DROP.FlyingAttribute) == startTime
	end
	local climbEnd = startTime + CHECK.ClimbSeconds
	local deadline = startTime + DROP.Flight.MaxSeconds
	-- The highest point of the climb, then the lowest since.
	local mark, markedAt = root.Position.Y, startTime
	local now = startTime
	while flying() and now < deadline do
		task.wait(CHECK.StepSeconds)
		now = Workspace:GetServerTimeNow()
		local height = root.Position.Y
		if height <= mark - CHECK.MinSink or (now < climbEnd and height > mark) then
			mark, markedAt = height, now
		elseif now >= climbEnd and now - markedAt >= CHECK.WindowSeconds then
			break
		end
	end
	if flying() then
		land(character)
	end
end

local function launch(player: Player, character: Model, root: BasePart)
	local pad = LaunchPads.under(root.Position, DROP.Launch.ServerMargin)
	if
		character:GetAttribute(DROP.FlyingAttribute) ~= nil
		or pad == nil
		or not LaunchPads.canUse(pad, player)
	then
		return
	end
	local old = character:FindFirstChild("Parachute")
	if old then
		old:Destroy()
	end
	if wearBackpack(character) == nil then
		warn(`[DropService] no ServerStorage.{CHUTE.ModelName}: using the placeholder`)
	end
	local startTime = Workspace:GetServerTimeNow()
	character:SetAttribute(DROP.OpenAttribute, false)
	character:SetAttribute(DROP.FlyingAttribute, startTime)
	task.spawn(watchFlight, character, root, startTime)
end

local function setOpen(character: Model, root: BasePart, open: boolean)
	if character:GetAttribute(DROP.FlyingAttribute) == nil then
		return
	end
	character:SetAttribute(DROP.OpenAttribute, open)
	-- Without the backpack model, a canopy of parts stands in.
	local placeholder = character:FindFirstChild("ParachutePlaceholder")
	if placeholder then
		placeholder:Destroy()
	end
	if open and character:FindFirstChild("Parachute") == nil then
		local built = buildParachute(root)
		built.Name = "ParachutePlaceholder"
		built.Parent = character
	end
end

local function onFlight(player: Player, action: string)
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if
		character == nil
		or humanoid == nil
		or humanoid.Health <= 0
		or root == nil
		or not root:IsA("BasePart")
	then
		return
	end
	if action == "launch" then
		launch(player, character, root)
	elseif action == "land" then
		land(character)
	else
		setOpen(character, root, action == "open")
	end
end

local ACTIONS: { [string]: boolean } = { launch = true, open = true, close = true, land = true }

function DropService.init()
	Net.on("Flight", {
		rate = DROP.Remote.Rate,
		burst = DROP.Remote.Burst,
		validate = function(payload: unknown): boolean
			return typeof(payload) == "string" and ACTIONS[payload] == true
		end,
	}, onFlight)
end

return DropService
