# Turbo Toy Racers | Windows playtest backup

This checkpoint covers **Playtest P5 | LAN 00020001**. The existing [Windows 2026.12.18.5 installer and six ZIP parts](https://github.com/Six-Children-Productions/turbo-toy-racers/releases/tag/v2026.12.18.5-complete-playtest) remain the rollback.

The playtest adds eight-seat LAN racing, Track Editor, 16 cockpit interiors, ten indoor room designs and revised racing sounds. The original circuits, outdoor scenery and campaign movies carry forward. The review uses a separate Windows game profile.

Testing used multiple game processes on one Windows PC. Physical LANs, fresh disconnected Windows accounts, hardware controllers, independent PCs and live internet relay service still require field checks. Custom maps support LAN play on matching builds. Internet Online Play uses official tracks.

## Restore the review files

This folder contains a compiled game update. It depends on the exact released files and cannot rebuild a Unity source project. It includes no developer workspace, saves, raw art, recordings or separate installer.

1. Use an unmodified copy of Windows 2026.12.18.5. Close the game and keep that installation intact.
2. Obtain this folder at the verified backup commit. Keep all 102 numbered parts together. Check [SHA256SUMS.txt](SHA256SUMS.txt) against a trusted copy. Restore.ps1 is unsigned. Do not lower Windows protections.
3. Follow [the offline PowerShell instructions](Recovery.md). The script verifies every required original file, checks each part and constructs three files in a new folder beside the script. It never writes to the base or launches the game.
4. Confirm the output hashes below. To assemble a separate review on another machine, place the 673 unchanged files from the verified base into a new empty folder with their original relative paths. Add the three recovered files at the paths listed in [Checkpoint.json](Checkpoint.json). Keep the review assembly and the two review profile files together. Start TurboToyRacers.exe from that folder and check for **Playtest P5 | LAN 00020001** in the menu.

| SHA-256 | Expected value |
| --- | --- |
| Restore.ps1 | c21d1782e361e25e992513bcef1f6fe07c96a25840ff6f96ab5d878934f43755 |
| Numbered parts in order | 009afdc979f0c15e2ad5e497b362db5b2f1a0f4ebbf7f3d3ae17d86fab22f610 |
| Recovered Assembly-CSharp.dll | b7585f5ad32bb9ffb6a000ec38ee304ef32d03b90a9d6c5304d3a2ee75f1d0e9 |
| Combined 676 files | f819baea488cb3a6fff92899b20387864e47574e3009cf50826c59b42a946a19 |

## Check the base or return to the released build

Use the exact Windows version above. Keep Setup and parts 01 through 06 together. Compare each SHA-256 with the pinned values in [the checkpoint](Checkpoint.json) and the release checksums before use. Install only into an unused folder. Never mix releases, run a partial recovery, replace a working game or change a save directory. If you already have the unchanged released version, use its normal shortcut.

The file-set digests in the checkpoint cover 676 shipped files. They ignore timestamps, personal data and extra files. The release includes the game credits and third-party notices. This record grants no additional rights to source or assets.
