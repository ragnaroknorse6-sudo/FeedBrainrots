import bpy
o = next(o for o in bpy.context.scene.objects if o.type == "MESH" and o.name.startswith("LunarDrakino"))
c = [o.matrix_world @ v.co for v in o.data.vertices]
print("SIZE", o.name, [round(max(p[i] for p in c) - min(p[i] for p in c), 2) for i in range(3)])
