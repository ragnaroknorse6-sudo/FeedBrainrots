--!strict
-- Typed signal for events between modules (e.g. CreatureLeveled, CashChanged),
-- so systems talk through events instead of reaching into each other.
--
--   local Leveled = Signal.new() :: Signal.Signal<string, number>
--   local conn = Leveled:Connect(function(uid, level) ... end)
--   Leveled:Fire(uid, 3)
--   conn:Disconnect()
--
-- Each handler runs in its own thread, so one erroring or yielding handler
-- does not stop the others. Handler order is not guaranteed.
-- Connections live in a linked list: disconnecting during Fire is safe, and
-- Fire itself allocates nothing.

export type Connection = {
	Connected: boolean,
	Disconnect: (self: Connection) -> (),
}

export type Signal<T...> = {
	Connect: (self: Signal<T...>, callback: (T...) -> ()) -> Connection,
	Once: (self: Signal<T...>, callback: (T...) -> ()) -> Connection,
	Wait: (self: Signal<T...>) -> T...,
	Fire: (self: Signal<T...>, T...) -> (),
	DisconnectAll: (self: Signal<T...>) -> (),
	Destroy: (self: Signal<T...>) -> (),
}

type Node<T...> = {
	callback: (T...) -> (),
	next: Node<T...>?,
	connection: Connection,
}

local Signal = {}

function Signal.new<T...>(): Signal<T...>
	local head: Node<T...>? = nil

	local function connect(callback: (T...) -> ()): Connection
		local node: Node<T...>
		local connection: Connection = {
			Connected = true,
			Disconnect = function(self: Connection)
				if not self.Connected then
					return
				end
				self.Connected = false
				-- Unlink the node but keep its `next`, so a Fire that is
				-- currently standing on it can still walk to the rest.
				if head == node then
					head = node.next
					return
				end
				local previous = head
				while previous and previous.next ~= node do
					previous = previous.next
				end
				if previous then
					previous.next = node.next
				end
			end,
		}
		node = { callback = callback, next = head, connection = connection }
		head = node
		return connection
	end

	local signal: Signal<T...> = {
		Connect = function(_self: Signal<T...>, callback: (T...) -> ()): Connection
			return connect(callback)
		end,

		Once = function(_self: Signal<T...>, callback: (T...) -> ()): Connection
			local connection: Connection
			connection = connect(function(...: T...)
				connection:Disconnect()
				callback(...)
			end)
			return connection
		end,

		Wait = function(self: Signal<T...>): T...
			local thread = coroutine.running()
			self:Once(function(...: T...)
				task.spawn(thread, ...)
			end)
			return coroutine.yield()
		end,

		Fire = function(_self: Signal<T...>, ...: T...)
			local node = head
			while node do
				if node.connection.Connected then
					task.spawn(node.callback, ...)
				end
				node = node.next
			end
		end,

		DisconnectAll = function(_self: Signal<T...>)
			local node = head
			while node do
				node.connection.Connected = false
				node = node.next
			end
			head = nil
		end,

		Destroy = function(self: Signal<T...>)
			self:DisconnectAll()
		end,
	}

	return signal
end

return Signal
