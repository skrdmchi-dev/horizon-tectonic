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
    # Activate Tectonic's built-in Terratonic compatibility overlay so it layers cleanly above Terralith
    $metaPath = Join-Path $dst "pack.mcmeta"
    $meta = Get-Content $metaPath -Raw | ConvertFrom-Json
    $entries = [System.Collections.ArrayList]@($meta.overlays.entries)
    if (-not ($entries | Where-Object { $_.directory -eq "overlay.terratonic" })) {
        $null = $entries.Add([PSCustomObject]@{
            directory  = "overlay.terratonic"
            formats    = @(1, 999)
            max_format = 999
            min_format = 1
        })
        $meta.overlays.entries = $entries.ToArray()
        ($meta | ConvertTo-Json -Depth 12) | Set-Content -Path $metaPath -Encoding UTF8
    }
    Write-Host "Installed Terratonic (Tectonic + Terralith compatibility overlay) to $dst"
    Write-Host "Make sure Terralith is also installed in $(Join-Path $InstanceDir 'new-world-datapacks\terralith')"
} else {
    Write-Host "Installed Tectonic 26.3+ worldgen datapack to $dst"
}
