--!strict
-- A painted creature's own effects and arena moves (Config.CreatureFx): finds
-- the right one, sizes it to the creature and stands it at its feet.
-- Every function returns nil when there is no such effect; use the plain one then.

local ContentProvider = game:GetService("ContentProvider")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureFxName = require(ReplicatedStorage.Shared.CreatureFxName)
local FxPlayer = require(script.Parent.FxPlayer)

local FX = Config.CreatureFx

local CreatureFx = {}

-- The creature's effects row, and its size next to its Baby at level 1.
local function look(model: Model): (typeof(FX.Creatures.Cometclaw)?, Instance?, number)
	local name = CreatureFxName.of(model)
	local folder = ReplicatedStorage:FindFirstChild(FX.Folder)
	local effects = if folder and name then folder:FindFirstChild(name) else nil
	local built = model:GetAttribute(FX.BuiltAttribute)
	local size = model:GetScale() * (if typeof(built) == "number" then built else 1)
	return if name then FX.Creatures[name] else nil, effects, size
end

local function near(at: Vector3, range: number): boolean
	local camera = Workspace.CurrentCamera
	return camera ~= nil and (camera.CFrame.Position - at).Magnitude <= range
end

-- How far a model's pivot is above its feet.
function CreatureFx.footHeight(model: Model): number
	local middle, size = model:GetBoundingBox()
	return model:GetPivot().Y - (middle.Y - size.Y / 2)
end

-- The point between its feet, facing the way it faces, level.
local function feet(model: Model, height: number): CFrame
	local pivot = model:GetPivot()
	local ahead = pivot.LookVector * Vector3.new(1, 0, 1)
	local at = pivot.Position - Vector3.yAxis * height
	return if ahead.Magnitude > 0.01 then CFrame.lookAt(at, at + ahead) else CFrame.new(at)
end

export type Attack = {
	reach: number, -- studs from the creature to the foe when it lands
	leap: boolean, -- the creature should be that close by then
}

-- An arena move from `from` (the caster's feet) to `to` (the foe's), landing in
-- `hitIn` seconds. `power` is a Config.Powers key, or "Ultimate".
function CreatureFx.attack(
	model: Model,
	power: string,
	clip: string,
	support: boolean,
	from: Vector3,
	to: Vector3,
	hitIn: number,
	delay: number
): Attack?
	local def, effects, size = look(model)
	if def == nil or effects == nil then
		return nil
	end
	local name = if power == "Ultimate" then def.ultimate else def.powers[power]
	if name == nil and not support then
		name = def.clips[clip]
	end
	local effect = if name then effects:FindFirstChild(name) else nil
	local timeline = if effect then FxPlayer.timeline(effect) else nil
	if effect == nil or timeline == nil or not near(from, FX.Range * 2) then
		return nil
	end
	local scale = size / timeline.made
	local flat = (to - from) * Vector3.new(1, 0, 1)
	local ahead = if flat.Magnitude > 0.1 then flat.Unit else Vector3.zAxis
	local reach = timeline.reach * scale
	local start = if timeline.leap then to - ahead * reach else from
	local origin = CFrame.lookAt(start, start + ahead)
	FxPlayer.play(effect, {
		origin = origin * CFrame.new(0, 0, -timeline.stand * scale),
		scale = scale,
		stretch = if timeline.leap or reach == 0 then nil else flat.Magnitude - reach,
		hitIn = hitIn,
		delay = delay,
		caster = model,
	})
	return { reach = reach, leap = timeline.leap }
end

-- When the clip's own blow falls, for playing it in step with the effect.
function CreatureFx.blow(model: Model, power: string, clip: string): number
	local def, effects = look(model)
	if def == nil or effects == nil then
		return 0
	end
	local name = if power == "Ultimate" then def.ultimate else def.powers[power] or def.clips[clip]
	local effect = if name then effects:FindFirstChild(name) else nil
	local timeline = if effect then FxPlayer.timeline(effect) else nil
	return if timeline then timeline.hit else 0
end

local function moment(model: Model, name: string?, effects: Instance?, size: number, hitIn: number?)
	local effect = if effects and name then effects:FindFirstChild(name) else nil
	local timeline = if effect then FxPlayer.timeline(effect) else nil
	if effect == nil or timeline == nil or not near(model:GetPivot().Position, FX.Range) then
		return
	end
	local height = CreatureFx.footHeight(model)
	FxPlayer.play(effect, {
		origin = feet(model, height),
		scale = size / timeline.made,
		hitIn = hitIn,
		caster = model,
		follow = function(): CFrame?
			return if model.Parent then feet(model, height) else nil
		end,
	})
end

function CreatureFx.happy(model: Model)
	local def, effects, size = look(model)
	if def then
		moment(model, def.happy, effects, size)
	end
end

function CreatureFx.newStage(model: Model)
	local def, effects, size = look(model)
	local built = model:GetAttribute(FX.BuiltAttribute)
	if def and typeof(built) == "number" then
		moment(model, def.stages[built], effects, size, FX.StageIn)
	end
end

-- The Apex aura, round the creature until stopped.
function CreatureFx.aura(model: Model): FxPlayer.Playing?
	local def, effects, size = look(model)
	local effect = if def and effects then effects:FindFirstChild(def.aura) else nil
	local timeline = if effect then FxPlayer.timeline(effect) else nil
	if effect == nil or timeline == nil then
		return nil
	end
	local height = CreatureFx.footHeight(model)
	return FxPlayer.play(effect, {
		origin = feet(model, height),
		scale = size / timeline.made,
		caster = model,
		follow = function(): CFrame?
			return if model.Parent then feet(model, height) else nil
		end,
		loop = true,
	})
end

-- Loads a creature's effects before they are needed. Waits.
function CreatureFx.preload(effects: Instance)
	ContentProvider:PreloadAsync(effects:GetDescendants())
end

return CreatureFx
