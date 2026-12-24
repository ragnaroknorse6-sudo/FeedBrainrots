"""Swaps grey block-out shapes in the open island for finished assets. Add a row per finished asset."""
import bpy, os, re, math
from wp_lib import PROJECT, COLLECTIONS
# asset file: (grey name prefixes to remove, collection, location, turn in degrees)
PLACED = {
    "WATERPARK_BRIDGE_MAIN_V01": (("WATERPARK_BRIDGE_MAIN", "WATERPARK_BRIDGE_PIER", "WATERPARK_BRIDGE_GAZEBO", "WATERPARK_BRIDGE_LANTERN", "WATERPARK_BRIDGE_BUNTING"), "BRIDGES", (9, -15, 4), 30.3),
    "WATERPARK_BRIDGE_LOG_CROSSING_V01": (("WATERPARK_BRIDGE_LOG_CROSSING",), "BRIDGES", (2, -124, 4), 0),
    "WATERPARK_SLIDE_TOWER_DUAL_V01": (("WATERPARK_SLIDE",), "WATER_ACTIVITIES", (-140, 70, 4), 62),
    "WATERPARK_DIVING_PLATFORM_V01": (("WATERPARK_DIVING",), "WATER_ACTIVITIES", (7, 124, 4), -12),
    "WATERPARK_OBBY_INFLATABLE_TUBE_V01": (("WATERPARK_OBBY_INFLATABLE_TUBE",), "WATER_ACTIVITIES", (-82, 34, 0), 0),
    "WATERPARK_OBBY_TRAMPOLINE_CIRCULAR_V01": (("WATERPARK_OBBY_TRAMPOLINE",), "OBBY", (-66, 5, 0), 10),
    "WATERPARK_OBBY_TRAMPOLINE_OCTAGONAL_V01": ((), "OBBY", (-93.5, -2.5, 0), -10),
    "WATERPARK_OBBY_LOGS_STONES_V01": (("WATERPARK_OBBY_FLOATING_LOG", "WATERPARK_OBBY_STEPPING_STONE", "WATERPARK_OBBY_LILY_PAD"), "OBBY", (-40, 26, 0), -50.2),
    "WATERPARK_OBBY_CARGO_NET_V01": (("WATERPARK_OBBY_CARGO_NET",), "OBBY", (-62, 58, 0), 55),
    "WATERPARK_DOCK_FISHING_PLATFORM_V01": (("WATERPARK_DOCK",), "SOCIAL_ZONES", (-6.5, -80, 4), 90),
    "WATERPARK_DOCK_FISHING_GEAR_V01": ((), "SOCIAL_ZONES", (-3.3, -84.5, 4.7), 90),
    "WATERPARK_SHOP_SNACKS_V01": (("WATERPARK_SHOP",), "SOCIAL_ZONES", (112, 134, 10), 0),
    "WATERPARK_SOCIAL_PICNIC_BENCH_V01": (("WATERPARK_SOCIAL",), "SOCIAL_ZONES", (94, 104, 10), 12),
    "WATERPARK_CAMPFIRE_SET_V01": (("WATERPARK_CAMPFIRE",), "SOCIAL_ZONES", (140, 88, 10), 0),
    "WATERPARK_BUBBLE_CANNON_TARGET_V01": (("WATERPARK_BUBBLE",), "INTERACTIVE_OBJECTS", (164, 82, 10), -85),
    "WATERPARK_TECH_JETPACK_STATION_V01": (("WATERPARK_TECH",), "INTERACTIVE_OBJECTS", (162, 14, 4), -90),
}
TARGETS = [(38, 96, 0), (36, 68, 0), (26, 44, 0)]            # bubble targets float here, each facing the cannon
# loose pieces: asset file: [(part name ending, location, turn, scale)]
SCATTER = {
    "WATERPARK_OBBY_FLOATING_LOG_V01": [("", (-121.6, 16.6, .3), 51, 1), ("", (-115.4, 11.6, .3), 51, 1), ("", (-109.2, 6.6, .3), 51, 1)],
    "WATERPARK_OBBY_STEPPING_STONE_V01": [("_A", (-152, -16, 0), 0, 1), ("_B", (-149, -25, 0), 60, 1), ("_C", (-146, -34, 0), 20, 1.1), ("_A", (-142, -43, 0), 110, 1)]
        + [("_" + "BACA"[i], (55 + 7.5 * i, -116 + 3.4 * i, 0), 40 * i, 1) for i in range(4)] + [("_C", (112.8, -19.2, 0), 0, 1), ("_A", (114, -26, 0), 50, .95)],
    "WATERPARK_OBBY_LILY_PAD_V01": [("", (2, -52, .12), 0, 1), ("", (10, -60, .12), 40, .8), ("", (-4, -60, .12), 90, 1.1), ("", (16, -48, .12), 10, .7), ("", (18, -72, .12), 60, .8)],
}
COPIES = {"WATERPARK_OBBY_INFLATABLE_TUBE_V01": [((-34, 76, 0), 50), ((-8, 16, 0), 110), ((20, 90, 0), 200)], "WATERPARK_SOCIAL_PICNIC_BENCH_V01": [((121, 107, 10), -14)]}   # more of the same, sharing one mesh


