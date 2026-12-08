#Requires -Version 5.1
<#
.SYNOPSIS
  Provision and clean the temporary screenshot and evidence folders.
.DESCRIPTION
  Ensures karavi/karavi.temp.shots and karavi/karavi.temp.evidence exist with
  their folder guides and sentinels, then empties their temporary contents.
  Never touches source, config, history, guides, or sentinels.
.PARAMETER RepoRoot
  Target repo root. Default: walk up from this script until a folder containing
  'karavi' is found.
.PARAMETER WhatIf
  Preview only; create and delete nothing.
.EXAMPLE
  .\karavi-folder.shots.ps1                 # provision + clean
  .\karavi-folder.shots.ps1 -WhatIf         # dry run
  .\karavi-folder.shots.ps1 -RepoRoot D:\X\Y
#>
[CmdletBinding()]
param(
    [string]$RepoRoot,
    [switch]$WhatIf
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Resolve-RepoRoot {
    param([string]$Start = $PSScriptRoot)
    $dir = $Start
    while ($dir) {
        if (Test-Path -LiteralPath (Join-Path $dir 'karavi')) { return $dir }
        $parent = Split-Path -Parent $dir
        if ($parent -eq $dir) { break }
        $dir = $parent
    }
    throw "Repo root (folder containing karavi/) not found from: $Start"
}

if (-not $RepoRoot) { $RepoRoot = Resolve-RepoRoot }
if (-not (Test-Path -LiteralPath $RepoRoot)) { throw "RepoRoot not found: $RepoRoot" }
$repo = (Resolve-Path $RepoRoot).Path
$k = Join-Path $repo 'karavi'
$karaviBoundary = $k.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar

function Assert-WorkspacePath {
    param([string]$Path)
    $absolute = [IO.Path]::GetFullPath($Path)
    if (-not $absolute.StartsWith($karaviBoundary, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Refused: path outside karavi/: $Path"
    }
}

$preservePatterns = @('*.gitkeep', '*README.md')
function Test-Preserved {
    param([string]$Path)
    foreach ($p in $preservePatterns) {
        if ($Path -like $p -or $Path -like "*$([IO.Path]::DirectorySeparatorChar)$p") { return $true }
    }
    return $false
}

# Remove every non-preserved file under $Root, then drop directories left empty.
# A preserved file nested inside a subfolder survives, so the folder stays.
function Remove-UnprotectedContent {
    param([string]$Root)
    if (-not (Test-Path -LiteralPath $Root -PathType Container)) { return }
    Get-ChildItem -LiteralPath $Root -Recurse -Force -ErrorAction SilentlyContinue |
        Where-Object { -not $_.PSIsContainer -and -not (Test-Preserved $_.FullName) } |
        ForEach-Object {
            if ($WhatIf) { Write-Host "[WhatIf] Remove: $($_.FullName)" }
            else { Remove-Item -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue; Write-Host "Removed: $($_.FullName)" }
        }
    Get-ChildItem -LiteralPath $Root -Recurse -Force -Directory -ErrorAction SilentlyContinue |
        Sort-Object { $_.FullName.Length } -Descending |
        ForEach-Object {
            if (@(Get-ChildItem -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue).Count -eq 0) {
                if ($WhatIf) { Write-Host "[WhatIf] Remove dir: $($_.FullName)" }
                else { Remove-Item -LiteralPath $_.FullName -Force -ErrorAction SilentlyContinue; Write-Host "Removed dir: $($_.FullName)" }
            }
        }
}

# Read bilingual content explicitly as UTF-8; keep this script ASCII for PowerShell 5.1.
$guideCatalogPath = Join-Path $PSScriptRoot 'karavi-folder.guides.json'
$guideCatalog = [IO.File]::ReadAllText($guideCatalogPath, [Text.Encoding]::UTF8) | ConvertFrom-Json

$folders = @('karavi.temp.shots', 'karavi.temp.evidence')
foreach ($rel in $folders) {
    $target = Join-Path $k $rel
    Assert-WorkspacePath $target

    if (-not (Test-Path -LiteralPath $target)) {
        if ($WhatIf) { Write-Host "[WhatIf] Create dir: $target" }
        else {
            New-Item -ItemType Directory -Force -Path $target | Out-Null
            Write-Host "Created dir: $target"
        }
    }

    if (Test-Path -LiteralPath $target -PathType Container) {
        $existingReadme = Get-ChildItem -LiteralPath $target -Force -File | Where-Object { $_.Name -ieq 'readme.md' }
    } else {
        $existingReadme = $null
    }
    if (-not $existingReadme) {
        $readmePath = Join-Path $target 'readme.md'
        if ($WhatIf) {
            Write-Host "[WhatIf] Create folder guide: $readmePath"
        } else {
            $title = "karavi/$rel"
            $guide = $guideCatalog.folders.PSObject.Properties[$rel].Value
            $englishGuide = $guideCatalog.englishFolders.PSObject.Properties[$rel].Value
            $content = "# $title`n`n$($guideCatalog.purposeLabel): $($guide[0])`n`n$($guideCatalog.filesLabel): $($guide[1])`n`n## English`n`nPurpose: $($englishGuide[0])`n`nFiles: $($englishGuide[1])`n"
            [IO.File]::WriteAllText($readmePath, $content, [Text.UTF8Encoding]::new($false))
        }
    }

    if (Test-Path -LiteralPath $target -PathType Container) {
        $gitkeepPath = Join-Path $target '.gitkeep'
        if (-not (Test-Path -LiteralPath $gitkeepPath)) {
            if ($WhatIf) { Write-Host "[WhatIf] Create sentinel: $gitkeepPath" }
            else { New-Item -ItemType File -Path $gitkeepPath -Force | Out-Null }
        }
    }

    Remove-UnprotectedContent -Root $target
}

Write-Host 'karavi-folder shots completed.'
