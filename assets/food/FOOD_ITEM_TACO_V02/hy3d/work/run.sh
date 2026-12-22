set -e
B="/c/Program Files/Blender Foundation/Blender 5.3/blender.exe"; PY=/d/AI/Hunyuan3D2_WinPortable/python_standalone/python.exe
"$B" -b -P seg.py 2>&1 | grep -E "Error|Trace|line |TRIS" || true
$PY bake.py
"$B" -b -P final.py 2>&1 | grep -E "Error|Trace|line |FINAL|REIMPORT"
$PY compose.py
