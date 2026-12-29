# Tectonic for Horizon

Standalone Horizon port of [Tectonic](https://modrinth.com/mod/tectonic) by Apollo (MIT License).
Works completely standalone — **no `physblock` or Create required**, and compatible alongside `physblock` + Create addons.

## What's included
- `horizon-mod.toml` + `src/lib.rs`: standalone Horizon native mod package (`id = "tectonic"`, zero `physblock` dependency).
- `datapack/`: full Tectonic worldgen datapack upgraded to Minecraft 26.3+/Horizon 26.4.1 format (136 density functions, 35 noises, 4 noise settings, 5 carvers, 15 placed features, with the `overlay.mod` offset clamp converted to `max(min(...))` for 26.3+ compatibility).
- `install-datapack.ps1` / `install-datapack.sh`: copies `datapack/` into `<instance>/new-world-datapacks/tectonic/` so every new world in that Horizon instance generates with Tectonic terrain automatically.

## Installing into a Horizon instance
```powershell
.\install-datapack.ps1 -InstanceDir "$env:APPDATA\horizon\instances\<your-instance>"
```
Existing worlds keep their current terrain; any newly created world automatically enables `[file/tectonic (world)]`.

### Using with Terralith (Terratonic combo)
To run Tectonic's mountains/rivers together with Terralith's 100+ biomes, install Terralith via `horizon-terralith`, then run:
```powershell
.\install-datapack.ps1 -InstanceDir "$env:APPDATA\horizon\instances\<your-instance>" -WithTerralith
```
This installs `terratonic` (activating `overlay.terratonic` layered above `terralith`).

## License
MIT License — original Tectonic by Apollo (`https://github.com/Apollounknowndev/tectonic`).
