--!strict
-- Moves the on-screen buttons and labels into the phone layout of
-- Config.CompactHud on short screens, and back on tall ones.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local HUD = Config.CompactHud
local SCALE_NAME = "CompactScale"

type Item = {
	object: GuiObject,
	entry: typeof(HUD.Entries[1]),
	position: UDim2,
	size: UDim2,
	scale: UIScale?,
}

local CompactHudController = {}

local items: { Item } = {}
local compact = false

local function apply(item: Item)
	local entry = item.entry
	item.object.Position = if compact then entry.position else item.position
	item.object.Size = if compact and entry.size then entry.size else item.size
	if item.scale and entry.scale then
		item.scale.Scale = if compact then entry.scale else 1
	end
end

local function refresh()
	local camera = Workspace.CurrentCamera
	if not camera or camera.ViewportSize.Y <= 1 then
		return -- not laid out yet
	end
	local now = camera.ViewportSize.Y <= HUD.MaxHeight
	if now == compact then
		return
	end
	compact = now
	for _, item in items do
		apply(item)
	end
end

local function add(playerGui: Instance, entry: typeof(HUD.Entries[1]))
	local object = playerGui:WaitForChild(entry.gui):WaitForChild(entry.child)
	if not object:IsA("GuiObject") then
		return
	end
	local scale: UIScale? = nil
	if entry.scale then
		local made = Instance.new("UIScale")
		made.Name = SCALE_NAME
		made.Parent = object
		scale = made
	end
	local item: Item = {
		object = object,
		entry = entry,
		position = object.Position,
		size = object.Size,
		scale = scale,
	}
	table.insert(items, item)
	apply(item)
end

function CompactHudController.start()
	local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")
	for _, entry in HUD.Entries do
		task.spawn(add, playerGui, entry)
	end

	local sizeChanged: RBXScriptConnection? = nil
	local function watch()
		if sizeChanged then
			sizeChanged:Disconnect()
			sizeChanged = nil
		end
		local camera = Workspace.CurrentCamera
		if camera then
			sizeChanged = camera:GetPropertyChangedSignal("ViewportSize"):Connect(refresh)
		end
		refresh()
	end
	Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watch)
	watch()
end

return CompactHudController
