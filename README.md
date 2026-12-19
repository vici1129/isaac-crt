# Isaac CRT

Give **The Binding of Isaac: Repentance+** a little old-screen charm:
CRT phosphors, LCD cells and VHS texture.

<img src="assets/workshop-thumbnail.png" alt="Isaac CRT Workshop thumbnail" width="160">

## A closer look

**Isaac sprite**

![Isaac sprite: CRT Studio, LCD Light and VHS](screenshots/isaac-character-comparison.png)

**HUD**

![Item, charge meter and counters: CRT Studio, LCD Light and VHS](screenshots/isaac-hud-comparison.png)

## Controls

- **F7:** CRT Core → CRT Studio → LCD Light → LCD Strong → VHS → Off.
- **F6:** Toggle Flat/Curved for CRT Core, CRT Studio and VHS,
  or Ghosting On/Off for LCD Light and LCD Strong.

## Installation

Download [the latest Isaac CRT release](https://github.com/vici1129/isaac-crt/releases/latest).

Close Isaac and copy the package's `opengl32.dll` beside `isaac-ng.exe`.
With REPENTOGON, place it beside `Repentogon/isaac-ng.exe`.
Launch through Steam. Linux and Steam Deck also need a Steam Launch Option:
see [INSTALL.txt](INSTALL.txt) for installation and removal.

## Updates

**Install and update the DLL manually.** Close Isaac, download the latest
release and replace your Isaac CRT `opengl32.dll` in the same folder.
Subscribing on Steam only installs the optional Workshop companion.

Starting with 1.0.3, the DLL checks the companion's local version at startup.
If it's newer, a three-second notice appears once per release. The check
works offline. You can still use all graphics effects without subscribing.

The 1.0.3 companion also briefly announces the release during play, once per
save slot. Older DLLs don't report their version to Lua, so new subscribers
and players already running 1.0.3 can see this message too. If 1.0.0 crashes
at startup on AMD, update manually before launching the game again.

Browse the [screenshots folder](screenshots/) for all five treatments and Off,
or see the [changelog](CHANGELOG.md).

Isaac CRT is a free spin-off of
[Beamline](https://store.steampowered.com/app/5344440/),
which brings CRT, LCD and VHS effects to other supported games.

An unofficial project, not affiliated with or endorsed by the game's creators.
