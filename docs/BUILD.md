# Build from source

1. On Windows x64, install Visual Studio C++ Build Tools, a Windows SDK and [xmake](https://xmake.io/).
2. Clone this repository with `git clone --recurse-submodules https://github.com/epokeone/RedHotTools-CP2077.git`. In an existing clone, run `git submodule update --init --recursive`.
3. Use a Visual Studio x64 developer prompt. Run `xmake f -p windows -a x64 -m release` and `xmake` from the repository root. Consult `xmake.lua` for the exact build targets and package dependencies.
4. The release DLL currently uses the native Build 06 artifact. A fresh compile has **not** been proven byte identical to that DLL. Test any new DLL in an isolated installation before distributing it.
5. To check the NPC data module locally, run `npm ci --prefix tests/npc-inspector` followed by `node tests/npc-inspector/run_tests.js`. This uses a Lua simulation and syntax parser; it does not launch Cyberpunk.

Do not modify Cyberpunk2077.exe or replace an installed DLL automatically. Source `support/cet` provides the CET interface; the release archive places it under `bin/x64/plugins/cyber_engine_tweaks/mods/RedHotTools/`.
