"""Four turnaround views -> mesh with Hunyuan3D-2mv-turbo. usage: mv_shape.py name suffix out.glb"""
import os, sys, time
root = r"D:\AI\Hunyuan3D2_WinPortable"
os.environ["HF_HUB_CACHE"] = os.environ["HY3DGEN_MODELS"] = os.path.join(root, "HuggingFaceHub")
sys.path.insert(0, os.path.join(root, "Hunyuan3D-2"))
import torch
from PIL import Image
from hy3dgen.shapegen import Hunyuan3DDiTFlowMatchingPipeline, FloaterRemover, DegenerateFaceRemover, FaceReducer
refs = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "refs")
pipe = Hunyuan3DDiTFlowMatchingPipeline.from_pretrained("tencent/Hunyuan3D-2mv", subfolder="hunyuan3d-dit-v2-mv-turbo", variant="fp16")
# FlashVDM left off: it needs a second VAE download.
# the Apex back sheet is hidden behind the rings and shows the wrong arm, so it is left out
VIEWS = {"baby": ("front", "left", "back"), "grown": ("front", "left", "back"), "apex": ("front", "left")}
for name, suffix in [(n, "") for n in (sys.argv[1:] or VIEWS)]:
    t = time.time()
    imgs = {v: Image.open(os.path.join(refs, f"{name}_{v}{suffix}.png")).convert("RGBA") for v in VIEWS[name]}
    mesh = pipe(image=imgs, num_inference_steps=12, octree_resolution=380, num_chunks=20000,
                generator=torch.manual_seed(1234), output_type="trimesh")[0]
    mesh = DegenerateFaceRemover()(FloaterRemover()(mesh))
    mesh = FaceReducer()(mesh, max_facenum=80000)
    mesh.export(os.path.join(os.path.dirname(os.path.abspath(__file__)), f"{name}_raw.glb"))
    print(f"done {name} faces={len(mesh.faces)} {time.time()-t:.0f}s", flush=True)
