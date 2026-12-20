---
title: "Interactive DVD export"
description: "The Interactive DVD module authors menus, chapters and buttons in the editor and exports a playable DVD-Video image."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: interactive-dvd-export
author: Bioblaze Payne
hosts: []
---
# Interactive DVD export

The Interactive DVD module exports a Blazium project as a DVD-Video disc image that a set-top player can run: menus with highlighted buttons, chapters, and the navigation commands that connect them. You build the menus as scenes, and the exporter bakes them into MPEG-2 video, subpicture highlights and the IFO files a player reads.

## The model

`InterDVDDisc` holds menus, titles and chapters. `InterDVDMenu` and `InterDVDMenuPage` are the screens, `InterDVDButton` and `InterDVDHotspot` are what the remote can select, and `InterDVDInstruction` is a navigation command. `InterDVDMachine` runs those commands in the editor so you can test a disc before burning it.

Disc-wide defaults come from project settings under `blazium/inter_dvd/`. From the test project:

```gdscript
var project := InterDVDProject.new()
project.seed_from_project_settings()
print(project.region_mask, " ", project.parental_level, " ", project.ac3_bitrate_k)
```

Region mask, parental level, AC3 bitrate, GOP size and title-safe margins all come from there, so a team can set them once.

The export uses its own Windows preset, and the test project includes a PowerShell gate that builds a disc end to end. The Autowork run is recorded below.

## See it run

![Interactive DVD tests running on Blazium 0.9.83](assets/inter-dvd-tests.gif)

The [inter_dvd_module_tests](https://github.com/blazium-games/inter_dvd_module_tests) project runs 24 Autowork tests with 203 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-inter-dvd-walkthrough.mp4) shows the test code it runs.
