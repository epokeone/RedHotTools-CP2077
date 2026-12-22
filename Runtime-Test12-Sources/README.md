# RedHotTools for Cyberpunk 2077 2.51 · Test12 Sources Preview

Test12 is an experimental, unofficial community preview based on Runtime-Test11-Feedback02. The 17 CET Lua scripts in `Sources/` match the validated Feedback02 package byte for byte. RedHotTools was created by Pavel Siberx ([psiberx](https://github.com/psiberx/cp2077-red-hot-tools)).

**Install the official RedHotTools v1.3.0-beta.14 first.** The Lua overlay uses the official DLL and resources from that release. Use the Lua-only release asset for manual installation. See [installation](README_INSTALL.md), [release notes](RELEASE_NOTES.md) and [checksums](SHA256SUMS.txt).

## What changed since the Test11 preview

The Test12 preview keeps contextual inspection in Inspect, Watch and Lookup, with the seven existing World Inspector tabs. It retains the protected reads for optional attachment and vendor data, automatic PlayerPuppet tracking, manual Watch and Unwatch, and the original native highlighting through BETA14.

The integration follows five upstream review requests. Copy and export uses `getTargetActions()` and the shared action renderer. Component groups use `Enumeration`. Group membership is computed once per component resolution and reused for filtering and export. The direct NPC lookup is skipped when the primary Game Physics result is already an NPCPuppet. JSON uses CET's encoder with 64-bit identifiers and masks preserved as strings.

## Source comparison

`DIFF_BETA14_TO_FEEDBACK02.patch` compares the Lua scripts and export folder placeholder against the locally archived official BETA14 release, using paths relative to the game root. `SHA256SUMS.txt` lists each public payload file other than the checksum list itself. See [third-party notices](THIRD_PARTY_NOTICES.md) and the [MIT license](LICENSE).
