---
title: "ColdStorage version control in the editor"
description: "The ColdStorage module adds an editor version-control provider backed by the ColdStorage client SDK, with its settings in the inspector."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: coldstorage-module
author: Bioblaze Payne
hosts: []
---
# ColdStorage version control in the editor

The ColdStorage module plugs ColdStorage into the editor's version control panel. Staging, commits, diffs, history, branches and remotes go through `ColdStorageVCS`, which implements the same `EditorVCSInterface` the editor uses for any provider.

It is editor-only and ships in Blazium 0.9.x, the Godot 4.8 line. Settings live in the inspector through `ColdStorageSettingsInspectorPlugin`.

## What the tests check

The test project instantiates the provider and checks every method the editor calls:

```gdscript
var vcs = ClassDB.instantiate("ColdStorageVCS")
assert_is(vcs, "EditorVCSInterface")
for m in ["_initialize", "_set_credentials", "_get_modified_files_data", "_stage_file",
		"_commit", "_get_diff", "_get_previous_commits", "_get_branch_list", "_get_remotes"]:
	assert_true(vcs.has_method(m))
```

It also checks how the provider behaves offline, without a ColdStorage server, so the editor does not hang when the network is gone.

Run it with `--editor`, because the classes only exist in the editor:

```bash
blazium-cli install 0.9.83
"$(blazium-cli editors path 0.9.83)" --headless --editor --path coldstorage_module_tests -s run_tests.gd
```

[`blazium-cli`](https://blazium.app/download/cli) downloads the editor version you name and prints its path, so the run uses the same build as the recording below.

## See it run

![ColdStorage tests running on Blazium 0.9.83](assets/coldstorage-tests.gif)

The [coldstorage_module_tests](https://github.com/blazium-games/coldstorage_module_tests) project runs 6 Autowork tests with 75 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-coldstorage-walkthrough.mp4) shows the test code it runs.
