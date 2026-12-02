Import-Module -Name Terminal-Icons;

# function Update-PowerShell {
#     # Refactor of CTT_L... kinda
#     Write-Host "Checking for updates.." -ForegroundColor Green;
#     $current_version = $PSVersionTable.PSVersion.ToString();
#     $url = "https://api.github.com/repos/PowerShell/PowerShell/releases/latest";
#     $release_info = Invoke-RestMethod -Uri $url;
#     $release_version = $release_info.tag_name.Trim('v');
#     if ($current_version -lt $release_version) {
#         Write-Host "PowerShell requires an update. Updating..." -ForegroundColor Yellow;
#         winget upgrade "Microsoft.PowerShell" --accept-source-agreements --accept-package-agreements;
#         Write-Host "PowerShell updated! Restart your shell to confirm changes.";
#     } else {
#         Write-Host "PowerShell is up to date :)" -ForegroundColor Green;
#     };
# };
# Update-PowerShell

function gs {
    git status;
};

function gcom($message) {
    git commit -m $message;
};

function gpsh() {
    git push;
};

function gdb($delete_branch) {
    git branch -D $delete_branch;
};

function gstm($message) {
    git stash -m $message;
};

function gstl() {
    git stash list;
};

function gstp($pop_stash) {
    git stash pop $pop_stash;
};

# surprised this is a valid function name
function .. {
    # This is useful as fuck
    Set-Location ..;
};

function cdev($location) {
    Set-Location "E:\Dev\${location}"
}

function which($name) {
    Get-Command $name | Select-Object -ExpandProperty Definition
};

function ff($filename) {
    # Rip from CTT_L
    # TODO:
    # - make it faster
    Write-Host "Searching for all instances of ${filename}..." -ForegroundColor Yellow
    Get-ChildItem -Recurse -Filter "*${filename}*" -ErrorAction SilentlyContinue | ForEach-Object {
        Write-Output "$($_.Directory)\$($_)"
    }
};

function rld {
    . $PROFILE;
    Write-Host "reloaded!" -ForegroundColor Green
}

function fetch {
    param($style = "default")
    $default = "$HOME\scoop\apps\fastfetch\current\presets\$neofetch.jsonc"
    $cfg = "$HOME\.config\fastfetch\$style.jsonc"
    if (Test-Path $cfg) { fastfetch --config $cfg } else { fastfetch --config $default }
}

oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\multiverse-neon.omp.json" | Invoke-Expression

Set-Alias -Name k -Value kubectl
Set-Alias -Name v -Value nvim
Set-Alias -Name code -Value code-insiders -Option AllScope
Set-Alias -Name cat -Value bat -Option AllScope

$Host.UI.RawUI.WindowTitle = "Terminal";
