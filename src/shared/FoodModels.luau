--!strict
-- The food props (step 2.6a): held, thrown and falling from the sky. Looks for
-- the food's model in ReplicatedStorage (Config.Feed.Models); a food without
-- one gets a coloured ball.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(script.Parent.Config)

local FEED = Config.Feed

local FoodModels = {}

-- A new unparented part that touches nothing and weighs nothing, `scale` times
-- the size it has in a hand. A model of several pieces comes back as its
-- invisible box with the pieces welded to it; `at` places all of them, which a
-- picture needs because welds do nothing inside a ViewportFrame.
function FoodModels.make(foodId: string, scale: number?, at: CFrame?): BasePart
	local size = scale or 1
	local folder = ReplicatedStorage:FindFirstChild(FEED.ModelFolder)
	local name = FEED.Models[foodId]
	local template = if folder and name then folder:FindFirstChild(name) else nil
	local part: BasePart
	if template and template:IsA("BasePart") then
		part = template:Clone()
		part.Size = template.Size * size
		part.CFrame = at or CFrame.identity
		for _, piece in part:GetChildren() do
			if not piece:IsA("BasePart") then
				continue
			end
			local offset = template.CFrame:ToObjectSpace(piece.CFrame)
			offset = offset.Rotation + offset.Position * size
			piece:ClearAllChildren()
			piece.Size *= size
			piece.CFrame = part.CFrame * offset
			piece.Anchored = false
			local weld = Instance.new("Weld")
			weld.Part0, weld.Part1, weld.C0 = part, piece, offset
			weld.Parent = piece
		end
	else
		local ball = Instance.new("Part")
		ball.Shape = Enum.PartType.Ball
		ball.Size = FEED.HandleSize * size
		ball.Color = FEED.HandleColors[foodId] or FEED.DefaultHandleColor
		ball.Material = Enum.Material.SmoothPlastic
		ball.CFrame = at or CFrame.identity
		part = ball
	end
	part.Anchored = false
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.Massless = true
	return part
end

return FoodModels
