param(
    [string]$TargetDir = (Join-Path $HOME ".agents\skills")
)

$ErrorActionPreference = "Stop"
$Source = Join-Path $PSScriptRoot "skills\multi-model-orca-lead"
$Dest = Join-Path $TargetDir "multi-model-orca-lead"

New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
if (Test-Path $Dest) {
    Remove-Item -LiteralPath $Dest -Recurse -Force
}
Copy-Item -Path $Source -Destination $Dest -Recurse -Force

Write-Host "Installed multi-model-orca-lead skill to: $Dest" -ForegroundColor Green
Write-Host "Start a new agent session and say: '按老规矩多模型开工' or mention 'multi-model-orca-lead'."
