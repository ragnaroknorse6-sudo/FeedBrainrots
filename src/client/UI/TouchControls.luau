--!strict
-- Hides Roblox's thumbstick and jump button while something else needs the
-- screen, so a touch meant for a window never walks the player. Several
-- owners can ask at once: the controls are back when none is left.

local GuiService = game:GetService("GuiService")

local TouchControls = {}

local owners: { [string]: boolean } = {}
local watchers: { [string]: { (boolean) -> () } } = {}

function TouchControls.hide(owner: string, hidden: boolean)
	if (owners[owner] == true) == hidden then
		return
	end
	owners[owner] = if hidden then true else nil
	GuiService.TouchControlsEnabled = next(owners) == nil
	for _, watcher in watchers[owner] or {} do
		watcher(hidden)
	end
end

function TouchControls.isHiddenBy(owner: string): boolean
	return owners[owner] == true
end

-- Calls `watcher` when `owner` starts or stops hiding the controls. For the
-- whole session: there is no disconnect.
function TouchControls.watch(owner: string, watcher: (boolean) -> ())
	local list = watchers[owner] or {}
	watchers[owner] = list
	table.insert(list, watcher)
end

return TouchControls
