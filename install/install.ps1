# Links repository configs to their Windows destinations.
# Existing non-link destinations are moved to <destination>.bak-<timestamp> first.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot

# Update these paths if you switch VS Code channels or Windows Terminal packages.
$vscodeUser = "$env:APPDATA\Code - Insiders\User"
$terminalSettings = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminalPreview_8wekyb3d8bbwe\LocalState\settings.json"

$links = @(
    @{ Source = 'shared/nvim'; Target = "$env:LOCALAPPDATA\nvim" }
    @{ Source = 'win/powershell/Microsoft.PowerShell_profile.ps1'; Target = $PROFILE }
    @{ Source = 'shared/vscode/settings.json'; Target = "$vscodeUser\settings.json" }
    @{ Source = 'shared/vscode/keybindings.json'; Target = "$vscodeUser\keybindings.json" }
    @{ Source = 'win/glzr/glazewm/config.yaml'; Target = "$HOME\.glzr\glazewm\config.yaml" }
    @{ Source = 'win/glzr/zebar'; Target = "$HOME\.glzr\zebar" }
    @{ Source = 'win/scoop/config.json'; Target = "$HOME\.config\scoop\config.json" }
    @{ Source = 'win/win-terminal/settings.json'; Target = $terminalSettings }
    @{ Source = 'win/winget/settings.json'; Target = "$env:LOCALAPPDATA\Packages\Microsoft.DesktopAppInstaller_8wekyb3d8bbwe\LocalState\settings.json" }
)

foreach ($link in $links) {
    $source = Join-Path $root $link.Source
    $target = $link.Target
    if (-not (Test-Path -LiteralPath $source)) {
        Write-Host "skip (missing source): $($link.Source)" -ForegroundColor Yellow
        continue
    }

    $existing = Get-Item -LiteralPath $target -Force -ErrorAction SilentlyContinue
    if ($existing.LinkType) {
        if (@($existing.Target) -contains $source) {
            Write-Host "ok: $target"
            continue
        }
        Remove-Item -LiteralPath $target -Force
    } elseif ($existing) {
        $backup = "$target.bak-$(Get-Date -Format 'yyyyMMddHHmmss')"
        Move-Item -LiteralPath $target -Destination $backup
        Write-Host "backup: $target -> $backup" -ForegroundColor Yellow
    }

    $parent = Split-Path -Parent $target
    if (-not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    if ((Get-Item -LiteralPath $source).PSIsContainer) {
        New-Item -ItemType Junction -Path $target -Target $source | Out-Null
    } else {
        New-Item -ItemType SymbolicLink -Path $target -Target $source | Out-Null
    }
    Write-Host "linked: $target -> $source" -ForegroundColor Green
}
