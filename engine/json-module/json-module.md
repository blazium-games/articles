---
title: "JSON, JSONC and JSONL files"
description: "The JSON module adds JSONFile for reading, writing, validating, formatting and querying .json, .jsonc and .jsonl files, plus editor syntax highlighting."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: json-module
author: Bioblaze Payne
hosts: []
---
# JSON, JSONC and JSONL files

The JSON module wraps the engine's `JSON` class in `JSONFile`, a resource that handles the three JSON-shaped formats games actually meet: plain `.json`, `.jsonc` with comments, and `.jsonl` with one record per line. It also gives the script editor syntax highlighting for all three.

## Loading and parsing

`load_file()` picks the right mode from the extension:

```gdscript
var jf := JSONFile.new()
jf.load_file("res://data/items.json")    # plain JSON
jf.load_file("res://config.jsonc")       # comments allowed
jf.load_file("user://events.jsonl")      # one record per line
print(jf.data)
```

`parse_text()` takes the same options by hand, so you can accept comments in a mod file but refuse them in a save:

```gdscript
jf.parse_text(text, true, false)   # allow comments, not JSONL
```

A malformed line in a JSONL file fails the whole parse instead of being skipped, which the test project checks on purpose. The rest of the API validates, formats and queries the loaded data.

The editor highlighting is part of the same module, so the test project runs with `--editor`.

## See it run

![JSON files tests running on Blazium 0.9.83](assets/json-tests.gif)

The [json_module_tests](https://github.com/blazium-games/json_module_tests) project runs 15 Autowork tests with 119 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-json-walkthrough.mp4) shows the test code it runs.