def merge_duplicates():
    """Appending brings copies such as WP_Wood.001; point everything at the first one."""
    for data in (bpy.data.materials, bpy.data.images):
        for x in list(data):
            m = re.match(r"(.+)\.\d{3}$", x.name)
            if m and data.get(m[1]): x.user_remap(data[m[1]]); data.remove(x)


def branch(o, tag, parent):
    """Copy an object with everything under it, sharing meshes and actions."""
    n = o.copy(); n.name = o.name.split(".")[0] + tag; n.hide_render = o.hide_render; n.parent = parent
    for c in o.users_collection: c.objects.link(n)
    for c in list(o.children): branch(c, tag, n)
    return n


def spread_targets(scale=1.3):
    from mathutils import Matrix
    r = bpy.data.objects["WATERPARK_BUBBLE_TARGET_RING_V01_ROOT"]; cx, cy = PLACED["WATERPARK_BUBBLE_CANNON_TARGET_V01"][2][:2]; r.parent = None
    for i, p in enumerate(TARGETS):
        o = branch(r, f".{i:03d}", None) if i else r; dx, dy = cx - p[0], cy - p[1]
        o.matrix_basis = Matrix.Translation(p) @ Matrix.Rotation(math.atan2(dx, -dy), 4, "Z") @ Matrix.Scale(scale, 4)


# stage 8: finished plants, props and sky pieces take over the grey ones where they stand. ID: (part, extra turn)
SWAP = {"ENV_TREE_V01": ("_A", 0), "ENV_BUSH_V01": ("", 0), "ENV_CRYSTAL_CYAN_V01": ("", 0), "ENV_CRYSTAL_MAGENTA_V01": ("", 0), "ENV_FENCE_V01": ("", 0), "ENV_LANTERN_POST_V01": ("", 90), "ENV_SIGNBOARD_V01": ("", 20), "ENV_MINI_ISLAND_V01": ("", 0), "ENV_CLOUD_V01": ("", 0)}
MOVE = {(66, 100): (65, 109), (-46, 150): (-33, 149), (-186, 10): (-181, 16), (134, -44): (136, -53), (58, 84): (67, 82), (-134, -60): (-134, -53), (-62, -84): (-62, -78), (-168, 26): (-160, 32), (-104, -140): (-92, -144), (66, 146): (64, 149.5)}     # clear of the cannon's line of fire, fences and paths
LILIES = [(10, -94, 20), (-1, -106, 140), (8, -103, 260), (-31, 66, 60), (29, 24, 200)]
VINES = [((90, 92), (-1, 0), 10), ((90, 108), (-1, .1), 10), ((108, 90), (0, -1), 10), ((128, 90), (.1, -1), 10), ((-60, 142), (-1, .3), 40), ((-56, 140), (1, .2), 40), ((-78, 125), (.1, -1), 40), ((-42, 125), (0, -1), 40), ((70, 158), (.2, -1), 26), ((-122, -108), (.5, 1), 14), ((130, -90), (-.6, -1), 13), ((-120, -110), (-.2, -1), 4), ((-60, -120), (0, -1), 4), ((140, -80), (1, -.5), 4), ((-160, 40), (-1, -.3), 4), ((120, 40), (1, .1), 4)]


