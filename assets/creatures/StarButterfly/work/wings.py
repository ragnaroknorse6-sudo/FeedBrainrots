# Four wings: painted texture atlas (front | back), thin membrane mesh, rounded rim, layered base.
# Exec'd by build.py; uses its helpers. Shapes are in reference-sheet pixels, image-left wing.

WINGS = {
    "Upper": {
        "root": (183, 236), "root_y": 0.40,
        "outline": [(185, 232), (177, 207), (167, 183), (151, 158), (130, 134), (104, 115), (76, 104), (50, 102),
                    (31, 109), (23, 124), (23, 145), (29, 167), (39, 189), (47, 208), (58, 227), (75, 244),
                    (93, 255), (117, 261), (145, 261), (170, 256), (186, 246)],
        "scallop": (11, 17, 1.7, 18.0),  # first/last outline point, depth px, bump length px
        "veins": [[(183, 236), (163, 158), (100, 106)], [(183, 236), (140, 142), (56, 103)],
                  [(183, 236), (122, 162), (23, 132)], [(183, 236), (118, 196), (35, 182)],
                  [(183, 236), (128, 220), (57, 226)], [(183, 236), (140, 243), (96, 256)],
                  [(183, 236), (164, 250), (146, 262)]],
        "cross": [0.66, 0.60, 0.68, 0.58, 0.66, 0.60, 0.70],
        "branch": [(1, 0.40, (88, 118)), (3, 0.36, (30, 158)), (4, 0.45, (42, 205))],
        "glow": [(142, 196, 17, 27, 0.6), (158, 228, 14, 12, -0.3), (112, 222, 13, 9, 0.2)],
        "sparkle": [(45, 124, 10.5), (60, 141, 4.0)],
    },
    "Lower": {
        "root": (184, 252), "root_y": 0.455,
        "outline": [(187, 247), (161, 243), (129, 247), (101, 255), (79, 268), (66, 288), (61, 311), (65, 335),
                    (76, 354), (92, 369), (112, 377), (134, 378), (152, 369), (165, 351), (174, 325),
                    (181, 296), (189, 266)],
        "scallop": (5, 12, 2.5, 19.0),
        "veins": [[(184, 252), (145, 244), (102, 256)], [(184, 252), (130, 252), (67, 290)],
                  [(184, 252), (128, 278), (63, 328)], [(184, 252), (140, 300), (82, 361)],
                  [(184, 252), (156, 318), (116, 377)], [(184, 252), (178, 322), (150, 370)]],
        "cross": [0.62, 0.66, 0.58, 0.68, 0.60, 0.66],
        "branch": [(1, 0.45, (72, 275)), (3, 0.42, (68, 340))],
        "glow": [(148, 290, 16, 22, -0.7), (128, 322, 11, 15, -0.6), (163, 265, 13, 9, 0.0)],
        "sparkle": [(86, 345, 5.5)],
    },
}


def wing_outline(spec):
    n_per = 10
    pts = catmull([(x, y, 0) for x, y in spec["outline"]], n_per=n_per, closed=True)
    i0, i1, depth, wl = spec["scallop"]
    a, b = i0 * n_per, i1 * n_per
    cum = [0.0]
    for i in range(a + 1, b + 1):
        cum.append(cum[-1] + (pts[i] - pts[i - 1]).length)
    count = max(1, round(cum[-1] / wl))
    area = sum(p.x * q.y - q.x * p.y for p, q in zip(pts, pts[1:] + pts[:1]))
    out = [p.copy() for p in pts]
    for i in range(a, b + 1):
        tan = (pts[i + 1] - pts[i - 1]).normalized()
        normal = Vector((tan.y, -tan.x, 0)) * (1 if area > 0 else -1)
        s = cum[i - a] / cum[-1] * count
        fade = min(1.0, s, count - s)
        out[i] = pts[i] + normal * (depth * (abs(math.sin(math.pi * s)) - 0.7) * fade)
    return [(p.x, p.y) for p in out]


def bezier(p0, p1, p2, n=26):
    return [((1 - t) ** 2 * p0[0] + 2 * (1 - t) * t * p1[0] + t * t * p2[0],
             (1 - t) ** 2 * p0[1] + 2 * (1 - t) * t * p1[1] + t * t * p2[1]) for t in (i / (n - 1) for i in range(n))]


