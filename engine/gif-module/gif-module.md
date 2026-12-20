---
title: "GIF import and recording"
description: "The GIF module imports animated GIFs as textures and records the game, a window or the screen to a GIF file."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: gif-module
author: Bioblaze Payne
hosts: []
---
# GIF import and recording

The GIF module does two jobs. It imports animated GIFs as `GIFTexture` resources you can put on a `Sprite2D` or `TextureRect`, and it records GIFs with `GIFRecorder`, from a viewport, a window or the whole screen.

## Playing a GIF

Drop a `.gif` into the project and it imports as a `GIFTexture`. Its properties cover the canvas size, the loop count stored in the file, how frames are displayed, and whether frames are baked when the file loads:

```gdscript
var anim: GIFTexture = load("res://ui/loading.gif")
$Sprite2D.texture = anim
print(anim.get_frame_count(), " frames, loops: ", anim.netscape_loop_count)
```

A second importer, `ResourceImporterGIFFrames`, splits a GIF into separate frames when you want them as a sprite sheet.

## Recording one

`GIFRecorder` can capture `SOURCE_VIEWPORT`, `SOURCE_WINDOW` or `SOURCE_SCREEN`, scale the output and write to `user://`. It is handy for bug reports, for in-game "share this moment" buttons, and for the editor itself: the Blazium team uses it to make the GIFs in these articles.

## See it run

![GIF tests running on Blazium 0.9.83](assets/gif-tests.gif)

The [gif_module_tests](https://github.com/blazium-games/gif_module_tests) project runs 38 Autowork tests with 175 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-gif-walkthrough.mp4) shows the test code it runs.