def nature():
    from mathutils import Matrix, Vector
    from mathutils.bvhtree import BVHTree
    import ast
    D, X = bpy.data, "WATERPARK_"; T, R = Matrix.Translation, Matrix.Rotation; count = {}
    def fetch(ID):
        with D.libraries.load(os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", X + ID + ".blend")) as (src, dst): dst.objects = list(src.objects)
        for o in dst.objects: o["src"] = 1; D.collections["COLLISION_MESHES" if "_COL" in o.name else "ENVIRONMENT" if "ROCKS" in o.name else "DECORATION"].objects.link(o); o.hide_render = "_COL" in o.name
        for o in dst.objects:
            if o.get("island_rot"): o.rotation_euler = tuple(o["island_rot"])
            if o.get("island_loc"): o.location = tuple(o["island_loc"])
        return {o.name.split(".")[0].replace(X + ID, "").replace("_ROOT", ""): o for o in dst.objects if o.parent is None}
    def put(o, m):
        b = o.name.split(".")[0]; n = count[b] = count.get(b, -1) + 1; c = branch(o, f".{n:03d}", None); c.matrix_basis = m @ (Matrix() if o.type == "EMPTY" else Matrix.Diagonal((*o.scale, 1)))
        for q in [c, *c.children_recursive]: del q["src"]
        return c
    def tree_of(objs):
        vs, fs = [], []
        for o in objs: k = len(vs); vs += [o.matrix_world @ v.co for v in o.data.vertices]; fs += [[k + i for i in q.vertices] for q in o.data.polygons]
        return BVHTree.FromPolygons(vs, fs)
    old = {ID: [(o.matrix_world.translation.copy(), o.matrix_world.to_euler().z, o.matrix_world.to_scale().x) for o in D.objects if o.name.startswith(X + ID)] for ID in SWAP}
    for o in [o for o in D.objects if o.name.startswith(tuple(X + ID for ID in SWAP))]: D.objects.remove(o)
    bpy.context.view_layer.update(); grass = tree_of([o for o in D.objects if o.type == "MESH" and o.name.endswith("_GRASS")])
    top = lambda x, y, z: (lambda h: h[0].z if h[0] else -99)(grass.ray_cast(Vector((x, y, z + 1)), Vector((0, 0, -1))))
    rock = fetch("ENV_CRYSTALS_ROCKS_V01")[""]
    for ID, (part, extra) in SWAP.items():
        P = fetch(ID)
        for loc, yaw, k in old[ID]:
            loc = Vector((*MOVE.get((round(loc.x), round(loc.y)), loc.xy), loc.z)); m = T(loc) @ R(yaw + math.radians(extra), 4, "Z"); pt = part
            if ID == "ENV_CRYSTAL_MAGENTA_V01" and round(loc.x) == 84: put(rock, T(loc) @ R(math.radians(90), 4, "Z")); continue
            if ID == "ENV_TREE_V01" and k < .95: pt, k = "_B", k * 1.3
            for dx in (-3.5, 3.5) if ID == "ENV_FENCE_V01" else (0,): put(P[pt], m @ T((dx, 0, 0)) @ Matrix.Scale(k, 4))
    P = fetch("ENV_LILY_FLOWER_V01"); [put(P[""], T((x, y, 0)) @ R(math.radians(a), 4, "Z")) for x, y, a in LILIES]
    P = fetch("ENV_VINE_V01")
    leaves = [v.co.copy() for v in P[""].data.vertices if v.co.z < -.6][::5]; bpy.context.view_layer.update(); solid = tree_of([o for o in D.objects if o.type == "MESH" and not o.hide_render and not re.search("_COL|_GRASS|WATER_|_VINE|REF_", o.name)])
    for i, ((x, y), d, z) in enumerate(VINES):
        d = Vector((*d, 0)).normalized(); u = Vector((-d.y, d.x, 0))
        def edge(q):
            k = 0
            while k < 160 and top(q.x + d.x * k, q.y + d.y * k, z) > z - 1: k += .25
            return q + d * k
        best = None                                          # slide along the edge, ease out and tilt until the leaves hang clear of the rock
        for s in (0, 1.5, -1.5, 3, -3, 4.5, -4.5, 6, -6, 8, -8):
            c = Vector((x, y, z)) + u * s; a, b, e = edge(c - u * 1.5), edge(c + u * 1.5), edge(c); n = (b - a).normalized(); n = Vector((n.y, -n.x, 0)); n = n if n.dot(d) > 0 else -n
            if (a - b).length > 5: continue
            for push in (.35, .7, 1.05, 1.4):
                for tilt in (0, .08, .16):
                    m = T(e + n * push) @ R(math.atan2(n.x, -n.y), 4, "Z") @ R(-tilt, 4, "X") @ Matrix.Scale(1 + .25 * (i % 3), 4); q = [m @ w for w in leaves]
                    bad = sum(solid.ray_cast(w + n * 3, -n, 2.95)[0] is not None for w in q) / len(q); k = bad * 100 + push * 4 + tilt * 30 + abs(s)
                    if best is None or k < best[0]: best = (k, m, bad)
        print("VINE", i, "hidden", round(best[2] * 100), "%"); put(P[""], best[1])
    # wildflowers along the paths, wherever there is open grass
    bpy.context.view_layer.update(); busy = tree_of([o for o in D.objects if o.type == "MESH" and not o.get("src") and not re.search("_COL|GRASS|STUDS|DIRT|SURFACE|REF_|CORE", o.name)]); P = fetch("ENV_FLOWERS_V01"); n = 0
    for line, z in ast.literal_eval(bpy.context.scene["paths"]):
        for a, b in zip(line, line[1:]):
            a, b = Vector((*a, z)), Vector((*b, z)); d = (b - a); L = d.length; d.normalize(); u = Vector((-d.y, d.x, 0))
            for j in range(max(1, int(L // 24))):
                n += 1; q = a + d * (L * (j + .5) / max(1, int(L // 24))) + u * (7.2 if n % 2 else -7.2); near = busy.find_nearest(q + Vector((0, 0, 1.4)), 2.4)
                if abs(top(q.x, q.y, z) - z) < .1 and near[0] is None: put(P[""], T(q) @ R(n * 1.7, 4, "Z") @ Matrix.Scale(1 + .25 * (n % 3), 4))
    for o in [o for o in D.objects if o.get("src")]: D.objects.remove(o)
    print("NATURE", count)


def place():
    from mathutils import Matrix
    for ID, (old, coll, loc, turn) in PLACED.items():
        for o in [o for o in bpy.data.objects if o.name.startswith(old)]: bpy.data.objects.remove(o)
    for ID, (old, coll, loc, turn) in PLACED.items():
        with bpy.data.libraries.load(os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", ID + ".blend")) as (src, dst): dst.objects = list(src.objects)
        m = Matrix.Translation(loc) @ Matrix.Rotation(math.radians(turn), 4, "Z")
        for o in dst.objects:
            hidden = "_COL" in o.name; bpy.data.collections["COLLISION_MESHES" if hidden else coll].objects.link(o)
            if hidden: o.hide_render = True
        tops = [o for o in dst.objects if o.parent is None]
        spots = [m] + [Matrix.Translation(l) @ Matrix.Rotation(math.radians(a), 4, "Z") for l, a in COPIES.get(ID, [])]
        for i, w in enumerate(spots):
            for o in tops:
                if len(spots) == 1 and not o.animation_data: o.matrix_world = w @ o.matrix_basis; continue
                kids = list(o.children)          # animated or repeated: hang it on a holder so its motion stays local
                h = bpy.data.objects.new(f"{ID}_HOLDER.{i:03d}", None); bpy.data.collections[coll].objects.link(h); h.matrix_world = w
                if i == 0: o.parent = h; continue
                n = o.copy(); n.name = f"{ID}.{i:03d}"; bpy.data.collections[coll].objects.link(n); n.parent = h
                for c in kids: k = c.copy(); k.name = f"{c.name}.{i:03d}"; bpy.data.collections["COLLISION_MESHES" if "_COL" in c.name else coll].objects.link(k); k.parent = n; k.hide_render = c.hide_render
    for o in [o for o in bpy.data.objects if o.get("oneshot")]: o.animation_data_clear(); o.rotation_euler = tuple(o.get("island_rot", (0, 0, 0)))      # lids, doors and the reel wait for a player
    spread_targets()
    for a in [o for o in bpy.data.objects if o.type == "ARMATURE" and "JUMP_MAT" in o.name]: a.animation_data_clear()      # the mat only dips when a player lands
    for ID, spots in SCATTER.items():
        with bpy.data.libraries.load(os.path.join(PROJECT, "02_Blender_Project", "Individual_Assets", ID + ".blend")) as (src, dst): dst.objects = list(src.objects)
        parts = {o.name.split(".")[0][len(ID):]: o for o in dst.objects if o.parent is None}
        for i, (part, loc, turn, k) in enumerate(spots):
            h = bpy.data.objects.new(f"{ID}_SPOT.{i:03d}", None); bpy.data.collections["OBBY"].objects.link(h); h.matrix_world = Matrix.Translation(loc) @ Matrix.Rotation(math.radians(turn), 4, "Z") @ Matrix.Scale(k, 4)
            o = parts[part]; n = o.copy(); n.name = f"{ID}{part}.{i:03d}"; bpy.data.collections["OBBY"].objects.link(n); n.parent = h
            if not n.animation_data: n.location = (0, 0, 0)
            else: n.delta_location.z = -o.location.z
            for c in o.children: q = c.copy(); q.name = f"{ID}{part}_COL.{i:03d}"; bpy.data.collections["COLLISION_MESHES"].objects.link(q); q.parent = n; q.hide_render = True
        for o in list(dst.objects): bpy.data.objects.remove(o)
    b = bpy.data.objects["WATERPARK_DOCK_FISH_BUCKET_V01_ROOT"]; b.location, b.rotation_euler.z = (1.0, 3.7, 0), math.radians(225)      # on the island the bucket stands between the crates, off the dock walkway
    nature()
    for o in bpy.data.objects:                               # every part that moves is also listed in ANIMATION_RIGS
        if (o.get("oneshot") or (o.animation_data and o.animation_data.action)) and "ANIMATION_RIGS" not in [c.name for c in o.users_collection]: bpy.data.collections["ANIMATION_RIGS"].objects.link(o)
    merge_duplicates()
