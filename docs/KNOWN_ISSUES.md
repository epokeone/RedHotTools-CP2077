# Known issues and validation status

- Build 07's new NPC UI and export actions have passed syntax and simulated data tests, but not a Cyberpunk runtime test. Build 06 was reported working in game.
- INK inspection, Widget Picker and Pointer Override remain disabled because the six relevant native address constants are unresolved for Cyberpunk 2077 2.51. No arbitrary addresses are substituted.
- A general scan of all nearby NPCs is not implemented. Direct targeting through **Inspect Targeted NPC** is available; any existing tagged-entity scan is separate.
- Component categories are inferred from names, classes and paths. A non-zero chunk mask alone is not visibility evidence.
- Materials, transforms, entity template paths and other optional fields may display `N/A` if CET does not expose them for the selected entity.
- Export directories must exist and be writable. Concurrent processes writing the same filename are not covered by an atomic reservation.
- Compatibility outside the reference versions is unverified.
