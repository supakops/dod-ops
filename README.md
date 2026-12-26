# Day of Defeat: OPS (DoD:OPS)

[![Discord](https://img.shields.io/badge/Discord-join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/crHBr2Bgfw) [![Download](https://img.shields.io/github/v/release/supakops/dod-ops?label=download&color=D0A24C)](https://github.com/supakops/dod-ops/releases/latest)

> A modernized Day of Defeat 1.3 built on Xash3D FWGS, by the author of [CS:OPS](https://github.com/supakops/cs-ops). Free fan project, **not affiliated with Valve**. You must own Day of Defeat on Steam: no game file of Valve is provided, they are copied from the player's own Steam installation.

[Version française](docs/README.fr.md)

## Play (beta)

1. Download **DODOPS.exe** from the [latest release](https://github.com/supakops/dod-ops/releases/latest) and put it in an empty folder (not inside your Steam folder).
2. Run it. The first time, it copies Day of Defeat from Steam into a `game` subfolder (about 1 GB; your Steam folder is never modified), then downloads the DoD:OPS client (about 20 MB).
3. Click **PLAY**.

Requirements: Windows 10 or 11, Steam running and signed in, Day of Defeat installed from your Steam library.

The launcher updates itself and the game every time it starts. If a file is missing or damaged, click **Check and repair**. If something goes wrong, click **Bug report logs**: a `.zip` file is created on your desktop; post it on the Discord or attach it to an [issue](https://github.com/supakops/dod-ops/issues) with a short description.

`DODOPS.exe` is not code-signed: Windows SmartScreen may warn on first launch, and the launcher explains what to do if Smart App Control blocks the game. To uninstall, delete the folder that contains `DODOPS.exe`.

## What it brings

- **High FPS without broken physics**: play at 240, 360 FPS or more. Movement always runs as it did at 100 FPS in the original game, so speed, jumps and friction stay the same at any framerate.
- A new menu in English and French: server browser with filters and Steam favorites, searchable settings, first launch tour.
- HUD: the original one, untouched, or a custom one with your own color and opacity, and an editor over the real game.
- Crosshair with size, gap, color, outline and a code to share it; weapon position and field of view; FPS and ping panel.
- Bots on the maps of the game.
- The gameplay of Day of Defeat does not change.

Ranked matches are not available yet.

## Privacy

No personal data, statistics or telemetry. The launcher only downloads files from this repository; bug report logs stay on your desktop until you post them. In game, it connects to Steam, to the server lists and to the servers you join.

## Servers and plugins

DoD:OPS runs on the Xash3D FWGS engine, not on GoldSrc. What it means for server admins:

- **Joining a classic HLDS server** (Steam, ReHLDS): Metamod and AMX Mod X run on the server, so plugins work as usual. Only what the game draws on the player's screen can differ from the original client.
- **Games hosted with DoD:OPS** (Create server): the server is Xash3D FWGS in 32 bits. Metamod-R and AMX Mod X load on Windows, but modules that need ReHLDS, such as ReAPI, do not work. For 64-bit and ARM servers, see [metamod-fwgs](https://github.com/FWGS/metamod-fwgs).

Please report a plugin that behaves differently with DoD:OPS on the Discord or in an [issue](https://github.com/supakops/dod-ops/issues), ideally with a short video.
## Credits

Built on [Xash3D FWGS](https://github.com/FWGS/xash3d-fwgs/tree/bc1b4515e1f61ebdb76465b498aec1bedde12217) (GPL v3), [mainui_cpp](https://github.com/FWGS/mainui_cpp/tree/cebefee67ee54aef2ee19419dad67a38c72bad86), [freevgui](https://github.com/FWGS/freevgui/tree/410c35cd7ed4271ebc0b49ddb5351a248447c319), [dod13-client](https://github.com/whamemer/dod13-client/tree/9287e8e7b1839234ab2b8722eddb8510c7b1537c) (Half-Life 1 SDK license), [ReGameDLL_DOD](https://github.com/whamemer/ReGameDLL_DOD/tree/10d50683c20465a9802565c93268bf6452e6a67e) and [YaPB](https://github.com/whamemer/yapb). Our changes are in the `patches` folder, to apply on the versions linked here. Each project keeps its own license; the launcher is under the MIT license. The license texts come with the game, in the `licenses` folder.

Day of Defeat, Half-Life and Steam are trademarks of Valve Corporation.
