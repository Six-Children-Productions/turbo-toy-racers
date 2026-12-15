# After-Hours Cup

This [Unity patch](AfterHoursCup.patch) plays the intro for the selected campaign track, returns control to the race countdown and shows the ending after the final Cup win. The movies contain the mixed audio and timed captions. The [player instructions](../../README.md#play) cover the two Windows downloads.

## Integrate into the existing project

Use the Unity 6000.5.1f1 project with the Racecraft changes, campaign progress, updated track loading and `RaceLoadingScreen.Active` already in place. The patch expects this project’s existing scripts and assets. Make a backup and close the Editor first.

1. Save [AfterHoursCup.patch](AfterHoursCup.patch) outside the project. From the project root, check the patch and then apply it. Adjust the path below to the saved patch. Stop if the check fails.

   ```sh
   git apply --check --ignore-space-change ../AfterHoursCup.patch
   git apply --ignore-space-change ../AfterHoursCup.patch
   ```

2. Download the [After-Hours Cup movie archive](https://github.com/Six-Children-Productions/turbo-toy-racers/releases/download/v2026.12.13-playtest/Turbo-Toy-Racers-Windows-2026.12.15-After-Hours-Cup.7z). Compare it with [the December 15 SHA-256 list](SHA256SUMS-2026.12.15.txt). Developers only need this download for the movies.
3. Extract the archive to a temporary folder. [Movies.sha256](Movies.sha256) lists the 31 files relative to that folder in race order. Copy the MP4 files from `TurboToyRacers/TurboToyRacers_Data/StreamingAssets/AfterHoursCup/` into `Assets/StreamingAssets/AfterHoursCup/`. Keep the original filenames and any existing Unity metadata.
4. Reopen Unity. Check Bedroom Bedlam, Garage Gearstorm, the skip controls, the race countdown and the ending after the final win. On Windows, the movies ship in `TurboToyRacers_Data/StreamingAssets/AfterHoursCup/`.

The script changes are confined to `AfterHoursCup.cs` and its metadata, `CampaignRaceIntro.cs`, `RaceManager.cs` and `UIManager.cs`. Playback uses the track ID for each intro and `ending.mp4` for the finale. If a movie is missing or unreadable, the campaign can continue.

## Verify the Windows downloads

In PowerShell, open the folder containing the two downloads and run the following commands. Compare both values with [the checksum list](SHA256SUMS-2026.12.15.txt).

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath ".\Turbo-Toy-Racers-Windows-2026.12.15-Setup.exe"
Get-FileHash -Algorithm SHA256 -LiteralPath ".\Turbo-Toy-Racers-Windows-2026.12.15-After-Hours-Cup.7z"
```

The recommended Windows installation uses Setup and the Cup file. Setup is unsigned. It uses the public-domain [LZMA SDK 26.06](https://www.7-zip.org/sdk.html) by Igor Pavlov. The extractor runs locally during installation.

For a manual installation, the [game archive](https://github.com/Six-Children-Productions/turbo-toy-racers/releases/download/v2026.12.13-playtest/Turbo-Toy-Racers-Windows-2026.12.15-Game.7z) contains the same game payload as Setup. Extract that archive and the Cup archive into the same new parent folder. Both use a single `TurboToyRacers` folder. Launch `TurboToyRacers.exe` from there.
