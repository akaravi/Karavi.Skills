#Requires -Version 5.1
<#
.SYNOPSIS
  Initialize and migrate the standard karavi/ workspace tree (default: Full structure).
.DESCRIPTION
  Scaffolds the canonical karavi/ workspace tree in a repo root.
  Scans and migrates existing legacy/variant folder structures inside karavi/
  by renaming and relocating them to the new standard paths without data loss.
  Default structure is Full (23 standard folders/subfolders).
.PARAMETER RepoRoot
  Target repo root. Default: walk up from this script until a folder containing
  '.git' or 'karavi' is found.
.PARAMETER Core
  If specified, only scaffolds the 12 core folders instead of the default Full structure.
.PARAMETER NoMigrate
  Skip legacy folder migration/renaming.
.PARAMETER WhatIf
  Preview only; make no changes.
.EXAMPLE
  .\karavi-folder.init.ps1                   # Full structure + migration (default)
  .\karavi-folder.init.ps1 -Core             # Core structure only
  .\karavi-folder.init.ps1 -WhatIf           # Dry run preview
  .\karavi-folder.init.ps1 -RepoRoot D:\X\Y  # Specific repo
#>
[CmdletBinding()]
param(
    [string]$RepoRoot,
    [switch]$Core,
    [switch]$NoMigrate,
    [switch]$WhatIf
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

function Resolve-RepoRoot {
    param([string]$Start = $PSScriptRoot)
    $cur = (Resolve-Path $Start).Path
    while ($cur -and (Test-Path -LiteralPath $cur)) {
        if ((Test-Path -LiteralPath (Join-Path $cur '.git')) -or (Test-Path -LiteralPath (Join-Path $cur 'karavi'))) {
            return $cur
        }
        $parent = Split-Path -Parent $cur
        if ($parent -eq $cur -or [string]::IsNullOrEmpty($parent)) { break }
        $cur = $parent
    }
    return (Get-Location).Path
}

if (-not $RepoRoot) {
    $RepoRoot = Resolve-RepoRoot
}
if (-not (Test-Path -LiteralPath $RepoRoot)) {
    throw "RepoRoot not found: $RepoRoot"
}

$repo = (Resolve-Path $RepoRoot).Path
$k = Join-Path $repo 'karavi'
$collisions = [Collections.Generic.List[string]]::new()

function Assert-WorkspacePath {
    param([string]$Path)
    $absolute = [IO.Path]::GetFullPath($Path)
    $boundary = $repo.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar
    if (-not $absolute.StartsWith($boundary, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Refused: path outside repo root: $Path"
    }
    $cursor = $absolute
    while ($cursor -and $cursor -ne $repo) {
        if (Test-Path -LiteralPath $cursor) {
            $entry = Get-Item -LiteralPath $cursor -Force
            if ($entry.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                throw "Refused: linked workspace path: $cursor"
            }
        }
        $cursor = Split-Path $cursor -Parent
    }
}

# Validate existing paths before moving a tree; never traverse a junction or link.
Assert-WorkspacePath $k
function Assert-WorkspaceTree {
    param([string]$Path)
    Assert-WorkspacePath $Path
    if (Test-Path -LiteralPath $Path -PathType Container) {
        foreach ($entry in Get-ChildItem -LiteralPath $Path -Force) {
            Assert-WorkspaceTree $entry.FullName
        }
    }
}
if (Test-Path -LiteralPath $k) { Assert-WorkspaceTree $k }

if (-not (Test-Path -LiteralPath $k)) {
    if ($WhatIf) {
        Write-Host "[WhatIf] Create root karavi dir: $k"
    } else {
        New-Item -ItemType Directory -Force -Path $k | Out-Null
        Write-Host "Created root karavi folder: $k"
    }
}

# --- Canonical Structure (Full is Default) ------------------------------------
$coreFolders = @(
    'karavi.Rules',
    'karavi.plans.prompt',
    'karavi.history',
    'karavi.deploy.config',
    'karavi.scripts.command',
    'karavi.scripts.tools',
    'karavi.temp.logs',
    'karavi.temp.status',
    'karavi.temp.deploy',
    'karavi.temp.build',
    'karavi.temp.shots',
    'karavi.temp.evidence'
)

$optionalFolders = @(
    'karavi.assets/brand',
    'karavi.assets/icons',
    'karavi.assets/screenshots',
    'karavi.assets/templates',
    'karavi.mockup',
    'karavi.doc',
    'karavi.BusinessModel.Doc',
    'karavi.Customer.doc',
    'karavi.OnlineContent/SociaMediaContent',
    'karavi.OnlineContent/WordPressContent',
    'karavi.OnlineContent/LinkedinConetnt'
)

# Read bilingual content explicitly as UTF-8; keep this script ASCII for PowerShell 5.1.
# Keep the catalog beside this script when copying the helpers into a project.
$guideCatalogPath = Join-Path $PSScriptRoot 'karavi-folder.guides.json'
$guideCatalog = [IO.File]::ReadAllText($guideCatalogPath, [Text.Encoding]::UTF8) | ConvertFrom-Json

# --- Legacy Folder Migration Mapping -------------------------------------------
# Maps legacy folder names inside karavi/ to their new canonical relative path
$migrationMap = [ordered]@{
    'rules'                      = 'karavi.Rules'
    'rule'                       = 'karavi.Rules'
    'project-rules'              = 'karavi.Rules'
    'agent-rules'                = 'karavi.Rules'
    'coding-rules'               = 'karavi.Rules'
    'karavi.rules'               = 'karavi.Rules'
    'karavi.project.rules'        = 'karavi.Rules'
    'plans'                      = 'karavi.plans.prompt'
    'prompt'                     = 'karavi.plans.prompt'
    'prompts'                    = 'karavi.plans.prompt'
    'karavi.plans'               = 'karavi.plans.prompt'
    'karavi.prompt'              = 'karavi.plans.prompt'
    'karavi.prompts'             = 'karavi.plans.prompt'
    'plans.prompt'               = 'karavi.plans.prompt'
    'prompts.plan'               = 'karavi.plans.prompt'
    'history'                    = 'karavi.history'
    'histories'                  = 'karavi.history'
    'karavi.histories'           = 'karavi.history'
    'change-history'             = 'karavi.history'
    'log-history'                = 'karavi.history'
    'deploy'                     = 'karavi.deploy.config'
    'config'                     = 'karavi.deploy.config'
    'deploy.config'              = 'karavi.deploy.config'
    'karavi.deploy'              = 'karavi.deploy.config'
    'karavi.config'              = 'karavi.deploy.config'
    'deploy-config'              = 'karavi.deploy.config'
    'karavi.build.config'        = 'karavi.deploy.config'
    'build.config'               = 'karavi.deploy.config'
    'build-config'               = 'karavi.deploy.config'
    'commands'                   = 'karavi.scripts.command'
    'scripts.command'            = 'karavi.scripts.command'
    'karavi.commands'            = 'karavi.scripts.command'
    'karavi.scripts'             = 'karavi.scripts.command'
    'tools'                      = 'karavi.scripts.tools'
    'scripts.tools'              = 'karavi.scripts.tools'
    'karavi.tools'               = 'karavi.scripts.tools'
    'karavi.tmp'                 = 'karavi.temp.logs'
    'tmp'                        = 'karavi.temp.logs'
    'karavi.temp'                = 'karavi.temp.logs'
    'temp'                       = 'karavi.temp.logs'
    'logs'                       = 'karavi.temp.logs'
    'temp.logs'                  = 'karavi.temp.logs'
    'karavi.logs'                = 'karavi.temp.logs'
    'status'                     = 'karavi.temp.status'
    'temp.status'                = 'karavi.temp.status'
    'karavi.status'              = 'karavi.temp.status'
    'temp.deploy'                = 'karavi.temp.deploy'
    'karavi.deploy.temp'         = 'karavi.temp.deploy'
    'build'                      = 'karavi.temp.build'
    'temp.build'                 = 'karavi.temp.build'
    'karavi.build'               = 'karavi.temp.build'
    'shots'                      = 'karavi.temp.shots'
    'temp.shots'                 = 'karavi.temp.shots'
    'karavi.shots'               = 'karavi.temp.shots'
    'evidence'                   = 'karavi.temp.evidence'
    'temp.evidence'              = 'karavi.temp.evidence'
    'karavi.evidence'            = 'karavi.temp.evidence'
    'mockup'                     = 'karavi.mockup'
    'mockups'                    = 'karavi.mockup'
    'karavi.mockups'             = 'karavi.mockup'
    'ui-mockups'                 = 'karavi.mockup'
    'doc'                        = 'karavi.doc'
    'docs'                       = 'karavi.doc'
    'karavi.docs'                = 'karavi.doc'
    'documentation'              = 'karavi.doc'
    'karavi.documentation'       = 'karavi.doc'
    'business'                   = 'karavi.BusinessModel.Doc'
    'businessmodel'              = 'karavi.BusinessModel.Doc'
    'karavi.business'            = 'karavi.BusinessModel.Doc'
    'karavi.businessmodel'       = 'karavi.BusinessModel.Doc'
    'BusinessModel.Doc'          = 'karavi.BusinessModel.Doc'
    'customer'                   = 'karavi.Customer.doc'
    'customers'                  = 'karavi.Customer.doc'
    'karavi.customer'            = 'karavi.Customer.doc'
    'Customer.doc'               = 'karavi.Customer.doc'
    'karavi.SociaMediaContent'   = 'karavi.OnlineContent/SociaMediaContent'
    'SociaMediaContent'          = 'karavi.OnlineContent/SociaMediaContent'
    'karavi.SocialMediaContent'  = 'karavi.OnlineContent/SociaMediaContent'
    'SocialMediaContent'         = 'karavi.OnlineContent/SociaMediaContent'
    'social'                     = 'karavi.OnlineContent/SociaMediaContent'
    'socialmedia'                = 'karavi.OnlineContent/SociaMediaContent'
    'karavi.social'              = 'karavi.OnlineContent/SociaMediaContent'
    'karavi.socialmedia'         = 'karavi.OnlineContent/SociaMediaContent'
    'OnlineContent'              = 'karavi.OnlineContent'
    'karavi.OnlineContent'       = 'karavi.OnlineContent'
    'wordpress'                  = 'karavi.OnlineContent/WordPressContent'
    'WordPressContent'           = 'karavi.OnlineContent/WordPressContent'
    'linkedin'                   = 'karavi.OnlineContent/LinkedinConetnt'
    'LinkedinContent'            = 'karavi.OnlineContent/LinkedinConetnt'
    'LinkedinConetnt'            = 'karavi.OnlineContent/LinkedinConetnt'
}

function Invoke-Migration {
    if (-not (Test-Path -LiteralPath $k)) { return 0 }
    $migrated = 0
    
    # 1. Handle scripts folder with subfolders (scripts/command, scripts/tools)
    $legacyScripts = Join-Path $k 'scripts'
    if (Test-Path -LiteralPath $legacyScripts) {
        $cmdSrc = Join-Path $legacyScripts 'command'
        if (Test-Path -LiteralPath $cmdSrc) {
            $cmdDst = Join-Path $k 'karavi.scripts.command'
            $migrated += Move-DirectoryContent -Source $cmdSrc -Destination $cmdDst
        }
        $toolSrc = Join-Path $legacyScripts 'tools'
        if (Test-Path -LiteralPath $toolSrc) {
            $toolDst = Join-Path $k 'karavi.scripts.tools'
            $migrated += Move-DirectoryContent -Source $toolSrc -Destination $toolDst
        }
        # If anything remains in scripts/ move to karavi.scripts.command
        $remaining = Get-ChildItem -LiteralPath $legacyScripts -Force -ErrorAction SilentlyContinue
        if ($remaining) {
            $cmdDst = Join-Path $k 'karavi.scripts.command'
            $migrated += Move-DirectoryContent -Source $legacyScripts -Destination $cmdDst
        } else {
            if (-not $WhatIf) { Remove-Item -LiteralPath $legacyScripts -Force -Recurse -ErrorAction SilentlyContinue }
        }
    }

    # 2. Handle assets folder with subfolders (assets/{brand,icons,screenshots,templates})
    $legacyAssets = Join-Path $k 'assets'
    if (Test-Path -LiteralPath $legacyAssets) {
        $assetSub = @('brand', 'icons', 'screenshots', 'templates')
        foreach ($sub in $assetSub) {
            $subSrc = Join-Path $legacyAssets $sub
            if (Test-Path -LiteralPath $subSrc) {
                $subDst = Join-Path (Join-Path $k 'karavi.assets') $sub
                $migrated += Move-DirectoryContent -Source $subSrc -Destination $subDst
            }
        }
        $remAssets = Get-ChildItem -LiteralPath $legacyAssets -Force -ErrorAction SilentlyContinue
        if ($remAssets) {
            $dstAssets = Join-Path $k 'karavi.assets'
            $migrated += Move-DirectoryContent -Source $legacyAssets -Destination $dstAssets
        } else {
            if (-not $WhatIf) { Remove-Item -LiteralPath $legacyAssets -Force -Recurse -ErrorAction SilentlyContinue }
        }
    }

    # 3. Handle legacy karavi.SociaMediaContent -> karavi.OnlineContent/SociaMediaContent
    $legacySocialPaths = @(
        (Join-Path $k 'karavi.SociaMediaContent'),
        (Join-Path $k 'karavi.SocialMediaContent'),
        (Join-Path $k 'SociaMediaContent'),
        (Join-Path $k 'SocialMediaContent')
    )
    foreach ($lsp in $legacySocialPaths) {
        if (Test-Path -LiteralPath $lsp) {
            $targetSocialDst = Join-Path (Join-Path $k 'karavi.OnlineContent') 'SociaMediaContent'
            $migrated += Move-DirectoryContent -Source $lsp -Destination $targetSocialDst
        }
    }

    # 4. Check all direct children of karavi/ against migration map
    $children = Get-ChildItem -LiteralPath $k -Directory -Force
    foreach ($child in $children) {
        $name = $child.Name
        if ($migrationMap.Contains($name)) {
            $targetRel = $migrationMap[$name]
            $targetPath = Join-Path $k ($targetRel -replace '/', [IO.Path]::DirectorySeparatorChar)
            
            # If the legacy folder name is not already identical to the target folder
            $targetName = Split-Path $targetPath -Leaf
            if ($child.FullName -ieq $targetPath -and $child.FullName -cne $targetPath -and
                -not @(Get-ChildItem -LiteralPath $k -Directory -Force | Where-Object Name -CEQ $targetName).Count) {
                # Case-only alias on case-insensitive filesystems: use an unused intermediate.
                $intermediate = Join-Path $k ('karavi-rules-case-' + [guid]::NewGuid().ToString('N'))
                Assert-WorkspacePath $intermediate
                if ($WhatIf) {
                    Write-Host "[WhatIf] Normalize folder case: $($child.FullName) -> $targetPath"
                } else {
                    Move-Item -LiteralPath $child.FullName -Destination $intermediate
                    Move-Item -LiteralPath $intermediate -Destination $targetPath
                }
                $migrated++
            } elseif ($child.FullName -cne $targetPath -and (Test-Path -LiteralPath $child.FullName)) {
                $migrated += Move-DirectoryContent -Source $child.FullName -Destination $targetPath
            }
        }
    }

    return $migrated
}

function Move-DirectoryContent {
    param(
        [string]$Source,
        [string]$Destination
    )
    if (-not (Test-Path -LiteralPath $Source)) { return 0 }
    Assert-WorkspacePath $Source
    Assert-WorkspacePath $Destination
    if (-not (Test-Path -LiteralPath $Source -PathType Container)) { throw "Expected directory: $Source" }
    if ((Test-Path -LiteralPath $Destination) -and -not (Test-Path -LiteralPath $Destination -PathType Container)) {
        throw "Canonical directory is occupied by a file: $Destination"
    }
    $count = 0

    if (-not (Test-Path -LiteralPath $Destination)) {
        if ($WhatIf) {
            Write-Host "[WhatIf] Rename/Move folder: $Source -> $Destination"
        } else {
            # If destination parent exists or create it
            $destParent = Split-Path -Parent $Destination
            if (-not (Test-Path -LiteralPath $destParent)) {
                New-Item -ItemType Directory -Force -Path $destParent | Out-Null
            }
            Move-Item -LiteralPath $Source -Destination $Destination
            Write-Host "[Migrated] Renamed/Moved folder: $Source -> $Destination"
        }
        return 1
    }

    # Destination already exists: move contents safely
    $items = Get-ChildItem -LiteralPath $Source -Force
    foreach ($item in $items) {
        $destItemPath = Join-Path $Destination $item.Name
        Assert-WorkspacePath $item.FullName
        Assert-WorkspacePath $destItemPath
        if (Test-Path -LiteralPath $destItemPath) {
            if ($item.PSIsContainer -and (Test-Path -LiteralPath $destItemPath -PathType Container)) {
                $count += Move-DirectoryContent -Source $item.FullName -Destination $destItemPath
                continue
            }
            $index = 1
            do {
                $backupName = "$($item.BaseName).legacy-$index$($item.Extension)"
                $destItemPath = Join-Path $Destination $backupName
                $index++
            } while (Test-Path -LiteralPath $destItemPath)
            $collisions.Add("$($item.FullName) -> $destItemPath")
        }
        if ($WhatIf) {
            Write-Host "[WhatIf] Move content: $($item.FullName) -> $destItemPath"
            $count++
        } else {
            Move-Item -LiteralPath $item.FullName -Destination $destItemPath
            Write-Host "[Migrated] Moved: $($item.FullName) -> $destItemPath"
            $count++
        }
    }

    # Remove now-empty source folder
    if (-not $WhatIf) {
        $rem = Get-ChildItem -LiteralPath $Source -Force -ErrorAction SilentlyContinue
        if (-not $rem) {
            Remove-Item -LiteralPath $Source -Force -Recurse -ErrorAction SilentlyContinue
        }
    }

    return $count
}

# --- Step 1: Run Migration ---------------------------------------------------
$migratedCount = 0
if (-not $NoMigrate) {
    $migratedCount = Invoke-Migration
}

# --- Step 2: Scaffold Canonical Folders (Full by default) ---------------------
$foldersToCreate = @($coreFolders)
if (-not $Core) {
    # Full is default: include optional folders
    $foldersToCreate += $optionalFolders
}

$createdCount = 0
foreach ($rel in $foldersToCreate) {
    $target = Join-Path $k ($rel -replace '/', [IO.Path]::DirectorySeparatorChar)
    Assert-WorkspacePath $target
    if ((Test-Path -LiteralPath $target) -and -not (Test-Path -LiteralPath $target -PathType Container)) {
        throw "Canonical directory is occupied by a file: $target"
    }
    $rootCheck = (Join-Path $repo '') -replace '\\$', ''
    if (-not $target.StartsWith($rootCheck, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Refused: $target resolves outside repo root."
    }
    $karaviBoundary = $k.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar
    if (-not $target.StartsWith($karaviBoundary, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Refused: directory outside karavi/: $target"
    }
    if (-not (Test-Path -LiteralPath $target)) {
        if ($WhatIf) {
            Write-Host "[WhatIf] Create dir: $target"
        } else {
            New-Item -ItemType Directory -Force -Path $target | Out-Null
            # Add .gitkeep to sentinel directories
            $gitkeepPath = Join-Path $target '.gitkeep'
            if (-not (Test-Path -LiteralPath $gitkeepPath)) {
                New-Item -ItemType File -Path $gitkeepPath -Force | Out-Null
            }
        }
        $createdCount++
    }
    if ((Test-Path -LiteralPath $target -PathType Container) -and
        -not @(Get-ChildItem -LiteralPath $target -Force).Count) {
        if ($WhatIf) { Write-Host "[WhatIf] Create sentinel: $target/.gitkeep" }
        else { New-Item -ItemType File -Path (Join-Path $target '.gitkeep') | Out-Null }
    }
}

# --- Step 2b: Pull root temp/tmp folders into karavi/ -------------------------
$rootTempNames = @{
    'temp'                = 'karavi.temp.logs'
    'tmp'                 = 'karavi.temp.logs'
    'karavi.tmp'          = 'karavi.temp.logs'
    'karavi.temp'         = 'karavi.temp.logs'
    '.run-logs'           = 'karavi.temp.logs'
    'karavi.temp.logs'    = 'karavi.temp.logs'
    'karavi.temp.status'  = 'karavi.temp.status'
    'karavi.temp.build'   = 'karavi.temp.build'
    'karavi.temp.deploy'  = 'karavi.temp.deploy'
    'karavi.temp.shots'   = 'karavi.temp.shots'
    'karavi.temp.evidence' = 'karavi.temp.evidence'
}
foreach ($name in $rootTempNames.Keys) {
    $src = Join-Path $repo $name
    $tempDest = Join-Path $k $rootTempNames[$name]
    if (-not (Test-Path -LiteralPath $src -PathType Container)) { continue }
    if ($src.TrimEnd('\', '/') -ieq $tempDest.TrimEnd('\', '/')) { continue }
    if ($WhatIf) {
        Write-Host "[WhatIf] Move root temporary folder into karavi: $src -> $tempDest"
        continue
    }
    $migratedCount += Move-DirectoryContent -Source $src -Destination $tempDest
}

# --- Step 2c: Explain scaffolded folders without replacing user documentation --
# Run after migration so legacy README files take precedence over generated guides.
$guideFolders = @('') + $foldersToCreate
if (-not $Core) { $guideFolders += @('karavi.assets', 'karavi.OnlineContent') }
foreach ($rel in $guideFolders) {
    $target = if ($rel) { Join-Path $k $rel } else { $k }
    Assert-WorkspacePath $target
    $readmePath = Join-Path $target 'readme.md'
    Assert-WorkspacePath $readmePath
    if (Test-Path -LiteralPath $readmePath -PathType Container) {
        throw "README path is occupied by a directory: $readmePath"
    }
    $existingReadme = if (Test-Path -LiteralPath $target -PathType Container) {
        Get-ChildItem -LiteralPath $target -Force -File | Where-Object { $_.Name -ieq 'readme.md' }
    }
    if ($existingReadme) { continue }
    if ($WhatIf) {
        Write-Host "[WhatIf] Create folder guide: $readmePath"
        continue
    }
    $title = if ($rel) { "karavi/$rel" } else { 'karavi' }
    $guideKey = if ($rel) { $rel } else { 'karavi' }
    $guide = $guideCatalog.folders.PSObject.Properties[$guideKey].Value
    $englishGuide = $guideCatalog.englishFolders.PSObject.Properties[$guideKey].Value
    $content = "# $title`n`n$($guideCatalog.purposeLabel): $($guide[0])`n`n$($guideCatalog.filesLabel): $($guide[1])`n`n## English`n`nPurpose: $($englishGuide[0])`n`nFiles: $($englishGuide[1])`n"
    [IO.File]::WriteAllText($readmePath, $content, [Text.UTF8Encoding]::new($false))
}

# --- Step 3: Wire .gitignore if needed ---------------------------------------
$gitignorePath = Join-Path $repo '.gitignore'
Assert-WorkspacePath $gitignorePath
$gitignoreBlock = @"

# --- karavi ---
karavi/karavi.temp.*/*
!karavi/karavi.temp.*/readme.md
karavi/karavi.deploy.config/Deploy_FTP.info
karavi/karavi.deploy.config/Deploy_TestUsers.info
karavi/karavi.deploy.config/deploy.secrets.json
"@

if (Test-Path -LiteralPath $gitignorePath) {
    $giContent = [IO.File]::ReadAllText($gitignorePath)
    if ($giContent -notmatch 'karavi/karavi\.temp\.\*/\*') {
        if ($WhatIf) {
            Write-Host "[WhatIf] Append '# --- karavi ---' block to .gitignore"
        } else {
            [IO.File]::WriteAllText($gitignorePath, $giContent + $gitignoreBlock, [Text.UTF8Encoding]::new($false))
            Write-Host "Updated .gitignore with karavi rules."
        }
    }
} elseif ($WhatIf) {
    Write-Host "[WhatIf] Create .gitignore with '# --- karavi ---' block"
} else {
    [IO.File]::WriteAllText($gitignorePath, $gitignoreBlock, [Text.UTF8Encoding]::new($false))
}

Write-Host "karavi-folder filesystem $(if ($WhatIf) { 'preview' } else { 'initialization' }) completed; agent rule-content verification is still required."
Write-Host "Mode: $(if ($Core) { 'Core (12 folders)' } else { 'Full (23 folders/subfolders - Default)' })"
Write-Host "Migrated/Relocated items: $migratedCount"
Write-Host "Created folders: $createdCount"
Write-Host "Collisions: $($collisions.Count)"
foreach ($collision in $collisions) { Write-Host "[Collision] $collision" }
Write-Host "Root: $k"
