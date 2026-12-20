---
title: "Ship a Blazium project as a screensaver, a live wallpaper or a disc"
description: "Three Windows export targets: a .scr screensaver, a live wallpaper behind the desktop icons, and an autorun.inf for discs and USB sticks."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: windows-export-targets
author: Bioblaze Payne
hosts: []
---
# Ship a Blazium project as a screensaver, a live wallpaper or a disc

Three small modules add Windows export targets that most engines leave to hand-made tools. Each one has its own export preset, so you pick it in the Export dialog like any other platform.

## Screensaver

The screensaver export produces a `.scr` file. Project settings under `blazium/screensaver/` choose the scenes Windows asks for: the saver itself, the configure dialog, the unlock and change-password scenes, and whether mouse movement or any input quits it. It uses a flavored export template built with `screensaver_template=yes`.

## Live wallpaper

The live wallpaper export runs your project behind the desktop icons. At runtime the `LiveWallpaper` singleton tells you whether you are attached to the desktop:

```gdscript
if LiveWallpaper.get_mode() != LiveWallpaper.MODE_DISABLED and LiveWallpaper.is_attached():
	pass  # running as the wallpaper
```

It also uses a flavored template, built with `livewallpaper_template=yes`.

## Disc and USB autorun

The device autorun export writes an `autorun.inf` next to your build. `AutorunInf` builds the file, and leaves out any field you did not set:

```gdscript
var inf := AutorunInf.new()
inf.open = "MyGame.exe"
inf.icon = "MyGame.exe,0"
inf.label = "My Game"
inf.action = "Start My Game"
var text := inf.build()
```

All three are Windows-only. Each test project includes a PowerShell gate that checks the export end to end, and the Autowork runs are recorded below.

## See it run

![Screensaver tests running on Blazium 0.9.83](assets/screensaver-tests.gif)

The [screensaver_module_tests](https://github.com/blazium-games/screensaver_module_tests) project runs 15 Autowork tests with 81 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-screensaver-walkthrough.mp4) shows the test code it runs.

![Live Wallpaper tests running on Blazium 0.9.83](assets/livewallpaper-tests.gif)

The [livewallpaper_module_tests](https://github.com/blazium-games/livewallpaper_module_tests) project runs 12 Autowork tests with 42 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-livewallpaper-walkthrough.mp4) shows the test code it runs.

![Device Autorun tests running on Blazium 0.9.83](assets/device-autorun-tests.gif)

The [device_autorun_module_tests](https://github.com/blazium-games/device_autorun_module_tests) project runs 7 Autowork tests with 42 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-device-autorun-walkthrough.mp4) shows the test code it runs.
