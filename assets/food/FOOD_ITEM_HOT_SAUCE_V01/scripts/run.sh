B="/c/Program Files/Blender Foundation/Blender 5.3/blender.exe"
for n in GoldenBurger IceCream HotSauce BreadCrumb; do "$B" -b -P build.py -- $n 2>&1 | grep -E "Error|Trace|line [0-9]|FINAL|REIMPORT"; done
/d/AI/Hunyuan3D2_WinPortable/python_standalone/python.exe compose.py
