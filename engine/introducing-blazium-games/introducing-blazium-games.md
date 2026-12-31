---
title: Introducing Blazium Games
description: Publish a first game, learn from players and ship updates. See how indie teams and people learning with AI can get started on Blazium Games.
cover: assets/cover.png
slug: introducing-blazium-games
author: Blazium Games
deployed: false
hosts: []
---

**A first storefront for indie games, with the infrastructure to help developers grow.**

You send a friend a link to the game you’ve been making. Ten seconds later, you send a second message.

*Oh, and hold the jump button down. You won’t make it across if you just tap it.*

You know that because you’ve made the jump a thousand times. Your friend knows because you told them. What happens when someone you’ve never met finds your game and presses Play?

**Welcome to [Blazium Games](https://blazium.games/).** We’re building it to be the first storefront you turn to as an indie developer and the infrastructure you can keep using as your game grows.

Here, you can put a game in front of its first players, learn from them and ship a better version. And if you love finding games while they’re still taking shape, you could be one of those players.

## From the editor to your first storefront

We call Blazium Games a **first-stage storefront** because we want it to be useful as soon as you have one good level and a question. Is this fun enough to make a second one?

Maybe you’ve spent six months getting a racing game to feel right. Maybe you spent last weekend learning enough JavaScript with an AI assistant to get a little character across a gap. In either case, you can start on the Free plan, put up a page at *yourname.blazium.games* and decide who gets to play.

You can share a build privately with a few testers. When you’re ready for more people, you can open a beta, put a demo on your store page or release the full game. A [supported web build](https://docs.blazium.games/docs/web-player) can run right there in the browser. You can offer downloads too.

If you’re coming from Blazium Engine, you already know how much work goes into getting that first playable export. **Blazium Games is the publishing side.** You can [upload the build](https://docs.blazium.games/docs/deploy) with Chauffeur, our command-line tool, or automate uploads with GitHub Actions. Each build gets an ID so you can tie a crash report to the version that produced it.

You can publish games made in Godot, Unity, Unreal, Phaser and other engines here too. You don’t need a Blazium plugin just to distribute the files.

## Come play something

In [Ice ’N’ Water](https://druxamb.blazium.games/ice-n-water), **druxamb** takes a game of freeze tag into the streets and schoolyards of Lagos. You’re running for safety, but one of your friends is frozen. Do you double back?

![The Ice ’N’ Water game page with its Play in browser button and a chase through a schoolyard.](assets/ice-n-water.jpg)

*Ice ’N’ Water is free to play in your browser.*

If you’d rather build a shelter against a horde of zombies, [Last Shelter](https://nightpoppydev.blazium.games/last-shelter-survive-zombies) by **nightpoppydev** is a paid Windows download. Every trip out for supplies takes you away from the safety of your base.

You can [browse the games](https://blazium.games/browse) by the time you have, the device you’re on or the kind of game you feel like playing. Look out for projects inviting people into an alpha or beta, too. Sometimes the most useful thing you can tell a developer is the exact moment you got lost.

## What happened at the first jump?

Let’s go back to our little platformer. Imagine a player writes, *I thought that ledge was part of the background.*

You were about to make the jump easier. Now you’re wondering whether the ledge needs more light.

That’s a good reason to keep player feedback close to the version people actually played. With [bug reporting](https://docs.blazium.games/docs/bug-reporter) set up, a player can send a screenshot with a report. With crash reporting connected, you can see which versions are affected when the game stops working.

![A tiny runner faces a gap at sunset. A dotted arc marks the leap and a hint reads Hold to jump farther.](assets/first-jump.png)

*For our imaginary platformer, try lighting up the landing spot and putting the hint where the player needs it. Then hand the game to someone new.*

You can put that change in a beta while everyone else keeps playing the current release. If the change works, promote the tested version. If an update breaks something, you can roll back.

![The release channels example shows a public stable version, a separate beta and a development build for managers.](assets/release-channels.png)

*An example from our developer page. Stable, Beta and Dev can each serve a different version of the same game.*

That’s what we mean by **infrastructure**. You get to spend the evening working on the jump. We take care of hosting the files, keeping track of versions and getting the right build to each group.

## If AI helped you make your first game

One of the hardest things about learning to make games is figuring out what question to ask next. For instance, how would you check whether your latest change made a level harder?

If your game records when a level starts, ends or fails, you can give a [compatible AI assistant](https://docs.blazium.games/docs/connectors) permission to read your game’s analytics and ask a question in your own words.

*Did people finish the level more often in the new version? Show me the number of attempts behind each percentage.*

Here’s a small example from [our documentation](https://docs.blazium.games/docs/analytics/ask-an-agent), using test data.

![In sample build 1.0.0, 20 of 25 attempts ended in a finish. In build 1.1.0, 7 of 15 did.](assets/level-completions.png)

*Each square represents one attempt. One determined player could account for several of them.*

In the first build, 20 of 25 attempts ended in a finish. In the second, only 7 of 15 did. That’s worth investigating, but 15 attempts is a small sample. Nothing in that chart tells us whether a player could see the ledge.

So we’d take the level the assistant flagged and watch a few more people play it. This time, we’d try very hard to keep quiet.

When you publish, tell players [where you used generative AI](https://docs.blazium.games/docs/content-rules#generative-ai-disclosure), including code, artwork, writing and sound. There’s room to explain it in your own words.

## When people ask for another round

Maybe the next message you get is *Can I play this with a friend?*

You’ll still need to decide what makes it fun for two people to play together. Should the faster player be able to drop a rope for the slower one? Can they both stand on that little platform?

Behind the scenes, Blazium Games offers [multiplayer lobbies](https://docs.blazium.games/docs/multiplayer) and [hosted game logic](https://docs.blazium.games/docs/scripted-api). You can connect a lobby so friends can find each other, or add a leaderboard for the fastest runs. You choose which services to integrate.

## Finding the next hundred players

Say you post a clip of two players trying to make that jump together. Give the clip its own campaign link and you can see how many visits it brings to your store page. Check downloads or browser plays separately. There’s a difference between a clip people like watching and a game they want to try.

Your store page links to a [press kit](https://docs.blazium.games/docs/press-kit) you can fill in with your best screenshots and the story behind your game. You can also publish updates and give a reviewer a key.

If you decide to earn money from your work, you can sell the game, take donations on a free release or offer supporter memberships. You can check [plan limits and transaction fees](https://blazium.games/pricing) before choosing how to sell.

A first sale matters. So does the first time someone you’ve never met finishes your game and sends the link to a friend.

This time the link goes out on its own. No second message needed.

**Making a game?** [Start your project on Blazium Games](https://blazium.games/developer).

**Looking for something to play?** [Meet the games and the people making them](https://blazium.games/browse).
