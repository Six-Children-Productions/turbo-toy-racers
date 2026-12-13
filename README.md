# Turbo Toy Racers

The game page for Turbo Toy Racers by Six Children Productions.

**[Visit the game page](https://six-children-productions.github.io/turbo-toy-racers/)** · **[Windows download and release notes](https://github.com/Six-Children-Productions/turbo-toy-racers/releases/tag/v2026.12.13-playtest)**

30 tracks, 12 cars, campaign progression, and local split-screen for up to four players. This repository contains the website and trailer. The playable Windows game is distributed as a GitHub Release; it is not a browser game.

## Play

Download **[Turbo-Toy-Racers-Windows-2026.12.13.7z](https://github.com/Six-Children-Productions/turbo-toy-racers/releases/download/v2026.12.13-playtest/Turbo-Toy-Racers-Windows-2026.12.13.7z)** (1.66 GiB). Extract the entire archive into a new folder with 7-Zip or another compatible tool, then launch **TurboToyRacers.exe**. Keep the executable, DLLs and data folder together. Local multiplayer uses a controller for each player.

The first 15 tracks each start with a different song. Tracks 16–30 repeat the sequence. During a race, click **MUSIC** or press **M** or **R3** to choose a song for that race.

## Blink Beam source

The [Unity source patch](Unity/BlinkBeam/BlinkBeam.patch) adds Blink Beam to the race inventory. Press **R** or **Xbox Y** to move an eligible rival ahead of you onto clear road behind you. A blocked landing keeps the charge. Each driver can carry three charges, and each pickup in a row returns independently after seven seconds.

The patch targets the existing Unity 6000.5.1f1 project and requires its private game assets, including the `Resources/BlinkBeam/Pickup` prefab. The Windows download above remains the December 13 playtest.

## Website

The page is plain HTML, CSS and JavaScript with relative asset paths. Publish the repository root with GitHub Pages. There are no build dependencies, analytics or remote fonts.

The hero is the game's menu artwork. The trailer is its cinematic opening. Screenshots marked “in-game capture” show the game rather than concept art.

Game and website content © 2026 Six Children Productions. Third-party assets retain their respective licenses; see `assets/credits.txt` and the notices bundled with the game. This repository does not grant a license to reuse the game's source or assets.
