---
title: "Export navigation meshes for your game server"
description: "The Navmesh Export module bakes 2D and 3D navigation meshes in the editor and exports them as plain data for servers written outside the engine."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: navmesh-export-module
author: Bioblaze Payne
hosts: []
---
# Export navigation meshes for your game server

Many multiplayer games run their authoritative server in another language. That server still needs the level's walkable areas. The Navmesh Export module bakes 2D and 3D navigation meshes in the editor and writes them out as plain data, so the server can path-find on the same mesh the client uses.

## From a scene to data

`NavimeshExporter` is an editor singleton. Point it at a node with navigation regions:

```gdscript
var payload: Dictionary = NavimeshExporter.collect_from_node(region, NavimeshExporter.DIMENSION_3D)
print(payload["format"])             # "blazium.navimesh"
var regions: Array = payload["regions"]
print(regions[0]["dimension"])       # "3d"
print(regions[0]["vertices"].size(), " vertices, ", regions[0]["polygons"].size(), " polygons")
```

The result is vertices and polygon indices per region, tagged with its dimension, which any language can read. `NavimeshExportTools` adds the editor menu entry, so designers can export without a script.

The test project has fixture scenes for 2D, 3D, mixed and empty navigation, and runs in editor mode because the exporter is an editor singleton.

## See it run

![Navmesh Export tests running on Blazium 0.9.83](assets/navimesh-export-tests.gif)

The [navimesh_export_module_tests](https://github.com/blazium-games/navimesh_export_module_tests) project runs 15 Autowork tests with 80 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-navimesh-export-walkthrough.mp4) shows the test code it runs.
