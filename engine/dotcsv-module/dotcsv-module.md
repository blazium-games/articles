---
title: DotCSV Module
description: >-
  DotCSV is a CSV parsing and writing module built into Blazium Engine for
  structured text data in your projects.
cover: assets/cover.jpg
deployed: true
date: 2026-05-06
slug: dotcsv-module
author: sshiiden
hosts:
  - name: IndieDB
    url: 'https://www.indiedb.com/engines/blazium-engine/features/dotcsv-module'
---
# Introducing the DotCSV Module

![](assets/dotcsv.jpg)

**DotCSV** reads and writes CSV files inside **Blazium Engine**.
Game data, config exports, spreadsheet imports: if it is tabular text, DotCSV handles it without pulling in external libraries.

## Key Features

- **Simple CSV Parsing**: Load and parse CSV files into structured arrays with minimal boilerplate.
- **Flexible Delimiters**: Supports custom delimiters beyond commas for different data formats.
- **Read & Write Support**: Generate and save CSV files directly from your project.
- **Type-Friendly Handling**: Works with strings, numbers, and mixed data without cumbersome conversions.
- **Lightweight Design**: Fast execution even with large datasets.
- **Engine-Native Integration**: Works with GDScript and C#, no external dependencies required.
- **Error Handling**: Handles malformed rows, missing values, and edge cases without crashing.

## Why Use DotCSV in Your Blazium Projects?

![](assets/dotcsv2.jpg)

CSV shows up everywhere in game dev. DotCSV keeps the workflow inside the engine:

- **Data-Driven Design**: Store game balance values, dialogue, localization, or level data in easily editable CSV files.
- **Tooling & Pipelines**: Integrate with spreadsheets or external tools and import data directly into your game.
- **Rapid Iteration**: Designers can tweak values without touching code.
- **Save/Export Systems**: Generate CSV outputs for debugging, analytics, or player-generated content.
- **Interoperability**: CSV remains one of the most widely supported formats for cross-tool data exchange.

From indie prototypes to larger systems, DotCSV keeps data workflows readable and straightforward.

## See it run

![CSV tests running on Blazium 0.9.83](assets/dotcsv-tests.gif)

The [dotcsv_module_tests](https://github.com/blazium-games/dotcsv_module_tests) project runs 41 Autowork tests with 293 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-dotcsv-walkthrough.mp4) shows the test code it runs.

## Documentation & Next Steps

The module is already available in the [latest nightly of Blazium](https://blazium.app/download) and
includes a dedicated test project (see
[dotcsv_module_tests](https://github.com/blazium-games/dotcsv_module_tests)
for examples).

DotCSV brings engine-native CSV handling to Blazium so you can build data-driven systems faster and with less friction.

---

**[Jump into our Discord](https://blazium.app/chat)** for real-time chats, dev support and feedback!

Or follow us everywhere else:

- **[IndieDB](https://www.indiedb.com/engines/blazium-engine/articles)**
- **[X / Twitter](https://x.com/BlaziumGames)**
- **[YouTube](https://www.youtube.com/@blazium)**
- **[itch.io](https://blaziumengine.itch.io)**
