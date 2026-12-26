--!strict
-- Gives the duel floor room: everything around it (podiums, stands, mountain, island) grows by a fifth away from the
-- middle, the floor and the creatures' spots stay. Asked for on 2026-12-25. Run in Studio (Edit) after TrimArena and
-- before BuildArenaWater; a second run does nothing. To undo: PlaceArena, TrimArena, BuildArenaWater.
local GROW = 1.2
local LAWN = 7.2 -- height of the lawns under the launch pads, which keep their size

local arena = (workspace :: any).DuelArena
if arena:GetAttribute("Spread") then
	return `already spread {arena:GetAttribute("Spread")}`
end
local O: CFrame = arena:GetPivot()
local floor = arena.Parts.DUEL_BATTLE_FLOOR
local live = arena:FindFirstChild("LiveWater")
if live then
	live:Destroy() -- BuildArenaWater makes it again
end

local function away(frame: CFrame): CFrame
	local at = O:ToObjectSpace(frame)
	return O * CFrame.new(at.Position * GROW) * at.Rotation
end
local grown = 0
for _, item in arena:GetDescendants() do
	if item:IsDescendantOf(arena.LaunchPads) then
		continue
	end
	if item:IsA("BasePart") then
		local isFloor = item:IsDescendantOf(floor) and item.Name ~= "PoolBed"
			or item.Parent == arena.Collision and math.abs(
				item.Size.X - 2 * arena:GetAttribute("FloorRadius")
			) < 1 and item.Size.Y < 5
			or item.Name:find("^DUEL_PET_") ~= nil
		if not isFloor then
			if item.Parent ~= arena.Markers or item.Name == "DUEL_LOCK_ZONE" then
				item.Size *= GROW
			end
			item.CFrame = away(item.CFrame)
			grown += 1
		end
	elseif item:IsA("Model") and item.PrimaryPart == nil and item.Parent == arena.Parts then
		item.WorldPivot = away(item.WorldPivot)
	end
end
for _, pad in arena.LaunchPads:GetChildren() do
	local at = O:PointToObjectSpace(pad:GetPivot().Position)
	local move = Vector3.new(at.X, LAWN, at.Z) * (GROW - 1)
	pad:PivotTo(pad:GetPivot() + O:VectorToWorldSpace(move))
end
arena:SetAttribute("Spread", GROW)
return `{grown} parts moved out, pivot moved {(arena:GetPivot().Position - O.Position).Magnitude}`