def vein_curves(spec):
    root = spec["root"]
    mains = [bezier(*v) for v in spec["veins"]]
    curves = list(mains)
    # cross veins split each sector into an inner and an outer cell
    for i in range(len(mains) - 1):
        a = mains[i][int(spec["cross"][i] * 25)]
        b = mains[i + 1][int(spec["cross"][i + 1] * 25)]
        mx, my = (a[0] + b[0]) / 2, (a[1] + b[1]) / 2
        dx, dy = mx - root[0], my - root[1]
        k = 9.0 / math.hypot(dx, dy)
        curves.append(bezier(a, (mx + dx * k, my + dy * k), b, 14))
    for vi, t, end in spec["branch"]:
        start = mains[vi][int(t * 25)]
        mid = ((start[0] * 0.55 + end[0] * 0.45), (start[1] * 0.45 + end[1] * 0.55))
        curves.append(bezier(start, mid, end, 16))
    return curves


def seg_dist(PX, PY, a, b):
    ax, ay = a
    dx, dy = b[0] - ax, b[1] - ay
    L2 = dx * dx + dy * dy + 1e-9
    t = np.clip(((PX - ax) * dx + (PY - ay) * dy) / L2, 0, 1)
    return np.hypot(PX - ax - t * dx, PY - ay - t * dy)


def smooth(a, b, x):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def ramp(t, stops):
    xs = [s[0] for s in stops]
    return np.stack([np.interp(t, xs, [s[1][i] for s in stops]) for i in range(3)], axis=-1).astype(np.float32)


def mix(a, b, w):
    w = w[..., None]
    return a * (1 - w) + np.asarray(b, dtype=np.float32) * w


