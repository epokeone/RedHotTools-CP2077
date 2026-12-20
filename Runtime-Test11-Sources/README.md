# RedHotTools — CP2077 2.51 — Enhanced Inspector Sources Preview

Unofficial community source preview based on RedHotTools 1.3.0 BETA14. This is not an official release by psiberx. **This source-only preview is not an installable mod package and does not include RedHotTools.dll.**

## Compatibility and provenance

- The corresponding runtime package was tested by the project owner on Cyberpunk 2077 2.51, Windows 11 x64, CET 1.39.0, RED4ext 1.32.0 and Codeware 1.22.1.
- The source snapshot under `Sources/` is copied from the tested Diagnostic-References package and contains its 17 Lua files. It does not redistribute the DLL or any game files.
- `DIFF_BETA14_TO_DIAGNOSTIC_REFERENCES.patch` compares it with the CET scripts from the archived official BETA14 source snapshot (tag commit `e829340a623d52732f66f88c463292b94c2ecbac`).
- The work follows psiberx's review guidance: NPC information and actions are contextual in Inspect, Watch and Lookup; the seven historical tabs remain; there is no NPC-only tab. INK Lua remains unchanged from BETA14.

## Features represented by these Lua sources

- NPCPuppet and PlayerPuppet inspection, including Name and entity details.
- Nine component groups combined with text search.
- Shared Copy and export menu: JSON (all and filtered), CSV, TXT, Mesh List and WolvenKit discovery manifest.
- Chunk Mask values retained as exact 64-bit strings in exports.
- Multiple watched NPCs; native outline/fill, bounding boxes, origins and distances in the corresponding BETA14 runtime.

The WolvenKit manifest is a resource discovery aid, not a native WolvenKit import format. Some component category assignments still need improvement.

## Known limitations and risk

- The matching runtime package is experimental; long-term stability is not confirmed.
- Previous test sessions reported intermittent native crashes with this signature:

  ```text
  Cyberpunk2077.exe + 0x239B5A3
  Exception : 0xC0000005
  Operation : Read
  Address : 0xE0
  ```

  The cause remains unknown. Diagnostic-References completed one user-reported session without a crash while native highlighting was active. One successful session does not establish a fix.
- Widget Picker is not implemented for Cyberpunk 2077 2.51, according to maintainer psiberx.
- Some component category assignments remain provisional.
- No compatibility claim is made for other game versions.

## Source and licenses

The `Sources/` tree contains the Lua payload corresponding to Diagnostic-References. The patch records its differences from official BETA14 CET sources. The original MIT license and `Copyright (c) 2022 Pavel Siberx` credit are retained; community modifications are separately credited. Dependency notices and the unresolved binary notice review are documented in `THIRD_PARTY_NOTICES.md`.

Original project: [psiberx/cp2077-red-hot-tools](https://github.com/psiberx/cp2077-red-hot-tools). Community repository: [epokeone/RedHotTools-CP2077](https://github.com/epokeone/RedHotTools-CP2077).
