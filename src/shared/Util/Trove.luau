--!strict
-- Owns everything a system or object creates (connections, instances,
-- threads, cleanup functions, other troves and signals) so one Clean() call
-- releases all of it. Use one Trove per thing with a lifetime: a player's
-- session, a spawned creature, a steal in progress.
--
--   local trove = Trove.new()
--   trove:Connect(part.Touched, onTouched)
--   trove:Add(model)
--   trove:Add(function() print("cleaned") end)
--   trove:Clean() -- disconnects, destroys, calls, in reverse order

export type Trove = {
	Add: <T>(self: Trove, item: T) -> T,
	Connect: (
		self: Trove,
		signal: RBXScriptSignal,
		callback: (...any) -> ()
	) -> RBXScriptConnection,
	Extend: (self: Trove) -> Trove,
	Remove: (self: Trove, item: any) -> boolean,
	Clean: (self: Trove) -> (),
	Destroy: (self: Trove) -> (),
}

local Trove = {}

local function isSupported(item: any): boolean
	local kind = typeof(item)
	if
		kind == "RBXScriptConnection"
		or kind == "Instance"
		or kind == "function"
		or kind == "thread"
	then
		return true
	end
	if kind == "table" then
		return typeof(item.Destroy) == "function" or typeof(item.Disconnect) == "function"
	end
	return false
end

local function cleanupItem(item: any)
	local kind = typeof(item)
	if kind == "RBXScriptConnection" then
		item:Disconnect()
	elseif kind == "Instance" then
		item:Destroy()
	elseif kind == "function" then
		item()
	elseif kind == "thread" then
		-- A thread cannot cancel itself.
		if coroutine.running() ~= item then
			task.cancel(item)
		end
	elseif kind == "table" then
		if typeof(item.Destroy) == "function" then
			item:Destroy()
		else
			item:Disconnect()
		end
	end
end

function Trove.new(): Trove
	local items: { any } = {}
	local cleaning = false

	local trove: Trove
	trove = {
		Add = function<T>(_self: Trove, item: T): T
			if cleaning then
				error("[Trove] cannot Add while cleaning", 2)
			end
			if not isSupported(item) then
				error(`[Trove] cannot track a value of type {typeof(item)}`, 2)
			end
			table.insert(items, item)
			return item
		end,

		Connect = function(
			self: Trove,
			signal: RBXScriptSignal,
			callback: (...any) -> ()
		): RBXScriptConnection
			return self:Add(signal:Connect(callback))
		end,

		Extend = function(self: Trove): Trove
			return self:Add(Trove.new())
		end,

		-- Stops tracking `item` and cleans it now. Returns false if not found.
		Remove = function(_self: Trove, item: any): boolean
			local index = table.find(items, item)
			if index == nil then
				return false
			end
			table.remove(items, index)
			cleanupItem(item)
			return true
		end,

		Clean = function(_self: Trove)
			if cleaning then
				return
			end
			cleaning = true
			-- Newest first, so later items that depend on earlier ones go first.
			while #items > 0 do
				cleanupItem(table.remove(items))
			end
			cleaning = false
		end,

		Destroy = function(self: Trove)
			self:Clean()
		end,
	}
	return trove
end

return Trove
