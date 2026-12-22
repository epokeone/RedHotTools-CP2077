# RedHotTools - CP2077 2.51 - Enhanced Inspector Sources Preview - Test12

Experimental community pre-release based on Runtime-Test11-Feedback02. **Official RedHotTools v1.3.0-beta.14 is required.** Install it from [the upstream release](https://github.com/psiberx/cp2077-red-hot-tools/releases/tag/v1.3.0-beta.14), then apply the Lua-only ZIP following the installation guide.

## Changes requested in upstream review

1. Register **Copy and export** in `getTargetActions()` and use the shared renderer. The action is available for targets with an Entity ID in Inspect, Watch and Lookup.
2. Define the nine component groups with the existing `Enumeration` helper.
3. Compute component group membership when resolving components, then reuse it for filtering and filtered exports.
4. Skip the direct `GetLookAtObject()` query when the primary Game Physics result is already an NPCPuppet. The existing camera and physics paths remain in use, with one direct lookup where a fallback is needed.
5. Use CET's JSON encoder. Pass Entity IDs and Chunk Masks as strings to keep their full 64-bit precision, including decimal and hexadecimal masks.

The preview preserves the original tabs and highlighting, protected reads for optional entity data, automatic PlayerPuppet tracking, and manual tracking for multiple entities. Copy and export supports entity summaries, filtered component copies, full and filtered JSON, CSV, TXT, Mesh List and a WolvenKit resource discovery manifest.

## Validation and known limitations

The initial user session reported 20 positive checks out of 22, with no crash. It covered NPCPuppet and generic entEntity inspection, bounding boxes, native outline and fill, rapid target changes, player and manual Watch, Unwatch, the nine groups, export generation, overlay reopening and Alt+Tab. Later user tests confirmed combined group and text filtering in Watch and normal Inspect behavior after a fresh CET Reload Mods.

- Earlier tests reported intermittent native access violations at `Cyberpunk2077.exe + 0x239B5A3` (`0xC0000005`, read at `0xE0`). The cause remains unknown.
- Inspect once stopped producing targets after Reload Mods and recovered after reinstalling Feedback02. A subsequent Reload Mods succeeded. The incident remains intermittent, unresolved and non-blocking.
- Watch entries remained visible after moving 500 m to 1 km away. Actual engine unload and handle expiration were not established in that test.
- Export generation was validated manually. Automated tests exercised UTF-8, paths and 64-bit precision with CET's JSON encoder. The actual generated export files from the latest session were unavailable for retrospective inspection.
- Widget Picker is unavailable for Cyberpunk 2077 2.51 according to the upstream maintainer. Some component classifications remain approximate.

RedHotTools was created by Pavel Siberx. This preview distributes community Lua changes under the MIT license. The WolvenKit manifest is intended for resource discovery.
