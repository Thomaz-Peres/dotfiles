# Need some updates yet

> One day, I will try to kill the winget, or almost everything.

I tend to forget the commands

> Export winget apps: winget export -o apps.json
> Import winget apps: winget import -i apps.json

> Export scoop apps: scoop export > apps.json
> Import scoop apps: scoop import apps.json


Test the loop for update in parallel with winget.

```pwsh
(winget upgrade) | Where-Object { $_ -match '^(?<Name>.*?)\s{2,}(?<Id>[A-Za-z0-9.]+)\s{2,}(?<Version>[v0-9.]+)' } | ForEach-Object { $Matches.Id } | Where-Object { $_ -ne "Id" } | ForEach-Object -Parallel { Write-Host "Upgrading: $_" -ForegroundColor Cyan; winget upgrade --id $_ --silent --accept-package-agreements --accept-source-agreements } -ThrottleLimit 4
```

> This message in a [issue](https://github.com/microsoft/winget-cli/issues/225), should try this too: If it takes so long, aim for the smallest change: download in a single background thread; install in a single main thread. It shouldn't break anything, and it would be a massive performance increase. Right now, it's either the SSD & CPU that don't do anything, or my internet connection. It could be literally 2 times faster.

## nvim
- Errors


## Make the '.sh' files executables
chmod +x 'filename'

## VsCode

To install extensions in vscode -> [gist](https://gist.github.com/Thomaz-Peres/8360d2ec564b0af15392b711fdd3fdc1)

Some day I will update to a bash 🤡
