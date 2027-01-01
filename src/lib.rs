//! Tectonic for Horizon (MIT License).
//! Standalone Horizon mod — works with or without physblock installed.
//! Automatically unpacks its embedded 26.4+ worldgen datapack into
//! `<instance>/new-world-datapacks/tectonic/` on first launch so Tectonic terrain
//! generates immediately on every new world without running any manual scripts.

use mod_api::{Hooks, Registrar, RegistrationContext};
use std::fs;
use std::path::{Path, PathBuf};

mod datapack_data;
use datapack_data::DATAPACK_BUNDLE;

fn find_instance_dir() -> Option<PathBuf> {
    // Check --game-dir / --gameDir CLI arg if passed by Horizon Launcher, else cwd.
    let mut args = std::env::args_os().skip(1);
    while let Some(arg) = args.next() {
        let s = arg.to_string_lossy();
        if s == "--game-dir" || s == "--gameDir" {
            if let Some(v) = args.next() {
                let p = PathBuf::from(v);
                if p.is_dir() {
                    return Some(p);
                }
            }
        } else if let Some(rest) = s.strip_prefix("--game-dir=").or_else(|| s.strip_prefix("--gameDir=")) {
            let p = PathBuf::from(rest);
            if p.is_dir() {
                return Some(p);
            }
        }
    }
    let cwd = std::env::current_dir().ok()?;
    if cwd.join("saves").is_dir() || cwd.join("horizon-native-mods").is_dir() || cwd.join("options.txt").is_file() {
        return Some(cwd);
    }
    None
}

fn ensure_tectonic_datapack(instance_dir: &Path) {
    let nwd = instance_dir.join("new-world-datapacks");
    // Respect Terratonic compatibility pack if already installed alongside Terralith
    if nwd.join("terratonic").join("pack.mcmeta").is_file() {
        return;
    }
    let target = nwd.join("tectonic");
    let marker = target.join(".tectonic-v3.0.23");
    if marker.is_file() && target.join("pack.mcmeta").is_file() {
        return;
    }

    let mut pos = 0usize;
    let buf = DATAPACK_BUNDLE;
    while pos + 4 <= buf.len() {
        let path_len = u32::from_le_bytes(buf[pos..pos + 4].try_into().unwrap()) as usize;
        pos += 4;
        if pos + path_len + 4 > buf.len() {
            break;
        }
        let Ok(rel) = std::str::from_utf8(&buf[pos..pos + path_len]) else {
            break;
        };
        pos += path_len;
        let data_len = u32::from_le_bytes(buf[pos..pos + 4].try_into().unwrap()) as usize;
        pos += 4;
        if pos + data_len > buf.len() {
            break;
        }
        let data = &buf[pos..pos + data_len];
        pos += data_len;

        if rel.contains("..") || rel.starts_with('/') {
            continue;
        }
        let out_path = target.join(rel);
        if let Some(parent) = out_path.parent() {
            let _ = fs::create_dir_all(parent);
        }
        let _ = fs::write(&out_path, data);
    }
    let _ = fs::write(&marker, b"3.0.23");
}

#[derive(Default)]
struct TectonicMod;

#[mod_api::horizon_mod]
impl Hooks for TectonicMod {
    fn register(&self, _r: &mut dyn Registrar, _cx: &RegistrationContext) {
        if let Some(dir) = find_instance_dir() {
            ensure_tectonic_datapack(&dir);
        }
    }
}
