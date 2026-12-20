"""Skeleton + skinned Roblox meshes for the Sun & Moon King. Run inside Blender after build.py.

One mesh per colour (as in export.py), every vertex weighted by where it came from, then
decimated. Everything goes in COL_SunMoonKing_Rig, inside COL_SunMoonKing.
"""
import bpy, bmesh, math
from mathutils import Vector

ARM_NAME = "SunMoonKing_Rig"
W_DIR = r"C:/Users/Krishive/Downloads/FeedBrainrots/assets/creatures/SunMoonKing/work"

# colour grouping and triangle budgets are shared with the static export
src = open(f"{W_DIR}/export.py", encoding="utf-8").read()
tables = {}
exec(src[src.index("PART_OF = {"):src.index('old = bpy.data.collections')], tables)
PART_OF, BUDGET = tables["PART_OF"], tables["BUDGET"]


def drop_collection(name):
    col = bpy.data.collections.get(name)
    if not col:
        return
    for o in list(col.objects):
        data = o.data
        bpy.data.objects.remove(o, do_unlink=True)
        if isinstance(data, bpy.types.Mesh):
            bpy.data.meshes.remove(data)
        elif isinstance(data, bpy.types.Armature):
            bpy.data.armatures.remove(data)
    bpy.data.collections.remove(col)


drop_collection("COL_SunMoonKing_Export")   # static parts: regenerate any time with export.py
drop_collection("COL_SunMoonKing_Rig")
root_col = bpy.data.collections["COL_SunMoonKing"]
col = bpy.data.collections.new("COL_SunMoonKing_Rig")
root_col.children.link(col)

# ------------------------------------------------------------------ skeleton
SIDES = {-1: "Sun", 1: "Moon"}
SHOULDER = {s: Vector((s * 0.50, 0.02, 2.90)) for s in SIDES}
ELBOW = {s: Vector((s * 1.19, -0.17, 2.45)) for s in SIDES}
WRIST = {-1: Vector((-1.50, -0.50, 2.66)), 1: Vector((1.52, -0.52, 2.66))}
FINGERS = {s: Vector((s * 0.45, -0.89, 0.05)).normalized() for s in SIDES}
ORB = {-1: Vector((-1.639, -0.726, 3.331)), 1: Vector((1.639, -0.736, 3.141))}

BONES = [  # name, parent, head, tail
    ("Root", None, (0, 0, 0), (0, 0, 0.3)),
    ("Body", "Root", (0, 0, 0.35), (0, 0, 1.2)),
    ("Hips", "Body", (0, 0, 1.2), (0, 0, 2.0)),
    ("Spine", "Hips", (0, 0, 2.0), (0, 0, 2.6)),
    ("Chest", "Spine", (0, 0, 2.6), (0, 0, 3.2)),
    ("Head", "Chest", (0, 0, 3.22), (0, 0, 4.8)),
    ("Jaw", "Head", (-0.17, -0.70, 3.50), (-0.17, -0.95, 3.42)),
    ("Crown", "Head", (0, 0, 4.9), (0, 0, 5.45)),
    ("Stars", "Crown", (0, 0, 5.6), (0, 0, 6.0)),
    ("RobeFront", "Hips", (0, -0.6, 1.7), (0, -1.0, 0.45)),
    ("RobeBack", "Hips", (0, 0.6, 1.7), (0, 1.0, 0.45)),
    ("RobeSun", "Hips", (-0.7, 0, 1.7), (-1.2, 0, 0.45)),
    ("RobeMoon", "Hips", (0.7, 0, 1.7), (1.2, 0, 0.45)),
]
for s, tag in SIDES.items():
    BONES += [
        (f"{tag}UpperArm", "Chest", SHOULDER[s], ELBOW[s]),
        (f"{tag}LowerArm", f"{tag}UpperArm", ELBOW[s], WRIST[s]),
        (f"{tag}Hand", f"{tag}LowerArm", WRIST[s], WRIST[s] + FINGERS[s] * 0.4),
        (f"{tag}Orb", "Chest", ORB[s], ORB[s] + Vector((0, 0, 0.3))),
        (f"{tag}Foot", "Root", (s * 0.47, -0.93, 0.2), (s * 0.47, -1.3, 0.2)),
    ]

