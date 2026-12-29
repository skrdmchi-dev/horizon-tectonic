//! Tectonic for Horizon (MIT License).
//! Standalone Horizon mod — works with or without physblock installed.
//! Worldgen overrides ship in `datapack/` (26.3+ upgraded) for `<instance>/new-world-datapacks/tectonic/`.

use mod_api::{Hooks, Registrar, RegistrationContext};

#[derive(Default)]
struct TectonicMod;

#[mod_api::horizon_mod]
impl Hooks for TectonicMod {
    fn register(&self, _r: &mut dyn Registrar, _cx: &RegistrationContext) {
        // Worldgen terrain overhaul is supplied via Horizon's 26.3+ worldgen datapack
        // layer (`new-world-datapacks/tectonic`) so Tectonic works cleanly in any
        // Horizon instance without requiring physblock or foreign-namespace mixins.
    }
}
