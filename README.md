# Turbo Toy Racers

The game page for Turbo Toy Racers by Six Children Productions.

**[Download Windows Setup](https://github.com/Six-Children-Productions/turbo-toy-racers/raw/428a96ee26e0ece8f7ddbe2ec3db8a9847358197/Windows-Playtest/Turbo-Toy-Racers-Windows-Playtest-P5-Setup.exe)** · **[Visit the game page](https://six-children-productions.github.io/turbo-toy-racers/#download)** · [Checksums](https://github.com/Six-Children-Productions/turbo-toy-racers/blob/428a96ee26e0ece8f7ddbe2ec3db8a9847358197/Windows-Playtest/SHA256SUMS.txt)

## Windows playtest P5

Setup downloads and verifies the full game (4.89 GB), including all 30 tracks and the After-Hours Cup. This version includes Track Editor, 16 cars and experimental LAN Play for up to eight drivers. Playtest progress stays separate from your regular game.

1. Allow 14 GB of free space on a 64-bit Windows PC with .NET Framework 4.7.2 or later. Setup is unsigned. Check its SHA-256 before running it.
2. Open Setup, choose a new folder on a local NTFS drive and select **Download and install**. You do not need an earlier version or any separate ZIP downloads.
3. Choose **Play now**. See the [playtest guide](https://github.com/Six-Children-Productions/turbo-toy-racers/tree/428a96ee26e0ece8f7ddbe2ec3db8a9847358197/Windows-Playtest) for offline installs, multiplayer and test limitations.

## Earlier Windows builds

[Windows 2026.12.18.5](https://github.com/Six-Children-Productions/turbo-toy-racers/releases/tag/v2026.12.18.5-complete-playtest) · [All releases](https://github.com/Six-Children-Productions/turbo-toy-racers/releases)

### After-Hours Cup · December 15 Windows playtest

**64-bit Windows · build 7FBEBFB0D1D6**

Save both downloads in the same folder.

1. **[Windows Setup (.exe, 1.80 GiB)](https://github.com/Six-Children-Productions/turbo-toy-racers/releases/download/v2026.12.13-playtest/Turbo-Toy-Racers-Windows-2026.12.15-Setup.exe)** includes the game.
2. **[After-Hours Cup (.7z, 371 MiB)](https://github.com/Six-Children-Productions/turbo-toy-racers/releases/download/v2026.12.13-playtest/Turbo-Toy-Racers-Windows-2026.12.15-After-Hours-Cup.7z)** includes all 30 race intros and the ending. Leave this file packed.

Double-click **Turbo-Toy-Racers-Windows-2026.12.15-Setup.exe** once. Choose a new folder with 5.4 GB free, then select **Install**. If the Cup download has a different name, use the first **Browse** button to select it. Setup checks and unpacks both files offline for your Windows account. You don’t need 7-Zip or the separate Game.7z download. Skip the manual extraction steps in Read Me.txt.

Select **Play now**, then **Campaign**. Next time, open **TurboToyRacers.exe** in the installed folder. To skip a scene, release the button used to start the race, then press Space, Enter, Escape or the bottom face button on your controller.

Setup targets .NET Framework 4.7.2 or later and is unsigned. See the [SHA-256 checksums](Unity/AfterHoursCup/SHA256SUMS-2026.12.15.txt) for both downloads and the optional manual archive. Existing installations stay in place.

**Optional [race polish patch and instructions](Unity/RacePolish/)** for the December 15 build. The three-library update adds a live loading indicator, track scenery and clearer race views. The two original downloads above remain the starting point.

### Earlier Windows playtest · December 13

Download **[Turbo-Toy-Racers-Windows-2026.12.13.7z](https://github.com/Six-Children-Productions/turbo-toy-racers/releases/download/v2026.12.13-playtest/Turbo-Toy-Racers-Windows-2026.12.13.7z)** (1.66 GiB). Extract the entire archive into a new folder with 7-Zip or another compatible tool, then launch **TurboToyRacers.exe**. Keep the executable, DLLs and data folder together. Local multiplayer uses a controller for each player.

The first 15 tracks each start with a different song. Tracks 16–30 repeat the sequence. During a race, click **MUSIC** or press **M** or **R3** to choose a song for that race.

## After-Hours Cup source

The [campaign patch and integration guide](Unity/AfterHoursCup/) connect the Cup movies to campaign progress in the existing Unity project. The [movie checksums](Unity/AfterHoursCup/Movies.sha256) follow race order, with the ending last.

## Blink Beam source

The [Unity source patch](Unity/BlinkBeam/BlinkBeam.patch) adds Blink Beam to the race inventory. Press **R** or **Xbox Y** to move an eligible rival ahead of you onto clear road behind you. A blocked landing keeps the charge. Each driver can carry three charges, and each pickup in a row returns independently after seven seconds.

The patch targets the existing Unity 6000.5.1f1 project and requires its private game assets, including the `Resources/BlinkBeam/Pickup` prefab.

## Track and car visuals

The [Unity visual update](Unity/Visuals/TrackAndCarVisuals.patch) gives each of the 30 tracks its own road surface. Loops and corkscrews follow the road material through the curve. The patch also updates the rails, adds trackside scenery and loads more detailed versions of all 12 cars.

The [Unity assets](Unity/Visuals/Assets) include the road and rail textures, 80 scenery models at three levels of detail, the car upgrades and the corrected opening movie. The green car is larger in the overhead shot at nine seconds, and the cars enter the shot already moving. The site trailer uses the new cut.

To use the update, start with the existing Unity 6000.5.1f1 project and its Blink Beam changes. Close the Editor and back up the project. Run `git apply --check <path-to-patch>` and then `git apply <path-to-patch>` from the project root. Merge the contents of `Unity/Visuals/Assets/` into the project's `Assets/` folder, keeping the supplied Unity metadata. The opening movie replaces the previous file in `StreamingAssets/Video/`. The car prefabs reference the original vehicles and materials in the base project.

Road and rail textures and new trackside models were generated with Meshy. The scenery normal maps here use the project's import sizes of 1024 pixels for landmarks and 512 for other props. The Unity materials and three mesh levels per prop are included.

## Handling and race-day scenery

The [Unity source patch](Unity/Racecraft/Racecraft.patch) lowers fully upgraded top speed by 25% across all 12 cars, including the top speed under nitro. Stock speeds are unchanged. Higher difficulties put more obstacles on the road, with room to pass on at least one side.

The [art and sound files](Unity/Racecraft/Assets/) include 30 course-specific obstacles, track barriers, new grandstands, six pit crew roles, illuminated turn guides and 12 sounds. Watch for wildlife in the forest and jungle, changing light across the road and a slight shift in the chase camera as you corner. Human spectators and pit crews stay on dry ground. Abyssal Reef keeps its underwater camera tour.

Start with the Unity 6000.5.1f1 project after the Blink Beam and track and car updates above. Back up the project and close Unity. From the project root, run `git apply --check <path-to-Racecraft.patch>` followed by `git apply <path-to-Racecraft.patch>`. Copy the contents of `Unity/Racecraft/Assets/` into the project's `Assets/` folder, including the supplied metadata, before reopening Unity.

## Website

The page is plain HTML, CSS and JavaScript with relative asset paths. Publish the repository root with GitHub Pages. There are no build dependencies, analytics or remote fonts.

The hero is the game's menu artwork. The trailer is its cinematic opening. Screenshots marked “in-game capture” show the game rather than concept art.

Game and website content © 2026 Six Children Productions. Third-party assets retain their respective licenses; see `assets/credits.txt` and the notices bundled with the game. This repository does not grant a license to reuse the game's source or assets.