arm_data = bpy.data.armatures.new(ARM_NAME)
arm = bpy.data.objects.new(ARM_NAME, arm_data)
col.objects.link(arm)
vl = bpy.context.view_layer
vl.objects.active = arm
arm.select_set(True)
bpy.ops.object.mode_set(mode="EDIT")
for name, parent, head, tail in BONES:
    b = arm_data.edit_bones.new(name)
    b.head, b.tail = Vector(head), Vector(tail)
    if parent:
        b.parent = arm_data.edit_bones[parent]
bpy.ops.object.mode_set(mode="OBJECT")
arm.show_in_front = False


# ------------------------------------------------------------------ weights
def smooth(a, b, x):
    t = min(max((x - a) / (b - a), 0.0), 1.0)
    return t * t * (3 - 2 * t)


def mix(a, b, t):
    out = {}
    for k, v in a.items():
        out[k] = out.get(k, 0) + v * (1 - t)
    for k, v in b.items():
        out[k] = out.get(k, 0) + v * t
    return out


def robe_weights(p):
    z = p.z
    if z >= 2.3:
        return mix({"Spine": 1}, {"Chest": 1}, smooth(2.3, 2.9, z))
    base = mix({"Hips": 1}, {"Spine": 1}, smooth(1.4, 2.3, z))
    h = smooth(1.75, 0.35, z)                       # how much the hem bones take over
    if h <= 0:
        return base
    # angle 0 = front (-Y); the four squared terms always sum to 1
    r = math.hypot(p.x, p.y) or 1.0
    sx, cy = p.x / r, -p.y / r
    hem = {"RobeFront" if cy > 0 else "RobeBack": cy * cy, "RobeMoon" if sx > 0 else "RobeSun": sx * sx}
    return mix(base, hem, h)


def cape_weights(p):
    tag = "Sun" if p.x < 0 else "Moon"
    a = 0.35 * smooth(0.55, 1.0, abs(p.x)) * smooth(3.12, 2.72, p.z)
    return mix({"Chest": 1}, {f"{tag}UpperArm": 1}, a)


def arm_weights(p, s):
    tag = SIDES[s]
    l1 = (ELBOW[s] - SHOULDER[s]).length

    def along(a, b):
        ab = b - a
        t = min(max((p - a).dot(ab) / ab.length_squared, 0), 1)
        return (p - (a + ab * t)).length, t * ab.length

    d1, t1 = along(SHOULDER[s], ELBOW[s])
    d2, t2 = along(ELBOW[s], WRIST[s])
    d = t1 if d1 <= d2 else l1 + t2
    if d < 0.40:
        return mix({"Chest": 1}, {f"{tag}UpperArm": 1}, smooth(0.04, 0.40, d))
    return mix({f"{tag}UpperArm": 1}, {f"{tag}LowerArm": 1}, smooth(l1 - 0.2, l1 + 0.2, d))


def hand_weights(p, s):
    tag = SIDES[s]
    t = smooth(-0.12, 0.05, (p - WRIST[s]).dot(FINGERS[s]))
    return mix({f"{tag}LowerArm": 1}, {f"{tag}Hand": 1}, t)


def jaw_weights(p):
    u = max(-1.0, min(0.0, p.x / 0.37))
    top = 3.665 - 0.055 * (1 - u * u)
    j = min(max((top - p.z) / max(0.05, top - 3.385), 0), 1) * smooth(0.04, -0.02, p.x)
    return mix({"Head": 1}, {"Jaw": 1}, j)


def weights_for(ob, p):
    name = ob.name.replace("SMK_", "")
    group = ob.users_collection[0].name.replace("SMK_", "")
    s = -1 if ("Sun" in name) else (1 if "Moon" in name else (-1 if p.x < 0 else 1))
    if name in ("MouthOpen", "Tongue", "MouthRim"):
        return jaw_weights(p)
    if group in ("Head", "Face"):
        return {"Head": 1}
    if group in ("Crown", "CrownTrim", "CrownMoon"):
        return {"Crown": 1}
    if group == "Stars":
        return {"Stars": 1}
    if group in ("Cape", "CapeTrim") or name.startswith("Cape"):
        return cape_weights(p)
    if name.startswith("CuffDot") or name.startswith("Cuff"):
        return {f"{SIDES[s]}LowerArm": 1}
    if group == "Arms":
        return arm_weights(p, s)
    if group == "Hands":
        return hand_weights(p, s)
    if group in ("SunOrb", "MoonOrb"):
        return {group: 1}
    if group == "Feet":
        return {f"{SIDES[s]}Foot": 1}
    return robe_weights(p)


