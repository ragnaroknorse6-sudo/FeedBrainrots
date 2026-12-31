"""Helpers shared by the Lunar Drakino build scripts (run inside Blender). 1 unit = 1 stud, front = -Y."""

import math
import os

import bpy
import numpy as np
from mathutils import Vector

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def reset():
    bpy.ops.wm.read_factory_settings(use_empty=True)


def image(name, rgb, folder):
    """rgb: (H, W, 3) floats 0..1, row 0 = bottom (V = 0)."""
    h, w = rgb.shape[:2]
    img = bpy.data.images.new(name, w, h, alpha=True)
    rgba = np.ones((h, w, 4), np.float32)
    rgba[..., :3] = np.clip(rgb, 0, 1)
    img.pixels.foreach_set(rgba.ravel())
    img.filepath_raw = os.path.join(ROOT, folder, name + ".png")
    img.file_format = "PNG"
    img.save()
    return img


def material(name, colour, emissive):
    mat = bpy.data.materials.new(name)
    mat.use_nodes = True
    nt = mat.node_tree
    bsdf = nt.nodes["Principled BSDF"]
    bsdf.inputs["Roughness"].default_value = 0.55
    tex = nt.nodes.new("ShaderNodeTexImage")
    tex.image = colour
    nt.links.new(tex.outputs["Color"], bsdf.inputs["Base Color"])
    glow = nt.nodes.new("ShaderNodeTexImage")
    glow.image = emissive
    mix = nt.nodes.new("ShaderNodeMix")
    mix.data_type = "RGBA"
    mix.blend_type = "MULTIPLY"
    mix.inputs["Factor"].default_value = 1
    nt.links.new(tex.outputs["Color"], mix.inputs["A"])
    nt.links.new(glow.outputs["Color"], mix.inputs["B"])
    nt.links.new(mix.outputs["Result"], bsdf.inputs["Emission Color"])
    bsdf.inputs["Emission Strength"].default_value = 1.2
    return mat


def empty(name, location, parent=None, bone=None):
    o = bpy.data.objects.new(name, None)
    o.empty_display_size = 0.08
    bpy.context.scene.collection.objects.link(o)
    o.location = location
    if parent:
        bpy.context.view_layer.update()
        o.parent = parent
        if bone:
            o.parent_type = "BONE"
            o.parent_bone = bone
        bpy.context.view_layer.update()
        o.matrix_world.translation = Vector(location)
    return o


def tris(objs):
    return sum(sum(len(p.vertices) - 2 for p in o.data.polygons) for o in objs if o.type == "MESH")


def preview(path, centre, height, views=("front", "right", "back", "iso"), res=600):
    """Flat studio renders on black, one file per view, joined into one sheet."""
    scene = bpy.context.scene
    scene.render.engine = "BLENDER_EEVEE"
    scene.render.resolution_x = scene.render.resolution_y = res
    scene.view_settings.view_transform = "Standard"
    world = bpy.data.worlds.new("w")
    scene.world = world
    world.use_nodes = True
    bg = world.node_tree.nodes["Background"]
    bg.inputs["Color"].default_value = (0.05, 0.05, 0.06, 1)
    bg.inputs["Strength"].default_value = 1
    lights = []
    for energy, rot in ((2.4, (50, 0, -30)), (1.6, (60, 0, 150)), (1.4, (70, 0, 60)), (1.2, (70, 0, -100))):
        data = bpy.data.lights.new("sun", "SUN")
        data.energy = energy
        lamp = bpy.data.objects.new("sun", data)
        lamp.rotation_euler = [math.radians(a) for a in rot]
        scene.collection.objects.link(lamp)
        lights.append(lamp)
    cam_data = bpy.data.cameras.new("cam")
    cam_data.type = "ORTHO"
    cam_data.ortho_scale = height * 1.18
    cam = bpy.data.objects.new("cam", cam_data)
    scene.collection.objects.link(cam)
    scene.camera = cam
    centre = Vector(centre)
    directions = {"front": (0, -1, 0), "right": (-1, 0, 0), "back": (0, 1, 0), "left": (1, 0, 0), "iso": (-0.7, -1, 0.45)}
    tiles = []
    for view in views:
        d = Vector(directions[view]).normalized()
        cam.location = centre + d * 30
        cam.rotation_euler = (-d).to_track_quat("-Z", "Y").to_euler()
        scene.render.filepath = f"{path}_{view}.png"
        bpy.ops.render.render(write_still=True)
        img = bpy.data.images.load(scene.render.filepath)
        px = np.empty(res * res * 4, np.float32)
        img.pixels.foreach_get(px)
        tiles.append(px.reshape(res, res, 4))
        bpy.data.images.remove(img)
        os.remove(scene.render.filepath)
    sheet = np.concatenate(tiles, axis=1)
    out = bpy.data.images.new("sheet", res * len(views), res, alpha=True)
    out.pixels.foreach_set(sheet.ravel())
    out.filepath_raw = path + ".png"
    out.file_format = "PNG"
    out.save()
    bpy.data.images.remove(out)
    for o in lights + [cam]:
        bpy.data.objects.remove(o)


def export_fbx(path, objs):
    bpy.ops.object.select_all(action="DESELECT")
    for o in objs:
        o.select_set(True)
    bpy.context.view_layer.objects.active = objs[0]
    bpy.ops.export_scene.fbx(
        filepath=path, use_selection=True, global_scale=0.01, apply_unit_scale=True, bake_anim=False,
        add_leaf_bones=False, path_mode="COPY", embed_textures=True, mesh_smooth_type="FACE",
    )
