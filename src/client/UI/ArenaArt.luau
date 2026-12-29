--!strict
-- A creature's picture for the arena screens, or its name in big letters while
-- it has neither a picture nor a model.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local CreaturePicture = require(script.Parent.CreaturePicture)
local Kit = require(script.Parent.Kit)

export type ArenaArt = {
	Set: (self: ArenaArt, id: string, level: number) -> (),
	SetHidden: (self: ArenaArt, hidden: boolean) -> (),
}

local ArenaArt = {}

function ArenaArt.new(parent: Instance): ArenaArt
	local picture = CreaturePicture.new(parent)
	local name = Kit.label(parent, UDim2.fromScale(0.06, 0.2), UDim2.fromScale(0.88, 0.5), 22)
	name.TextXAlignment = Enum.TextXAlignment.Center
	return {
		Set = function(_self: ArenaArt, id: string, level: number)
			picture:Set(id, level)
			local drawn = parent:FindFirstChild("Drawn") :: ImageLabel
			local view = parent:FindFirstChild("Picture") :: ViewportFrame
			local empty = not drawn.Visible and view:FindFirstChildOfClass("Model") == nil
			name.Text = if empty then Config.Creatures[id].displayName else ""
		end,
		SetHidden = function(_self: ArenaArt, hidden: boolean)
			picture:SetHidden(hidden)
		end,
	}
end

return ArenaArt
