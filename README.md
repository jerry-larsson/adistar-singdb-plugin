# Ultrastar Database for Adistar

This plugin connects Adistar to [Ultrastar Database](https://singdb.aditi.se/). It downloads a compressed catalog on the first sync. Subsequent syncs use ETags, delta updates and chart hashes to skip unchanged data. You can also run a full sync and browse your private playlists and published playlists.

## Installation

1. Close Adistar and select **ultrastar-usdb-database-linux-x64.zip** or **ultrastar-usdb-database-windows-x64.zip** for your system. Check the [release assets](https://github.com/jerry-larsson/ultrastar-usdb-database/releases/latest) and compare the SHA-256 hash with `SHA256SUMS.txt`.
2. Create a `plugins` folder next to `Adistar.x86_64` or `Adistar.exe` if needed. Extract the ZIP into that folder. The plugin DLL should be at `plugins/database/Adistar.Source.Database.dll`.
3. Start the game, open **Settings → Plugins and sources**, and select **Ultrastar Database**. Enter your personal API key from [Ultrastar Database](https://singdb.aditi.se/).

The plugin works with plugin-compatible Linux and Windows x64 builds of Adistar. Keep your credentials and API keys private. To uninstall, close the game and remove the `plugins/database` folder. Your saved song folders remain available.

## Disclaimer

This independent client connects to singdb.aditi.se. Follow the service's terms and use only material you have permission to download and use. The release contains software and documentation. The [MIT license](LICENSE) covers the plugin source code. Recordings, lyrics, charts and artwork require their own permissions.

## Build and test

Install the .NET 10 SDK and PowerShell. Use the runtime folder from the extracted [Adistar release](https://sing.aditi.se/) for the target platform. Run the following from the repository root on Linux x64.

```powershell
$env:AdistarRuntime = '/opt/Adistar/data_Adistar_linuxbsd_x86_64'
dotnet test tests/Adistar.Source.Tests.csproj -c Release
./package.ps1 -Platform linux-x64
```

For Windows x64 use the Windows runtime folder.

```powershell
$env:AdistarRuntime = 'C:\Games\Adistar\data_Adistar_windows_x86_64'
dotnet test tests/Adistar.Source.Tests.csproj -c Release
./package.ps1 -Platform windows-x64
```

The ZIP and SHA-256 checksum are written to `release`.

## Publish to GitHub

Use PowerShell 7.4+ and an authenticated GitHub CLI. Wait for the GitHub mirror to match the committed source. Replace `vX.Y.Z` with a new version. Use the runtime folders from the Windows and Linux builds of the same Adistar release.

```powershell
./publish.ps1 -Tag vX.Y.Z -Notes ../release-notes.md -WindowsRuntime C:\Adistar\data_Adistar_windows_x86_64 -LinuxRuntime C:\Adistar\data_Adistar_linuxbsd_x86_64
```

This command builds both platforms, checks each archive and uploads the ZIPs and `SHA256SUMS.txt` to a draft. It verifies all three GitHub digests before making the release public. Running `./publish.ps1` without arguments checks existing local packages without publishing. Manual releases through the GitHub website bypass these checks.
