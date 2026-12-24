--!strict
-- What the player shows on the screen: the switches of the main menu
-- (Config.Hud.Menu.Switches). The server saves a switch and sends it back; only
-- then does it change here.
--
--   HudSwitch.observe("hudMap", function(on) gui.Enabled = on end)

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local HudScale = require(script.Parent.HudScale)
local Kit = require(script.Parent.Kit)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

type Observer = (on: boolean) -> ()

local HudSwitch = {}

local settings: { [string]: any } = {}
local observers: { [string]: { Observer } } = {}
local listening = false

function HudSwitch.on(key: string): boolean
	return settings[key] == true
end

function HudSwitch.set(key: string, on: boolean)
	Net.send("SetSetting", { key = key, value = on })
end

-- Off until the profile has loaded. For the whole session: no disconnect.
function HudSwitch.observe(key: string, observer: Observer)
	if not listening then
		listening = true
		Net.listen("StateDelta", function(delta: Types.StateDelta)
			if delta.settings then
				local before = settings
				settings = delta.settings :: any
				for name, list in observers do
					if (before[name] == true) ~= (settings[name] == true) then
						for _, run in list do
							run(settings[name] == true)
						end
					end
				end
			end
		end)
	end
	local list = observers[key] or {}
	observers[key] = list
	table.insert(list, observer)
	observer(HudSwitch.on(key))
end

-- A layer for pieces that sit left of the minimap: they move into the corner
-- when the map is switched off.
function HudSwitch.besideMap(gui: ScreenGui): Frame
	local money = Config.HudPanels.Money
	local layer = Kit.frame(gui, UDim2.fromScale(1, 1))
	layer.Name = "BesideMap"
	local mapOn, nowCompact, nowScale = false, false, 1
	local function place()
		local right = if nowCompact then money.PhoneRight else money.Right
		layer.Position =
			UDim2.fromOffset(if mapOn then 0 else (right - Config.Hud.Margin) * nowScale, 0)
	end
	HudScale.observe(function(compact: boolean, scale: number)
		nowCompact, nowScale = compact, scale
		place()
	end)
	HudSwitch.observe("hudMap", function(on: boolean)
		mapOn = on
		place()
	end)
	return layer
end

return HudSwitch
