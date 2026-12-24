"""WATERPARK_BRIDGE_ARCHED_GAZEBO_V01. Run: blender -b --python build_bridge.py
1 unit = 1 stud. X runs along the bridge, Y across it, Z up; Z = 0 is the ground beside the pond.
Writes the editable .blend (every piece its own object), then the joined game FBX files."""
import sys, os, math, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import bridge_lib as wp_lib
from bridge_lib import *
from mathutils import Matrix, Vector

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = HERE
os.makedirs(OUT, exist_ok=True)
PRE = "WATERPARK_BRIDGE_"
HALF, WIDE, RISE, LOW = 67.0, 30.0, 15.0, 0.9      # half length, deck width, arch rise, deck at its ends
SIDE = WIDE / 2 + 0.9                              # middle of the side beams
PIER_X, BED = 34.0, -12.5
PILLAR_X, PILLAR_TOP = 18.0, 37.0
EAVE_X, EAVE_Z, RIDGE_Z = 27.0, 35.6, 51.0
ROOF_Y = SIDE + 4.2

def top(x):
    return LOW + RISE * (1 - (x / HALF) ** 2)

# ---------------------------------------------------------------- texture atlas, 4 x 4 cells
CELLS = ["wood", "wood_edge", "wood_dark", "roof", "roof_edge", "teal", "teal_edge", "gold",
         "gold_edge", "stone", "stone_edge", "metal", "rope", "orange", "blue", "yellow"]
COL = dict(wood="#C8702E", wood_edge="#E8954A", wood_dark="#8F4A22", roof="#E07A2C", roof_edge="#F79C4B",
           teal="#1E9AA0", teal_edge="#49C4C4", gold="#F5B51E", gold_edge="#FFD75A", stone="#8E939C",
           stone_edge="#B4B9C1", metal="#3A3D46", rope="#A8713C", orange="#FF6A24", blue="#1FA2DA", yellow="#FFC629")
