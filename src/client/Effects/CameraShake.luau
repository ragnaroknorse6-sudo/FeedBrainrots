--!strict
-- A short camera shake that fades out, for things that happen near the player.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local CameraShake = {}

-- Shakes if the player's character is within `range` studs of `position`.
function CameraShake.at(position: Vector3, range: number, seconds: number, studs: number)
	local character = Players.LocalPlayer.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if
		character == nil
		or humanoid == nil
		or (character:GetPivot().Position - position).Magnitude > range
	then
		return
	end
	local started = os.clock()
	local last = Vector3.zero
	local connection: RBXScriptConnection
	-- Adds only the change since last frame, so other camera offsets survive.
	connection = RunService.PreRender:Connect(function()
		local left = 1 - (os.clock() - started) / seconds
		local offset = if left > 0
			then Vector3.new(math.random() - 0.5, math.random() - 0.5, 0) * 2 * studs * left
			else Vector3.zero
		humanoid.CameraOffset += offset - last
		last = offset
		if left <= 0 or humanoid.Parent == nil then
			connection:Disconnect()
		end
	end)
end

return CameraShake
