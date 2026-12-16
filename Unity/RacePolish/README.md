# Race polish for the After-Hours Cup

This update applies to **Turbo Toy Racers for 64-bit Windows, build 7FBEBFB0D1D6**. The starting point is the [December 15 game and campaign](../../README.md#after-hours-cup--december-15-windows-playtest). Both original downloads remain available. The earlier December 13 game uses different files.

The loading tire now has a short track and a red car underneath it. The car advances when actual loading stages finish. A long stage keeps the tire moving while the car holds its place. No timer delays entry into the race.

The update adds moving scenery, room landmarks and terrain to 24 tracks. It also improves snow and ice contrast, the view through rain clouds, rail endings at two hairpins, the two vertical loop cameras and waypoint order on the longest courses. A missed ordinary jump can put the driver back on a clear, supported approach. The lap and checkpoint counters stay put. Computer drivers can use the same run-up after a miss. Grounded opponents can separate sideways when they land on top of each other. A cyan pointer identifies the local driver in single-player races. Grandstand applause follows the live volume controls without rereading saved preferences every frame. All crowd animation stays active at its usual distances.

## Apply the Windows patch

1. Close the game. Keep the [original December 15 downloads and checksums](../AfterHoursCup/SHA256SUMS-2026.12.15.txt) available for recovery.
2. Save the [raw Windows patch](https://raw.githubusercontent.com/Six-Children-Productions/turbo-toy-racers/refs/heads/codex/game-page/Unity/RacePolish/Windows-7FBEBFB0D1D6.patch) outside the game folder. Its SHA-256 is in the [checksum list](SHA256SUMS.txt) and in the verification command below.
3. Open PowerShell in the folder containing `TurboToyRacers.exe`. With Git for Windows available, set `$patch` to the downloaded patch file. The example uses your Downloads folder.

```powershell
$patch = Join-Path $HOME 'Downloads\Windows-7FBEBFB0D1D6.patch'
$expected = '070a453aa4c544bb7afb2bcb76e131f3d0f8922bd50d149026778626a52908d8'
if ((Get-FileHash -LiteralPath $patch -Algorithm SHA256 -ErrorAction Stop).Hash -ne $expected) { throw 'The patch checksum does not match.' }
git apply --check --binary -- "$patch"
if ($LASTEXITCODE -ne 0) { throw 'Stop here. The required original files do not match.' }
git apply --binary -- "$patch"
if ($LASTEXITCODE -ne 0) { throw 'The patch did not apply. Check the file hashes before continuing.' }
```

4. Compare the three updated files with [WindowsPolished.sha256](WindowsPolished.sha256). Reopen the game as usual. Check the menu, the loading indicator, the campaign movie and the countdown into the first race.

The patch is a forward Git binary delta. It changes only two managed libraries and the Windows tire plug-in. [WindowsBase.sha256](WindowsBase.sha256) identifies the required originals. The executable, track files, music, all 31 campaign videos, profiles and shortcut stay in place. The original Unity build GUID stays the same. Use the hashes to distinguish the updated libraries. An already updated install will fail the input check.

## Restore the December 15 code

Use the [verified December 15 Setup and campaign pair](../AfterHoursCup/SHA256SUMS-2026.12.15.txt). Keep the game closed. The following optional recovery command uses the 7-Zip standalone console tool to extract just the original three libraries to a temporary folder. Run it beside the verified Setup file with `7zr.exe` available. Choose a fresh output folder.

```powershell
$setup = '.\Turbo-Toy-Racers-Windows-2026.12.15-Setup.exe'
$dest = Join-Path $env:TEMP ('TTR-originals-' + [guid]::NewGuid().ToString('N'))
7zr.exe x -t7z:s2m -spd "-o$dest" $setup `
  'TurboToyRacers\TurboToyRacers_Data\Managed\Assembly-CSharp.dll' `
  'TurboToyRacers\TurboToyRacers_Data\Managed\TurboToyRacers.TrackCore.Runtime.dll' `
  'TurboToyRacers\TurboToyRacers_Data\Plugins\x86_64\TTRRaceTire.dll'
if ($LASTEXITCODE -ne 0) { throw 'Extraction failed. Leave the installed files alone.' }
Get-ChildItem -LiteralPath $dest -Recurse -File | Get-FileHash -Algorithm SHA256
```

First check all three extracted files against [WindowsBase.sha256](WindowsBase.sha256). Check all three installed files against both that list and [WindowsPolished.sha256](WindowsPolished.sha256) before replacing anything. Stop if any hash is unknown. Leave any originals already in place. For each installed file matching the polished hash, restore the corresponding extracted file at its listed path, starting with Assembly-CSharp.dll. Check the original hashes again after restoration. The movie archive and saved progress need no changes.

## Unity source

This repository carries patches for an existing Unity 6000.5.1f1 project. Start from the matching [After-Hours Cup state](../AfterHoursCup/). Keep the Editor closed while applying source changes. [Inputs.sha256](Inputs.sha256) and [Sources.sha256](Sources.sha256) list the affected C# scripts before and after the change, using UTF-8 without a byte order mark and LF line endings.

From the full project root, first check and then apply [RacePolish.patch](RacePolish.patch). The example assumes the patch is one directory above the project.

```powershell
git apply --check --ignore-space-change ../RacePolish.patch
if ($LASTEXITCODE -ne 0) { throw 'Check the starting source version.' }
git apply --ignore-space-change ../RacePolish.patch
```

Use PowerShell 7 to run [Native/Build.ps1](Native/Build.ps1) alongside [RaceTire.cpp](Native/RaceTire.cpp) with the x64 Visual C++ toolchain and Windows SDK. Put its output `Native/Build/TTRRaceTire.dll` at `Assets/Plugins/x86_64/TTRRaceTire.dll`, retaining the project's existing Unity importer metadata. Build the Windows player using the project's normal settings.

For a regression check, run a first visit and a repeat in Single Race and Campaign. Include a slower course, a failed load and a retry. Check both loop cameras, snow highlights, the long waypoint sequences, ramp returns and split-screen views. Measure race frame times separately from screenshots, movies and countdowns.
