Adding this just because I want to save the differences of the old "ff" find in Powershell


| Command | MedianMs | MinMs    | MaxMs     |
| ------- | -------- | -------- | --------- |
| fd      | 1090.01  | 1023.52  | 1159.29   |
| ff      | 29928.14 | 29333.52 | 203931.57 |




old ff:  
  
```powershell
function ff($filename) {
    <#
    .SYNOPSIS
    Busca arquivos pelo nome recursivamente no diretorio atual.
    .PARAMETER filename
    Trecho do nome do arquivo.
    #>
    # Rip from CTT_L
    # TODO:
    # - make it faster (change to fd)
    Write-Host "Searching for all instances of ${filename}..." -ForegroundColor Yellow
    Get-ChildItem -Recurse -Filter "*${filename}*" -ErrorAction SilentlyContinue | ForEach-Object {
        Write-Output "$($_.Directory)\$($_)"
    }
};
```