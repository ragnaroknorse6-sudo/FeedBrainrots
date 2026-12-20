--!strict
-- Client lookup of Bubble Generators by the GeneratorId attribute the server
-- sets. Found by CollectionService tag only (never by name or position).

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local CONTRACT = Config.Bubbles.Generator

local Generators = {}

-- The generator model with this id, or nil if it isn't here (yet).
function Generators.find(id: number): Model?
	for _, instance in CollectionService:GetTagged(CONTRACT.Tag) do
		if instance:IsA("Model") and instance:GetAttribute(CONTRACT.IdAttribute) == id then
			return instance
		end
	end
	return nil
end

-- Calls `callback(model, id)` for every generator now and later, once its
-- GeneratorId attribute is set. Returns the connections to clean up.
function Generators.observe(callback: (Model, number) -> ()): { RBXScriptConnection }
	local connections: { RBXScriptConnection } = {}
	local seen: { [Model]: boolean } = {}

	local function try(instance: Instance)
		if not instance:IsA("Model") or seen[instance] then
			return
		end
		local id = instance:GetAttribute(CONTRACT.IdAttribute)
		if typeof(id) == "number" then
			seen[instance] = true
			callback(instance, id)
		end
	end

	local function watch(instance: Instance)
		try(instance)
		if not seen[instance :: any] then
			local connection: RBXScriptConnection
			connection = instance:GetAttributeChangedSignal(CONTRACT.IdAttribute):Connect(function()
				try(instance)
				if seen[instance :: any] then
					connection:Disconnect()
				end
			end)
			table.insert(connections, connection)
		end
	end

	table.insert(connections, CollectionService:GetInstanceAddedSignal(CONTRACT.Tag):Connect(watch))
	table.insert(
		connections,
		CollectionService:GetInstanceRemovedSignal(CONTRACT.Tag):Connect(function(instance)
			seen[instance :: any] = nil
		end)
	)
	for _, instance in CollectionService:GetTagged(CONTRACT.Tag) do
		watch(instance)
	end
	return connections
end

return Generators
