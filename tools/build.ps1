<#
Puts together the source of one community build: fetches the base commit
it names, applies its patches in order, and checks the result matches the
release.

  .\tools\build.ps1 v1.1                  # into work\v1.1
  .\tools\build.ps1 v1.1 -Out D:\src\cb   # somewhere else
  .\tools\build.ps1 v1.1 -Repo https://github.com/icyFri/LumeGX-Community
                                          # take the base from a mirror

Then build it as LumeGX itself builds:  cargo build --release -p larp
#>
param(
    [Parameter(Mandatory)][string]$Version,
    [string]$Out,
    [string]$Repo,
    [switch]$Force
)
$ErrorActionPreference = 'Stop'
$root  = Split-Path $PSScriptRoot -Parent
$file  = Join-Path $root "builds\$Version\build.json"
if (-not (Test-Path $file)) {
    $known = (Get-ChildItem (Join-Path $root 'builds') -Directory).Name -join ', '
    throw "No build '$Version'. Known builds: $known"
}
$build = Get-Content $file -Raw | ConvertFrom-Json
if (-not $Repo) { $Repo = $build.base.repo }
if (-not $Out)  { $Out  = Join-Path $root "work\$Version" }

if ((Test-Path $Out) -and (Get-ChildItem $Out -Force | Select-Object -First 1)) {
    if (-not $Force) { throw "$Out is not empty. Pass -Force to start it over." }
    Remove-Item $Out -Recurse -Force
}
New-Item -ItemType Directory -Force $Out | Out-Null

function Invoke-Git { & git -C $Out @args; if ($LASTEXITCODE) { throw "git $args failed" } }

Write-Host "$($build.name): $($build.base.name) at $($build.base.commit.Substring(0,7)) from $Repo"
Invoke-Git init -q
Invoke-Git config core.autocrlf false
Invoke-Git fetch -q --depth 1 $Repo $build.base.commit
Invoke-Git checkout -q --detach FETCH_HEAD

$patches = Get-ChildItem (Join-Path $root $build.patches) -Filter *.patch | Sort-Object Name
foreach ($p in $patches) {
    Write-Host "  $($p.Name)"
    Invoke-Git -c user.name=community-builds -c user.email=community-builds@localhost `
        am -q --keep-cr --quoted-cr=nowarn --committer-date-is-author-date $p.FullName
}

$tree = (& git -C $Out rev-parse 'HEAD^{tree}').Trim()
if ($tree -eq $build.tree) {
    Write-Host "Done: $Out matches the $($build.release) release."
} else {
    throw "The result differs from the $($build.release) release (tree $tree, expected $($build.tree))."
}