def paint_wing(tag, spec, outline, box, size=1024):
    x0, y0, w, h = box
    gx = x0 + (np.arange(size, dtype=np.float32) + 0.5) / size * w
    gy = y0 + h - (np.arange(size, dtype=np.float32) + 0.5) / size * h  # row 0 = bottom of the wing
    PX, PY = np.meshgrid(gx, gy)
    root = spec["root"]
    inside = np.zeros(PX.shape, dtype=bool)
    d_edge = np.full(PX.shape, 1e6, dtype=np.float32)
    d_outer = d_edge.copy()
    d_border = d_edge.copy()
    for a, b in zip(outline, outline[1:] + outline[:1]):
        if a[1] != b[1]:
            cross = ((a[1] > PY) != (b[1] > PY)) & (PX < (b[0] - a[0]) * (PY - a[1]) / (b[1] - a[1]) + a[0])
            inside ^= cross
        d = seg_dist(PX, PY, a, b)
        far = math.hypot((a[0] + b[0]) / 2 - root[0], (a[1] + b[1]) / 2 - root[1])
        t = max(0.0, min(1.0, (far - 25) / 70))
        d_edge = np.minimum(d_edge, d)
        d_border = np.minimum(d_border, d - (1.6 + 6.4 * t))
        if far > 45:
            d_outer = np.minimum(d_outer, d)
    d_edge = np.where(inside, d_edge, 0)
    d_border = np.where(inside, d_border, -8)

    r = np.hypot(PX - root[0], PY - root[1])
    t = r / (r + d_outer + 1e-3)

    k = 0.85
    acc = np.zeros(PX.shape, dtype=np.float32)
    for curve in vein_curves(spec):
        d = np.full(PX.shape, 1e6, dtype=np.float32)
        for a, b in zip(curve, curve[1:]):
            d = np.minimum(d, seg_dist(PX, PY, a, b))
        acc += np.exp(-k * np.minimum(d, 60))
    d_vein = -np.log(acc + 1e-30) / k
    half = np.interp(r, [0, 60, 170], [2.3, 1.45, 0.95]).astype(np.float32)
    a_v, a_b = d_vein - half, d_border - 1.2
    cell_sd = -np.log(np.exp(-0.7 * np.clip(a_v, -20, 60)) + np.exp(-0.7 * np.clip(a_b, -20, 60))) / 0.7
    cell = smooth(-0.35, 0.45, cell_sd)

    fill = ramp(t, [(0.0, (255, 242, 170)), (0.50, (255, 218, 130)), (0.68, (255, 172, 112)),
                    (0.80, (255, 126, 138)), (0.88, (236, 102, 178)), (0.94, (188, 92, 204)),
                    (1.0, (142, 88, 206))])
    fill = mix(fill, (255, 232, 196), 0.34 * smooth(1.5, 12.0, cell_sd))  # pale middle of each cell
    fill = mix(fill, (236, 96, 140), 0.14 * (1 - smooth(0.2, 3.0, cell_sd)))  # soft inner outline
    vein = ramp(t, [(0.0, (244, 148, 108)), (0.60, (222, 90, 130)), (0.82, (168, 52, 148)),
                    (1.0, (88, 36, 134))])
    border = ramp(d_edge, [(0.0, (60, 30, 112)), (1.6, (150, 100, 232)), (3.2, (82, 42, 150)),
                           (8.0, (112, 56, 170)), (30.0, (120, 56, 164))])
    base = np.where((d_border < 0.6)[..., None], border, vein)
    base = mix(base, border, 1 - smooth(-0.5, 0.8, d_border))
    col_ = mix(base, fill, cell)

    glow = np.zeros(PX.shape, dtype=np.float32)
    for gx_, gy_, rx, ry, ang in spec["glow"]:
        c, s = math.cos(ang), math.sin(ang)
        u = (PX - gx_) * c + (PY - gy_) * s
        v = -(PX - gx_) * s + (PY - gy_) * c
        q = np.sqrt((u / rx) ** 2 + (v / ry) ** 2)
        glow = np.maximum(glow, (1 - smooth(0.45, 1.75, q)).astype(np.float32))
    glow_on = glow * (0.35 + 0.65 * cell) * smooth(-1.0, 3.0, d_border)
    col_ = mix(col_, (255, 240, 162), 0.92 * glow_on)

    spark = np.zeros(PX.shape, dtype=np.float32)
    halo = spark.copy()
    for sx, sy, R in spec["sparkle"]:
        dx, dy = np.abs(PX - sx) / R, np.abs(PY - sy) / R
        spark = np.maximum(spark, (1 - smooth(0.85, 1.05, dx ** 0.55 + dy ** 0.55)).astype(np.float32))
        halo = np.maximum(halo, np.exp(-((PX - sx) ** 2 + (PY - sy) ** 2) / (0.45 * R) ** 2))
    col_ = mix(col_, (230, 190, 255), 0.55 * halo)
    col_ = mix(col_, (255, 250, 235), spark)

    alpha = 1.0 - 0.09 * cell * (1 - glow_on) * (1 - spark)
    glow_amount = np.clip(0.78 + 0.18 * glow_on + 0.3 * spark - 0.14 * (1 - cell), 0, 1)[..., None]

    ridge = np.exp(-((d_vein - half - 0.9) / 0.6) ** 2) * cell  # raised-vein highlight on the back
    back = col_ * np.array((0.95, 0.89, 0.99), dtype=np.float32)
    back = mix(back, (255, 214, 240), 0.30 * ridge)
    back = mix(back, (255, 250, 235), spark)

    atlas = np.ones((size, size * 2, 4), dtype=np.float32)
    atlas[:, :size, :3], atlas[:, size:, :3] = col_ / 255, back / 255
    atlas[:, :size, 3] = atlas[:, size:, 3] = alpha
    emit = np.ones_like(atlas)
    emit[..., :3] = atlas[..., :3] * np.concatenate([glow_amount, glow_amount * 0.9], axis=1)
    tex = save_image(f"wing_{tag.lower()}", np.clip(atlas, 0, 1))
    etex = save_image(f"wing_{tag.lower()}_emit", np.clip(emit[::2, ::2], 0, 1))
    return tex, etex


