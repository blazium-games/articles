---
title: "The engine side of crash reporting"
description: "The CrashReporter module writes a minidump and a JSON sidecar when a Blazium game or the editor crashes, for the Blazium Crash Reporter to send with the player's consent."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: crash-reporter-module
author: Bioblaze Payne
hosts: []
---
# The engine side of crash reporting

When a Blazium game crashes, the `CrashReporter` module writes two files: a Breakpad minidump (`{id}.dmp`) and a JSON sidecar (`{id}.json`) with the build, platform and context. It does not send anything. The separate [Blazium Crash Reporter](https://blazium.app/download/crash-reporter) window finds those files and asks the player before it uploads a report.

## Checking it from a script

The module's test project uses the singleton directly:

```gdscript
var cr: Object = Engine.get_singleton("CrashReporter")
print("breakpad=%s dir=%s" % [cr.is_breakpad_enabled(), cr.get_crash_directory()])
var path: String = cr.write_minidump()   # writes a .dmp and its .json without crashing
```

`write_minidump()` is the safe way to test the whole path, from dump to sidecar to the reporter window, without killing the game. The test project also has an interactive scene with Write minidump, Open sidecar and Crash now buttons.

The recording below is the headless check on the released 0.9.83 editor.

## See it run

![Crash Reporter tests running on Blazium 0.9.83](assets/crash-reporter-tests.gif)

The [crash_reporter_module_tests](https://github.com/blazium-games/crash_reporter_module_tests) project's headless check runs on the released Blazium 0.9.83 editor for Windows without errors. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-crash-reporter-walkthrough.mp4) shows the test code it runs.
