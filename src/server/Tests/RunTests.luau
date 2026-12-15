--!strict
-- Minimal unit-test runner (no test framework is installed). Finds every
-- ModuleScript named "<Module>.spec" under ReplicatedStorage.Shared and
-- ServerScriptService.Server and runs it. The Loader never loads this
-- folder, so nothing here runs in a normal game.
--
-- A spec returns function(t), calling t.test(name, fn) per case and
-- asserting with t.expect: equal, near, truthy, falsy, throws.
--
-- Run during a Studio playtest, on the server (command bar in Server view,
-- or the MCP execute_luau tool):
--   require(game.ServerScriptService.Server.Tests.RunTests)()
-- Optional filter: RunTests("BubblePath") runs only matching specs.
-- Prints [PASS]/[FAIL] lines and a [SUMMARY]; returns the totals.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

export type Totals = { run: number, passed: number, failed: number }

local function show(value: unknown): string
	return if typeof(value) == "string" then string.format("%q", value) else tostring(value)
end

local expect = {}

function expect.equal(actual: unknown, expected: unknown)
	if actual ~= expected then
		error(`expected {show(expected)}, got {show(actual)}`, 2)
	end
end

function expect.near(actual: number, expected: number, tolerance: number?)
	local tol = tolerance or 1e-6
	if math.abs(actual - expected) > tol then
		error(`expected {show(actual)} within {tol} of {show(expected)}`, 2)
	end
end

function expect.truthy(value: unknown)
	if not value then
		error(`expected truthy, got {show(value)}`, 2)
	end
end

function expect.falsy(value: unknown)
	if value then
		error(`expected falsy, got {show(value)}`, 2)
	end
end

function expect.throws(fn: () -> ()): string
	local ok, err = pcall(fn)
	if ok then
		error("expected the function to throw", 2)
	end
	return tostring(err)
end

local function specsUnder(root: Instance, into: { ModuleScript })
	for _, descendant in root:GetDescendants() do
		if descendant:IsA("ModuleScript") and descendant.Name:sub(-5) == ".spec" then
			table.insert(into, descendant)
		end
	end
end

return function(filter: string?): Totals
	local specs: { ModuleScript } = {}
	specsUnder(ReplicatedStorage:WaitForChild("Shared"), specs)
	specsUnder(ServerScriptService:WaitForChild("Server"), specs)
	table.sort(specs, function(a, b)
		return a:GetFullName() < b:GetFullName()
	end)

	local totals: Totals = { run = 0, passed = 0, failed = 0 }
	for _, spec in specs do
		if filter == nil or spec.Name:find(filter, 1, true) then
			local t = { expect = expect }
			function t.test(name: string, fn: () -> ())
				totals.run += 1
				local ok, err = pcall(fn)
				if ok then
					totals.passed += 1
					print(`[PASS] {spec.Name} > {name}`)
				else
					totals.failed += 1
					warn(`[FAIL] {spec.Name} > {name} | {err}`)
				end
			end
			local ok, err = pcall(function()
				(require(spec) :: any)(t)
			end)
			if not ok then
				totals.run += 1
				totals.failed += 1
				warn(`[FAIL] {spec.Name} | could not run: {err}`)
			end
		end
	end
	print(`[SUMMARY] {totals.run} run, {totals.passed} passed, {totals.failed} failed`)
	return totals
end
