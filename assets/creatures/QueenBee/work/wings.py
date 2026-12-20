# Four translucent wings. Exec'd from the end of build.py (uses its helpers).

# Outlines are in the wing's own plane: u = out from the root, v = up, in reference pixels.
UPPER = [(0, -3), (16, 12), (40, 27), (70, 39), (101, 43), (122, 35), (131, 18), (125, 1), (105, -13),
         (74, -21), (40, -19), (14, -12)]
LOWER = [(0, 2), (20, 9), (48, 13), (80, 8), (101, -5), (108, -22), (98, -38), (78, -45), (52, -39),
         (27, -24), (8, -10)]
# main veins: polylines from the root; side branches: from a point on a vein to the edge
VEINS = {
    "upper": [[(2, 0), (40, 12), (80, 26), (112, 37)], [(2, 0), (48, 5), (92, 11), (127, 15)],
              [(2, -1), (44, -6), (84, -9), (116, -8)], [(2, -2), (30, -11), (58, -17), (78, -19)]],
    "lower": [[(2, 0), (36, 1), (68, -5), (100, -10)], [(2, -1), (34, -9), (66, -22), (98, -34)],
              [(2, -2), (28, -14), (50, -30), (66, -41)]],
}
BRANCHES = {
    "upper": [((40, 12), (58, 34)), ((63, 20), (86, 41)), ((88, 29), (119, 34)), ((55, 6), (88, 24)),
              ((85, 10), (125, 27)), ((60, -7), (96, 1)), ((86, -9), (112, -11)), ((44, -15), (60, -21)),
              ((24, 7), (30, 20))],
    "lower": [((36, 1), (52, 11)), ((62, -4), (86, 5)), ((46, -13), (78, -13)), ((66, -22), (80, -42)),
              ((40, -23), (44, -34)), ((80, -28), (105, -22))],
}


def closed_spline(pts, n_per=10):
    n_per = lod(n_per, 4)
    Q = [Vector((p[0], p[1], 0)) for p in pts]
    n = len(Q)
    out = []
    for i in range(n):
        p0, p1, p2, p3 = Q[(i - 1) % n], Q[i], Q[(i + 1) % n], Q[(i + 2) % n]
        if i == n - 1:  # keep the root corner sharp
            p3 = p2
        if i == 0:
            p0 = p1
        for j in range(n_per):
            t = j / n_per
            q = 0.5 * ((2 * p1) + (-p0 + p2) * t + (2 * p0 - 5 * p1 + 4 * p2 - p3) * t * t
                       + (-p0 + 3 * p1 - 3 * p2 + p3) * t ** 3)
            out.append((q.x, q.y))
    return out


def wing_texture(kind, outline):
    us, vs = [p[0] for p in outline], [p[1] for p in outline]
    u0, u1, v0, v1 = min(us), max(us), min(vs), max(vs)
    w = 1024
    h = int(w * (v1 - v0) / (u1 - u0))
    Um, Vm = np.meshgrid(u0 + (np.arange(w) + 0.5) / w * (u1 - u0), v0 + (np.arange(h) + 0.5) / h * (v1 - v0))

    def seg_dist(a, b):
        ax, ay, bx, by = *a, *b
        dx, dy = bx - ax, by - ay
        t = np.clip(((Um - ax) * dx + (Vm - ay) * dy) / max(dx * dx + dy * dy, 1e-9), 0, 1)
        return np.hypot(Um - ax - t * dx, Vm - ay - t * dy)

    edge = np.full(Um.shape, 1e9)
    for i in range(len(outline)):
        edge = np.minimum(edge, seg_dist(outline[i], outline[(i + 1) % len(outline)]))
    vein = np.zeros(Um.shape)

    def stroke(line, w0, w1):
        nonlocal vein
        n = len(line) - 1
        for i in range(n):
            width = w0 + (w1 - w0) * (i + 0.5) / n
            vein = np.maximum(vein, np.clip((width - seg_dist(line[i], line[i + 1])) / 0.35 + 0.5, 0, 1))

    for poly in VEINS[kind]:
        stroke([(p.x, p.y) for p in catmull([Vector((a, b, 0)) for a, b in poly], 8)], 1.15, 0.45)
    for a, b in BRANCHES[kind]:
        mid = ((a[0] + b[0]) / 2, (a[1] + b[1]) / 2 + 1.6)
        stroke([(p.x, p.y) for p in catmull([Vector((*q, 0)) for q in (a, mid, b)], 6)], 0.65, 0.3)

    root_d = np.hypot(Um, Vm)
    t = np.clip(root_d / (u1 * 0.95), 0, 1)[..., None]
    c = np.array((150, 196, 235)) * (1 - t) + np.array((206, 232, 250)) * t
    rim = np.clip(1 - edge / 7.0, 0, 1)[..., None]
    c = c * (1 - rim * 0.6) + np.array((238, 248, 255)) * rim * 0.6
    c = c * (1 - vein[..., None]) + np.array((96, 150, 210)) * vein[..., None]
    alpha = 0.72 + 0.14 * rim[..., 0]
    alpha = alpha * (1 - vein) + 0.96 * vein
    rgba = np.ones((h, w, 4))
    rgba[..., :3] = np.clip(c / 255, 0, 1)
    rgba[..., 3] = alpha
    return save_image("wing_" + kind, rgba), (u0, u1, v0, v1)


