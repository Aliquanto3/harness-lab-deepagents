<#
.SYNOPSIS
Cree le tag git annote d'une brique, avec les versions deepagents, langchain et langgraph.

.DESCRIPTION
Lit les versions dans uv.lock, refuse si l'arbre de travail n'est pas propre ou si le tag
existe deja, puis cree un tag annote. Ne pousse jamais : affiche la commande a lancer et la
ligne a reporter dans NOTES.md.

.PARAMETER Numero
Numero de la brique (1 a 99). Ignore avec -Bonus.

.PARAMETER Nom
Nom de la brique en kebab-case (ex. outils, rubric-middleware).

.PARAMETER Bonus
Cree un tag bonus-<nom>, sans numero.

.PARAMETER DryRun
N'ecrit rien : affiche le tag et son message.

.EXAMPLE
.\scripts\tag-brique.ps1 -Numero 2 -Nom outils -DryRun

.EXAMPLE
.\scripts\tag-brique.ps1 -Bonus -Nom rubric-middleware
#>
[CmdletBinding()]
param(
    [ValidateRange(1, 99)]
    [int]$Numero = 0,

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z0-9]+(-[a-z0-9]+)*$')]
    [string]$Nom,

    [switch]$Bonus,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'

function Stop-Script([string]$Message) {
    Write-Error $Message
    exit 1
}

if (-not $Bonus -and $Numero -lt 1) {
    Stop-Script "Indiquez -Numero (1 a 99), ou -Bonus."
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

if ($DryRun) {
    Write-Host "[DryRun] Tag : $tag"
    Write-Host "[DryRun] Message :"
    Write-Host $message
    exit 0
}

Push-Location $racine
try {
    $etat = git status --porcelain
    if ($etat) { Stop-Script "L'arbre de travail n'est pas propre : commitez d'abord." }
    $existant = git tag -l $tag
    if ($existant) { Stop-Script "Le tag $tag existe deja." }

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
