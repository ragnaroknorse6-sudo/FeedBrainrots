--!strict
-- Plays the effects in ReplicatedStorage.VFX.Creatures. Client only.
--
--   local stop = PlayCreatureVfx.play("Happy", {
--       line = "NebulaBloom", creature = model, mutation = "Gilded", stage = 3,
--   })
--   stop()      -- needed for the ones that loop (auras, statuses); else optional
--
-- Battle effects also need `foe`. The effect is found in the line's folder, else in
-- its element's, else in Shared, then coloured for the line or the mutation. For a mutation's own effects
-- pass Gain, Aura, Step or Signature and set `own = true`.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

export type Options = {
	line: string,
	creature: Model,
	foe: Model?,
	mutation: string?,
	own: boolean?,
	stage: number?, -- 0 egg, 1 baby, 2 grown, 3 apex
	low: boolean?, -- low graphics: half the particles, no lights
}

type Running = { model: Model, options: Options, spinning: { BasePart } }

local STAGES = { -- size and amount, like Config.MutationFx.Strengths
	[0] = { size = 0.7, amount = 0.6 },
	[1] = { size = 0.7, amount = 0.6 },
	[2] = { size = 1, amount = 1 },
	[3] = { size = 1.45, amount = 1.5 },
}
local MAX_RUNNING = 40 -- oldest one-shot effects make way
local ROLE_SHAPES = { Motif = "motif", Bit = "bit", Print = "print", Sigil = "sigil" }
local BODY_HEIGHT = 5 -- studs, the creature the effects are drawn for

local PlayCreatureVfx = {}

local running: { Running } = {}
local follow: RBXScriptConnection? = nil

local function scaled(sequence: NumberSequence, by: number): NumberSequence
	local keys: { NumberSequenceKeypoint } = {}
	for i, key in sequence.Keypoints do
		keys[i] = NumberSequenceKeypoint.new(key.Time, key.Value * by, key.Envelope * by)
	end
	return NumberSequence.new(keys)
end

local function stretch(range: NumberRange, by: number): NumberRange
	return NumberRange.new(range.Min * by, range.Max * by)
end

-- Colours, pictures and size, once, on the clone.
local function dress(model: Model, root: Instance, options: Options, size: number)
	local looks = root:FindFirstChild("Looks") :: Instance
	local line = looks:FindFirstChild(options.line) :: Instance
	local mutation = if options.mutation then looks:FindFirstChild(options.mutation) else nil
	local look: Instance = mutation or line
	local textures = root:FindFirstChild("Textures") :: Instance
	local foe = model:FindFirstChild("Foe") :: BasePart?

	for _, new in model:GetDescendants() do
		local role = new:GetAttribute("Role") :: string?
		local color = if role then look:GetAttribute(role) :: Color3 else nil
		if new:IsA("ParticleEmitter") then
			if color and role == "primary" then
				local light = look:GetAttribute("secondary") :: Color3
				new.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, light),
					ColorSequenceKeypoint.new(0.3, color),
					ColorSequenceKeypoint.new(1, color),
				})
			elseif color then
				new.Color = ColorSequence.new(color)
			end
			local sprite = new:GetAttribute("Sprite") :: string
			local shape = ROLE_SHAPES[sprite]
			if shape then
				sprite = (look:GetAttribute(shape) or line:GetAttribute(shape)) :: string
			end
			local id = textures:GetAttribute(sprite)
			if type(id) == "string" and id ~= "" then
				new.Texture = id
			end
			new.Size = scaled(new.Size, size)
			new.Speed = stretch(new.Speed, size)
			new.Acceleration *= size
		elseif new:IsA("Beam") then
			if color then
				new.Color = ColorSequence.new(color)
			end
			new.Width0 *= size
			new.Width1 *= size
		elseif new:IsA("Trail") then
			if color then
				new.Color = ColorSequence.new(color)
			end
		elseif new:IsA("PointLight") then
			if color then
				new.Color = color
			end
			new.Range *= size
		elseif new:IsA("Attachment") then
			new.CFrame = new.CFrame.Rotation + new.CFrame.Position * size
		elseif new:IsA("BasePart") then
			if color then
				new.Color = color
			end
			new.Size *= size
			if foe == nil or not new:GetAttribute("OnFoe") then
				new.CFrame = new.CFrame.Rotation + new.CFrame.Position * size
			elseif new ~= foe then
				local offset = new.CFrame.Position - foe.CFrame.Position
				new.CFrame = new.CFrame.Rotation + foe.CFrame.Position + offset * size
			end
		end
	end
end

-- Chest height, facing the foe if there is one.
local function middle(of: Model, facing: Model?): CFrame
	local at = of:GetBoundingBox().Position
	if facing then
		local there = facing:GetBoundingBox().Position
		local flat = Vector3.new(there.X, at.Y, there.Z)
		if (flat - at).Magnitude > 0.1 then
			return CFrame.lookAt(at, flat)
		end
	end
	return of:GetPivot().Rotation + at
end

local function place(run: Running)
	local options = run.options
	local body = run.model.PrimaryPart
	if body == nil or options.creature.Parent == nil then
		return
	end
	run.model:PivotTo(middle(options.creature, options.foe))
	local foe = run.model:FindFirstChild("Foe") :: BasePart?
	if foe == nil or options.foe == nil then
		return
	end
	-- What belongs to the foe (falls, domes, circles) goes along to where it stands.
	local move = middle(options.foe, options.creature).Position - foe.CFrame.Position
	for _, part in run.model:GetChildren() do
		if part:IsA("BasePart") and part:GetAttribute("OnFoe") then
			part.CFrame += move
		end
	end
