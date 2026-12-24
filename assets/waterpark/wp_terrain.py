"""Terrain helpers: textures, boulders, grass caps, studs, paths, water sheets."""
from wp_lib import *
import wp_lib
PALETTE.update({
    "WP_Rock": ("#94897B", .85, 0), "WP_RockLight": ("#ABA091", .85, 0), "WP_RockDark": ("#746B61", .88, 0),
    "WP_RockBrown": ("#B07E4C", .88, 0), "WP_RockBrownDark": ("#8F6238", .88, 0), "WP_Grass": ("#6CBB3C", .75, 0), "WP_GrassHigh": ("#7CC948", .75, 0), "WP_GrassStud": ("#83D24C", .7, 0), "WP_GrassStudHigh": ("#96DE62", .7, 0), "WP_Dirt": ("#DDBF88", .85, 0), "WP_PathStone": ("#A9A8A1", .75, 0),
    "WP_Water": ("#2DB4C8", .12, 0), "WP_Fall": ("#6FD6E3", .2, 0), "WP_FallFade": ("#6FD6E3", .2, 0), "WP_Foam": ("#E9FBFD", .5, 0),
    "WP_RiverBed": ("#1C8398", .9, 0), "WP_JumpMat": ("#34383E", .7, 0), "WP_Lily": ("#58A63A", .55, 0), "WP_LilyVein": ("#8CCB58", .55, 0), "WP_Coral": ("#E8745C", .45, 0), "WP_Panel": ("#D5DCE0", .5, 0), "WP_Dark": ("#3C4249", .5, 0), "WP_Glass": ("#A9DCE8", .1, 0), "WP_Pink": ("#EF7FA2", .4, 0), "WP_Mint": ("#58C6BB", .4, 0), "WP_Bun": ("#DDA35A", .6, 0), "WP_Patty": ("#6E4128", .7, 0), "WP_GlowBulbA": ("#FFE9A6", .3, 0), "WP_GlowBulbB": ("#FFE9A6", .3, 0), "WP_GlowFlame": ("#FF7A22", .5, 0), "WP_GlowFlameMid": ("#FFA52E", .5, 0), "WP_GlowFlameCore": ("#FFE066", .5, 0), "WP_Purple": ("#A552C6", .4, 0), "WP_SkyBlue": ("#46ABD6", .4, 0), "WP_Metal": ("#7B8897", .45, 0), "WP_MetalDark": ("#525D6B", .5, 0), "WP_Screen": ("#152033", .3, 0), "WP_Bubble": ("#8FE3F7", .1, 0), "WP_GlowCyan": ("#3FE3EE", .4, 0), "WP_GlowMagenta": ("#F067CF", .4, 0), "WP_GlowRingA": ("#3FE3EE", .4, 0), "WP_GlowRingB": ("#F067CF", .4, 0), "WP_Green": ("#5AD46A", .4, 0), "WP_Leaf": ("#79B93F", 0.7, 0), "WP_LeafLight": ("#8FCB50", 0.7, 0), "WP_LeafDark": ("#64A535", 0.7, 0), "WP_Bark": ("#8C5836", 0.7, 0), "WP_Bush": ("#3E9A4E", 0.7, 0), "WP_BushLight": ("#4DAE5A", 0.7, 0), "WP_BushLeaf": ("#62C267", 0.7, 0), "WP_Stem": ("#3B9145", 0.7, 0), "WP_LilyPink": ("#EC86A8", 0.7, 0), "WP_LilyPale": ("#F8BACB", 0.7, 0), "WP_Cloud": ("#F6FAFF", 0.7, 0), "WP_SignPink": ("#E66F7C", 0.7, 0), "WP_CrystalViolet": ("#B85BE6", 0.35, 0), "WP_CrystalVioletPale": ("#D69AF4", 0.35, 0), "WP_CrystalCyanPale": ("#A8EDFA", 0.35, 0), "WP_CrystalSky": ("#45C6EA", 0.35, 0), "WP_Mist": ("#F1FBFE", .9, 0), "WP_Yellow": ("#F5BE3B", .3, 0), "WP_SlideTeal": ("#35A9BC", .22, 0), "WP_Blue": ("#3E98DC", .3, 0), "WP_White": ("#EEF3F6", .35, 0), "WP_Orange": ("#F0823A", .4, 0), "WP_Rope": ("#D9B77C", .9, 0), "WP_Red": ("#E2574C", .6, 0), "WP_Cream": ("#F6EBCF", .6, 0), "WP_Glow": ("#FFD879", .3, 0), "WP_LogEnd": ("#D9A45F", .7, 0), "WP_Root": ("#70482A", .8, 0), "WP_CrystalCyan": ("#4FD6EA", .15, 0), "WP_CrystalGold": ("#F2B33A", .2, 0), "WP_CrystalMagenta": ("#C860E0", .15, 0)})
