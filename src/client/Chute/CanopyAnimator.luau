--!strict
-- Moves the skinned canopy and cords of a worn parachute: folded into the pack,
-- inflating, swaying and fluttering, and folding away on landing. The bones are
-- built by assets/chute/ParachuteBackpack_build.py and sit on the model's
-- RootPart: Root at the cord hub, then Apex, Mid_n and Rim_n directly under it.
-- Bone.Transform is local to each client, so every client animates every
-- parachute it sees.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local CHUTE = Config.Drop.Chute

type BoneState = {
	bone: Bone,
	toLocal: CFrame, -- torso-space direction to the bone's own space
	fromHub: Vector3, -- rest position seen from the cord hub, torso space
	height: number, -- 0 at the hub, 1 at the top of the canopy
	rim: boolean,
	phase: number,
}

export type Canopy = {
	-- `left` and `right` are how hard each handle is pulled, 0 to 1.
	update: (self: Canopy, open: number, time: number, left: number, right: number) -> (),
}

local CanopyAnimator = {}

local function isCanopy(name: string): boolean
	return name:sub(1, #CHUTE.CanopyPrefix) == CHUTE.CanopyPrefix or name == CHUTE.CordsName
end

-- Returns nil until the model's bones have arrived on this client.
function CanopyAnimator.new(model: Model): Canopy?
	local root = model:FindFirstChild(CHUTE.ReferencePart)
	local hub = root and root:FindFirstChild("Root")
	if root == nil or not root:IsA("BasePart") or hub == nil or not hub:IsA("Bone") then
		return nil
	end
	local bones: { BoneState } = {}
	local top = 0
	for _, bone in hub:GetChildren() do
		if not bone:IsA("Bone") then
			continue
		end
		-- The RootPart sits square on the torso, so its space is the torso's.
		local offset = root.CFrame:VectorToObjectSpace(bone.WorldPosition - hub.WorldPosition)
		local index = tonumber(bone.Name:match("%d+$")) or 0
		top = math.max(top, offset.Y)
		table.insert(bones, {
			bone = bone,
			toLocal = bone.WorldCFrame.Rotation:Inverse() * root.CFrame.Rotation,
			fromHub = offset,
			height = 0,
			rim = bone.Name:sub(1, 3) == "Rim",
			phase = index * CHUTE.FlutterPhase,
		})
	end
	if top <= 0 then
		return nil
	end
	for _, state in bones do
		state.height = state.fromHub.Y / top
	end

	local parts: { BasePart } = {}
	for _, part in model:GetChildren() do
		if part:IsA("BasePart") and isCanopy(part.Name) then
			table.insert(parts, part)
		end
	end

	local shown: boolean? = nil
	return {
		-- `open` is 0 (packed) to 1 (full), a little over 1 while it snaps open.
		update = function(_self: Canopy, open: number, time: number, left: number, right: number)
			local visible = open > 0
			if visible ~= shown then
				shown = visible
				for _, part in parts do
					-- Not LocalTransparencyModifier: the camera resets that on
					-- character parts, which showed the packed canopy as a hat.
					part.Transparency = if visible then 0 else 1
				end
			end

			local width = CHUTE.ClosedWidth + (1 - CHUTE.ClosedWidth) * open * open
			local rise = CHUTE.ClosedHeight + (1 - CHUTE.ClosedHeight) * open
			local full = math.clamp(open, 0, 1)
			local swayX = math.sin(time * CHUTE.SwaySpeed) * CHUTE.SwayStuds * full
			local swayZ = math.cos(time * CHUTE.SwaySpeed * 0.7) * CHUTE.SwayStuds * full
			local breathe = 1 + math.sin(time * CHUTE.BreatheSpeed) * CHUTE.BreatheFraction * full
			for _, state in bones do
				local rest = state.fromHub
				local flutter = if state.rim
					then math.sin(time * CHUTE.FlutterSpeed + state.phase) * CHUTE.FlutterStuds * full
					else 0
				local offset = Vector3.new(
					rest.X * (width * breathe - 1) + swayX * state.height,
					rest.Y * (rise - 1) + flutter,
					rest.Z * (width * breathe - 1) + swayZ * state.height
				)
				-- A pulled handle draws down the back edge on its side.
				if state.rim and rest.Z > 0 then
					local pull = if rest.X < 0 then left else right
					offset -= Vector3.yAxis * (pull * CHUTE.PullStuds * full)
				end
				state.bone.Transform = CFrame.new(state.toLocal * offset)
			end
		end,
	}
end

return CanopyAnimator
