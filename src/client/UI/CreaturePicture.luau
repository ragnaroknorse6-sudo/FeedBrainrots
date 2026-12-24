--!strict
-- A picture of a creature: the drawn one (Config.Pictures.Creatures), or its
-- model in 3D while it has none.
--
--   local picture = CreaturePicture.new(parent)
--   picture:Set("Tacomatino")   -- does nothing if it already shows that one

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)

local LOOK = Config.Index.Panel

export type CreaturePicture = {
	Set: (self: CreaturePicture, id: string) -> (),
	SetHidden: (self: CreaturePicture, hidden: boolean) -> (), -- a black shape
}

local CreaturePicture = {}

function CreaturePicture.new(parent: Instance): CreaturePicture
	local frame = Instance.new("ViewportFrame")
	frame.Name = "Picture"
	frame.BackgroundTransparency = 1
	frame.Size = UDim2.fromScale(1, 1)
	local camera = Instance.new("Camera")
	camera.FieldOfView = LOOK.CameraFov
	camera.Parent = frame
	frame.CurrentCamera = camera
	frame.Parent = parent

	local drawn = Instance.new("ImageLabel")
	drawn.Name = "Drawn"
	drawn.BackgroundTransparency = 1
	drawn.Size = UDim2.fromScale(1, 1)
	drawn.ScaleType = Enum.ScaleType.Fit
	drawn.Visible = false
	drawn.Parent = parent

	local shown: string? = nil
	local model: Model? = nil
	return {
		SetHidden = function(_self: CreaturePicture, hidden: boolean)
			local color = if hidden then Color3.new() else Color3.new(1, 1, 1)
			drawn.ImageColor3 = color
			frame.ImageColor3 = color
		end,
		Set = function(_self: CreaturePicture, id: string)
			local picture = Config.Pictures.Creatures[Config.Creatures[id].modelName]
			drawn.Visible = picture ~= nil
			frame.Visible = picture == nil
			if picture then
				drawn.Image = `rbxassetid://{picture}`
				return
			end
			local folder = ReplicatedStorage:FindFirstChild(Config.Bubbles.CreatureModelsFolder)
			local source = if folder
				then folder:FindFirstChild(Config.Creatures[id].modelName)
				else nil
			if id == shown or source == nil or not source:IsA("Model") then
				return
			end
			shown = id
			if model then
				model:Destroy()
			end
			local made = source:Clone()
			CreatureVisuals.applyColours(made, id)
			made.Parent = frame
			model = made
			local box, size = made:GetBoundingBox()
			local back = size.Magnitude / 2 / math.tan(math.rad(LOOK.CameraFov / 2))
			camera.CFrame =
				CFrame.lookAt(box.Position + LOOK.CameraDirection.Unit * back, box.Position)
		end,
	}
end

return CreaturePicture
