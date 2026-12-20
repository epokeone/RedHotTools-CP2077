# Third-party notices and redistribution review

## RedHotTools

The upstream source snapshot carries the MIT License and the notice `Copyright (c) 2022 Pavel Siberx`. The upstream notice is retained in `LICENSE`. Community changes do not replace the original credit.

## Dependencies identified in the BETA14 source snapshot

The BETA14 `xmake.lua` lists RED4ext.SDK, nameof, semver, WIL, fmt, hopscotch-map, MinHook, spdlog, tiltedcore, plus the vendored filewatch header. Public upstream metadata identifies these as MIT except MinHook (BSD-2-Clause); the BETA14 archive itself includes WIL and semver license files but not all submodule/package notices. Relevant upstream references: [RED4ext.SDK MIT](https://github.com/WopsS/RED4ext.SDK/blob/master/LICENSE.md), [WIL MIT](https://github.com/microsoft/wil/blob/master/LICENSE), [semver MIT](https://github.com/Neargye/semver/blob/master/LICENSE), [hopscotch-map MIT](https://github.com/Tessil/hopscotch-map/blob/master/LICENSE), [spdlog MIT](https://github.com/gabime/spdlog/blob/v1.x/LICENSE), [fmt MIT](https://github.com/fmtlib/fmt/blob/master/LICENSE), [MinHook license](https://github.com/TsudaKageyu/minhook/blob/master/LICENSE.txt), and [nameof](https://github.com/Neargye/nameof).

The exact versions resolved by Xmake for the official BETA14 binary are not pinned in the available `xmake.lua`, so this review establishes project/dependency license families, not the complete exact binary notice set. The `nameof`, fmt, hopscotch-map, MinHook, spdlog and tiltedcore notices are not all embedded in the archived source snapshot. Catch2 appears only under the semver test tree in the inspected source; it is not in the runtime ZIP.

## Scope and remaining check

The source-only payload currently intended for public review contains no native DLL. The full runtime ZIP is held outside `PublicPayload/`. Its DLL matches the DLL extracted from the locally archived official `RedHotTools-1.3.0.zip`: `39d664829dc6f1339ef8b39016b12ea6f46fdde700a9b7f81424edfa64636185`. The upstream project and identified dependencies use permissive MIT/BSD terms, but exact package revisions and the complete notice set for this DLL were not established in this preparation. Do not publish the full ZIP until the official BETA14 redistribution terms and notices for every statically linked dependency are confirmed. Do not represent this checklist as a legal opinion.
