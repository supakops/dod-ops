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

- A new menu in English and French: server browser with filters and Steam favorites, searchable settings, first launch tour.
- HUD: the original one, untouched, or a custom one with your own color and opacity, and an editor over the real game.
- Crosshair with size, gap, color, outline and a code to share it; weapon position and field of view; FPS and ping panel.
- Bots on the maps of the game.
- The gameplay of Day of Defeat does not change.

Ranked matches are not available yet.

## Privacy

No personal data, statistics or telemetry. The launcher only downloads files from this repository; bug report logs stay on your desktop until you post them. In game, it connects to Steam, to the server lists and to the servers you join.

## Source code and credits

The `patches` folder holds our changes, to apply on these projects:

| Patch | Project | Commit |
| --- | --- | --- |
| `xash3d-fwgs.patch` | [FWGS/xash3d-fwgs](https://github.com/FWGS/xash3d-fwgs) (engine, GPL v3) | `bc1b4515e1f61ebdb76465b498aec1bedde12217` |
| `mainui_cpp.patch` | [mainui_cpp](https://github.com/FWGS/mainui_cpp), `cs16-client` branch (menu) | `cebefee67ee54aef2ee19419dad67a38c72bad86` |
| `dod13-client.patch` | [whamemer/dod13-client](https://github.com/whamemer/dod13-client) (client, Half-Life 1 SDK license) | `9287e8e7b1839234ab2b8722eddb8510c7b1537c` |
| `ReGameDLL_DOD.patch` | [whamemer/ReGameDLL_DOD](https://github.com/whamemer/ReGameDLL_DOD) (server) | `10d50683c20465a9802565c93268bf6452e6a67e` |
| `freevgui.patch` | [FWGS/freevgui](https://github.com/FWGS/freevgui) (panels of the match, in `3rdparty/freevgui` of the engine) | `410c35cd7ed4271ebc0b49ddb5351a248447c319` |

Used without changes, at the version pinned by dod13-client: [YaPB for Day of Defeat](https://github.com/whamemer/yapb) (bots). Also [SDL2](https://www.libsdl.org/) and the Steamworks redistributable. This project would not exist without the work of their authors, in particular whamemer, who restored the Day of Defeat client. Each part keeps its own license. The launcher (`launcher` folder) is under the MIT license.

Day of Defeat, Half-Life and Steam are trademarks of Valve Corporation.