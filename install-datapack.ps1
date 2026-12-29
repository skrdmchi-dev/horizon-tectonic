param(
    [Parameter(Mandatory)][string]$InstanceDir,
    [switch]$WithTerralith
)
$ErrorActionPreference = "Stop"
$packName = if ($WithTerralith) { "terratonic" } else { "tectonic" }
$dst = Join-Path $InstanceDir "new-world-datapacks\$packName"
# Remove the other variant so tectonic and terratonic don't both load at once
$other = Join-Path $InstanceDir ("new-world-datapacks\" + $(if ($WithTerralith) { "tectonic" } else { "terratonic" }))
Remove-Item $dst -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item $other -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Path (Split-Path $dst -Parent) -Force | Out-Null
Copy-Item (Join-Path $PSScriptRoot "datapack") $dst -Recurse -Force

if ($WithTerralith) {
    # Flatten overlay.terratonic/data directly onto data/ so Horizon loads every Terratonic density function cleanly
    $overlayData = Join-Path $dst "overlay.terratonic\data"
    if (-not (Test-Path $overlayData)) {
        throw "Missing overlay.terratonic/data in $dst"
    }
    Get-ChildItem $overlayData -Recurse -File | ForEach-Object {
        $rel = $_.FullName.Substring($overlayData.Length).TrimStart('\', '/')
        $target = Join-Path (Join-Path $dst "data") $rel
        New-Item -ItemType Directory -Path (Split-Path $target -Parent) -Force | Out-Null
        Copy-Item $_.FullName $target -Force
    }
    # Clean unused overlay directories out of the installed pack
    Get-ChildItem $dst -Directory -Filter "overlay.*" | Remove-Item -Recurse -Force
    Write-Host "Installed flattened Terratonic (Tectonic + Terralith compatibility) to $dst"
    Write-Host "Make sure Terralith is also installed in $(Join-Path $InstanceDir 'new-world-datapacks\terralith')"
} else {
    Get-ChildItem $dst -Directory -Filter "overlay.*" | Remove-Item -Recurse -Force
    Write-Host "Installed flattened Tectonic 26.4+ worldgen datapack to $dst"
}
