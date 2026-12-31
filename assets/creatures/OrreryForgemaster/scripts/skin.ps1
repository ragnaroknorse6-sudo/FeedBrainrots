# UniRig skin weights for OUR skeleton (18 named bones): skin.ps1 in.fbx out.fbx
# in.fbx holds the mesh and the armature; UniRig predicts the weights and keeps the bone names.
param([Parameter(Mandatory)][string]$InFile, [Parameter(Mandatory)][string]$OutFile, [int]$Seed = 12345)
$ErrorActionPreference = 'Stop'
$rig = 'D:\AI\UniRig'
$env:HF_HOME = 'D:\AI\hf-cache'
$env:HF_HUB_OFFLINE = '1'
$env:PYTHONUTF8 = '1'
$env:PATH = "$rig\.venv\Scripts;$env:PATH"
$src = (Resolve-Path -LiteralPath $InFile).Path
$dst = [IO.Path]::GetFullPath($OutFile)
$work = Join-Path $rig ("work\" + [guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Force $work | Out-Null
Copy-Item -LiteralPath $src "$work\skeleton.fbx"
Push-Location $rig
try {
    & python -m src.data.extract --config=configs/data/quick_inference.yaml --require_suffix=obj,fbx,FBX,dae,glb,gltf,vrm `
        --force_override=true --num_runs=1 --id=0 --time=run --faces_target_count=50000 "--input=$work\skeleton.fbx" "--output_dir=$work\npz"
    if ($LASTEXITCODE -ne 0) { throw 'extract failed' }
    & python run.py --task=configs/task/quick_inference_unirig_skin.yaml "--seed=$Seed" "--input=$work\skeleton.fbx" `
        "--output=$work\skin.fbx" "--npz_dir=$work\npz" --data_name=raw_data.npz
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path "$work\skin.fbx")) { throw 'skin failed' }
    Copy-Item "$work\skin.fbx" $dst -Force
    Write-Host "Skinned: $dst"
} finally { Pop-Location }