PITCH = 24  # tops lean back so the wing faces catch light from above
wing_root = bpy.data.objects.new("Wings", None)
col.objects.link(wing_root)
wing_root.parent = torso_root

#        kind, outline, root height (px), tilt up (deg), sweep back (deg)
for kind, ctrl, py, tilt, sweep in (("upper", UPPER, 258, 11, 20), ("lower", LOWER, 268, 6, 26)):
    outline = closed_spline(ctrl)
    tex, (u0, u1, v0, v1) = wing_texture(kind, outline)
    mat = material("Wing_" + kind, (184, 216, 244), rough=0.16, tex=tex, alpha_tex=True, emit=0.36)
    for side, tag in ((1, "L"), (-1, "R")):
        base = Vector((side * 0.16, 0.42, Z(py)))
        ct, st = math.cos(math.radians(tilt)), math.sin(math.radians(tilt))
        cs, ss = math.cos(math.radians(sweep)), math.sin(math.radians(sweep))

        def W(u, v, base=base, side=side):
            ru, rv = u * ct - v * st, u * st + v * ct
            cp, sp = math.cos(math.radians(PITCH)), math.sin(math.radians(PITCH))
            return base + Vector((side * ru * S * cs, ru * S * ss + rv * S * sp, rv * S * cp))

        cu = sum(p[0] for p in outline) / len(outline)
        cv = sum(p[1] for p in outline) / len(outline)
        rings, n = lod(8, 3), len(outline)
        flat = [(cu, cv)]
        for j in range(1, rings + 1):
            flat += [(cu + (u - cu) * j / rings, cv + (v - cv) * j / rings) for u, v in outline]
        faces = [(0, 1 + k, 1 + (k + 1) % n) for k in range(n)]
        for j in range(rings - 1):
            for k in range(n):
                a, b = 1 + j * n + k, 1 + j * n + (k + 1) % n
                faces.append((a, a + n, b + n, b))
        uvs = [[((flat[i][0] - u0) / (u1 - u0), (flat[i][1] - v0) / (v1 - v0)) for i in f] for f in faces]
        name = f"Wing{kind.title()}_{tag}"
        wing = make_object(name, [W(*p) for p in flat], faces, mat, uvs=uvs, parent=wing_root, origin=base)
        rim = [W(*p) for p in outline] + [W(*outline[0])]
        part(name + "_Border", tube(rim, lambda s: 0.026, seg=10), m_wingedge, parent=wing, origin=base)
        part(f"WingJoint{kind.title()}_{tag}",
             merge(ellipsoid(base, (0.075, 0.06, 0.06), seg=20, rings=14),
                   tube([Vector((side * 0.05, 0.30, Z(py))), base], lambda s: 0.05, seg=14)),
             m_honey, parent=torso_root, origin=base)

# clasp that gathers the four wing roots
part("WingClasp", ellipsoid((0, 0.43, Z(263)), (0.19, 0.10, 0.15), seg=28, rings=18), m_honey,
     parent=torso_root, origin=(0, 0.43, Z(263)))
