--!strict
-- Two-phase module loader shared by the server and client entry points.
--
-- 1. Require every ModuleScript in the folder, sorted by name so the order is
--    the same on every run.
-- 2. Call init() on every module, in that order. init() must not yield: it
--    wires dependencies, creates instances and connects signals.
-- 3. Only after every init() has finished, call start() on every module in its
--    own thread. start() is where long-running loops live.
--
-- Because all init() calls finish before any start() runs, a module can
-- safely use another module from start() without caring about load order.

type Lifecycle = {
	init: (() -> ())?,
	start: (() -> ())?,
}

type Entry = {
	name: string,
	module: Lifecycle,
}

local Loader = {}

local function byName(a: ModuleScript, b: ModuleScript): boolean
	return a.Name < b.Name
end

local function collect(folder: Instance): { ModuleScript }
	local modules: { ModuleScript } = {}
	for _, child in folder:GetChildren() do
		if child:IsA("ModuleScript") then
			table.insert(modules, child :: ModuleScript)
		end
	end
	table.sort(modules, byName)
	return modules
end

local function load(moduleScript: ModuleScript, label: string): Lifecycle
	local ok, result = pcall(require, moduleScript)
	if not ok then
		error(`[{label}] failed to require {moduleScript.Name}: {result}`, 0)
	end
	if typeof(result) ~= "table" then
		error(`[{label}] {moduleScript.Name} must return a table, got {typeof(result)}`, 0)
	end
	for _, key in { "init", "start" } do
		local value = result[key]
		if value ~= nil and typeof(value) ~= "function" then
			error(`[{label}] {moduleScript.Name}.{key} must be a function`, 0)
		end
	end
	return result :: Lifecycle
end

-- Loads every ModuleScript directly inside `folder` and runs the two phases.
-- `label` prefixes log and error messages ("Server" or "Client").
function Loader.run(folder: Instance, label: string)
	local entries: { Entry } = {}
	for _, moduleScript in collect(folder) do
		table.insert(entries, { name = moduleScript.Name, module = load(moduleScript, label) })
	end

	for _, entry in entries do
		local init = entry.module.init
		if init then
			local ok, err = xpcall(init, debug.traceback)
			if not ok then
				error(`[{label}] {entry.name}.init failed:\n{err}`, 0)
			end
		end
	end

	for _, entry in entries do
		local start = entry.module.start
		if start then
			task.spawn(start)
		end
	end

	print(`[{label}] loaded {#entries} module(s)`)
end

return Loader
