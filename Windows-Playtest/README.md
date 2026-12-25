# Turbo Toy Racers | Windows playtest P5

**[Download Windows Setup for the full game](./Turbo-Toy-Racers-Windows-Playtest-P5-Setup.exe?raw=1)**

Race all 30 tracks, play the After-Hours Cup, or design a circuit in Track Editor. This playtest includes 16 cockpit views, ten redesigned indoor rooms, new racing sounds and experimental LAN play for up to eight racers.

## Install on a Windows PC

1. Download the small Setup above on **64-bit Windows**. It needs .NET Framework 4.7.2 or later. Allow **14 GB free** if using one drive for both the game and downloads.
2. Run Setup, choose a new game folder and select **Download and install**. Setup fetches about **4.89 GB** from GitHub, checks the downloads and verifies all 676 installed files. You don't need an earlier installation or a GitHub account.
3. Choose **Play now**. To play later, open `TurboToyRacers.exe` inside the game folder. Look for **Playtest P5 | LAN 00020001**. This build keeps its own progress and leaves the regular game in place.

**Setup is unsigned.** Check its [SHA-256](SHA256SUMS.txt) before running it. Keep Windows security protections enabled. If your device blocks Setup, stop and check with the person who manages the PC.

```text
b8653e302e86c7b96c9077317964ed0f9e93682b421f36dc9be0597cc1dd684e  Turbo-Toy-Racers-Windows-Playtest-P5-Setup.exe
```

If a download stops, retry using the same download folder to reuse complete, verified files. For a different version or a failed checksum, choose a fresh download folder.

## Race with friends

**Different homes.** Choose **Multiplayer > Online Play > Host Race**. Share the invite privately with friends, who choose **Join with Code**. The host can have up to four drivers. Other PCs can each join with one. This experimental mode needs an Internet connection and uses official tracks.

**Same home.** Use the same build on each PC. Connect to the same trusted private network, then open **Multiplayer > LAN Play**. If Windows prompts, choose Private networks only.

- **Host** chooses **Host Race**, the track and laps. Other PCs select the host in **Nearby Races** or enter the host's local address using **Join by IP**.
- Pick one to four drivers per PC, up to eight total. Use a controller per driver for split-screen. Choose each car, paint and view, then mark everyone **Ready**. The host starts the race.
- **Race Again** keeps the group together. For a custom course, the host selects a validated map and everyone checks the same map code before racing.

## Install offline

To install on a PC without Internet, copy Setup and the completed download folder to that PC. Keep all six numbered ZIPs and all 102 numbered `Update.tdp` parts together, unmodified. Select **Use files on this PC** and browse to that folder. LAN races run locally.

**Playtest limits.** Multiplayer checks used multiple processes and simulated controllers on one Windows PC. Separate physical PCs, a fresh offline Windows account, real controllers and Internet relay play still need field testing. Some automated rematches stalled with four copies of the game running on one PC.

The [regular Windows version](https://github.com/Six-Children-Productions/turbo-toy-racers/releases/tag/v2026.12.18.5-complete-playtest) remains available. The [compiled recovery checkpoint](https://github.com/Six-Children-Productions/turbo-toy-racers/tree/642c071f332e70b1e0d3603b8e738db763a6702f/Backups/Windows-2026-12-24) identifies the exact base files and the verified update used by this Setup.
