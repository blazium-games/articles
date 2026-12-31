---
title: "Blazium Engine 2026 Year in Review"
description: "We built native tools for making and testing games, moved new projects to 4.8 and deforked the Engine repository. Explore the year in Beacon Run, an eight-island game made in Blazium."
cover: "assets/beacon-run.png"
slug: "2026-year-in-review"
date: "2026-12-31"
author: "Blazium Engine Team"
deployed: true
hosts: []
---

There’s a date hidden in the beach at First Light. You can turn the island all the way around looking for it, but you’ll have better luck opening [the script that draws the coast](https://github.com/blazium-games/template_3d_beacon_run/blob/master/island.gd).

The number is `20261224`. It tells the island generator where to put the rocks and trees. It’s also the day we deforked Blazium Engine.

We started 2026 working on our 4.3 branch, `blazium-dev`. By September we were moving our tools to 4.8. In December we published editors for both branches, five days before the repository became independent.

For our 2026 End of Year Project we made **Beacon Run**, a little game that lets you try some of that work for yourself. Here’s a tip before you set off. Tune the lighthouse radio twice. The automatic tour only does it once.

## Eight islands in 72 seconds, or as long as you like

Choose **Autoplay** at First Light for the full trip. To take over, pick an island by number. Drag to look around, press **E** to repeat an action and use **Space** to pause or resume. **Field notes** stops the clock so you can read about each place.

[Play Beacon Run in your browser](https://blazium.app/beacon-run/play.html?auto) · [Download project source](https://blazium.app/beacon-run/Beacon-Run-source.zip) · [Download Windows x64](https://blazium.app/beacon-run/Beacon-Run-Windows.zip)

At First Light, **Tune the radio** opens channel 16. Choose **Run again** and you’ll get 17. Now skip two islands, go straight to Signal Peak and **Pack a signal**. There’s your 17 in the message.

If you’re wondering whether we just put 17 in the text, go back and try 18. The radio stores a setting with DotINI. The tower reads that setting and packs it into JSON. They’re two small bits of code in [the same logbook](https://github.com/blazium-games/template_3d_beacon_run/blob/master/logbook.gd).

![Pilot Village with the planner choosing Sail then Dock in calm weather](assets/pilot-village.png)

*At Pilot Village, choose Plan a delivery, then Change weather. Keep an eye on the route as the rain starts.*

All eight activities work offline once you have the game. To open your own copy, look for **Beacon Run** in Blazium Hub’s 3D templates or [open the public project on GitHub](https://github.com/blazium-games/template_3d_beacon_run). Use Blazium 0.9.198 and press **F5**.

## What we built on 4.3

If you’ve ever watched a streamer wait for a chat command to do something in a game, you know how long a few seconds of silence can feel. Was it the chat connection? Did the event ever reach the game?

In March we worked on that path through Twitch, Kick, OBS, IRC and Crowd Control, along with HTTP and Socket.IO handling. For developers hosting their own games, we added [ENet servers](https://github.com/blazium-games/blazium/pull/618) and [remote console access](https://github.com/blazium-games/blazium/pull/616).

Steam took a few months to come full circle. In January we [removed the old Steam extension conversion](https://github.com/blazium-games/blazium/pull/604). In May we moved the 4.3 line to [0.6.x](https://github.com/blazium-games/blazium/pull/673), and in June our [native Steam integration](https://github.com/blazium-games/blazium/pull/679) brought sign-in, achievements, stats and inventory into the engine. We also added Discord presence and invitations, and [Microsoft GDK support](https://github.com/blazium-games/blazium/pull/694) for PC games using Xbox services.

### How many times can you light one beacon?

In April we [split the Blazium SDK into smaller native modules](https://github.com/blazium-games/blazium/pull/627). A project could pick up tools for reading an INI file or a CSV, loading environment variables or checking a token. We also rebuilt [SQLite support](https://github.com/blazium-games/blazium/pull/640). Beacon Run gave us a surprisingly good little database problem to try it on.

Suppose you’ve tuned the radio three times and packed two messages. How many signals should the cargo crane at Port Relay count?

**Two.** You’ve lit two other islands. The logbook remembers how many times you’ve pressed each button, but it gives each island just one row in SQLite. The crane even has to leave itself out of the count when you come back. Otherwise you could stand there all day checking the cargo and discover an extra island on your second visit.

We were a little less conservative with the numbers at Copper Mill. One turn of the windmill produces **2.5 × 10³³⁰** units of power. We added large-number arithmetic for incremental games, where you can run out of room in a 64-bit float long before a player runs out of upgrades.

![The Blazium menu open over the lighthouse scene in the 4.8 editor](assets/blazium-menu.png)

*The Blazium menu in the year-end editor. This is where you’ll find Autowork, GOAP, Multiuser and Asset Tags.*

### The boat is still there when it rains

Our [goal-oriented action planner](https://github.com/blazium-games/blazium/pull/648) gets a simple job at Pilot Village. Deliver a parcel. It can pick **Sail** and then **Dock**, at one point each, or **Walk** for five. Docking has a condition attached. You have to be afloat first. Otherwise the cheapest way to deliver a parcel would be to dock a boat you never boarded.

Change the weather and we make the road cost one point. The plan changes to **Walk**. The boat with the yellow sail keeps bobbing offshore in the rain. Its animation runs independently, so the place to look for the decision is the line of text under the activity.

While writing this, we tried making the road cost one point in both kinds of weather. The storm check still passed. But [Autowork](https://github.com/blazium-games/blazium/pull/622) came back with **19 passing assertions and one failure**. On a clear day our test expected “Sail then Dock” and got “Walk.”

That’s the sort of change you could quite happily make on purpose. Now you have to decide whether to put the price back or change the rule you want the game to follow. We put it back. All 20 checks passed.

![Beacon Run’s courier and logbook tests open in Blazium’s script editor](assets/autowork.png)

*Open tests/test_voyage.gd to see the two routes we expect, the radio checks and the trip through all eight islands.*

![The Autowork window reports three tests, 20 passing assertions and no failures](assets/results.png)

*Choose Run Script in the Autowork window. The original game passes all three tests.*

We ran that experiment from the command line. Autowork discovers tests, supports test doubles and can run the same checks in the editor. [End-to-end controls and headless runs](https://github.com/blazium-games/blazium/pull/671) let a build server exercise a project and save the results as JUnit XML.

### Sharing the editor

Two people working on the same harbor might want to know who’s moving the pier and where the lighthouse texture went. [Multiuser editing](https://github.com/blazium-games/blazium/pull/656) gives them shared scene and script edits, visible cursors and locks on the nodes they’re changing. [Asset Tags and Semantic Search](https://github.com/blazium-games/blazium/pull/719) help them find artwork by tag or description. In August we brought version control into the editor with [ColdStorage](https://github.com/blazium-games/blazium/pull/737).

For artists we added [Tiled map import](https://github.com/blazium-games/blazium/pull/644) and tools to [record, import and play GIFs](https://github.com/blazium-games/blazium/pull/752). For scripts, we added experimental [Luau scripting](https://github.com/blazium-games/blazium/pull/707) with editor and debugger support, plus [optional style checks](https://github.com/blazium-games/blazium/pull/721) for GDScript.

We also spent time on what happens when the developer doing the work is at a terminal. [Remote Control](https://github.com/blazium-games/blazium/pull/732) can start a play session, read logs and take a screenshot. [JustAMCP](https://github.com/blazium-games/blazium/pull/634) lets coding agents inspect and edit a project through the Model Context Protocol.

Once a tool can change a scene, you need a way to check its work. We added [isolated sessions, undo and verification](https://github.com/blazium-games/blazium/pull/820), shader checks, debugger controls and [profiling in a running game](https://github.com/blazium-games/blazium/pull/962). The [JustAACP dock](https://github.com/blazium-games/blazium/pull/879) gives you a place to review proposed edits and permission requests inside the editor.

## September changed where new projects start

If you’ve been following the releases, you might remember us calling [0.6.927 the final 4.3 release](https://blazium.app/news/blazium-engine-v06927-the-final-43-release) in October. You might also have a perfectly real copy of 0.6.1001 on your computer.

As it turns out, “final” was a little premature. We kept working on 4.3 through December. What changed in September was where we’d start a new project.

On [September 12 and 13](https://github.com/blazium-games/blazium/commit/21d93d092cc5f017fc475e837b7469953c09ecf7) we brought our modules across from `blazium-dev` to `blazium_4.8` and adapted the editor, branding and APIs. By [September 24](https://github.com/blazium-games/blazium/pull/804), ColdStorage, TownSDK and Warcry lived on 4.8 alone. Our [October 4 project guide](https://github.com/blazium-games/blazium/blob/2a727b8e8cddb34eb777b7487dd1ffeee2a82fac/README.md) pointed Hub, the crash reporter and agent tools at the new branch.

If you’re following along in Beacon Run, the bridge at The Crossing has a short explanation of the version numbers. Choose **Read the manifest**. The game reads a little YAML document in which **4.8** is the engine base and **0.9.x** is the Blazium release series. That’s how a project made in Blazium 0.9.198 ends up in an article about 4.8.

### A whole observatory in one setting

Open `Harbor.tscn` and `Starwatch.tscn` side by side in [Studio Split](https://github.com/blazium-games/blazium/pull/831). You’re looking at a lighthouse and a domed observatory. Now open the Starwatch scene file in a text editor. Almost the entire thing is a reference to Harbor and one setting, `port = 6`.

![Studio Split showing the Harbor lighthouse and Starwatch observatory side by side](assets/studio-split.png)

*Select the root of one scene and change Port in the Inspector. Set it to 4 for the bridge or 7 for the last lighthouse.*

We can keep the first island in view while we try the other seven in the second pane. The Inspector follows the active scene, and each has its own undo history. When both scenes share so much code, it’s handy to see which changes belong to one island and which ones turn up on every beach.

On 4.8 we added [YAML resources](https://github.com/blazium-games/blazium/pull/914) and integrated the [DragonBones animation runtime](https://github.com/blazium-games/blazium/pull/922). Both branches gained a JSON editor with validation, TrenchBroom map import and an option to [export 2D and 3D navigation data](https://github.com/blazium-games/blazium/pull/775) for servers.

## Getting a game into players’ hands

In [last December’s community update](https://blazium.app/news/blazium-community-update-goodbye-2025-lets-conquer-2026) we talked about voice, networking and lobbies. A year later, here’s what a team putting together a multiplayer game can use in the engine.

We brought [Steam Workshop](https://github.com/blazium-games/blazium/pull/808) to both branches. On 4.8 we added [Steam lobbies and multiplayer networking](https://github.com/blazium-games/blazium/pull/839) and leaderboards. [TownSDK](https://github.com/blazium-games/blazium/pull/802) gained combat, inventory and spawning for first-person games. [Warcry](https://github.com/blazium-games/blazium/pull/777) connects players to a voice server. Our [Anticheat integration](https://github.com/blazium-games/blazium/pull/801) lets dedicated servers receive moderation actions such as warnings and kicks.

For a browser build, [ENet over WebRTC](https://github.com/blazium-games/blazium/pull/769) lets you keep the same multiplayer API. We integrated [OpenSSL](https://github.com/blazium-games/blazium/pull/910) for desktop and mobile connections and added [watermarking and obfuscation](https://github.com/blazium-games/blazium/pull/794) options for exports.

The optional [Blazium Games module](https://github.com/blazium-games/blazium/pull/895) connects a project to our separate publishing service for accounts, ownership, achievements, lobbies and [bug reports](https://github.com/blazium-games/blazium/pull/1088). Its editor dock can publish source packs. If you’re setting up [browser lobbies](https://github.com/blazium-games/blazium/pull/1109), check the page hosting your game, too. It needs version 1.7 or later of the web SDK.

### Where’s the Back button?

When you’re testing a game in a desktop browser it’s easy to forget that somebody might open it on a television. On an LG webOS remote the Back button can arrive as the number 461. On a Samsung Tizen remote it’s 10009. Neither comes with a key name.

One of our last changes in December gave web games [Back button support for LG and Samsung TV remotes](https://github.com/blazium-games/blazium/pull/1111). Both numbers now reach the game as `KEY_BACK`. If you’re trying this in 0.9.198, the fix landed just after that release.

Our [portal exports](https://github.com/blazium-games/blazium/pull/854) cover Discord, YouTube, Telegram, Poki and CrazyGames. Dedicated WeChat, Douyin and TikTok packages gained [persistent saves, audio, networking and keyboard input](https://github.com/blazium-games/blazium/pull/1026). The editor warns when a package is too large for its destination.

We also built DDDBrowser page export and preview, Windows live wallpapers, screensavers, device autorun and [interactive DVD authoring](https://github.com/blazium-games/blazium/pull/764). And yes, we added a [PlayStation 2 exporter](https://github.com/blazium-games/blazium/pull/859) in November. That one went to 4.3.

### The crash report that lost the word “game”

We introduced [Crash Reporter](https://github.com/blazium-games/blazium/pull/748) and [Analytics](https://github.com/blazium-games/blazium/pull/749) in August. Players can choose [separately](https://github.com/blazium-games/blazium/pull/941) whether to share crashes, errors, performance data and usage data. The engine [filters identifying details](https://github.com/blazium-games/blazium/pull/1043) from crash logs and holds pending reports during restricted sessions.

On a server with the home directory `/srv/game`, our filter replaced every ordinary occurrence of “game” with a placeholder for a username. As you might imagine, that word comes up quite a bit around here.

In December we [fixed the filter](https://github.com/blazium-games/blazium/pull/1070) so the home directory stays private and the rest of the sentence survives. We also fixed a case where, with two copies of a game open, one could report that the other had ended after it stood still for just over 50 seconds. The reporter now checks again.

By year’s end developers could investigate unexpected exits on desktop and mobile, check performance in a browser and see queued events and server replies in the [Analytics debugger](https://github.com/blazium-games/blazium/pull/965).

## December at the observatory

“Which beacon is next?” It sounds like a question you could answer without a telescope.

If you’ve followed the tour, you probably want to hear “Free Harbor.” If you jumped straight to Starwatch because you liked the look of the telescope, we’d be skipping most of the game.

Our [AI Context module](https://github.com/blazium-games/blazium/pull/890) assembles information for a language model from game state, screen information and memories. For Beacon Run we set a budget of 96 tokens. We pass in the current port and the lit beacons, along with the instruction “You guide the island courier.”

We tried it with an empty logbook and got two messages at an estimated **26 tokens**. We ran the tour in order and tried again after six lights. The question was identical, but now those two messages came to **35 tokens**.

![The observatory showing two messages and an estimate of 35 of 96 tokens](assets/starwatch.png)

*Starwatch shows the size of the question and its context. You can try both routes without downloading a model.*

We stop just before sending the messages to a model. If you want to take the experiment further, in December we integrated [llama.cpp](https://github.com/blazium-games/blazium/pull/889) for local language models and [sherpa-onnx](https://github.com/blazium-games/blazium/pull/888) for speech recognition, synthesis and voice detection on 4.8. You’ll need compatible runtimes and models. [AI Controller](https://github.com/blazium-games/blazium/pull/891) lets you decide which actions an AI player can take and when it can act.

## December 24, 2026, and a familiar lighthouse

Blazium began as a Godot fork in October 2024. On **December 24, 2026**, we deforked [blazium-games/blazium](https://github.com/blazium-games/blazium). The Engine left Godot’s GitHub fork network and became an independent repository. **We kept the commit history.**

That last part matters when you’re trying to understand a piece of the engine. You can still follow a line of code back to the change that introduced it, even when that change predates Blazium. We updated the READMEs on [4.8](https://github.com/blazium-games/blazium/commit/1a17e25f92caccfe191a97a7e17b3f085509fdbb) and [4.3](https://github.com/blazium-games/blazium/commit/992b02b69972ed603a912b05f0cc955b7fffd93d) to say “built on Godot.” We’re grateful to the Godot contributors whose work gave us our start.

So where does that leave a game you started on 4.3? The repository change didn’t require you to move it. By then we’d already given 4.8 its own [0.9.x version numbers](https://github.com/blazium-games/blazium/commit/ff388cba44c7c4cf598a2d7741c1798e6f437265) and published a [nightly build](https://github.com/blazium-games/blazium/releases/tag/v0.9.36-nightly). On December 19, five days before the defork, we released [0.9.83](https://github.com/blazium-games/blazium/releases/tag/v0.9.83) for 4.8 and [0.6.1001](https://github.com/blazium-games/blazium/releases/tag/v0.6.1001) for 4.3 on the same day.

![The lighthouse at Free Harbor with the final beacon lit and eight completed stops](assets/free-harbor.png)

*Free Harbor. If you took a shortcut and missed a light, you can go back for it.*

The last island uses the very same lighthouse function as the first. We changed the red stripes to violet and gave it a different shoreline. That number from the opening paragraph is still there. Each island adds 417 times its port number to the original seed, so when you go back to a place you remember, the trees and rocks are right where you left them.

## Which build should I use?

**Starting a project?** Use `blazium_4.8`. [Blazium 0.9.198](https://github.com/blazium-games/blazium/releases/tag/v0.9.198), published December 29 UTC, is the editor we used for Beacon Run and the screenshots here. Download matching export templates if you plan to share your build.

**Maintaining a 4.3 game?** [Blazium 0.6.1001](https://github.com/blazium-games/blazium/releases/tag/v0.6.1001) is the year-end release on `blazium-dev`. Both branches recognize `project.blazium` and offer a [conversion prompt](https://github.com/blazium-games/blazium/pull/899) that backs up `project.godot`. If you’re curious about 4.8, try it on a copy of your project first.

**Contributing to the engine?** You’ll still land on `blazium-dev` by default on GitHub. Our [project guide](https://github.com/blazium-games#blazium-engine) asks contributors to target that branch first.

**Building from source?** [Five more commits](https://github.com/blazium-games/blazium/compare/v0.9.198...1a17e25f92caccfe191a97a7e17b3f085509fdbb) followed 0.9.198 on 4.8, including the TV remote fix. Both branches gained [warnings for invalid Luau calls](https://github.com/blazium-games/blazium/pull/1008) and a fix for parent calls through `self.super`. [Parent-method inheritance](https://github.com/blazium-games/blazium/pull/1014) is opt-in because it can cause inherited callbacks to run automatically. We also [checked the class-reference examples](https://github.com/blazium-games/blazium/pull/1113) against the released editor and documented the [Luau changes](https://github.com/blazium-games/blazium/blob/1a17e25f92caccfe191a97a7e17b3f085509fdbb/CHANGELOG.md#blazium-next-feature-release).

Before we close out the year, thank you to everyone who tried a build, put together a small project to help us reproduce a bug, or took the time to explain where you got stuck. Even a detail as small as having two copies open can change where we look first.

If you’ve got Beacon Run open, there’s one last thing to do. Light all eight beacons and visit Free Harbor. We saved the last line for you.

**All eight beacons lit. Welcome home!**

*Written by the [Blazium team](https://github.com/blazium-games/blazium/blob/1a17e25f92caccfe191a97a7e17b3f085509fdbb/AUTHORS.md#blazium-developers). This review covers our Engine work from January 1 through the December 29 commits on [4.8](https://github.com/blazium-games/blazium/commit/1a17e25f92caccfe191a97a7e17b3f085509fdbb) and [4.3](https://github.com/blazium-games/blazium/commit/992b02b69972ed603a912b05f0cc955b7fffd93d). It excludes upstream Godot merges and cherry-picks. For third-party software, we describe the integrations we built.*
