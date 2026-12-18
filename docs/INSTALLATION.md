# Installation and removal

1. Confirm Cyberpunk 2077 2.51, RED4ext and Cyber Engine Tweaks. Record the versions you actually use; the reference versions are in [COMPATIBILITY.md](COMPATIBILITY.md).
2. Back up any existing `red4ext/plugins/RedHotTools/` and `bin/x64/plugins/cyber_engine_tweaks/mods/RedHotTools/` folders. Keep existing exports.
3. Extract `RedHotTools-CP2077-2.51-Build07.zip` into the Cyberpunk 2077 root directory. The archive's `red4ext` and `bin` folders must merge with the game folders. No installer is included.
4. Launch the game yourself. Open the CET overlay and check World Inspector and NPC Inspector. Report any Address Resolver error with a redacted log.

Default NPC exports are placed in `bin/x64/plugins/cyber_engine_tweaks/mods/RedHotTools/Exports/`. To remove this build, close the game and delete only its `RedHotTools` plugin and CET mod folders after checking for shared files. Preserve any exports you want to keep. This project does not alter game saves or `Cyberpunk2077.exe`.