def build_wing(tag, spec, outline, box, mat, side, suffix):
    x0, y0, w, h = box
    root_px, root_py = spec["root"]
    u_root = 198 - root_px
    reach = max(math.hypot(px - root_px, py - root_py) for px, py in outline)
    tan = math.tan(SWEEP)

    def place(px, py, off):
        u = 198 - px
        dist = math.hypot(px - root_px, py - root_py) / reach
        y = spec["root_y"] + (u - u_root) * S * tan + 0.09 * dist * dist
        return Vector((side * u * S, y + off * (0.028 - 0.012 * dist), Z(py)))

    def uv(px, py, back):
        fx = min(max((px - x0) / w, 0.002), 0.998)
        fy = min(max((y0 + h - py) / h, 0.002), 0.998)
        return ((fx + back) * 0.5, fy)

    pts = [Vector(p) for p in outline]
    n = len(pts)

    def near_edge(p):
        return min((geometry.intersect_point_line(p, pts[i], pts[(i + 1) % n])[0] - p).length for i in range(0, n, 1)) < 2.5

    xs, ys = [p[0] for p in outline], [p[1] for p in outline]
    grid = []
    gy = min(ys) + 3
    while gy < max(ys):
        gx = min(xs) + 3
        while gx < max(xs):
            p = Vector((gx, gy))
            if not near_edge(p):
                grid.append(p)
            gx += 5.5 / min(Q, 1.0)
        gy += 5.5 / min(Q, 1.0)
    cdt = geometry.delaunay_2d_cdt(pts + grid, [(i, (i + 1) % n) for i in range(n)], [list(range(n))], 1, 1e-5)
    v2, tris = cdt[0], cdt[2]

    verts, faces, uvs = [], [], []
    for off, back in ((-1, 0), (1, 1)):
        base = len(verts)
        verts += [place(p.x, p.y, off) for p in v2]
        for t in tris:
            faces.append(tuple(base + i for i in t))
            uvs.append([uv(v2[i].x, v2[i].y, back) for i in t])
    # membrane edge
    base = len(verts)
    for px, py in outline:
        verts += [place(px, py, -1), place(px, py, 1)]
    for i in range(n):
        j = (i + 1) % n
        faces.append((base + 2 * i, base + 2 * j, base + 2 * j + 1, base + 2 * i + 1))
        uvs.append([uv(*outline[i], 0), uv(*outline[j], 0), uv(*outline[j], 0), uv(*outline[i], 0)])
    # glossy rounded rim
    loop = [place(px, py, 0) for px, py in outline]
    rim_v, rim_f = tube(loop + loop[:3], lambda s: 0.030, seg=8, caps=False)
    rim_ends = 2 * lod(8)  # the two end fans are not wanted on a closed loop
    base = len(verts)
    verts += rim_v
    for f in rim_f[:-rim_ends]:
        faces.append(tuple(base + i for i in f))
        uvs.append([uv(abs(rim_v[i].x) / S if False else 198 - abs(rim_v[i].x) / S, 400 - rim_v[i].z / S, 0) for i in f])

    pivot = place(root_px, root_py, 0)
    name = f"Wing{tag}_{suffix}"
    ob = make_object(name, verts, faces, mat, uvs=uvs, parent=thorax, origin=pivot)

    # the two membrane sheets are separate islands, so point them outwards by hand (Roblox culls back faces)
    for p in ob.data.polygons:
        if p.index < 2 * len(tris) and (p.normal.y > 0) == (p.index < len(tris)):
            p.flip()

    bulb = pivot + Vector((-side * 0.055, -0.025, 0))
    v, f = ellipsoid(bulb, (0.095, 0.085, 0.125), seg=24, rings=16)
    cap = ellipsoid(bulb + Vector((side * 0.045, 0.045, 0.01)), (0.072, 0.062, 0.092), seg=20, rings=12)
    v, f = merge((v, f), cap)
    make_object(f"WingSocket{tag}_{suffix}", v, f, m_socket, parent=thorax, origin=pivot)
    return ob


for tag, spec in WINGS.items():
    outline = wing_outline(spec)
    xs, ys = [p[0] for p in outline], [p[1] for p in outline]
    box = (min(xs) - 4, min(ys) - 4, max(xs) - min(xs) + 8, max(ys) - min(ys) + 8)
    tex, etex = paint_wing(tag, spec, outline, box)
    mat = material(f"Wing{tag}", rough=0.32, tex=tex, emit_tex=etex, emit_strength=1.0, alpha_tex=True, coat=0.25)
    # dim the lit colour so the painted gradient is not washed out on top of the emission
    nt = mat.node_tree
    bsdf = nt.nodes["Principled BSDF"]
    src = bsdf.inputs["Base Color"].links[0].from_socket
    hsv = nt.nodes.new("ShaderNodeHueSaturation")
    hsv.inputs["Value"].default_value = 0.42
    nt.links.new(src, hsv.inputs["Color"])
    nt.links.new(hsv.outputs["Color"], bsdf.inputs["Base Color"])
    for side, suffix in ((1, "L"), (-1, "R")):
        build_wing(tag, spec, outline if Q >= 1 else outline[::2], box, mat, side, suffix)