ROUGH = dict(gold=.35, gold_edge=.3, metal=.45, stone=.85, stone_edge=.8, teal=.5, teal_edge=.45)
N = 256
def atlas():
    size = N * 4
    maps = {k: np.zeros((size, size, 3), np.float32) for k in ("BaseColor", "Normal")}
    rough, metal = np.zeros((size, size), np.float32), np.zeros((size, size), np.float32)
    rng = np.random.default_rng(7)
    v, u = np.mgrid[0:N, 0:N] / N
    tau = 2 * np.pi
    for i, name in enumerate(CELLS):
        base = np.array([int(COL[name][k:k + 2], 16) / 255 for k in (1, 3, 5)])
        woody = name.split("_")[0] in ("wood", "roof")
        if woody:
            warp = sum(rng.uniform(.008, .02) * np.sin(tau * k * u + rng.uniform(0, tau)) for k in (1, 2, 3))
            g = sum(a * np.sin(tau * f * (v + warp) + rng.uniform(0, tau)) for f, a in ((3, .35), (7, .3), (13, .2)))
            line = np.clip((g - .42) * 3, 0, 1)
            shade = 1 + .06 * g - .17 * line
            h = .5 + .2 * g - .3 * line
        else:
            g = sum(rng.uniform(.3, .6) * np.sin(tau * (a * u + b * v) + rng.uniform(0, tau)) for a, b in ((1, 2), (3, 1), (2, 4), (5, 3)))
            amount = .045 if name.startswith("stone") else .02
            shade = 1 + amount * g
            h = g * (.12 if name.startswith("stone") else .02)
        dx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * 2.5
        dy = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * 2.5
        n = np.dstack([-dx, -dy, np.ones_like(dx)])
        n = n / np.linalg.norm(n, axis=2, keepdims=True) * .5 + .5
        y, x = (i // 4) * N, (i % 4) * N
        maps["BaseColor"][y:y + N, x:x + N] = np.clip(base * shade[..., None], 0, 1)
        maps["Normal"][y:y + N, x:x + N] = n
        rough[y:y + N, x:x + N] = ROUGH.get(name, .65)
        metal[y:y + N, x:x + N] = 1 * (name == "metal") * .6 + .25 * name.startswith("gold")
    wp_lib.TEX = os.path.join(OUT, "textures")
    os.makedirs(wp_lib.TEX, exist_ok=True)
    t = PRE + "ATLAS_V01"
    return [wp_lib._save(t + "_BaseColor", maps["BaseColor"], "", False), wp_lib._save(t + "_Normal", maps["Normal"], "", True),
            wp_lib._save(t + "_Roughness", rough, "", True), wp_lib._save(t + "_Metalness", metal, "", True)]

def make_materials():
    col, nrm, rou, met = atlas()
    m = bpy.data.materials.new("WP_BridgeAtlas"); m.use_nodes = True
    nt = m.node_tree; b = nt.nodes["Principled BSDF"]
    for img, sock in ((col, "Base Color"), (rou, "Roughness"), (met, "Metallic"), (nrm, None)):
        t = nt.nodes.new("ShaderNodeTexImage"); t.image = img
        if sock:
            nt.links.new(t.outputs[0], b.inputs[sock])
        else:
            k = nt.nodes.new("ShaderNodeNormalMap")
            nt.links.new(t.outputs[0], k.inputs["Color"]); nt.links.new(k.outputs[0], b.inputs["Normal"])
    g = bpy.data.materials.new("WP_LanternGlow"); g.use_nodes = True
    b = g.node_tree.nodes["Principled BSDF"]
    b.inputs["Base Color"].default_value = (*lin("#FFC23A"), 1)
    b.inputs["Emission Color"].default_value = (*lin("#FFB52A"), 1); b.inputs["Emission Strength"].default_value = 1.2
    return m, g

class Piece(Part):
    """wp_lib.Part whose faces sit in the atlas; bevels take the paler edge colour."""
    def _add(self, tmp, mat, xf, long_axis):
        tmp.normal_update()
        big = max((f.calc_area() for f in tmp.faces), default=1)
        edge = mat + "_edge" if mat + "_edge" in COL else mat
        vm = {v: self.bm.verts.new(xf @ v.co) for v in tmp.verts}
        flip = xf.to_3x3().determinant() < 0
        for f in tmp.faces:
            vs = list(f.verts)[::-1] if flip else list(f.verts)
            nf = self.bm.faces.new([vm[v] for v in vs]); nf.smooth = True
            if mat == "GLOW":
                nf.material_index = 0
                for l in nf.loops: l[self.uv].uv = (.5, .5)
                continue
            slanted = max(abs(c) for c in f.normal) < .97 and self.bevelled
            cell = CELLS.index(edge if slanted else mat)
            drop = max(range(3), key=lambda i: abs(f.normal[i]))
            ax = [i for i in range(3) if i != drop]
            if long_axis in ax: ax = [long_axis] + [i for i in ax if i != long_axis]
            co = [(v.co[ax[0]], v.co[ax[1]]) for v in vs]
            lo = [min(c[i] for c in co) for i in (0, 1)]; hi = [max(c[i] for c in co) for i in (0, 1)]
            wide = [max(hi[0] - lo[0], .001), max(hi[1] - lo[1], .001)]
            span = [min(wide[0] / 18, .9), min(wide[1] / 7, .9)]
            off = [.04 + self.rng.random() * (.92 - span[i]) for i in (0, 1)]
            for l, c in zip(nf.loops, co):
                uv = [off[i] + (c[i] - lo[i]) / wide[i] * span[i] for i in (0, 1)]
                l[self.uv].uv = ((cell % 4 + uv[0]) / 4, (cell // 4 + uv[1]) / 4)
        tmp.free()
    bevelled = True
    def round(self, *a, **k):
        self.bevelled = False; self.lathe(*a, **k); self.bevelled = True
    def knob(self, mat, xf, r=.5, h=.32, segs=8):
        self.bevelled = False; Part.stud(self, mat, xf, r, h, segs); self.bevelled = True

def T(*v): return Matrix.Translation(v)
def R(deg, axis): return Matrix.Rotation(math.radians(deg), 4, axis)
def out(side): return R(-90 * side, "X")          # local Z faces +-Y

counts, groups = {}, {}
root = None
def done(p, kind, coll, at=(0, 0, 0), game=None, glow=False):
    """One permanent object. `at` is its pivot; `game` is the exported mesh it joins."""
    counts[kind] = counts.get(kind, 0) + 1
    name = f"{PRE}{kind}_{counts[kind]:02d}_V01"
    me = bpy.data.meshes.new(name)
    p.bm.transform(T(*[-c for c in at])); p.bm.normal_update()
    p.bm.to_mesh(me); p.bm.free()
    me.materials.append(GLOW if glow else ATLAS)
    me.set_sharp_from_angle(angle=math.radians(32))
    o = bpy.data.objects.new(name, me); o.location = at; o.parent = root
    bpy.data.collections[coll].objects.link(o)
    if game: groups.setdefault(game, []).append(o)
    return o

def new(seed=[0]):
    seed[0] += 1
    return Piece(seed[0])

wp_lib.COLLECTIONS = []
s = new_scene()
main = bpy.data.collections.new("WATERPARK_BRIDGE_ARCHED_GAZEBO"); s.collection.children.link(main)
for n in ("MAIN_STRUCTURE", "DECK_PLANKS", "ARCH_SUPPORTS", "RAILINGS", "GAZEBO_STRUCTURE", "ROOF", "LANTERNS",
          "BUNTING", "FOUNDATIONS", "DECORATION", "COLLISION"):
    main.children.link(bpy.data.collections.new(n))
ATLAS, GLOW = make_materials()
root = bpy.data.objects.new("WATERPARK_BRIDGE_ARCHED_GAZEBO_V01", None)
root.empty_display_size = 5
bpy.data.collections["MAIN_STRUCTURE"].objects.link(root)

# ---------------------------------------------------------------- deck: level treads that step up the arch
STEPS = 46
for i in range(STEPS):
    a, b = -HALF + 2 * HALF * i / STEPS, -HALF + 2 * HALF * (i + 1) / STEPS
    x = (a + b) / 2; z = top(x)
    p = new(); wide = b - a - .14
    p.box((wide, WIDE - .1, 1.5), "wood" if i % 5 != 2 else "roof", T(x, 0, z - .75), .14)
    for y in (-WIDE / 2 + 2.2, WIDE / 2 - 2.2):
        p.knob("wood_edge", T(x, y, z), .42, .16)
    done(p, "PLANK", "DECK_PLANKS", (x, 0, z), "DECK")

# ---------------------------------------------------------------- swept timbers
def sweep(p, curve, w, h, mat, y, x0, x1, segs, c=.2):
    """Bar of width w (Y) and height h (up) along z = curve(x), one smooth mesh."""
    t = bmesh.new()
    prof = [(-w/2+c, -h/2), (w/2-c, -h/2), (w/2, -h/2+c), (w/2, h/2-c), (w/2-c, h/2), (-w/2+c, h/2), (-w/2, h/2-c), (-w/2, -h/2+c)]
    rings = []
    for i in range(segs + 1):
        x = x0 + (x1 - x0) * i / segs
        rings.append([t.verts.new((x, y + q, curve(x) + r)) for q, r in prof])
    for a, b in zip(rings, rings[1:]):
        for k in range(8):
            j = (k + 1) % 8
            t.faces.new([a[k], b[k], b[j], a[j]])
    t.faces.new(rings[0]); t.faces.new(rings[-1][::-1])
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    # bevel strips are told from flats by their place in the profile, not their slope
    first = len(p.bm.faces)
    p._add(t, mat, Matrix(), 0)
    p.bm.faces.ensure_lookup_table()
    fold = max(1, round(17 / ((x1 - x0) / segs)))
    def along(i): return .04 + .92 * abs((i / fold) % 2 - 1)
    edge = mat + "_edge" if mat + "_edge" in COL else mat
    lanes = [p.rng.random() * .5 for _ in range(8)]
    for n, f in enumerate(p.bm.faces[first:first + 8 * segs]):
        i, k = n // 8, n % 8
        cell = CELLS.index(edge if k % 2 else mat)
        for l in f.loops:
            xi = (l.vert.co.x - x0) / (x1 - x0) * segs
            q = (l.vert.co.y - y, l.vert.co.z - curve(l.vert.co.x))
            v = .04 + lanes[k] + min(.4, math.dist(q, prof[k]) / 9)
            l[p.uv].uv = ((cell % 4 + along(round(xi))) / 4, (cell // 4 + v) / 4)

for side, word in ((-1, "LEFT"), (1, "RIGHT")):
    y = side * SIDE
    p = new(); sweep(p, lambda x: top(x) - 1.7, 2.6, 4.4, "wood", y, -HALF, HALF, 24, .3)
    done(p, f"ARCH_{word}", "ARCH_SUPPORTS", (0, y, top(0) - 1.7), f"ARCH_{word}")
    # gold plates over the arch: ends, piers, thirds and crown
    for x, big in ((-HALF + 1.2, 1), (HALF - 1.2, 1), (-PIER_X, 0), (PIER_X, 0), (-52, 0), (52, 0), (-16, 0), (16, 0), (0, 1)):
        p = new(); tilt = R(math.degrees(math.atan(2 * RISE * x / HALF ** 2)), "Y")
        w = 6.0 if big else 3.6
        at = T(x, y, top(x) - 1.7) @ tilt
        p.box((w, 3.5, w if big else 5.0), "gold", at, .35)
        p.knob("gold_edge", at @ T(0, side * 1.75, 0) @ out(side), .95 if big else .7, .5, 10)
        done(p, "BRACKET", "DECORATION", (x, y, top(x) - 1.7), f"ARCH_{word}")
    # diagonal struts from the piers
    for sx in (-1, 1):
        for reach in (-10, 15):
            x = sx * (PIER_X - reach)
            p = new(); a = (sx * PIER_X, y, 2.6); b = (x, y, top(x) - 3.4)
            p.beam(a, b, 1.7, 1.7, "wood", bevel=.22)
            done(p, "STRUT", "ARCH_SUPPORTS", a, f"ARCH_{word}")

for x in (-PIER_X - 16, -PIER_X, -14, 14, PIER_X, PIER_X + 16):
    p = new(); z = top(x) - 3.0
    p.box((2.0, 2 * SIDE, 2.2), "wood_dark", T(x, 0, z), .22)
    done(p, "CROSSBEAM", "MAIN_STRUCTURE", (x, 0, z), "MAIN")

# ---------------------------------------------------------------- foundations: stepped stone, plate, gold collar, post
for sx in (-1, 1):
    for side in (-1, 1):
        x, y = sx * PIER_X, side * SIDE
        for low, high, w in ((BED - 1.5, -7.5, 11.0), (-7.5, -3.0, 9.0), (-3.0, .6, 7.2)):
            p = new(); p.box((w, w, high - low), "stone", T(x, y, (low + high) / 2), .5)
            for q in (0, 90, 180, 270):
                face = T(x, y, (low + high) / 2) @ R(q, "Z") @ T(w / 2, 0, 0) @ R(90, "Y")
                for k in (-1, 1):
                    p.knob("stone_edge", face @ T(0, k * w * .27, 0), .7, .42, 10)
            done(p, "FOUNDATION", "FOUNDATIONS", (x, y, low), "FOUNDATION")
        p = new(); p.box((5.6, 5.6, 1.8), "gold", T(x, y, 1.4), .35)
        done(p, "PIER_COLLAR", "FOUNDATIONS", (x, y, .6), "FOUNDATION")
        p = new(); z = top(x) - 3.6
        p.box((3.4, 3.4, z - 2.0), "wood", T(x, y, (z + 2.2) / 2), .3)
        done(p, "PIER_POST", "FOUNDATIONS", (x, y, 2.2), "FOUNDATION")
    p = new(); p.box((1.8, 2 * SIDE - 3, 1.8), "wood_dark", T(sx * PIER_X, 0, 4.2), .22)
    done(p, "PIER_TIE", "FOUNDATIONS", (sx * PIER_X, 0, 4.2), "FOUNDATION")
    # ground sill the end of the bridge rests on
    p = new(); p.box((5, 2 * SIDE + 3.4, 3.4), "stone", T(sx * (HALF - 1.6), 0, -2.6), .45)
    done(p, "GROUND_SILL", "FOUNDATIONS", (sx * (HALF - 1.6), 0, -4.3), "FOUNDATION")

# ---------------------------------------------------------------- railings
POSTS = [HALF - 1.4, 50.0, 34.0]
for side, word in ((-1, "LEFT"), (1, "RIGHT")):
    y = side * SIDE; g = f"RAILING_{word}"
    for sx in (-1, 1):
        for i, px in enumerate(POSTS):
            x = sx * px; z = top(x); w = 3.0 if i == 0 else 2.5; h = 8.6 if i == 0 else 7.4
            p = new(); p.box((w, w, h), "wood", T(x, y, z + h / 2 - .4), .28)
            done(p, "PILLAR", "RAILINGS", (x, y, z), g)
            p = new(); p.box((w + .9, w + .9, 1.9), "gold", T(x, y, z + h + .3), .4)
            p.knob("gold_edge", T(x, y, z + h + 1.25), .75, .35, 10)
            done(p, "POST_CAP", "RAILINGS", (x, y, z + h), g)
            p = new(); p.box((w + .7, w + .7, 1.3), "gold", T(x, y, z + .9), .3)
            done(p, "POST_BASE", "RAILINGS", (x, y, z), g)
    spans = [(-POSTS[0], -POSTS[1]), (-POSTS[1], -POSTS[2]), (-POSTS[2], -PILLAR_X), (-PILLAR_X, PILLAR_X),
             (PILLAR_X, POSTS[2]), (POSTS[2], POSTS[1]), (POSTS[1], POSTS[0])]
    for a, b in spans:
        n = 12 if b - a > 30 else 5
        for kind, lift, w, h in (("HANDRAIL", 5.9, 1.7, 1.25), ("BOTTOM_RAIL", 1.9, 1.3, 1.0)):
            p = new(); sweep(p, lambda x: top(x) + lift, w, h, "teal", y, a + 1, b - 1, n, .22)
            m = (a + b) / 2; done(p, kind, "RAILINGS", (m, y, top(m) + lift), g)
        k = round((b - a) / 3.1)
        for i in range(1, k):
            x = a + (b - a) * i / k; z = top(x)
            p = new(); p.box((.95, .8, 3.8), "teal", T(x, y, z + 3.9), .16)
            done(p, "BALUSTER", "RAILINGS", (x, y, z + 1.9), g)

# ---------------------------------------------------------------- gazebo
for sx in (-1, 1):
    for side in (-1, 1):
        x, y = sx * PILLAR_X, side * SIDE; z = top(x)
        p = new(); p.box((3.4, 3.4, PILLAR_TOP - z), "wood", T(x, y, (PILLAR_TOP + z) / 2), .32)
        done(p, "GAZEBO_PILLAR", "GAZEBO_STRUCTURE", (x, y, z), "GAZEBO")
        for lift, h in ((z + 1.1, 2.0), (z + 8.2, 1.7), (PILLAR_TOP - 5.6, 1.7)):
            p = new(); p.box((4.5, 4.5, h), "gold", T(x, y, lift), .35)
            p.knob("gold_edge", T(x, y + side * 2.25, lift) @ out(side), .55, .3)
            done(p, "GAZEBO_COLLAR", "GAZEBO_STRUCTURE", (x, y, lift), "GAZEBO")
        for way in (T(x, y, 0) @ (Matrix() if sx < 0 else R(180, "Z")), T(x, y, 0) @ R(-90 * side, "Z")):
            p = new(); a = way @ Vector((1.2, 0, PILLAR_TOP - 6.6)); b = way @ Vector((6.6, 0, PILLAR_TOP - 1.2))
            p.beam(a, b, 1.5, 1.5, "wood", up=way.to_3x3() @ Vector((0, 1, 0)), bevel=.2)
            done(p, "GAZEBO_BRACE", "GAZEBO_STRUCTURE", tuple(a), "GAZEBO")
for side in (-1, 1):
    y = side * SIDE
    p = new(); p.box((2 * PILLAR_X + 12, 2.6, 2.6), "wood", T(0, y, PILLAR_TOP - .2), .3)
    for x in (-PILLAR_X, PILLAR_X):
        p.knob("gold", T(x, y + side * 1.3, PILLAR_TOP - .2) @ out(side), .8, .45, 10)
    done(p, "GAZEBO_BEAM", "GAZEBO_STRUCTURE", (0, y, PILLAR_TOP - .2), "GAZEBO")
    p = new(); p.box((2.2, 2.0, RIDGE_Z - PILLAR_TOP - 2.6), "wood", T(0, y, (RIDGE_Z + PILLAR_TOP - 1) / 2), .25)
    done(p, "KING_POST", "GAZEBO_STRUCTURE", (0, y, PILLAR_TOP), "GAZEBO")
for sx in (-1, 1):
    p = new(); p.box((2.4, 2 * SIDE, 2.4), "wood", T(sx * PILLAR_X, 0, PILLAR_TOP - .1), .28)
    done(p, "GAZEBO_TIE", "GAZEBO_STRUCTURE", (sx * PILLAR_X, 0, PILLAR_TOP), "GAZEBO")

# ---------------------------------------------------------------- roof: gables face front and back
run, drop = EAVE_X, RIDGE_Z - EAVE_Z
slope = math.atan2(drop, run); length = math.hypot(run, drop)
ROWS, TILES = 5, 6
for sx in (-1, 1):
    # local frame: X down the slope from the ridge, Y across, Z out of the roof
    frame = T(0, 0, RIDGE_Z) @ (Matrix() if sx > 0 else R(180, "Z")) @ R(math.degrees(slope), "Y")
    for yy in (-SIDE, 0, SIDE):
        p = new(); p.box((length - 1, 1.8, 1.8), "wood_dark", frame @ T(length / 2, yy, -1.5), .2)
        done(p, "TRUSS_RAFTER", "GAZEBO_STRUCTURE", tuple(frame @ Vector((0, yy, -1.5))), "GAZEBO")
    p = new(); p.box((length, 2 * ROOF_Y - 1, .7), "wood_dark", frame @ T(length / 2, 0, -.3), .1)
    done(p, "ROOF_UNDERLAY", "ROOF", tuple(frame @ Vector((length / 2, 0, 0))), "GAZEBO_ROOF")
    row = length / ROWS
    for r in range(ROWS):
        tile = 2 * ROOF_Y / TILES; shift = tile / 2 if r % 2 else 0
        cuts = [-ROOF_Y] + [c for c in (-ROOF_Y + shift + tile * k for k in range(TILES + 1)) if -ROOF_Y + .1 < c < ROOF_Y - .1] + [ROOF_Y]
        for k, (a, b) in enumerate(zip(cuts, cuts[1:])):
            p = new(); at = frame @ T(row * (r + .5) + .3, (a + b) / 2, .62) @ R(3.2, "Y") 
            at = frame @ T(row * (r + .5) + .3, (a + b) / 2, .75) @ R(-3.2, "Y")
            p.box((row + .7, b - a - .12, 1.2), "roof" if (k * 7 + r * 3) % 5 else "wood", at, .24)
            if (k + r) % 2 == 0:
                p.knob("roof_edge", at @ T(row * .22, 0, .6), .62, .32)
            done(p, "ROOF_TILE", "ROOF", tuple(at.translation), "GAZEBO_ROOF")
    for side in (-1, 1):
        p = new(); p.box((length + .8, 1.3, 2.5), "teal", frame @ T(length / 2 + .2, side * (ROOF_Y + .25), -1.0), .26)
        done(p, "ROOF_EDGE", "ROOF", tuple(frame @ Vector((length / 2, side * ROOF_Y, -1))), "GAZEBO_ROOF")
        p = new(); at = frame @ T(length - .2, side * (ROOF_Y + .25), -.4)
        p.box((3.0, 2.4, 3.2), "gold", at, .35)
        done(p, "ROOF_CAP", "ROOF", tuple(at.translation), "GAZEBO_ROOF")
p = new(); p.box((3.4, 2 * ROOF_Y + 1.2, 2.0), "wood_edge", T(0, 0, RIDGE_Z + 1.1), .45)
done(p, "ROOF_RIDGE", "ROOF", (0, 0, RIDGE_Z + 1), "GAZEBO_ROOF")
for side in (-1, 1):
    p = new(); y = side * (ROOF_Y + .5)
    p.box((4.6, 2.6, 4.6), "stone", T(0, y, RIDGE_Z + .7), .8)
    p.knob("stone_edge", T(0, y + side * 1.3, RIDGE_Z + .7) @ out(side), 1.1, .5, 12)
    done(p, "RIDGE_CAP", "ROOF", (0, y, RIDGE_Z + .7), "GAZEBO_ROOF")

# ---------------------------------------------------------------- lanterns, on brackets past the pillars
lanterns = []
for sx in (-1, 1):
    for side in (-1, 1):
        x, y = sx * (PILLAR_X + 5.6), side * SIDE; hook = PILLAR_TOP - 2.6
        p = new(); p.beam((sx * (PILLAR_X + 1.4), y, hook + .2), (x + sx * .8, y, hook + .2), 1.0, 1.0, "metal", bevel=.16)
        done(p, "LANTERN_BRACKET", "LANTERNS", (sx * PILLAR_X, y, hook), "GAZEBO")
        p = new(); c = T(x, y, 0)
        for i in range(2):
            p.round([(.42 + .15 * math.cos(q), .15 * math.sin(q)) for q in (0, 1.57, 3.14, 4.71)], "metal",
                    c @ T(0, 0, hook - .6 - .65 * i) @ R(90 * i, "Z") @ R(90, "X"), 8, True)
        z = hook - 1.5
        p.round([(0, z), (.5, z), (.55, z - .5), (2.0, z - 1.5), (2.05, z - 2.0), (0, z - 2.0)], "metal", c, 8)
        p.round([(0, z - 6.0), (1.75, z - 6.0), (1.9, z - 6.3), (1.5, z - 6.9), (0, z - 7.0)][::-1], "metal", c, 8)
        for q in range(8):
            a = 2 * math.pi * q / 8
            if q % 2 == 0:
                p.box((.3, .3, 4.2), "metal", c @ T(1.6 * math.cos(a), 1.6 * math.sin(a), z - 4) @ R(q * 45, "Z"), 0)
        done(p, "LANTERN", "LANTERNS", (x, y, hook), "LANTERN")
        p = new(); p.round([(0, z - 6.0), (1.3, z - 6.0), (1.5, z - 4.0), (1.3, z - 2.0), (0, z - 2.0)], "GLOW", c, 8)
        done(p, "LANTERN_GLASS", "LANTERNS", (x, y, z - 4), "LANTERN_GLASS", True)
        lanterns.append([x, y, z - 4])

# ---------------------------------------------------------------- bunting: a rope and nine flags, front and back
FLAGS = ["orange", "blue", "yellow", "teal"]
for side in (-1, 1):
    y = side * (SIDE - .2); x1 = PILLAR_X - 1.8; high = PILLAR_TOP - 5.0
    def line(x): return high - 4.2 * (1 - (x / x1) ** 2)
    p = new(); p.bevelled = False
    sweep(p, line, .5, .5, "rope", y, -x1, x1, 14, .12)
    n = 9
    for i in range(n):
        x = -x1 + 2 * x1 * (i + .5) / n; w = 1.45; lean = math.atan(8.4 * x / x1 ** 2)
        at = T(x, y, line(x)) @ R(-math.degrees(lean), "Y")
        t = bmesh.new()
        f = [t.verts.new(v) for v in ((-w, -.13, 0), (w, -.13, 0), (0, -.13, -4.2))]
        k = [t.verts.new(v) for v in ((-w, .13, 0), (w, .13, 0), (0, .13, -4.2))]
        t.faces.new(f[::-1]); t.faces.new(k)
        for a in range(3):
            t.faces.new([f[a], f[(a + 1) % 3], k[(a + 1) % 3], k[a]])
        bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
        p._add(t, FLAGS[i % 4], at, 2)
        p.box((.35, .7, .7), "rope", at, .1)
    done(p, "BUNTING", "BUNTING", (0, y, high), "BUNTING_" + ("FRONT" if side < 0 else "BACK"))

# ---------------------------------------------------------------- collision boxes: also written out for Studio
boxes = []
def col(kind, size, xf):
    p = new(); p.box(size, "wood", xf, 0)
    o = done(p, "COL_" + kind, "COLLISION", (0, 0, 0))
    o.data.materials.clear(); o.display_type = "WIRE"; o.hide_render = True
    q = xf.to_quaternion(); l = xf.translation
    boxes.append(dict(kind=kind, size=[round(c, 3) for c in size], at=[round(c, 3) for c in l], q=[round(c, 5) for c in q]))
SEG = 14
def slab(kind, y, w, h, lift, a, b):
    za, zb = top(a) + lift, top(b) + lift
    ang = math.atan2(zb - za, b - a); L = math.hypot(b - a, zb - za) + .3
    col(kind, (L, w, h), T((a + b) / 2, y, (za + zb) / 2) @ R(-math.degrees(ang), "Y"))
for i in range(SEG):
    a, b = -HALF + 2 * HALF * i / SEG, -HALF + 2 * HALF * (i + 1) / SEG
    slab("WALK", 0, WIDE, 2, -1.0, a, b)
    for side in (-1, 1):
        slab("RAIL", side * SIDE, 1.6, 10.5, 2.0, a, b)
for sx in (-1, 1):                                # ramps down to the grass
    ang = 24; col("WALK", (6, WIDE, 2), T(sx * (HALF + 2.1), 0, LOW - 1.92) @ R(sx * ang, "Y"))
    for side in (-1, 1):
        col("PIER", (7.2, 7.2, .6 - BED), T(sx * PIER_X, side * SIDE, (.6 + BED) / 2))
        col("PIER", (3.4, 3.4, top(PIER_X) - 3), T(sx * PIER_X, side * SIDE, (top(PIER_X) - 1) / 2))
        col("PILLAR", (3.4, 3.4, PILLAR_TOP - top(PILLAR_X)), T(sx * PILLAR_X, side * SIDE, (PILLAR_TOP + top(PILLAR_X)) / 2))
    frame = T(0, 0, RIDGE_Z) @ (Matrix() if sx > 0 else R(180, "Z")) @ R(math.degrees(slope), "Y")
    col("ROOF", (length, 2 * ROOF_Y, 2), frame @ T(length / 2, 0, .2))

# ---------------------------------------------------------------- save, registry, exports
bpy.context.view_layer.update()
s["labels"] = "{}"
s["closeups"] = json.dumps(dict(
    ROOF=((0, 0, 44), (-.6, -1, .35), 66), RAILING=((-50, -SIDE, top(50) + 3), (-.3, -1, .25), 40),
    LANTERN=((-PILLAR_X - 5.6, -SIDE, 30), (-.4, -1, .15), 13), BUNTING=((0, -SIDE, 28), (.1, -1, .1), 36),
    PLANKS=((-54, 0, top(54)), (-1, -.5, .8), 34), FOUNDATION=((-PIER_X, -SIDE, 0), (-.7, -1, .3), 34)))
bpy.ops.file.pack_all()
blend = os.path.join(OUT, "WATERPARK_BRIDGE.blend")
bpy.ops.wm.save_as_mainfile(filepath=blend)

registry = {o.name: dict(collection=o.users_collection[0].name, pivot=[round(c, 2) for c in o.location]) for o in bpy.data.objects}
fbxdir = os.path.join(OUT, "components"); os.makedirs(fbxdir, exist_ok=True)
def export(objs, path):
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs: o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.export_scene.fbx(filepath=path, use_selection=True, object_types={"MESH"}, apply_unit_scale=True,
        apply_scale_options="FBX_SCALE_UNITS", global_scale=1.0, axis_forward="-Z", axis_up="Y", bake_space_transform=True,
        mesh_smooth_type="FACE", use_tspace=False, bake_anim=False, path_mode="COPY", embed_textures=True)
colliders = [o for o in bpy.data.objects if o.name.startswith(PRE + "COL_")]
export(colliders, os.path.join(fbxdir, PRE + "COLLISION_V01.fbx"))
PIVOT = {"BUNTING_FRONT": (0, -SIDE + .2, PILLAR_TOP - 5), "BUNTING_BACK": (0, SIDE - .2, PILLAR_TOP - 5)}
made, info = [], {}
for key, objs in groups.items():
    split = [[o] for o in objs] if key.startswith("LANTERN") else [objs]
    for i, part in enumerate(split):
        name = PRE + key + (f"_{i + 1:02d}" if len(split) > 1 else "") + "_V01"
        for o in part: o.parent = None
        with bpy.context.temp_override(active_object=part[0], selected_editable_objects=part, selected_objects=part):
            bpy.ops.object.join()
        o = part[0]
        o.data.transform(o.matrix_world); o.matrix_world = Matrix()
        # The importer centres meshes, so each one's middle is recorded for the setup script.
        vs = [v.co for v in o.data.vertices]
        lo = Vector([min(v[k] for v in vs) for k in range(3)]); hi = Vector([max(v[k] for v in vs) for k in range(3)])
        mid = (lo + hi) / 2
        o.name = "TMP"; o.name = name if name not in bpy.data.objects else name.replace("_V01", "_GAME_V01")
        o.data.name = o.name
        info[o.name] = dict(tris=tris(o), at=[round(c, 3) for c in mid], size=[round(c, 3) for c in hi - lo], pieces=len(part))
        made.append(o)
for o in made: export([o], os.path.join(fbxdir, o.name + ".fbx"))
export(made, os.path.join(OUT, "WATERPARK_BRIDGE.fbx"))
json.dump(dict(objects=registry, meshes=info, lanterns=lanterns, collision=boxes), open(os.path.join(OUT, "asset_registry.json"), "w"), indent=1)
print("PIECES", len(registry)); [print("MESH", k, v) for k, v in info.items()]
print("TOTAL", sum(v["tris"] for v in info.values()))
