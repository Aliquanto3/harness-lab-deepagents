<#
.SYNOPSIS
Cree le tag git annote d'une brique, avec les versions deepagents, langchain et langgraph.

.DESCRIPTION
Lit les versions dans uv.lock, refuse si l'arbre de travail n'est pas propre ou si le tag
existe deja, puis cree un tag annote sur HEAD (verifiez que HEAD est le commit de fin de
brique). Ne pousse jamais : affiche la commande a lancer et la ligne a reporter dans NOTES.md.

.PARAMETER Numero
Numero de la brique (1 a 99). Incompatible avec -Bonus.

.PARAMETER Nom
Nom de la brique en kebab-case (ex. outils, rubric-middleware).

.PARAMETER Bonus
Cree un tag bonus-<nom>, sans numero.

.PARAMETER DryRun
N'ecrit rien : affiche le tag et son message, et signale (avertissement) ce qui bloquerait le vrai lancement.

.EXAMPLE
.\scripts\tag-brique.ps1 -Numero 2 -Nom outils -DryRun

.EXAMPLE
.\scripts\tag-brique.ps1 -Bonus -Nom rubric-middleware
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, ParameterSetName = 'Brique')]
    [ValidateRange(1, 99)]
    [int]$Numero,

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z0-9]+(-[a-z0-9]+)*$')]
    [string]$Nom,

    [Parameter(Mandatory = $true, ParameterSetName = 'Bonus')]
    [switch]$Bonus,

    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'

function Stop-Script([string]$Message) {
    Write-Error $Message
    exit 1
}

$racine = Split-Path -Parent $PSScriptRoot
$lock = Join-Path $racine 'uv.lock'
if (-not (Test-Path $lock)) { Stop-Script "uv.lock introuvable : $lock" }
$lignes = Get-Content -Path $lock -Encoding UTF8

function Get-Version([string]$Paquet) {
    for ($i = 0; $i -lt $lignes.Count - 1; $i++) {
        if ($lignes[$i] -eq "name = `"$Paquet`"") {
            for ($j = $i + 1; $j -lt [Math]::Min($i + 4, $lignes.Count); $j++) {
                if ($lignes[$j] -match '^version = "([^"]+)"') { return $Matches[1] }
            }
        }
    }
    return $null
}

$versions = [ordered]@{}
foreach ($p in 'deepagents', 'langchain', 'langgraph') {
    $v = Get-Version $p
    if (-not $v) { Stop-Script "Version de $p introuvable dans uv.lock." }
    $versions[$p] = $v
}

if ($Bonus) { $tag = "bonus-$Nom" } else { $tag = 'brique-{0:D2}-{1}' -f $Numero, $Nom }
$date = Get-Date -Format yyyy-MM-dd
$message = "Brique $tag ($date)`n`ndeepagents $($versions['deepagents'])`nlangchain $($versions['langchain'])`nlanggraph $($versions['langgraph'])"

Push-Location $racine
try {
    $blocages = @()
    if (git status --porcelain) { $blocages += "L'arbre de travail n'est pas propre : commitez d'abord." }
    if (git tag -l $tag) { $blocages += "Le tag $tag existe deja." }

    if ($DryRun) {
        Write-Host "[DryRun] Tag : $tag"
        Write-Host "[DryRun] Message :"
        Write-Host $message
        foreach ($b in $blocages) { Write-Warning "[DryRun] Le vrai lancement serait refuse : $b" }
        exit 0
    }
    if ($blocages) { Stop-Script $blocages[0] }

    git tag -a $tag -m $message
    if ($LASTEXITCODE -ne 0) { Stop-Script "Echec de git tag." }
}
finally {
    Pop-Location
}

Write-Host "Tag cree : $tag"
Write-Host "Pour le publier : git push origin $tag"
Write-Host "Ligne a reporter dans NOTES.md :"
Write-Host "| $tag | $($versions['deepagents']) | | | | |"
