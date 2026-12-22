Import-Module -Name Terminal-Icons;

function gs {
    <#
    .SYNOPSIS
    Status do repositorio git.
    #>
    git status;
};

function gcom($message) {
    <#
    .SYNOPSIS
    Cria um commit com a mensagem informada.
    .PARAMETER message
    Mensagem do commit.
    #>
    git commit -m $message;
};

function gpsh() {
    <#
    .SYNOPSIS
    Envia os commits para o remoto.
    #>
    git push;
};

function gdb($delete_branch) {
    <#
    .SYNOPSIS
    Forca a exclusao de uma branch local.
    .PARAMETER delete_branch
    Branch local a excluir.
    #>
    git branch -D $delete_branch;
};

function gstm($message) {
    <#
    .SYNOPSIS
    Guarda as alteracoes atuais no stash com uma mensagem.
    .PARAMETER message
    Mensagem que descreve o stash.
    #>
    git stash -m $message;
};

function gstl() {
    <#
    .SYNOPSIS
    Lista os stashes.
    #>
    git stash list;
};

function gstp($pop_stash) {
    <#
    .SYNOPSIS
    Reaplica um stash (padrao: o ultimo).
    .PARAMETER pop_stash
    Stash a reaplicar; sem ele, usa o ultimo.
    #>
    git stash pop $pop_stash;
};

function gstd($drop_stash) {
    <#
    .SYNOPSIS
    Remove um stash sem reaplicar.
    .PARAMETER drop_stash
    Stash a remover; sem ele, usa o ultimo.
    #>
    git stash drop $drop_stash;
};

function ss() {
    <#
    .SYNOPSIS
    Status dos apps instalados pelo Scoop.
    #>
    scoop status;
};

function su($app) {
    <#
    .SYNOPSIS
    Atualiza um app do Scoop; sem informar, atualiza o proprio Scoop.
    .PARAMETER app
    App a atualizar. Opcional: sem ele, so o Scoop e atualizado.
    #>
    scoop update $app;
};

function sv($app) {
    <#
    .SYNOPSIS
    Verifica e escaneia um app do Scoop no VirusTotal.
    .PARAMETER app
    App a verificar e escanear.
    #>
    scoop checkup $app;
    scoop virustotal $app;
};

function scl() {
    <#
    .SYNOPSIS
    Limpa caches antigos do Scoop.
    #>
    scoop cleanup * -k;
    # scoop cache rm *;
};

# surprised this is a valid function name
function .. {
    <#
    .SYNOPSIS
    Sobe um diretorio.
    #>
    # This is useful as fuck
    Set-Location ..;
};

function cdev($location) {
    <#
    .SYNOPSIS
    Entra em um projeto dentro de E:\Dev.
    .PARAMETER location
    Nome da pasta do projeto em E:\Dev.
    #>
    Set-Location "E:\Dev\${location}"
}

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

function rld {
    <#
    .SYNOPSIS
    Recarrega o profile.
    #>
    . $PROFILE;
    Write-Host "reloaded!" -ForegroundColor Green
}

function fetch($style = "neofetch") {
    <#
    .SYNOPSIS
    Exibe o fastfetch com o preset informado (padrao: neofetch).
    .PARAMETER style
    Nome do preset em ~/scoop/apps/fastfetch/current/presets/; padrao: neofetch.
    #>
    $cfg = "$HOME\scoop\apps\fastfetch\current\presets\$style.jsonc";
    fastfetch --config $cfg;
}

function fh($name) {
    <#
    .SYNOPSIS
    Lista as functions do profile com uso e descricao, ou mostra a ajuda detalhada de uma.
    .PARAMETER name
    Function especifica para mostrar a ajuda detalhada. Opcional: sem ele, lista todas.
    #>
    if ($name) {
        Get-Help $name -Category Function -Detailed;
        return;
    }
    Get-Command -CommandType Function |
        Where-Object { $_.ScriptBlock.File -eq $PROFILE } |
        ForEach-Object {
            $ast = $_.ScriptBlock.Ast
            $params = if ($ast.Parameters) { $ast.Parameters } elseif ($ast.Body.ParamBlock) { $ast.Body.ParamBlock.Parameters } else { @() }
            $usage = $_.Name + $(if ($params) {
                ' ' + (($params | ForEach-Object {
                    if ($_.DefaultValue) { '[{0}={1}]' -f $_.Name.VariablePath.UserPath, $_.DefaultValue.Extent.Text.Trim('"', "'") }
                    else { '[{0}]' -f $_.Name.VariablePath.UserPath }
                }) -join ' ')
            })
            $s = ((Get-Help $_.Name -Category Function).Synopsis -split "`r?`n")[0].Trim()
            [pscustomobject]@{
                Uso       = $usage
                Descricao = if ($s -eq '' -or $s -eq $_.Name) { '-' } else { $s }
            }
        } | Format-Table -AutoSize
}

oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\multiverse-neon.omp.json" | Invoke-Expression

Set-Alias -Name k -Value kubectl
Set-Alias -Name v -Value nvim
Set-Alias -Name code -Value code-insiders -Option AllScope
Set-Alias -Name cat -Value bat -Option AllScope

$Host.UI.RawUI.WindowTitle = "Terminal";
