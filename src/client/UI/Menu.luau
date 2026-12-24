--!strict
-- What the main menu can open. Each window's controller registers itself;
-- MenuController draws the menu from Config.Hud.Menu.
--
--   local entry = Menu.button("Daily", function() panel:Toggle() end)
--   entry:SetDot(ready)      -- counts on the menu button
--   entry:SetBadge(3)

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Signal = require(ReplicatedStorage.Shared.Util.Signal)

export type Entry = {
	badge: number,
	note: string, -- a few letters on its tile, such as 6/19
	visible: boolean,
	SetDot: (self: Entry, on: boolean) -> (),
	SetBadge: (self: Entry, count: number) -> (),
	SetNote: (self: Entry, note: string) -> (),
	SetVisible: (self: Entry, visible: boolean) -> (),
}

local Menu = {}

-- An entry was added, shown, hidden or its badge changed.
Menu.Changed = Signal.new() :: Signal.Signal<>
-- Something asks for the menu itself (a window's back button).
Menu.Requested = Signal.new() :: Signal.Signal<>

local entries: { [string]: Entry } = {}
local openers: { [string]: () -> () } = {}

function Menu.button(id: string, open: () -> ()): Entry
	local entry: Entry
	entry = {
		badge = 0,
		note = "",
		visible = true,
		SetBadge = function(self: Entry, count: number)
			if self.badge ~= count then
				self.badge = count
				Menu.Changed:Fire()
			end
		end,
		SetDot = function(self: Entry, on: boolean)
			self:SetBadge(if on then 1 else 0)
		end,
		SetNote = function(self: Entry, note: string)
			if self.note ~= note then
				self.note = note
				Menu.Changed:Fire()
			end
		end,
		SetVisible = function(self: Entry, visible: boolean)
			if self.visible ~= visible then
				self.visible = visible
				Menu.Changed:Fire()
			end
		end,
	}
	entries[id] = entry
	openers[id] = open
	Menu.Changed:Fire()
	return entry
end

function Menu.get(id: string): Entry?
	return entries[id]
end

function Menu.open(id: string)
	local open = openers[id]
	if open then
		open()
	end
end

function Menu.request()
	Menu.Requested:Fire()
end

return Menu
