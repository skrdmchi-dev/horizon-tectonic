<p align="center">
  <img src="docs/images/title.png" alt="Tectonic for Horizon" width="580">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Horizon-26.4.1-blue?style=for-the-badge" alt="Horizon 26.4.1">
  <img src="https://img.shields.io/badge/Standalone-Zero%20Dependencies-brightgreen?style=for-the-badge" alt="Standalone">
  <img src="https://img.shields.io/badge/Terralith-Terratonic%20Compatible-blueviolet?style=for-the-badge" alt="Terratonic Compatible">
  <img src="https://img.shields.io/badge/License-MIT-green?style=for-the-badge" alt="MIT License">
</p>

<p align="center">
  <b>Soaring mountain ranges, sweeping continental rivers, deep subterranean caverns, and realistic coastlines — ported natively for Horizon 26.4.1 with full Terralith (Terratonic) compatibility.</b>
</p>

---

## Showcase

<p align="center">
  <img src="docs/images/tectonic_sunset_valley.png" alt="Tectonic Sunset Over Sweeping River Valley and Mountain Peaks (48 Chunks)" width="88%">
  <br>
  <em>48-chunk Horizon vista (nearly 8,000 live chunks!) showing sweeping Tectonic river valleys, forested mountain ridges, and natural cliff arches at dusk.</em>
</p>

<p align="center">
  <img src="docs/images/tectonic_river_mountains.png" alt="Daytime Tectonic Continental River and Highlands" width="88%">
  <br>
  <em>Broad navigable rivers, smooth coastal shelves, and dramatic mountain silhouettes with solid underground stone &amp; cavern generation.</em>
</p>

---

## What's Fixed for Horizon 26.4.1

- **26.4.1 Noise Settings &amp; Solid Underground Stone:** Uses Horizon 26.4.1's native `minecraft:overworld` material rule and `minecraft:water` fluid defaults so stone, deepslate, ores, and caves generate 100% solidly (fixing the hollow-underground bug caused by legacy upgraded material rules).
- **Terratonic Overlay Included:** Ships with both standalone **Tectonic** and the **Terratonic** compatibility overlay (`overlay.terratonic/`) so you can run Tectonic + Terralith together seamlessly!
- **One-Command Installer:** Includes [`install-datapack.ps1`](install-datapack.ps1) to install into any Horizon instance's `new-world-datapacks/` folder (`-WithTerralith` automatically applies the Terratonic overlay).

---

## Installation

### Option A: Automated Script (Windows)
```powershell
# Standalone Tectonic:
.\install-datapack.ps1 -InstanceDir "$env:APPDATA\horizon\instances\YOUR_INSTANCE"

# Combined with Terralith (Terratonic mode):
.\install-datapack.ps1 -InstanceDir "$env:APPDATA\horizon\instances\YOUR_INSTANCE" -WithTerralith
```

### Option B: Manual Install
1. Download `tectonic-*-datapack.zip` (or the companion `tectonic-*.hmod`) from [Releases](../../releases).
2. Extract the datapack into `<your-horizon-instance>/new-world-datapacks/tectonic/` (or `terratonic/` when combining with Terralith).
3. Create a new world in Horizon `26.4.1` and enjoy sweeping continental terrain!

---

## Credits &amp; License

- Original worldgen datapack/mod: **Tectonic** by **Apollo** (MIT License).
- Horizon `26.4.1` compatibility port &amp; companion wrapper. Licensed under **MIT**.
