---
title: "AI Controller: let an AI play your game"
description: "The AI Controller module lets an AI player act in your game through declared actions, using the Neuro Game API over WebSocket or in-process backends."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: ai-controller-module
author: Bioblaze Payne
hosts: []
---
# AI Controller: let an AI play your game

The AI Controller module gives an AI a controlled way to act in your game. You declare actions with a JSON schema for their parameters, open an action window when the AI may act, and the module validates what comes back before your code runs it.

It speaks the Neuro Game API used by AI streamers, over WebSocket, and also has in-process backends: a local model through llama.cpp, a random "Randy" backend for testing, and a voice bridge. It ships in Blazium 0.9.x, the Godot 4.8 line.

## An action, from the test project

```gdscript
var act := AIAction.create(
	"pick",
	"Pick a hand",
	AIAction.schema_object({"choice": AIAction.schema_enum(["rock", "paper", "scissors"])}, PackedStringArray(["choice"])),
	func(data: Dictionary, state: Dictionary) -> AIActionResult:
		state["choice"] = data.get("choice", "")
		return AIActionResult.success("ok"),
	func(state: Dictionary) -> void:
		print("AI picked ", state["choice"])
)

var client := AIControllerClient.new()
client.set_game_name("MyGame")
add_child(client)

var win := client.create_action_window()
win.add_action(act)
win.set_context("Round 1 begins", false)
win.register_window()
```

The first callable validates and can refuse the AI's choice. The second runs only after validation passed. A forced window tells the AI it must answer now, and the client rejects a second forced window while one is open.

## Testing without an AI

`AIControllerRandyBackend` picks random valid values for any schema, with a seed, so you can run a whole session in a test or a soak run before a real model is involved. The test project does exactly that, and also runs a full WebSocket handshake on a loopback port.

## See it run

![AI Controller tests running on Blazium 0.9.83](assets/ai-controller-tests.gif)

The [ai_controller_module_tests](https://github.com/blazium-games/ai_controller_module_tests) project runs 14 Autowork tests with 168 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-ai-controller-walkthrough.mp4) shows the test code it runs.
