const fs=require('fs');const d=JSON.parse(fs.readFileSync('assets/waterpark/bridge/asset_registry.json','utf8'));
// Blender (x along, y across, z up) -> Roblox (x, z, -y)
const v=a=>`Vector3.new(${a[0]}, ${a[2]}, ${-a[1]||0})`, z=a=>`Vector3.new(${a[0]}, ${a[2]}, ${a[1]})`;
let o=`--!strict
-- Written by assets/waterpark/bridge/write_data.js from asset_registry.json; do not edit.
-- Where each mesh and each collision box of the arched bridge goes, from the
-- bridge's middle at ground level. X runs along the bridge.

return {
	Meshes = {
`;
for(const[k,m]of Object.entries(d.meshes))o+=`		${k} = { At = ${v(m.at)}, Size = ${z(m.size)} },\n`;
o+='	},\n	Boxes = {\n';
for(const b of d.collision){const[w,x,y,zz]=b.q;o+=`		{ Kind = "${b.kind}", Size = ${z(b.size)}, At = CFrame.new(${b.at[0]}, ${b.at[2]}, ${-b.at[1]||0}, ${x}, ${zz}, ${-y||0}, ${w}) },\n`}
o+='	},\n}\n';fs.writeFileSync('src/server/World/ArchedBridgeData.luau',o);
