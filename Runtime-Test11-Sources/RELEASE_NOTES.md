# RedHotTools — CP2077 2.51 — Enhanced Inspector Sources Preview

**Experimental, unofficial source-only preview.** This pre-release contains the Lua sources and BETA14 comparison patch only. It does not contain `RedHotTools.dll` and is not an installable runtime package.

The corresponding Diagnostic-References runtime was tested with Cyberpunk 2077 2.51, CET 1.39.0, RED4ext 1.32.0 and Codeware 1.22.1 on Windows 11 x64. These sources add contextual NPCPuppet and PlayerPuppet details in Inspect, Watch and Lookup, including Name, nine component groups, text search, a shared Copy and export menu, JSON/CSV/TXT/Mesh List output, a WolvenKit discovery manifest and exact 64-bit Chunk Mask serialization. The seven historical tabs remain; no NPC-only tab is introduced. INK source files are unchanged from BETA14.

## Stability notice

Earlier Runtime-Test08, Runtime-Test10 (historical attribution has some uncertainty), Runtime-Test11 and Diagnostic-Highlight sessions reported intermittent native crashes:

```text
Cyberpunk2077.exe + 0x239B5A3
Exception : 0xC0000005
Operation : Read
Address : 0xE0
```

The cause remains unknown. Diagnostic-References completed one user-reported test session without a crash while native highlighting remained active. This does not confirm a fix or stable release. Widget Picker is not implemented for Cyberpunk 2077 2.51, per psiberx. Some component classifications need further review.

Original project credit: Pavel Siberx / psiberx. This is not an official RedHotTools release.
