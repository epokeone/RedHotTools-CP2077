# Install Test12 Lua-only

Install the official [RedHotTools v1.3.0-beta.14](https://github.com/psiberx/cp2077-red-hot-tools/releases/tag/v1.3.0-beta.14) first. BETA14 is required and supplies the native DLL and resources. The reference environment is Cyberpunk 2077 2.51 on Windows x64, Cyber Engine Tweaks 1.39.0, RED4ext 1.32.0 and Codeware 1.22.1.

1. Verify the SHA256 of `red4ext/plugins/RedHotTools/RedHotTools.dll` against `39d664829dc6f1339ef8b39016b12ea6f46fdde700a9b7f81424edfa64636185`.
2. With the game closed, back up your installed RedHotTools CET folder and any exports you want to keep.
3. Extract `RedHotTools-CP2077-2.51-Test12-LuaOnly.zip` at the game root, preserving paths. The `bin/x64/plugins/cyber_engine_tweaks/mods/RedHotTools/` files overlay the official CET scripts. The ZIP contains 17 Lua scripts and the export directory placeholder, plus the license and documentation.
4. Start the game manually and use World Inspector in CET. Component group and text search can be combined in Watch. Use Copy and export in Inspect, Watch or Lookup for eligible targets.

Restore the backed-up official CET folder to remove the overlay. Keep your exports separately. See the [release notes](RELEASE_NOTES.md) in the source preview for test results and known limitations.
