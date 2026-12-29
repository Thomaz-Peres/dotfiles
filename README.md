# dotfiles

Configs organized by operating system, with links created by install scripts.

## Structure

- `win/` — Windows only: `powershell`, `win-terminal`, `scoop`, `winget`, `glzr` (GlazeWM/Zebar).
- `linux/` — Linux and WSL: `i3`, `rofi`, `dunst`, `gtk-3.0`, `fontconfig`, `pulse`, `alacritty`, `zsh`.
- `shared/` — configs used on both systems: `nvim`, `vscode`.
- `install/` — scripts that link each config to its destination: `install.ps1` (Windows) and `install.sh` (Linux/WSL).

## Create the links

Windows, from the repository root:

```pwsh
pwsh -File install\install.ps1
```

Linux/WSL, from the repository root:

```bash
bash install/install.sh
```

The scripts work as follows:

- A link already pointing to the repository is left unchanged.
- A link pointing elsewhere is removed and recreated.
- A regular file or directory at the destination is moved to `<destination>.bak-<timestamp>` before the link is created.
- Configs outside the manifest, such as app lists, are ignored.

On Windows, directories use junctions (no extra permissions required) and files use symbolic links (Developer Mode or an administrator terminal is required). VS Code targets `Code - Insiders` and Windows Terminal targets Preview; update the variables near the top of `install.ps1` if you use a different channel.

## App lists

These are data files for reinstalling apps and are not linked:

- `win/winget/apps.json`: `winget export -o win/winget/apps.json` / `winget import -i win/winget/apps.json`
- `win/scoop/apps.json`: `scoop export > win/scoop/apps.json` / `scoop import win/scoop/apps.json`
- `shared/vscode/extensions.list`: VS Code extensions. The original list is in this [gist](https://gist.github.com/Thomaz-Peres/8360d2ec564b0af15392b711fdd3fdc1).

## Useful commands

Upgrade winget packages in parallel:

```pwsh
(winget upgrade) | Where-Object { $_ -match '^(?<Name>.*?)\s{2,}(?<Id>[A-Za-z0-9.]+)\s{2,}(?<Version>[v0-9.]+)' } | ForEach-Object { $Matches.Id } | Where-Object { $_ -ne "Id" } | ForEach-Object -Parallel { Write-Host "Upgrading: $_" -ForegroundColor Cyan; winget upgrade --id $_ --silent --accept-package-agreements --accept-source-agreements } -ThrottleLimit 4
```

Background on this: [microsoft/winget-cli#225](https://github.com/microsoft/winget-cli/issues/225).

Make `.sh` files executable if Git loses their executable bit:

```bash
chmod +x linux/i3/scripts/*
```
