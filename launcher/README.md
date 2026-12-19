# DoD:OPS launcher

`DODOPS.exe` installs the game from the player's Steam copy of Day of Defeat (read only), keeps the client files up to date
and starts the game. One C file, no dependency. Made from the [CS:OPS launcher](https://github.com/supakops/cs-ops-launcher) (MIT).

- `build.cmd`: builds with MSVC 2022.
- `make_icon.ps1`: draws the icon (our own drawing).
- Updates come from `release/manifest.txt` of this repository. `launcher.cfg` next to the exe can give another manifest:
  `update_url=<address or path>`. Every file is checked with SHA-256.