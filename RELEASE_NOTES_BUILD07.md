# RedHotTools-CP2077 — Build 07 Enhanced NPC Inspector

**Unofficial community prerelease** for Cyberpunk 2077 **2.51**. The reference environment used Cyber Engine Tweaks 1.39.0, RED4ext 1.32.0, Codeware 1.22.1 and Windows 11 x64. These are not verified minimum versions.

The 2.51 address update is included. INK hooks that lacked valid addresses remain disabled, avoiding the earlier Address Resolver startup failure. Widget Picker and Pointer Override are also disabled.

Build 07 adds direct NPC targeting and component inspection to World Inspector. It shows EntityID, RecordID, appearance, mesh paths, mesh appearances and chunk masks when available. Nine component filters, dynamic search, collapsible entries, Refresh, Clear and clipboard actions help explore large NPCs. Exports include full and filtered JSON, CSV, TXT, a unique Mesh List and a WolvenKit resource discovery manifest. The manifest is **not** a native WolvenKit import format.

**Install:** Back up any existing RedHotTools installation and extract `RedHotTools-CP2077-2.51-Build07.zip` into the Cyberpunk 2077 root directory. See [installation instructions](docs/INSTALLATION.md). The ZIP contains the RED4ext DLL and CET interface. Do not mix it with older RedHotTools files.

**Validation limits:** Build 06 was reported working in game. Build 07's new UI and exports passed static and simulated tests but have not yet been validated in Cyberpunk. A general nearby NPC scan is not implemented. See [known issues](docs/KNOWN_ISSUES.md).

Original Red Hot Tools by **Pavel Siberx**: https://github.com/psiberx/cp2077-red-hot-tools. Copyright (c) 2022 Pavel Siberx. Community modifications Copyright (c) 2026 epokeone. MIT license and dependency licenses are retained.
