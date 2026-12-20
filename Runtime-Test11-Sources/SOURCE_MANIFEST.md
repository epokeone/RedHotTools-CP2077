# Lua source snapshot manifest

This snapshot is copied from `Reference/BETA14/RuntimeTest11Stability/Diagnostic-References/Package/bin/x64/plugins/cyber_engine_tweaks/mods/RedHotTools/`. It contains the CET Lua payload corresponding to the prepared runtime ZIP, not the native DLL. Preserve the `bin/x64/plugins/cyber_engine_tweaks/mods/RedHotTools/` path when installing.

The source snapshot consists of the complete Lua payload from the package (17 `.lua` files) and `Exports/README.txt`. It includes unchanged official BETA14 INK files. The staged source was copied directly from the package's prepared tree; no Lua edits were applied during publication preparation.

Comparison baseline: `BETA14-Source.zip` in the workspace, source commit `e829340a623d52732f66f88c463292b94c2ecbac`, path `support/cet/`. The patch `DIFF_BETA14_TO_DIAGNOSTIC_REFERENCES.patch` compares that official tree with this snapshot. Only three paths differ: `modules/world/main.lua` (diagnostic/reference instrumentation plus previously integrated contextual inspector work), the added `libs/ComponentExports.lua`, and the added `Exports/README.txt`. INK Lua is unchanged.

Key hashes:

- Snapshot `modules/world/main.lua`: `a73a3316bd717cedee8c8aba5c5a4c65ed35dd1c594b8897760208ac9829ad77`.
- Snapshot `libs/ComponentExports.lua`: `cf23f19b77b81e3d3161ace88d27f7b5ac2e496429d106ad32fb60a6655c5711`.
- Patch: `e69a9175965a8144916c1e61be4afddda6ea3749f8117db1cb1c55088eaa442a`.

The comparison files under `References/` are local preparation evidence only; do not copy them into the public source tree. Do not publish logs, dumps, game files, configs, or the native DLL as source.
