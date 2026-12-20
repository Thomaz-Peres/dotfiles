Import-Module -Name Terminal-Icons;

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

function gstd($drop_stash) {
    git stash drop $drop_stash;
};

function ss() {
    scoop status;
};

function su($app) {
    scoop update $app;
};

function sv($app) {
    scoop checkup $app;
    scoop virustotal $app;
};

function scl() {
    scoop cleanup * -k;
    # scoop cache rm *;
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
    # - make it faster (change to fd)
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
