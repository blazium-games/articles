---
title: Introducing Blazium Games
description: Publish a first game, learn from players and ship updates. See how indie teams and people learning with AI can get started on Blazium Games.
cover: assets/cover.png
slug: introducing-blazium-games
author: Blazium Games
deployed: false
hosts: []
---

**Blazium Games is an online store where indie developers can publish games, test new versions with players and release updates.**

[Blazium Games](https://blazium.games/) is for anyone who makes games, whether you’ve released several or are still building your first one with help from an AI assistant. You can publish an early build, a demo or a finished game. You can also use the site to browse and play games by other developers.

This article explains how to publish a game, how to test an update before everyone gets it, and which tools you can add later.

## What you get when you publish on Blazium Games

Every game starts on the Free plan. You get a creator page at *yourname.blazium.games* and a store page for your game, and you decide who can see it.

You don’t need a finished game to start. One playable level is enough to find out whether people enjoy it. You can:

- share a private build with a few testers
- open a beta
- put a demo on your store page
- release the full game

Players can download your game. If you have a [supported web build](https://docs.blazium.games/docs/web-player), they can also play it in the browser.

You can publish games made in Blazium Engine, Godot, Unity, Unreal, Phaser and other engines. You don’t need to install a Blazium plugin just to distribute your files.

## How to upload a build

Export your game from your engine as usual, then [upload the build](https://docs.blazium.games/docs/deploy) with Chauffeur, our command-line tool. If you’d rather not upload each version by hand, you can automate it with GitHub Actions.

Each build gets its own ID. When a crash report comes in, that ID tells you which version of the game crashed.

## Two games you can try on Blazium Games

[Ice ’N’ Water](https://druxamb.blazium.games/ice-n-water) by **druxamb** is a game of freeze tag set in the streets and schoolyards of Lagos. You run from a militia that freezes anyone it catches, and you can go back to free teammates who get caught. It’s free and runs in your browser.

![The Ice ’N’ Water game page with its Play in browser button and a chase through a schoolyard.](assets/ice-n-water.jpg)

*The Ice ’N’ Water store page. Game by druxamb.*

[Last Shelter](https://nightpoppydev.blazium.games/last-shelter-survive-zombies) by **nightpoppydev** is a zombie survival game. You leave your shelter to find supplies, then use them to improve it. It’s a paid download for Windows.

You can [browse all the games](https://blazium.games/browse) and filter them by genre, platform or how long a session takes. Some developers also invite players to test an alpha or beta.

## How to test a fix before everyone gets it

Here’s an example with a made-up platformer. Players keep missing the first jump because they tap the button when they need to hold it. You might plan to make the jump easier. Then a player writes, *I thought that ledge was part of the background.*

Now you know the ledge is hard to see. You could brighten it and add a hint that tells players to hold the button.

![A tiny runner faces a gap at sunset. A dotted arc marks the leap and a hint reads Hold to jump farther.](assets/first-jump.png)

*An illustration of the fix: a hint appears next to the jump.*

You can release that change as a beta while everyone else keeps playing the current version. If it works, move the beta build to the public release. If an update causes problems, you can go back to the previous build.

These separate versions are called release channels. In the example below, Stable is the public version, Beta is for testing, and only the people who manage the game can see Dev.

![The release channels example shows a public stable version, a separate beta and a development build for managers.](assets/release-channels.png)

*Example release channels from our developer page.*

## How to collect bug and crash reports

Once you set up [bug reporting](https://docs.blazium.games/docs/bug-reporter), players can send you a written report with a screenshot. In the platformer example, a screenshot would show you exactly which ledge the player missed.

Crash reporting is a separate feature. After you connect it to your game, you can see which versions are crashing.

## How to ask an AI assistant about your analytics

Your game can record when a player starts, finishes or fails a level. You can then give a [compatible AI assistant](https://docs.blazium.games/docs/connectors) permission to read those analytics and ask it questions in your own words. For example:

*Did people finish the level more often in the new version? Show me the number of attempts behind each percentage.*

The chart below shows an answer based on test data from [our documentation](https://docs.blazium.games/docs/analytics/ask-an-agent).

![In sample build 1.0.0, 20 of 25 attempts ended in a finish. In build 1.1.0, 7 of 15 did.](assets/level-completions.png)

*Each square is one attempt. The same player may have made several of them.*

Players finished the level in 20 of 25 attempts in the first build, but only 7 of 15 in the second. The new build may be harder, but 15 attempts is too few to be sure. The numbers also can’t tell you why players failed. To find that out, watch a few people play the level without giving them hints.

## How to tell players where you used generative AI

If you used generative AI to make your game, [say so on your store page](https://docs.blazium.games/docs/content-rules#generative-ai-disclosure). The disclosure covers code, artwork, writing and sound, and you can explain in your own words how you used it.

## How to add multiplayer and leaderboards

You can connect your game to our [multiplayer lobbies](https://docs.blazium.games/docs/multiplayer) so friends can find each other and play together. You can also run [game logic on our servers](https://docs.blazium.games/docs/scripted-api), for example to keep a leaderboard of the fastest runs.

Both are optional, and you choose which ones to add to your game.

## How to promote your game and see what brings players in

When you share a trailer or a clip, give it its own campaign link. You can then see how many people visited your store page from that link. Check downloads and browser plays as well, because a clip can get a lot of visits without getting many people to play.

Your store page also links to a [press kit](https://docs.blazium.games/docs/press-kit), where you can add screenshots and the story behind your game. You can post updates for players and give reviewers a key to your game.

## How to earn money from your game

You can sell your game, accept donations on a free one or offer paid supporter memberships. Before you choose, check the [plan limits and transaction fees](https://blazium.games/pricing).

## Publish a game or find one to play

**If you make games,** [start your project on Blazium Games](https://blazium.games/developer).

**If you’re looking for something to play,** [browse the games](https://blazium.games/browse).
