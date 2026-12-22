--!strict
-- Closes one hand of a character into a fist, and opens it again. A Roblox
-- hand is one mesh with no finger joints, so the hand is hidden and a fist
-- (Config.Clench) is welded in its place. Visual and local only.
--
--   local hand = Clench.new(character, "LeftHand", "LeftGripAttachment", "Left", "Grip")
--   if hand then hand:set(true) ... hand:destroy() end

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local CLENCH = Config.Clench

export type Clench = {
	set: (self: Clench, closed: boolean) -> (),
	destroy: (self: Clench) -> (),
}

local Clench = {}

-- `side` is Config.Clench.Left or .Right; `shape` a key of Config.Clench.Shapes.
-- nil if the hand or the fist is missing: the hand then just stays open.
function Clench.new(
	character: Model,
	handName: string,
	gripName: string,
	side: string,
	shape: string
): Clench?
	local hand = character:FindFirstChild(handName)
	local grip = if hand then hand:FindFirstChild(gripName) else nil
	local folder = ReplicatedStorage:FindFirstChild(CLENCH.Folder)
	local template = if folder then folder:FindFirstChild(`{side}_{shape}`) else nil
	if template == nil or not template:IsA("BasePart") then
		warn(`[Clench] no {side}_{shape} fist; run assets/characters/fist_setup in Studio`)
		return nil
	end
	if hand == nil or not hand:IsA("BasePart") or grip == nil or not grip:IsA("Attachment") then
		return nil
	end

	local fist = template:Clone()
	fist.Name = `{handName}Fist`
	fist.Color = hand.Color
	fist.Transparency = 1
	local weld = Instance.new("Weld")
	weld.Part0 = hand
	weld.Part1 = fist
	weld.C0 = grip.CFrame * CFrame.Angles(0, 0, math.rad(CLENCH.Rolls[shape] or 0))
	weld.C1 = fist.PivotOffset
	weld.Parent = fist
	fist.Parent = character
	-- The avatar's colours can arrive after the bow does.
	local recolour = hand:GetPropertyChangedSignal("Color"):Connect(function()
		fist.Color = hand.Color
	end)

	local open = hand.Transparency
	local isClosed = false
	local clench = {} :: Clench

	function clench.set(_self: Clench, closed: boolean)
		if closed == isClosed then
			return
		end
		isClosed = closed
		if closed then
			open = hand.Transparency
			fist.Transparency = open
			hand.Transparency = 1
		else
			fist.Transparency = 1
			hand.Transparency = open
		end
	end

	function clench.destroy(self: Clench)
		self:set(false)
		recolour:Disconnect()
		fist:Destroy()
	end

	return clench
end

return Clench
