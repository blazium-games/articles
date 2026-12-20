---
title: "Marking builds with the Obfuscation module"
description: "The Obfuscation module marks builds with an identity and a copyright claim, and scans files later for that evidence."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: obfuscation-module
author: Bioblaze Payne
hosts: []
---
# Marking builds with the Obfuscation module

The Obfuscation module answers a question that comes up after a game leaks or is re-uploaded under someone else's name: can you prove this build is yours? It writes an identity mark and a copyright claim into your exported files, keyed to you, and can scan a file later to find that evidence again.

## The pieces

- `ObfuscationKey` holds the identity the marks are made with.
- `ObfuscationClaim` describes the copyright claim: who, what and when.
- `Obfuscation` is the singleton that applies marks during export.
- `ObfuscationScan` reads a file back and reports what it found.

```gdscript
var key := ObfuscationKey.new()
var claim := ObfuscationClaim.new()
var scan := ObfuscationScan.new()
```

Those three constructors are where the test project starts. Its 22 tests then cover marking, scanning, and the editor side, which is why the project runs with `--editor`.

This module is about evidence, not about stopping someone from running your game. Pair it with the [Anticheat](anticheat-module) module if you also need to protect online play.

## See it run

![Obfuscation tests running on Blazium 0.9.83](assets/obfuscation-tests.gif)

The [obfuscation_module_tests](https://github.com/blazium-games/obfuscation_module_tests) project runs 22 Autowork tests with 272 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-obfuscation-walkthrough.mp4) shows the test code it runs.