# ------------------------------------------------------------------ meshes
bpy.context.view_layer.update()
dg = bpy.context.evaluated_depsgraph_get()
sources = []
for c in root_col.children:
    if c.name.startswith("SMK_") and c.name != "SMK_HiddenBody":
        sources += [o for o in c.objects if o.type == "MESH"]

buckets = {}
for ob in sources:
    ev = ob.evaluated_get(dg)
    me = ev.to_mesh()
    cache = {}
    for poly in me.polygons:
        mat = me.materials[poly.material_index].name.replace("SMK_", "")
        verts, faces, wts, index = buckets.setdefault(PART_OF[mat], ([], [], [], {}))
        face = []
        for vi in poly.vertices:
            key = (ob.name, vi)
            if key not in index:
                index[key] = len(verts)
                if vi not in cache:
                    p = ob.matrix_world @ me.vertices[vi].co
                    cache[vi] = (p, weights_for(ob, p))
                verts.append(cache[vi][0])
                wts.append(cache[vi][1])
            face.append(index[key])
        faces.append(face)
    ev.to_mesh_clear()

bone_names = [b[0] for b in BONES]
parts, unweighted = [], 0
for part, (verts, faces, wts, _) in sorted(buckets.items()):
    mat = bpy.data.materials["SMK_" + next(k for k, v in PART_OF.items() if v == part)]
    me = bpy.data.meshes.new(f"SunMoonKing_{part}")
    me.from_pydata([tuple(v) for v in verts], [], faces)
    me.update()
    me.materials.append(mat)
    ob = bpy.data.objects.new(f"SunMoonKing_{part}", me)
    col.objects.link(ob)
    used = [n for n in bone_names if any(w.get(n, 0) > 0.001 for w in wts)]
    groups = {n: ob.vertex_groups.new(name=n) for n in used}
    for i, w in enumerate(wts):
        for n, v in w.items():
            if v > 0.001:
                groups[n].add([i], v, "REPLACE")
    bm = bmesh.new()
    bm.from_mesh(me)
    bmesh.ops.triangulate(bm, faces=bm.faces)
    bm.to_mesh(me)
    bm.free()
    budget = BUDGET.get(part, 800)
    if len(me.polygons) > budget:
        mod = ob.modifiers.new("Decimate", "DECIMATE")
        mod.ratio = budget / len(me.polygons)
        dg = bpy.context.evaluated_depsgraph_get()
        low = bpy.data.meshes.new_from_object(ob.evaluated_get(dg), preserve_all_data_layers=True, depsgraph=dg)
        ob.modifiers.clear()
        ob.data = low
        bpy.data.meshes.remove(me)
        low.name = f"SunMoonKing_{part}"
    # Roblox allows 4 bone influences per vertex; keep them normalised
    names = [g.name for g in ob.vertex_groups]
    for v in ob.data.vertices:
        pairs = sorted(((g.group, g.weight) for g in v.groups), key=lambda x: -x[1])
        keep = pairs[:4]
        total = sum(w for _, w in keep)
        for gi, _ in pairs[4:]:
            ob.vertex_groups[gi].remove([v.index])
        if total <= 0:
            unweighted += 1
            continue
        for gi, w in keep:
            ob.vertex_groups[gi].add([v.index], w / total, "REPLACE")
    ob.data.shade_smooth()
    ob.data.set_sharp_from_angle(angle=0.75)
    ob.parent = arm
    am = ob.modifiers.new("Armature", "ARMATURE")
    am.object = arm
    parts.append(ob)

# show the rig in the viewport instead of the detailed model
for lc in bpy.context.view_layer.layer_collection.children:
    if lc.name == "COL_SunMoonKing":
        for child in lc.children:
            child.hide_viewport = child.name != "COL_SunMoonKing_Rig"

result = {"bones": len(arm_data.bones), "parts": len(parts), "tris": sum(len(o.data.polygons) for o in parts),
          "unweighted": unweighted, "groups_sample": [g.name for g in parts[0].vertex_groups]}
