--!strict
-- Signs in the sky over the places the open rebirth jobs send the player to,
-- with the distance. Hidden once the player is there.
--
--   JobMarkers.show({ "Lair1", "Arena2" }) -- Config.Places keys; {} hides all

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local LOOK = Config.RebirthFx.Marker

type Marker = { gui: BillboardGui, label: TextLabel, text: string }

local JobMarkers = {}

local markers: { [string]: Marker } = {}
local shown: { [string]: boolean } = {}

local function build(placeId: string): Marker
	local spot = Instance.new("Attachment")
	spot.Name = "JobMarker_" .. placeId
	spot.Parent = Workspace.Terrain
	spot.WorldPosition = Config.Places[placeId].position + Vector3.yAxis * LOOK.Height

	local gui = Instance.new("BillboardGui")
	gui.Name = "JobMarker"
	gui.Adornee = spot
	gui.Size = LOOK.Size
	gui.AlwaysOnTop = true
	gui.ResetOnSpawn = false
	gui.Enabled = false
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Font = Config.UiTheme.Fonts.Title
	label.TextColor3 = LOOK.Color
	label.TextStrokeTransparency = 0
	label.TextScaled = true
	label.Parent = gui
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	return { gui = gui, label = label, text = "" }
end

local function refresh()
	local character = Players.LocalPlayer.Character
	local root = if character then character.PrimaryPart else nil
	for placeId, marker in markers do
		local place = Config.Places[placeId]
		local distance = if root then (root.Position - place.position).Magnitude else 0
		local on = shown[placeId] == true and root ~= nil and distance > place.radius
		marker.gui.Enabled = on
		if on then
			local studs = math.floor(distance / LOOK.RoundTo + 0.5) * LOOK.RoundTo
			local text = string.format(LOOK.Text, place.name, studs)
			if text ~= marker.text then
				marker.text = text
				marker.label.Text = text
			end
		end
	end
end

function JobMarkers.show(placeIds: { string })
	table.clear(shown)
	for _, placeId in placeIds do
		shown[placeId] = true
		if markers[placeId] == nil then
			markers[placeId] = build(placeId)
		end
	end
	refresh()
end

-- Yields: keeps the distances fresh.
function JobMarkers.run()
	while true do
		task.wait(LOOK.RefreshSeconds)
		if next(shown) ~= nil then
			refresh()
		end
	end
end

return JobMarkers
