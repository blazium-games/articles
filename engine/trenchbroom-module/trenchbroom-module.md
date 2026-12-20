---
title: "TrenchBroom and Quake-style maps"
description: "The TrenchBroom module brings a Quake-style level workflow to Blazium: FGD entity definitions, .map files, palettes and WADs, plus configs for TrenchBroom and NetRadiant Custom."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: trenchbroom-module
author: Bioblaze Payne
hosts: []
---
# TrenchBroom and Quake-style maps

Brush-based level editors like TrenchBroom are still the fastest way to block out some kinds of levels. The TrenchBroom module lets you build levels there and bring them into Blazium.

## What it reads and writes

- `QuakeMapFile` loads `.map` files.
- `QuakePaletteFile` and `QuakeWadFile` load classic palettes and texture WADs.
- `BlaziumFGDFile` and its classes describe your game's entities as an FGD file, so the level editor knows them.
- `NetRadiantCustomGamePackConfig` and `NetRadiantCustomShader` write a game pack for NetRadiant Custom.

An FGD can target TrenchBroom, J.A.C.K. or NetRadiant Custom:

```gdscript
var fgd: BlaziumFGDFile = TrenchbroomDefaults.create_default_fgd()
fgd.target_map_editor = BlaziumFGDFile.EDITOR_TRENCHBROOM
```

You define entities once in Blazium, export the FGD and game config, build the level in the external editor, and import the `.map` back as a scene.

The test project runs with `--editor`. On the released 0.9.83 editor every test passes; the process then crashes while shutting down, after the summary is printed. That exit crash is reported to the engine team.

## See it run

![TrenchBroom tests running on Blazium 0.9.83](assets/trenchbroom-tests.gif)

The [trenchbroom_module_tests](https://github.com/blazium-games/trenchbroom_module_tests) project runs 26 Autowork tests with 375 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-trenchbroom-walkthrough.mp4) shows the test code it runs.