end

local function update(dt: number)
	for _, run in running do
		if run.model:GetAttribute("Loops") then
			place(run)
		end
		for _, part in run.spinning do
			part.CFrame *= CFrame.Angles(0, math.rad((part:GetAttribute("Spin") :: number) * dt), 0)
		end
	end
end

local function remove(run: Running)
	local index = table.find(running, run)
	if index then
		table.remove(running, index)
		run.model:Destroy()
	end
	if #running == 0 and follow then
		follow:Disconnect()
		follow = nil
	end
end

local function fly(orb: BasePart, model: Model)
	local foe = model:FindFirstChild("Foe") :: BasePart
	local from, seconds = orb.CFrame.Position, orb:GetAttribute("Travels") :: number
	local tail = orb:FindFirstChildOfClass("Trail")
	if tail then
		tail.Enabled = true
	end
	local passed = 0
	while passed < seconds and orb.Parent do
		passed += task.wait()
		local at = from:Lerp(foe.CFrame.Position, math.min(passed / seconds, 1))
		orb.CFrame = CFrame.lookAt(at, at + (foe.CFrame.Position - from))
	end
	if tail then
		tail.Enabled = false
	end
end

local function start(new: Instance, amount: number, options: Options, model: Model)
	if new:IsA("ParticleEmitter") then
		local count = new:GetAttribute("EmitCount") :: number?
		if count then
			new:Emit(if count <= 3 then count else math.max(math.round(count * amount), 3))
			return
		end
		new.Rate *= if new.Rate <= 3 then 1 else amount
		new.Enabled = true
		local seconds = new:GetAttribute("EmitSeconds") :: number?
		if seconds then
			task.delay(seconds, function()
				new.Enabled = false
			end)
		end
	elseif new:IsA("Beam") or new:IsA("PointLight") then
		if new:IsA("PointLight") and options.low then
			return
		end
		new.Enabled = true
		task.delay(new:GetAttribute("Shown") :: number, function()
			new.Enabled = false
		end)
	elseif new:IsA("BasePart") then
		if new:GetAttribute("Travels") then
			fly(new, model)
			return
		end
		new.Transparency = 0 -- the dome; its material is see-through
		local shown = new:GetAttribute("Shown") :: number?
		if shown then
			task.delay(shown, function()
				new.Transparency = 1
			end)
		end
	end
end

function PlayCreatureVfx.play(id: string, options: Options): () -> ()
	local vfx = ReplicatedStorage:FindFirstChild("VFX")
	local root = vfx and vfx:FindFirstChild("Creatures")
	if root == nil then
		warn("[PlayCreatureVfx] ReplicatedStorage.VFX.Creatures is missing")
		return function() end
	end
	local template: Instance? = nil
	if options.own and options.mutation then
		local own = (root :: any).Mutations:FindFirstChild(options.mutation)
		template = own and own:FindFirstChild(id)
	else
		local line = root:FindFirstChild(options.line)
		template = line and line:FindFirstChild(id)
		if line and template == nil then
			local look = (root :: any).Looks:FindFirstChild(options.line) :: Instance
			local element = (root :: any).Elements:FindFirstChild(
					look:GetAttribute("element")
				) :: Instance?
			template = (element and element:FindFirstChild(id))
				or (root :: any).Shared:FindFirstChild(id)
			-- A food or combo everyone shares gets the line's own twist on top.
			local twist = if id:match("^Food%u") and id ~= "FoodTwist"
				then "FoodTwist"
				elseif id:match("^Combo%u") and id ~= "ComboTwist" then "ComboTwist"
				else nil
			if twist and line:FindFirstChild(twist) then
				PlayCreatureVfx.play(twist, options)
			end
		end
	end
	if template == nil then
		warn(`[PlayCreatureVfx] no effect "{id}" for {options.line}`)
		return function() end
	end

	local stage = STAGES[options.stage or 2]
	local _, extents = options.creature:GetBoundingBox()
	local size = stage.size * math.clamp(extents.Y / (BODY_HEIGHT * stage.size), 0.6, 1.6)
	local amount = stage.amount * (if options.low then 0.5 else 1)
	local model = (template :: Instance):Clone() :: Model
	dress(model, root, options, size)

	if #running >= MAX_RUNNING then
		for _, old in running do
			if not old.model:GetAttribute("Loops") then
				remove(old)
				break
			end
		end
	end
	local run: Running = { model = model, options = options, spinning = {} }
	for _, part in model:GetChildren() do
		if part:IsA("BasePart") and part:GetAttribute("Spin") then
			table.insert(run.spinning, part)
		end
	end
	table.insert(running, run)
	place(run)
	model.Parent = workspace
	follow = follow or RunService.Heartbeat:Connect(update)

	for _, new in model:GetDescendants() do
		local at = new:GetAttribute("At") :: number?
		if at == nil then
			continue
		end
		task.delay(at, function()
			if new.Parent then
				start(new, amount, options, model)
			end
		end)
	end

	local duration = model:GetAttribute("Duration") :: number?
	if duration then
		task.delay(duration + 0.2, remove, run)
	end
	return function()
		remove(run)
	end
end

return PlayCreatureVfx
