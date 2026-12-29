param(
    [Parameter(Mandatory)][string]$InstanceDir
)
$ErrorActionPreference = "Stop"
$dst = Join-Path $InstanceDir "new-world-datapacks\tectonic"
Remove-Item $dst -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Path (Split-Path $dst -Parent) -Force | Out-Null
Copy-Item (Join-Path $PSScriptRoot "datapack") $dst -Recurse -Force
Write-Host "Installed Tectonic 26.3+ worldgen datapack to $dst"