STUD_GAP, G_STUD_R, G_STUD_H = 4.0, 1.15, .5      # terrain studs


def fnoise(n, seed, fu, fv):
    """Tileable noise, larger fu/fv = finer detail along u/v."""
    rng = np.random.default_rng(seed)
    ky, kx = np.meshgrid(np.fft.fftfreq(n) * n, np.fft.fftfreq(n) * n, indexing="ij")
    a = np.fft.ifft2(np.fft.fft2(rng.normal(size=(n, n))) * np.exp(-(kx / fu) ** 2 - (ky / fv) ** 2)).real
    return (a - a.mean()) / a.std()


def rgb(h): return np.array([int(h[i:i + 2], 16) / 255 for i in (1, 3, 5)])


def tex(name):
    n = 512; base = rgb(PALETTE[name][0])
    if name.startswith(("WP_Rock", "WP_Stone")):
        a = fnoise(n, 5, 9, 9) * .035 + fnoise(n, 6, 60, 60) * .018
        return base * (1 + a)[..., None], None
    if name in ("WP_Grass", "WP_GrassHigh"):
        return base * (1 + fnoise(n, 7, 7, 7) * .045 + fnoise(n, 8, 80, 80) * .02)[..., None], None
    if name == "WP_Water":
        rng = np.random.default_rng(3); pts = rng.random((26, 2)); v, u = np.mgrid[0:n, 0:n] / n
        u = u + .012 * np.sin(2 * np.pi * (2 * v)); v = v + .012 * np.sin(2 * np.pi * 3 * u)
        d = np.sort(np.stack([np.hypot((u - x + .5) % 1 - .5, (v - y + .5) % 1 - .5) for x, y in pts]), 0)
        line = np.clip(1 - (d[1] - d[0]) / .022, 0, 1) ** 1.4
        soft = np.clip(fnoise(n, 9, 4, 4) * .5 + .5, 0, 1)
        c = base * (.93 + .12 * soft)[..., None]
        return c + (rgb("#A9EEF2") - c) * (line * (.25 + .5 * soft))[..., None], None
    if name in ("WP_Fall", "WP_FallFade"):
        s = fnoise(n, 11, 26, 2.2) + .5 * fnoise(n, 12, 60, 4)
        c = np.where((s > .95)[..., None], rgb("#F2FDFF"), np.where((s > .1)[..., None], rgb("#8FE2EC"), np.where((s > -.8)[..., None], base, rgb("#3DB9CC"))))
        if name == "WP_Fall": return c, None
        v = np.linspace(0, 1, n)[:, None]
        return c, np.clip(v * 1.5 + (s * .13) - .25, 0, 1)
    return None, None


LOOP = 360                                       # frames, same as one wheel turn
FADE_LEN, VREP = 58.0, 24.0
FLOW = {"WP_Water": (1, 1, 0), "WP_Fall": (12, 1, 0), "WP_FallFade": (12, FADE_LEN / VREP, -FADE_LEN / VREP)}   # repeats per loop, V scale, V start


