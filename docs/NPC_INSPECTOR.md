# NPC Inspector

Aim at an NPC, then press **Inspect Targeted NPC**. The tab reads the target through CET rather than the World Nodes resolver. Refresh rereads the selected entity; Clear removes it. Selection persists while you look away and is cleared when the entity disappears or a game session ends.

Component names, classes, mesh paths, mesh appearances and chunk masks appear when available. Optional state, materials, transform and associated resource properties are read under protected calls and show `N/A` when unavailable. The category labels are heuristics, and non-zero chunk masks do not prove on-screen visibility.

Filters: All Components, Meshes Only, Clothing Only, Body Components, Accessories, Animations, Effects, Non-zero Chunk Mask and Zero Chunk Mask. Search checks component name, class, mesh path and mesh appearance. Expand All/Collapse All control component sections. Copy buttons use CET's ImGui clipboard API.

**Export JSON** includes the selected NPC and all components. **Export Filtered JSON**, CSV, TXT and Mesh List use the current filters. CSV quotes fields and doubles embedded quotes. Mesh List contains unique paths for WolvenKit searches. **Export for WolvenKit** creates a resource discovery manifest, not a native import file. JSON stores EntityID and chunk masks as strings so Lua/JSON numeric precision is not lost after CET supplies their string values.

Exports default to `RedHotTools/Exports/` under the CET mod. A different existing writable folder can be entered in the tab. Filenames contain record, timestamp and export type; a numeric suffix avoids silent overwrite. The UI shows the path or an error. File writing in the actual game still requires runtime testing.
