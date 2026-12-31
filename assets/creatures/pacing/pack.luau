-- One file to insert in Studio: Pack/Clips and Pack/Kits. lune run pack.luau <Clips.rbxm> <out.rbxm>
local fs, process, roblox = require("@lune/fs"), require("@lune/process"), require("@lune/roblox")
local pack = roblox.Instance.new("Folder")
pack.Name = "Pack"
roblox.deserializeModel(fs.readFile(process.args[1]))[1].Parent = pack
local kits = roblox.Instance.new("Folder")
kits.Name = "Kits"
kits.Parent = pack
for _, who in { "Cometclaw", "OrreryForgemaster", "LunarDrakino" } do
	local dir = "assets/creatures/" .. who .. "/vfx/kit"
	for _, f in fs.readDir(dir) do
		if f:sub(-5) == ".luau" then
			local m = roblox.Instance.new("ModuleScript")
			m.Name = f:sub(1, -6)
			m.Source = fs.readFile(dir .. "/" .. f)
			m.Parent = kits
		end
	end
end
print(#kits:GetChildren(), "kits")
fs.writeFile(process.args[2], roblox.serializeModel({ pack }))
