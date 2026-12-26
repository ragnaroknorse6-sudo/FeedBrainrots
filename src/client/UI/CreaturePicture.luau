--!strict
-- A picture of a creature at its growth stage. In order: that stage's drawn
-- picture (Config.Pictures.Creatures, "<model>_Stage2"), that stage's model in
-- 3D, the creature's drawn picture, its model in 3D.
--
--   local picture = CreaturePicture.new(parent)
--   picture:Set("Tacomatino", 5)   -- level, 1 if left out; does nothing if it
--                                  -- already shows that stage

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local Stage = require(ReplicatedStorage.Shared.Math.Stage)

local LOOK = Config.Index.Panel

export type CreaturePicture = {
	Set: (self: CreaturePicture, id: string, level: number?) -> (),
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
		Set = function(_self: CreaturePicture, id: string, atLevel: number?)
			local level = atLevel or 1
			local stage = Stage.def(level).id
			local key = `{id}_{stage}`
			if key == shown then
				return
			end
			local name = Config.Creatures[id].modelName
			local pictures = Config.Pictures.Creatures
			local picture = pictures[string.format(Config.StageFx.ModelFormat, name, stage)]
			local made: Model? = nil
			if picture == nil then
				made = CreatureVisuals.clonePicture(id, level, pictures[name] ~= nil)
				picture = if made then nil else pictures[name]
			end
			if model then
				model:Destroy()
				model = nil
			end
			drawn.Visible = picture ~= nil
			frame.Visible = picture == nil
			if picture then
				drawn.Image = `rbxassetid://{picture}`
			elseif made then
				made.Parent = frame
				model = made
				local box, size = made:GetBoundingBox()
				local back = size.Magnitude / 2 / math.tan(math.rad(LOOK.CameraFov / 2))
				camera.CFrame =
					CFrame.lookAt(box.Position + LOOK.CameraDirection.Unit * back, box.Position)
			else
				return -- no model yet: try again on the next Set
			end
			shown = key
		end,
	}
end

return CreaturePicture
