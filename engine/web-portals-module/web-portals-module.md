---
title: "Web portal SDKs: Poki, CrazyGames and more"
description: "The Portals module gives web exports one script API for the SDKs of Poki, CrazyGames, GameDistribution, Newgrounds, YouTube, TikTok, Telegram and others."
cover: assets/cover.png
deployed: false
date: 2026-12-19
slug: web-portals-module
author: Bioblaze Payne
hosts: []
---
# Web portal SDKs: Poki, CrazyGames and more

Every web game portal has its own JavaScript SDK for ads, gameplay events and saves. The Portals module wraps them as engine classes, so a web export can call the portal from GDScript.

It has classes for Betacade, CrazyGames, Douyin, GameDistribution, Meta, Newgrounds, Poki, Reddit, Telegram, TikTok, WeChat and YouTube.

## Using one

From the CrazyGames tests:

```gdscript
if CrazyGames.is_on_host():
	CrazyGames.gameplay_start()
	# ...
	CrazyGames.request_midgame_ad()
	CrazyGames.request_rewarded_ad()
	CrazyGames.gameplay_stop()
```

Off the portal, for example in the editor or a desktop build, every call is safe. It does nothing and `get_last_error()` tells you why, so you do not need separate code paths for testing. That is what the test project checks: all 12 portals, off-host, on a desktop editor.

For Discord Activities and YouTube Playables, see the [social exports](blazium-youtube-playables-integration) module.

## See it run

![Web portals tests running on Blazium 0.9.83](assets/portals-tests.gif)

The [portals_module_tests](https://github.com/blazium-games/portals_module_tests) project runs 19 Autowork tests with 315 checks. On the released Blazium 0.9.83 editor for Windows, none of them fail. The [full walkthrough](https://github.com/blazium-games/blazium-assets/blob/main/Marketing/Videos/modules/module-portals-walkthrough.mp4) shows the test code it runs.
