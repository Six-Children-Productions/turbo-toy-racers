# Recover an isolated Windows review

This restores three changed files into a new folder. It leaves the original game and existing profiles unchanged. The result needs the other 673 files from the matching game. This procedure ends before installation.

1. Close the game. Use a clean, standard Windows installation of version 2026.12.18.5 as the base. The base folder must contain TurboToyRacers.exe.
2. Put Restore.ps1 and either Update.tdp or every numbered Update.tdp part in a new local folder outside the game. Keep the numbered parts together under their original names. Allow at least 2 GiB of free space. Choose a short path without links, brackets or wildcard characters.
3. Obtain the SHA-256 of Restore.ps1 independently from the verified backup record. Use Windows PowerShell 5.1 with normal user permissions. Open it in the folder containing Restore.ps1. If Windows blocks the script, stop and request a trusted signed copy. Leave all protections enabled.
4. Paste this block into the PowerShell prompt. Enter the expected 64-character script checksum and the full path of the original game folder when asked. Enter the path without quotation marks.

~~~powershell
& {
    $ErrorActionPreference = 'Stop'
    if ($PSVersionTable.PSEdition -ne 'Desktop' -or $PSVersionTable.PSVersion.Major -ne 5 -or $PSVersionTable.PSVersion.Minor -ne 1) {
        throw 'Use Windows PowerShell 5.1.'
    }
    $expected = (Read-Host 'Expected SHA-256 of Restore.ps1').Trim()
    $scriptFile = (Resolve-Path -LiteralPath '.\Restore.ps1').ProviderPath
    $source = [IO.File]::Open($scriptFile, 'Open', 'Read', 'Read')
    try {
        $hash = [Security.Cryptography.SHA256]::Create()
        try {
            $actual = [BitConverter]::ToString($hash.ComputeHash($source)).Replace('-', '')
        } finally { $hash.Dispose() }
        if ($expected -notmatch '^[0-9a-fA-F]{64}$' -or $actual -ine $expected) {
            throw 'Restore.ps1 does not match the trusted checksum.'
        }
        $baseFolder = Read-Host 'Full path of the original game folder'
        & $scriptFile -BaseRoot $baseFolder
    } finally { $source.Dispose() }
}
~~~

Wait for confirmation of all 676 composite file hashes and the new Restored- folder. Compare the composite and DLL hashes with the backup record. Keep the three files together. Any Pending- folder is incomplete. Do not merge recovery files into an existing game.
