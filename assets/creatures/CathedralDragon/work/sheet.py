"""Render every panel of the reference sheet (does not save the .blend).

blender --background ../CathedralDragon.blend --python sheet.py
"""
import sys
from pathlib import Path

import bmesh
import bpy

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from layout import LABEL_H, ROWS, cell_size  # noqa: E402
from studio import model, shot  # noqa: E402

P = HERE / "panels"
HEAD = ["Head_*", "Eyes_*", "Frill_*", "Horns_*", "Neck_*", "NeckPlates_*", "Spines_*"]
CATH = ["Cathedral_*", "Towers_*"]
CHEST = ["Chest*"]
BODY_VIEW_TARGET = (0, 1.7, 5.15)

SHOTS = {  # name: (view, target, ortho scale, only, hide)
    "front": ("front", (0, 0, 5.15), 14.3, None, ()),
    "left": ("left", BODY_VIEW_TARGET, 11.92, None, ()),
    "back": ("back", (0, 0, 5.15), 14.3, None, ()),
    "right": ("right", BODY_VIEW_TARGET, 11.92, None, ()),
    "top": ("top", (0, 1.7, 5), 14.3, None, ()),
    "head_front": ("front", (0, -2.2, 8.78), 3.75, HEAD, ()),
    "head_side": ("headside", (0, -2.1, 8.72), 3.9, HEAD, ()),
    "head_34": ("head34", (0, -2.3, 8.72), 3.85, HEAD, ()),
    "horns": ("horn", (0.2, -1.85, 9.35), 2.3, ["Head_*", "Horns_*", "Frill_*", "Eyes_*"], ()),
    "neck": ("head34", (0, -1.55, 6.0), 4.5, ["Neck_*", "NeckPlates_*", "Spines_*", "Body_*"], ()),
    "spine": ("spine", (0.1, 2.9, 2.7), 4.6, ["Body_*", "Tail_*", "TailPlates_*", "Spines_*"], ()),
    "cath_front": ("cathfront", (0, 0.0, 7.15), 6.3, CATH, ()),
    "cath_side": ("cathside", (0, 0.05, 7.15), 6.3, CATH, ()),
    "cath_rear": ("cathrear", (0, 0.05, 7.15), 6.3, CATH, ()),
    "cath_top": ("top", (0, 0.05, 7), 3.3, CATH, ()),
    "cath_34": ("cath34", (0, -0.05, 6.5), 3.5, CATH, ()),
    "wing_out": ("wingout", (3.7, 1.75, 5.7), 9.6, ["WingBonesL_*", "MembraneL_*"], ()),
    "wing_in": ("wingin", (3.7, 1.75, 5.7), 9.6, ["WingBonesL_*", "MembraneL_*"], ()),
    "wing_joint": ("wingout", (3.2, 1.5, 7.6), 3.3, ["WingBonesL_*", "MembraneL_*"], ()),
    "chest": ("chest", (0, -2.4, 4.05), 3.7, CHEST, ()),
    "tail": ("tail", (0.2, 6.0, 0.95), 2.6, ["Tail_*", "TailPlates_*", "TailTip_*", "Spines_*"], ()),
    "paw_front": ("paw", (1.23, -1.55, 0.6), 2.0, ["LegFL_*", "PawFL*"], ()),
    "paw_rear": ("pawrear", (1.45, 1.1, 1.0), 2.9, ["LegRL_*", "PawRL*"], ()),
    "hero": ("hero", (0, 0.9, 5.1), 15.1, None, ()),
    "parts": ("hero", (0, 0.9, 4.75), 15.3, None, ()),
    "materials": ("front", (60 + 4 * 1.25, 0, 0), 11.3, ["Ball_*"], ()),
}
SWATCHES = ("Ivory", "IvoryPolish", "Stone", "Gold", "Membrane", "Terracotta", "SlateRoof", "GlassBlue", "GlassViolet")
PART_COLOURS = {"CD_Head": (0.85, 0.25, 0.2), "CD_Body": (0.95, 0.65, 0.15), "CD_Wings": (0.2, 0.45, 0.85),
                "CD_Cathedral": (0.25, 0.65, 0.3), "CD_Chest": (0.6, 0.3, 0.75), "CD_Tail": (0.1, 0.65, 0.65),
                "CD_Legs": (0.8, 0.4, 0.55)}

for i, name in enumerate(SWATCHES):
    bm = bmesh.new()
    bmesh.ops.create_uvsphere(bm, u_segments=64, v_segments=40, radius=0.55)
    bmesh.ops.translate(bm, verts=bm.verts, vec=(60 + i * 1.25, 0, 0))
    me = bpy.data.meshes.new(f"CD_Ball_{name}")
    bm.to_mesh(me)
    bm.free()
    me.shade_smooth()
    me.materials.append(bpy.data.materials["CDM_" + name])
    model.objects.link(bpy.data.objects.new(me.name, me))


def colour_by_part():
    for col_name, rgb in PART_COLOURS.items():
        mat = bpy.data.materials.new("CDM_Part" + col_name)
        mat.use_nodes = True
        bsdf = mat.node_tree.nodes["Principled BSDF"]
        bsdf.inputs["Base Color"].default_value = (*rgb, 1)
        bsdf.inputs["Roughness"].default_value = 0.55
        for ob in bpy.data.collections[col_name].objects:
            ob.data.materials[0] = mat


wanted = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else None
sizes = {name: cell_size(row, name) for row in ROWS for name, _ in row[1]}
sizes["materials"] = (2400, 300)
order = sorted(SHOTS, key=lambda n: n == "parts")  # the recoloured render goes last
for name in order:
    if wanted and name not in wanted:
        continue
    view, target, scale, only, hide = SHOTS[name]
    w, h = sizes[name]
    if only is None:
        hide = tuple(hide) + ("Ball_*",)
    if name == "parts":
        colour_by_part()
    res = (w, h) if name == "materials" else (w, h - LABEL_H)
    shot(P / f"{name}.png", view, target, scale, res, only=only, hide=hide)
    print("PANEL", name)