def flow(nt, t, turns, scale, start):
    """Looping texture scroll along V."""
    mp = nt.nodes.new("ShaderNodeMapping"); uv = nt.nodes.new("ShaderNodeUVMap"); uv.uv_map = "UVMap"
    nt.links.new(uv.outputs[0], mp.inputs[0]); nt.links.new(mp.outputs[0], t.inputs[0]); mp.inputs["Scale"].default_value[1] = scale
    loc = mp.inputs["Location"]
    for f, v in ((1, start), (LOOP + 1, start + turns)): loc.default_value[1] = v; loc.keyframe_insert("default_value", index=1, frame=f)
    ad = nt.animation_data
    for fc in ad.action.layers[0].strips[0].channelbag(ad.action_slot).fcurves:
        for k in fc.keyframe_points: k.interpolation = "LINEAR"


_old = wp_lib.material
def material(name):
    m = bpy.data.materials.get(name)
    if m: return m
    m = _old(name)
    c, alpha = tex(name)
    nt = m.node_tree; b = nt.nodes["Principled BSDF"]
    if c is not None:
        n = c.shape[0]; img = bpy.data.images.new(name + "_BaseColor", n, n, alpha=alpha is not None)
        px = np.ones((n, n, 4), np.float32); px[..., :3] = np.clip(c, 0, 1)
        if alpha is not None: px[..., 3] = alpha
        img.pixels.foreach_set(px.ravel()); img.filepath_raw = os.path.join(TEX, "BaseColor", name + "_BaseColor.png"); img.file_format = "PNG"; img.save()
        t = nt.nodes.new("ShaderNodeTexImage"); t.image = img
        if alpha is not None:                      # colour scrolls, the fade stays put
            nt.links.new(t.outputs[1], b.inputs["Alpha"]); m.surface_render_method = "BLENDED"
            t.extension = "EXTEND"; material("WP_Fall"); t = nt.nodes.new("ShaderNodeTexImage"); t.image = bpy.data.images["WP_Fall_BaseColor"]
        nt.links.new(t.outputs[0], b.inputs["Base Color"])
        if name in FLOW: flow(nt, t, *FLOW[name])
    if name == "WP_Water": b.inputs["Alpha"].default_value = .86; m.surface_render_method = "BLENDED"
    if name in ("WP_Glass", "WP_Bubble", "WP_Mist"): b.inputs["Alpha"].default_value = .38; m.surface_render_method = "BLENDED"
    if name == "WP_Mist": b.inputs["Alpha"].default_value = .3; b.inputs["Emission Color"].default_value = (.9, .97, 1, 1); b.inputs["Emission Strength"].default_value = .55; b.inputs["Specular IOR Level"].default_value = 0; m.use_backface_culling = True; m.use_transparency_overlap = False
    if name.startswith(("WP_Crystal", "WP_Glow")):
        b.inputs["Emission Color"].default_value = (*lin(PALETTE[name][0]), 1); b.inputs["Emission Strength"].default_value = .45
    return m
wp_lib.material = material


def chaikin(poly, n=1, closed=True):
    for _ in range(n):
        out = [] if closed else [poly[0]]
        for a, b in zip(poly, poly[1:] + (poly[:1] if closed else [])):
            out += [(a[0] * .75 + b[0] * .25, a[1] * .75 + b[1] * .25), (a[0] * .25 + b[0] * .75, a[1] * .25 + b[1] * .75)]
        poly = out if closed else out + [poly[-1]]
    return poly
def area(p): return sum(a[0] * b[1] - b[0] * a[1] for a, b in zip(p, p[1:] + p[:1])) / 2
def ccw(p): return p if area(p) > 0 else p[::-1]
def resample(poly, step, closed=True):
    """Even spacing; returns (x, y, outward nx, ny) for a ccw outline."""
    q = poly + (poly[:1] if closed else []); d = [0]
    for a, b in zip(q, q[1:]): d.append(d[-1] + math.dist(a, b))
    n = max(3, round(d[-1] / step)); xs = np.linspace(0, d[-1], n, endpoint=not closed)
    X, Y = np.interp(xs, d, [a[0] for a in q]), np.interp(xs, d, [a[1] for a in q])
    if closed: tx, ty = np.roll(X, -1) - np.roll(X, 1), np.roll(Y, -1) - np.roll(Y, 1)
    else: tx, ty = np.gradient(X), np.gradient(Y)
    l = np.hypot(tx, ty) + 1e-9
    return [tuple(map(float, r)) for r in zip(X, Y, ty / l, -tx / l)]
