--!strict
-- Takes one weapon off the body and into the hand (Config.Equip). Visual and
-- local only. The held Tool stays hidden until the hand closes on the worn
-- copy; then the copy hides and the Tool shows in the very same place.
--
-- Each frame, after the Animator: `lean`, then pose the arm as it should end
-- up, then `step`, which bends that pose toward the reach. The weapon's rig
-- moves its pieces by `offset`, which closes any gap left at the grab.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local ArmSolver = require(script.Parent.ArmSolver)

local EQUIP = Config.Equip

type Pose = ArmSolver.Pose

export type EquipMove = {
	offset: CFrame, -- in the Handle's space; identity once settled
	holding: boolean, -- the hand has closed on it
	done: boolean,
	lean: (
		self: EquipMove,
		now: number,
		waist: ArmSolver.Joint?,
		neck: ArmSolver.Joint?
	) -> (),
	step: (self: EquipMove, now: number, torso: CFrame) -> (),
	hurry: (self: EquipMove) -> (),
	destroy: (self: EquipMove) -> (),
}

local EquipMove = {}

local REST: CFrame = CFrame.identity

local function smooth(p: number): number
	local q = math.clamp(p, 0, 1)
	return q * q * (3 - 2 * q)
end

local read, blend = ArmSolver.read, ArmSolver.blend

function EquipMove.new(character: Model, tool: Tool, id: string, arm: ArmSolver.Arm): EquipMove?
	local plan = EQUIP.Moves[id]
	if plan == nil then
		return nil
	end
	local grip = tool.Grip
	local toolParts: { BasePart } = {}
	for _, item in tool:GetDescendants() do
		if item:IsA("BasePart") then
			table.insert(toolParts, item)
		end
	end

	-- The worn copy. It may arrive late, or be rebuilt for a new skin.
	local worn: Instance? = nil
	local wornShown: { [BasePart]: number } = {} -- its own transparencies
	local wornHidden = false
	local arrivals: { RBXScriptConnection } = {}

	local function hidePart(item: Instance)
		if item:IsA("BasePart") and wornShown[item] == nil then
			wornShown[item] = item.Transparency
			item.Transparency = 1
		end
	end
	local function hideWorn()
		if worn then
			for _, item in worn:GetDescendants() do
				hidePart(item)
			end
		end
	end
	local function follow(item: Instance)
		if item.Name ~= EQUIP.WornPrefix .. id then
			return
		end
		worn = item
		table.clear(wornShown)
		if wornHidden then
			hideWorn()
		end
		if arrivals[2] then
			arrivals[2]:Disconnect()
		end
		arrivals[2] = item.DescendantAdded:Connect(function(part: Instance)
			if wornHidden then
				hidePart(part)
			end
		end)
	end
	arrivals[1] = character.ChildAdded:Connect(follow)
	local present = character:FindFirstChild(EQUIP.WornPrefix .. id)
	if present then
		follow(present)
	end

	local function showTool(shown: boolean)
		for _, part in toolParts do
			part.LocalTransparencyModifier = if shown then 0 else 1
		end
	end
	showTool(false)

	local startedAt: number? = nil
	-- The pose the arm has as the weapon is chosen (perhaps mid put-away).
	local first: Pose = read(arm)
	local reached: Pose, cleared: Pose
	local grabbedAt: number? = nil
	local gap = REST
	local hurryFrom: Pose? = nil
	local hurryAt = 0
	local wantHurry = false
	local lastPose: Pose? = nil

	local grabTime = plan.Reach + plan.Grab
	local clearTime = grabTime + plan.Pull
	local total = clearTime + plan.Settle

	local move = {} :: EquipMove
	move.offset = REST
	move.holding = false
	move.done = false

	local function take(now: number)
		grabbedAt = now
		move.holding = true
	end
	-- On the frame after the grab, once the rig has moved its pieces by the
	-- offset worked out in it.
	local function swap()
		wornHidden = true
		hideWorn()
		showTool(true)
	end

	-- 0 to 1 to 0: how far the body has turned into the reach.
	local function turnShare(age: number): number
		if age < grabTime then
			return smooth(age / plan.Reach)
		end
		return 1 - smooth((age - grabTime) / (total - grabTime))
	end

	function move.lean(
		_self: EquipMove,
		now: number,
		waist: ArmSolver.Joint?,
		neck: ArmSolver.Joint?
	)
		if move.holding and not wornHidden then
			swap()
		end
		if move.done then
			return
		end
		if startedAt == nil then
			startedAt = now
		end
		local share = turnShare(now - (startedAt or now))
		if hurryFrom then
			share *= 1 - smooth((now - hurryAt) / EQUIP.HurryTime)
		end
		if waist then
			waist.set(
				waist.get()
					* CFrame.Angles(0, math.rad(plan.Twist * share), 0)
					* CFrame.Angles(math.rad(-plan.Lean * share), 0, 0)
			)
		end
		if neck then
			neck.set(neck.get() * CFrame.Angles(0, math.rad(plan.Look * share), 0))
		end
	end

	function move.step(_self: EquipMove, now: number, torso: CFrame)
		local began, from = startedAt, first
		if move.done or began == nil then
			return
		end
		local final = read(arm)
		if reached == nil then
			ArmSolver.hold(arm, REST, plan.Worn * grip, plan.ReachElbow)
			reached = read(arm)
			ArmSolver.hold(arm, REST, plan.Clear * grip, plan.ClearElbow)
			cleared = read(arm)
		end

		local age = now - began
		if wantHurry and hurryFrom == nil then
			hurryFrom = lastPose or from
			hurryAt = now
		end
		local finished = age >= total
		if hurryFrom then
			local share = (now - hurryAt) / EQUIP.HurryTime
			blend(arm, hurryFrom, final, smooth(share))
			finished = finished or share >= 1
		elseif age < plan.Reach then
			blend(arm, from, reached, smooth(age / plan.Reach))
		elseif age < grabTime then
			blend(arm, reached, reached, 1)
		elseif age < clearTime then
			-- Speeding up, straight through into the settle.
			blend(arm, reached, cleared, ((age - grabTime) / plan.Pull) ^ EQUIP.SwingEase)
		elseif age < total then
			local q = (age - clearTime) / plan.Settle - 1
			local c1 = plan.Overshoot
			blend(arm, cleared, final, 1 + (c1 + 1) * q * q * q + c1 * q * q)
		else
			blend(arm, final, final, 1)
		end
		lastPose = read(arm)

		-- Close on it: from here the Tool shows, starting exactly where the
		-- worn copy was even if the arm could not quite reach.
		local held = grabbedAt
		if held == nil and (age >= grabTime or hurryFrom ~= nil) then
			take(now)
			held = now
			if hurryFrom == nil then
				local handle = ArmSolver.gripFrame(arm, torso) * grip:Inverse()
				gap = handle:Inverse() * torso * plan.Worn
			end
		end
		if held then
			move.offset = gap:Lerp(REST, smooth((now - held) / EQUIP.SnapFade))
		end
		if finished then
			if not wornHidden then
				swap()
			end
			move.offset = REST
			move.done = true
		end
	end

	-- Shooting does not wait for the flourish.
	function move.hurry(_self: EquipMove)
		wantHurry = true
	end

	function move.destroy(_self: EquipMove)
		move.done = true
		for _, connection in arrivals do
			connection:Disconnect()
		end
		wornHidden = false
		for part, transparency in wornShown do
			part.Transparency = transparency
		end
		table.clear(wornShown)
		showTool(true)
	end

	return move
end

return EquipMove
