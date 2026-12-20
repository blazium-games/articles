---
title: "AI Context: prompts built from your game state"
description: "The AI Context module turns a system prompt, live game state, memories and chat history into chat messages that fit a token budget."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: ai-context-module
author: Bioblaze Payne
hosts: []
---
# AI Context: prompts built from your game state

The AI Context module answers one question for any game that talks to a language model: what goes into the prompt this turn? `AIContext` takes your system prompt, a snapshot of the scene, what the character remembers and the recent conversation, and returns chat messages that fit the token budget you set.

It ships in Blazium 0.9.x, the Godot 4.8 line.

## The pieces

- `AIContext` assembles the messages. You set the system prompt, the total token budget, and how much of it game state and memories may use.
- `AIMemoryStore` keeps facts the character should remember between turns.
- `AIVisionSerializer` describes nodes in the scene as text the model can read.
- `AIInteractionLog` writes every exchange to a JSONL file, in ChatML or preference format, if you want training or review data later.
- `AIAgentBridge` wires a model, speech recognition and text to speech into one turn loop, and splits streamed replies into whole sentences for speech.

## Setting it up

This is from the module's test project, trimmed to the setup calls:

```gdscript
var ctx := AIContext.new()
ctx.set_system_prompt("You are a helpful guard.")
ctx.set_token_budget(512)
ctx.set_state_budget_ratio(0.25)   # at most a quarter of the budget for game state
ctx.set_memory_budget_ratio(0.35)  # and about a third for memories
ctx.set_max_history_turns(6)
ctx.set_memory_store(AIMemoryStore.new())
```

And the log, which writes one JSON line per exchange:

```gdscript
var log := AIInteractionLog.new()
log.open("user://chat.jsonl", AIInteractionLog.LOG_FORMAT_CHATML_JSONL, false)
var id := log.log_interaction("System role", "State context", "User asks", "Assistant replies", {"scene": "tavern"})
```

The module does not run a model by itself. Pair it with the [llama.cpp module](https://blazium.app/features) for local models, or send the messages to a hosted API with `HTTPRequest`.

## See it run

![AI Context tests running on Blazium 0.9.83](assets/ai-context-tests.gif)

The [ai_context_module_tests](https://github.com/blazium-games/ai_context_module_tests) project runs 29 Autowork tests with 251 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-ai-context-walkthrough.mp4) shows the test code it runs.