def inside(P, poly):
    x, y = P[:, 0], P[:, 1]; r = np.zeros(len(P), bool)
    for (x1, y1), (x2, y2) in zip(poly, poly[1:] + poly[:1]):
        if y1 != y2: r ^= ((y1 > y) != (y2 > y)) & (x < (x2 - x1) * (y - y1) / (y2 - y1) + x1)
    return r
def dist(P, line, closed=False):
    best = np.full(len(P), 1e9)
    for a, b in zip(line, line[1:] + (line[:1] if closed else [])):
        a, b = np.array(a[:2], float), np.array(b[:2], float); d = b - a; k = np.clip(((P - a) @ d) / max(d @ d, 1e-9), 0, 1)
        best = np.minimum(best, np.hypot(*(P - a - k[:, None] * d).T))
    return best


def boulder(p, c, size, yaw, rng, mats=("WP_Rock", "WP_Rock", "WP_RockLight", "WP_RockDark"), taper=.8):
    """Chunky faceted rock: hull of a jittered block with chamfered corners."""
    t = bmesh.new(); sx, sy, sz = (v / 2 for v in size)
    for ix in (-1, 1):
        for iy in (-1, 1):
            for iz in (-1, 1):
                k = taper if iz > 0 else 1; j = lambda: rng.uniform(.80, 1.0); cx, cy, cz = ix * sx * k * j(), iy * sy * k * j(), iz * sz * j(); f = rng.uniform(.55, .75)
                t.verts.new((cx * f, cy, cz * .97)); t.verts.new((cx, cy * f, cz * f))
    r = bmesh.ops.convex_hull(t, input=t.verts[:])
    bmesh.ops.delete(t, geom=[v for v in t.verts if not v.link_faces], context="VERTS")
    bmesh.ops.dissolve_limit(t, angle_limit=.14, verts=t.verts[:], edges=t.edges[:]); bmesh.ops.triangulate(t, faces=t.faces[:])
    bmesh.ops.recalc_face_normals(t, faces=t.faces[:])
    p._add(t, rng.choice(mats), Matrix.Translation(c) @ Matrix.Rotation(yaw, 4, "Z"), 0)


def wall(p, rng, outline, z0, z1, wide, deep, keep=lambda x, y: True, rows=1):
    h = (z1 - z0) / rows
    for r in range(rows):
        for x, y, nx, ny in resample(outline, wide * .82):
            if not keep(x, y): continue
            hh = h * rng.uniform(1.0, 1.22); s = wide * rng.uniform(.95, 1.3); o = rng.uniform(-.6, .7) - .3 * r
            zc = min(z0 + h * r + hh / 2 - .4, z1 - hh / 2)
            boulder(p, (x + nx * o, y + ny * o, zc), (s, deep * rng.uniform(.9, 1.2), hh), math.atan2(ny, nx) + math.pi / 2, rng, taper=.86)


def grass_cap(p, poly, z, rng, mat="WP_Grass", drop=(1.1, 2.7), out=.9, thick=.45):
    """Flat grass top with a rounded lip and a jagged hanging edge."""
    ring = resample(ccw(poly), 2.4); t = bmesh.new()
    top = [t.verts.new((x, y, z)) for x, y, *_ in ring]
    mid = [t.verts.new((x + nx * out, y + ny * out, z - thick)) for x, y, nx, ny in ring]
    low = [t.verts.new((x + nx * out * .9, y + ny * out * .9, z - (drop[1] if i % 2 else drop[0]) * rng.uniform(.8, 1.15))) for i, (x, y, nx, ny) in enumerate(ring)]
    t.faces.new(top); n = len(ring)
    for i in range(n):
        j = (i + 1) % n; t.faces.new((mid[i], mid[j], top[j], top[i])); t.faces.new((low[i], low[j], mid[j], mid[i]))
    bmesh.ops.triangulate(t, faces=t.faces[:]); p._add(t, mat, Matrix(), 0)


