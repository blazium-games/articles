---
title: "The Anticheat module"
description: "The Anticheat module loads first-party anticheat runtimes shipped next to your executable, checks their signatures, and gives your server an ops channel for warnings, mutes and kicks."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: anticheat-module
author: Bioblaze Payne
hosts: []
---
# The Anticheat module

The Anticheat module is the engine side of Blazium's anticheat. It does not contain detection logic. It loads the client and server runtimes that ship next to your executable, checks their ed25519 signatures before trusting them, moves their packets between client and server, and gives your game an ops channel.

It ships in Blazium 0.9.x, the Godot 4.8 line. The editor plugin adds project settings such as `anticheat/require_agent`, `anticheat/verify_runtime_signature` and the export folder for the runtimes.

## Wiring it into your netcode

From the loopback test in the module's test project:

```gdscript
var ac := Engine.get_singleton("Anticheat")
ac.initialize()      # client runtime
ac.sv_initialize()   # server runtime, on your dedicated server

ac.outgoing_packet.connect(func(blob): send_to_server(blob))
ac.outgoing_server_packet.connect(func(slot, blob): send_to_client(slot, blob))

ac.bind_player(0, "player_alpha")
ac.sv_client_join(0)
# every frame
ac.tick(0)
```

You carry the packets over whatever transport your game already uses.

## The ops channel

Your backend sends one JSON line per action, and the singleton turns it into a signal:

```gdscript
ac.apply_ops_line("{\"event\":\"Warn\",\"player_id\":\"bob\",\"pairs\":{\"text\":\"watch out\"}}")
# emits ops_warn("bob", "watch out")
```

There are events for messages, warnings, mutes, spectating, kicks and notes. Bound players are kicked by the module itself.

When the private runtime binaries are not present, the loopback test is marked pending instead of failing, which is what you see in the recording below.

## See it run

![Anticheat tests running on Blazium 0.9.83](assets/anticheat-tests.gif)

The [anticheat_module_tests](https://github.com/blazium-games/anticheat_module_tests) project runs 8 Autowork tests with 64 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-anticheat-walkthrough.mp4) shows the test code it runs.
