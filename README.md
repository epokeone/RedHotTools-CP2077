# RedHotTools-CP2077

[Français](README_FR.md) · [Installation](docs/INSTALLATION.md) · [Build guide](docs/BUILD.md) · [Known issues](docs/KNOWN_ISSUES.md)

## Project

RedHotTools-CP2077 is an **unofficial community continuation** of [Red Hot Tools by Pavel Siberx](https://github.com/psiberx/cp2077-red-hot-tools). Build 07 targets Cyberpunk 2077 2.51 and adds direct NPC inspection to the existing World Inspector. The internal plugin remains `RedHotTools`.

## NPC Inspector — In-game preview

![Enhanced NPC Inspector - Build 07](docs/screenshots/NPC-Inspector-Build07.webp)

Enhanced NPC Inspector running on Cyberpunk 2077 2.51,
showing NPC identification, component filtering
and data export capabilities.

## Download

- [RedHotTools-CP2077-2.51-Build07.zip](https://github.com/epokeone/RedHotTools-CP2077/releases/download/v1.3.0-build07/RedHotTools-CP2077-2.51-Build07.zip)
- [Build 07 release page](https://github.com/epokeone/RedHotTools-CP2077/releases/tag/v1.3.0-build07)
- [SHA256SUMS.txt](https://github.com/epokeone/RedHotTools-CP2077/releases/download/v1.3.0-build07/SHA256SUMS.txt)

## Origin and features

The upstream project provides mod development tools and World Inspector. This build retains the Inspect, Scan, Watch, Lookup, Streaming, Settings and Hotkeys tabs, plus NPC Inspector. Direct targeting reads NPC EntityID, RecordID, appearance, components, mesh resource paths, mesh appearances and chunk masks through CET. NPC Inspector adds nine component filters, dynamic search, collapsible components, Expand All/Collapse All, Refresh/Clear and clipboard copy. The NPC remains selected when you look away while the entity exists.

## Compatibility and dependencies

Reference environment: Cyberpunk 2077 **2.51**, Cyber Engine Tweaks **1.39.0**, RED4ext **1.32.0**, Codeware **1.22.1**, Windows **11 x64**. These are versions used in the project, **not verified minimum versions**. Other game versions are untested. Install RED4ext and CET before installing this package; Codeware was present in the reference environment. See [compatibility details](docs/COMPATIBILITY.md).

## Installation and removal

Download [RedHotTools-CP2077-2.51-Build07.zip](https://github.com/epokeone/RedHotTools-CP2077/releases/download/v1.3.0-build07/RedHotTools-CP2077-2.51-Build07.zip) from the prerelease, back up any current RedHotTools installation, then extract the archive into the Cyberpunk 2077 root directory. The archive contains `red4ext/plugins/RedHotTools/RedHotTools.dll` and `bin/x64/plugins/cyber_engine_tweaks/mods/RedHotTools/`. Restart the game manually. To remove it, delete only those installed RedHotTools paths after checking that no other installation uses them; keep your own exports. [Detailed steps](docs/INSTALLATION.md).

## World Inspector and NPC Inspector

Use the CET overlay to open World Inspector. The original World Inspector tabs support world nodes and their existing tools. Open **NPC Inspector**, aim at an NPC, and choose **Inspect Targeted NPC**. Refresh rereads the selected entity; Clear removes the selection. Component entries expand to show available values. Missing properties display `N/A`.

## Filters and search

The filters are All Components, Meshes Only, Clothing Only, Body Components, Accessories, Animations, Effects, Non-zero Chunk Mask and Zero Chunk Mask. Search checks component name, class, mesh path and mesh appearance without case sensitivity. Categories are inferred from names, classes and paths. A non-zero chunk mask does **not** prove visibility.

## JSON, CSV, TXT and mesh exports

NPC Inspector can export full or filtered JSON, CSV, TXT and a deduplicated Mesh List. Entity IDs and 64-bit chunk masks are written as strings. Exports default to `RedHotTools/Exports/` under the CET mod directory; the UI accepts an existing writable directory. Filenames include the NPC record, timestamp and export type, with a suffix if a name already exists. [Field details](docs/NPC_INSPECTOR.md).

## WolvenKit resource discovery

**Export for WolvenKit** creates a JSON resource discovery manifest with mesh paths and component instances. It helps locate resources in WolvenKit; it is **not a native WolvenKit import format**.

## Screenshots

The [Build 07 NPC Inspector capture](docs/screenshots/NPC-Inspector-Build07.webp) shows NPC identification, component filters and export controls. Additional verified captures can later be added for other views.

## Known limitations

Build 07's new UI and exports passed static and simulated tests but have **not yet been validated in game**. The prior Build 06 was reported working at runtime. INK inspection, Widget Picker and Pointer Override remain disabled because required native addresses are unavailable. A general scan of all nearby NPCs is not implemented. See [known issues](docs/KNOWN_ISSUES.md).

## Build from source and bug reports

Follow [docs/BUILD.md](docs/BUILD.md), including submodule checkout and xmake Release x64. Report bugs through GitHub Issues with the game, CET and RED4ext versions, steps to reproduce and relevant logs with personal paths and tokens removed. See [CONTRIBUTING.md](CONTRIBUTING.md).

## Credits and license

Original Red Hot Tools: **Pavel Siberx**, Copyright (c) 2022. Community modifications: Copyright (c) 2026 epokeone. This continuation is not affiliated with or endorsed by the original author or CD PROJEKT RED. Project code is under [MIT](LICENSE); dependency licenses remain with their respective packages and submodules.
