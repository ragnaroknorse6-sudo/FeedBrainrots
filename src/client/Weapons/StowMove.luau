--!strict
-- Puts one weapon back on the body (Config.Equip): swing it back, seat it,
-- let go, drop the hand. Visual and local only. The Tool leaves the hand the
-- moment it is unequipped, so the worn copy rides in the hand instead, by its
-- weld, until it is back in its place.
--
-- Call `step` each frame after the Animator, whose pose the arm returns to.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local ArmSolver = require(script.Parent.ArmSolver)
local Clench = require(script.Parent.Clench)

local EQUIP = Config.Equip
local HANDS = Config.SkyBow.Hands -- the R15 joint names

export type StowMove = {
	arm: string, -- Config.Equip's Arm
	step: (self: StowMove, now: number, alone: boolean) -> boolean, -- false once over
	cancel: (self: StowMove) -> (),
}

local StowMove = {}

local REST: CFrame = CFrame.identity
local JOINT_WAIT = 0.01 -- the character is already here (0 is an error)

local function smooth(p: number): number
	local q = math.clamp(p, 0, 1)
	return q * q * (3 - 2 * q)
end

-- `holding`: false if the hand never got as far as taking it, so only the arm
-- goes back. nil if there is nothing to animate.
function StowMove.new(
	character: Model,
	id: string,
	grip: CFrame,
	holding: boolean,
	now: number
): StowMove?
	local plan = EQUIP.Moves[id]
	local worn = character:FindFirstChild(EQUIP.WornPrefix .. id)
	local handle = if worn then worn:FindFirstChild("Handle") else nil
	local weld = if handle then handle:FindFirstChild(EQUIP.WornWeld) else nil
	if plan == nil or worn == nil or weld == nil or not weld:IsA("Weld") then
		return nil
	end
	local names = HANDS[plan.Arm]
	local arm = ArmSolver.arm(character, names, JOINT_WAIT)
	local waist = ArmSolver.find(character, "UpperTorso", HANDS.WaistJoint, JOINT_WAIT)
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local animator = if humanoid then humanoid:FindFirstChildOfClass("Animator") else nil
	if arm == nil then
		return nil
	end

	local away = plan.Away
	local placeAt = away.Swing
	local seatedAt = placeAt + away.Place
	local dropAt = seatedAt + away.Release
	local total = dropAt + away.Drop

	-- The arm still has the last frame's pose: start from there.
	local first = ArmSolver.read(arm)
	local fist: Clench.Clench? = nil
	local fistMade = false
	if holding then
		weld.C0 = ArmSolver.gripFrame(arm, REST) * grip:Inverse()
	end

	local move = {} :: StowMove
	move.arm = plan.Arm

	local cleared: ArmSolver.Pose, reached: ArmSolver.Pose

	function move.cancel(_self: StowMove)
		weld.C0 = plan.Worn
		if fist then
			fist:destroy()
			fist = nil
		end
	end

	function move.step(self: StowMove, at: number, alone: boolean): boolean
		local age = at - now
		if age >= total or worn.Parent ~= character or (not holding and age >= away.Drop) then
			self:cancel()
			return false
		end
		if animator and animator.EvaluationThrottled then
			return true
		end
		local final = ArmSolver.read(arm)
		if not holding then
			ArmSolver.blend(arm, first, final, smooth(age / away.Drop))
			return true
		end
		if cleared == nil then
			ArmSolver.hold(arm, REST, plan.Clear * grip, plan.ClearElbow)
			cleared = ArmSolver.read(arm)
			ArmSolver.hold(arm, REST, plan.Worn * grip, plan.ReachElbow)
			reached = ArmSolver.read(arm)
		end
		-- Made here, not in new: the weapon's rig has let go of the hand by now.
		if not fistMade and plan.Fist ~= "" then
			fistMade = true
			local side = if plan.Arm == "BowArm" then Config.Clench.Left else Config.Clench.Right
			fist = Clench.new(character, names.Hand, names.Grip, side, plan.Fist)
			if fist then
				fist:set(true)
			end
		end

		if age < placeAt then
			ArmSolver.blend(arm, first, cleared, (age / away.Swing) ^ EQUIP.SwingEase)
		elseif age < seatedAt then
			local share = 1 - (1 - (age - placeAt) / away.Place) ^ EQUIP.SwingEase
			ArmSolver.blend(arm, cleared, reached, share)
		elseif age < dropAt then
			ArmSolver.blend(arm, reached, reached, 1)
		else
			ArmSolver.blend(arm, reached, final, smooth((age - dropAt) / away.Drop))
		end

		if age < seatedAt then
			local inHand = ArmSolver.gripFrame(arm, REST) * grip:Inverse()
			-- An arm that cannot quite reach still seats it exactly.
			weld.C0 = inHand:Lerp(plan.Worn, smooth((age - placeAt) / away.Place))
		else
			weld.C0 = plan.Worn
			if fist and age >= dropAt then
				fist:destroy()
				fist = nil
			end
		end

		-- Another weapon's own move turns the body while one is coming out.
		if alone and waist then
			local share = if age < seatedAt
				then smooth(age / seatedAt)
				else 1 - smooth((age - seatedAt) / (total - seatedAt))
			waist.set(
				waist.get()
					* CFrame.Angles(0, math.rad(plan.Twist * share), 0)
					* CFrame.Angles(math.rad(-plan.Lean * share), 0, 0)
			)
		end
		return true
	end

	return move
end

return StowMove