def stud_field(name, pts, z, mat, coll, cell=88):
    """One mesh per map cell, so no mesh passes the size limit."""
    made = []
    for key in sorted({(math.floor(x / cell), math.floor(y / cell)) for x, y in pts}):
        q = [(x, y) for x, y in pts if (math.floor(x / cell), math.floor(y / cell)) == key]
        p = Part()
        t = bmesh.new()
        for x, y in q:                                       # one flat top face and eight sides per stud
            A = [math.tau * i / 8 for i in range(8)]; lo, hi = [[t.verts.new((x + G_STUD_R * k * math.cos(a), y + G_STUD_R * k * math.sin(a), z + h)) for a in A] for k, h in ((1, -.03), (.9, G_STUD_H))]
            t.faces.new(hi); [t.faces.new((lo[i], lo[(i + 1) % 8], hi[(i + 1) % 8], hi[i])) for i in range(8)]
        p._add(t, mat, Matrix(), 0)
        made.append(p.object(f"{name}_STUDS_{len(made) + 1:02d}", coll))
    return made


def ribbon(p, line, w, z, mat, rng=None, uvlen=None, closed=False):
    """Flat strip along a polyline; z may be a list."""
    r = resample(line, 3, closed); n = len(r); t = bmesh.new(); L = []
    for i, (x, y, nx, ny) in enumerate(r):
        k = w / 2 * (rng.uniform(.9, 1.08) if rng else 1); zz = z if not isinstance(z, list) else float(np.interp(i / (n - 1), np.linspace(0, 1, len(z)), z))
        L.append((t.verts.new((x - nx * k, y - ny * k, zz)), t.verts.new((x + nx * k, y + ny * k, zz))))
    for a, b in zip(L, L[1:] + (L[:1] if closed else [])): t.faces.new((a[1], b[1], b[0], a[0]))
    p._add(t, mat, Matrix(), 0)


def path_stones(p, line, w, z, rng):
    """Two or three irregular flat stones per row on a dirt strip."""
    r = resample(line, 4.3, False)
    for i, (x, y, nx, ny) in enumerate(r):
        n = 2 + i % 2; ww = (w - 1.6) / n
        for k in range(n):
            o = (k - (n - 1) / 2) * ww + rng.uniform(-.2, .2); m = 6
            t = bmesh.new(); a0 = rng.random() * 6
            pts = [((ww * .46) * math.cos(a0 + 2 * math.pi * q / m) * rng.uniform(.88, 1.06), 1.75 * math.sin(a0 + 2 * math.pi * q / m) * rng.uniform(.88, 1.06)) for q in range(m)]
            lo = [t.verts.new((a, b, -.05)) for a, b in pts]; hi = [t.verts.new((a * .9, b * .9, .32)) for a, b in pts]; t.faces.new(hi)
            for q in range(m): t.faces.new((lo[q], lo[(q + 1) % m], hi[(q + 1) % m], hi[q]))
            p._add(t, "WP_PathStone", Matrix.Translation((x + nx * o, y + ny * o, z)) @ Matrix.Rotation(math.atan2(ny, nx), 4, "Z"), 0)


def fall_sheet(p, prof, w, frame, mat, bulge=.7, cols=12, vrep=24.0, v01=None, wavy0=False):
    """Falling water: prof = (forward, z) points, frame maps x = across, y = forward. V runs along the flow."""
    t = bmesh.new(); uv = t.loops.layers.uv.new("u"); L = [0]
    for a, b in zip(prof, prof[1:]): L.append(L[-1] + math.dist(a, b))
    rows = []
    for r, (f, z) in enumerate(prof):
        rows.append([t.verts.new((w * (c / cols - .5), f + (bulge * abs(math.sin(c * math.pi / 2 + .6)) if 0 < r or wavy0 else 0), z)) for c in range(cols + 1)])
    fs = []
    for r in range(len(prof) - 1):
        for c in range(cols): fs.append((t.faces.new((rows[r][c], rows[r + 1][c], rows[r + 1][c + 1], rows[r][c + 1])), r, c))
    mi = p.mats.index(mat) if mat in p.mats else (p.mats.append(mat), len(p.mats) - 1)[1]
    vm = {v: p.bm.verts.new(frame @ v.co) for v in t.verts}
    for f, r, c in fs:
        nf = p.bm.faces.new([vm[v] for v in f.verts]); nf.material_index, nf.smooth = mi, True
        for l, (rr, cc) in zip(nf.loops, ((r, c), (r + 1, c), (r + 1, c + 1), (r, c + 1))):
            v = 1 - L[rr] / L[-1] if v01 else (L[-1] - L[rr]) / vrep
            l[p.uv].uv = (w * cc / cols / 16, v)
    t.free()


def foam_clump(p, c, r, rng, n=5, flat=.55):
    for i in range(n):
        t = bmesh.new(); rr = r * rng.uniform(.35, .7); bmesh.ops.create_icosphere(t, subdivisions=1, radius=rr); a = rng.random() * 6.28; k = r * rng.uniform(0, .8)
        bmesh.ops.scale(t, vec=(1, 1, flat + .2), verts=t.verts); p._add(t, "WP_Foam", Matrix.Translation(Vector(c) + Vector((k * math.cos(a), k * math.sin(a), rr * .15))), 0)


def spray(ID, coll, at, width, rng, loop=360):
    """Mist puffs that rise and thin out, and drops thrown up and forward (-Y) where a fall lands. Repeats over the loop."""
    def cycle(o, life, ph, path):
        for n in range(-1, loop // life + 1):
            for u, z, y, s in path:
                f = 1 + ph + life * (n + u); o.location = Vector(o["home"]) + Vector((0, y, z)); o.scale = (max(s, .01),) * 3; o.keyframe_insert("location", frame=f); o.keyframe_insert("scale", frame=f)
        o.animation_data.action.name = o.name + "_LOOP"
    def make(tag, i, n, r, spread, mat, x):
        p = Part()
        for k in range(n): t = bmesh.new(); bmesh.ops.create_icosphere(t, subdivisions=2 if mat == "WP_Mist" else 1, radius=r * rng.uniform(.6, 1.1)); p._add(t, mat, Matrix.Translation((spread * rng.uniform(-1, 1), spread * rng.uniform(-.4, .4), spread * rng.uniform(-.2, .3))), 0)
        o = p.object(f"{ID}_{tag}_{i + 1}", coll); o.data.polygons.foreach_set("use_smooth", [mat == "WP_Mist"] * len(o.data.polygons)); o["home"] = [at[0] + x, at[1] + rng.uniform(-1.2, .4), at[2]]; return o
    for i in range(5): cycle(make("MIST", i, 3, 1.5, 1.7, "WP_Mist", width * (i / 4 - .5) * .85), 120, i * 48 % 120, ((0, .2, 0, 0), (.25, 2.0, -.8, .8), (.6, 4.6, -1.8, 1.15), (.99, 7.4, -2.8, 0)))
    for i in range(6): h = rng.uniform(3.0, 5.0); cycle(make("DROPS", i, 4, .34, 1.3, "WP_Foam", width * (i / 5 - .5) * .9), 40, i * 13 % 40, [(u, .2 + 4 * h * u * (1 - u), -3.6 * u, (0 if u in (0, .96) else 1)) for u in (0, .12, .3, .5, .7, .86, .96)])


def crystal(p, base, h, r, tilt, yaw, mat):
    xf = Matrix.Translation(base) @ Matrix.Rotation(yaw, 4, "Z") @ Matrix.Rotation(tilt, 4, "Y")
    p.lathe([(0, -h * .1), (r * .75, 0), (r, h * .6), (0, h)], mat, xf, 6)
