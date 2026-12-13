#Requires -Version 5.1
<#
.SYNOPSIS
  Generic single-source product version bump (A.B.C.D) - Karavi `update ver`.

.DESCRIPTION
  Architecture-neutral scaffold for the karavi-rule `global-version-abcd`
  procedure (references/version-update.md). One canonical manifest owns the
  product version; every other appearance of the version is a derived consumer.

  Configure the CONFIG block:
    - $VersionManifest : the ONE file that canonically owns A.B.C.D.
                         Kind: json | props (MSBuild) | yaml | plain
    - $VersionTimezone : timezone for the C day code (UTC when absent)
    - $NewDayResetD    : D on a new day (global-version-abcd default is 0)
    - $VersionTargets  : the consumers, each with an adapter:
                         json     - top-level key
                         props    - MSBuild Version/AssemblyVersion/FileVersion/
                                    InformationalVersion elements
                         yaml     - key line
                         xml      - a single element's text by key
                         regex    - a custom pattern/replacement
                         generate - write a whole file from a template
                                    (use for gitignored, build-time artifacts)

  Format placeholders: <V> = A.B.C.D, <C> = day code, <D> = build, <CD> = <C><D>.

  Safety: a lock file blocks concurrent runs, a preflight verifies every target
  before any write, failures roll back (including files this run created), and
  the manifest is read back. ASCII-only and PS 5.1 compatible. It replaces only
  version values and never touches dependencies.

  This is a TEMPLATE, not a finished tool: review every adapter and format for
  the project, run -WhatIf first, and extend it where the project needs more
  (per-ecosystem validation, tags, artifacts, changelog).

.PARAMETER RepoRoot
  Repository root. Defaults to the script's own directory.

.PARAMETER WhatIf
  Show the planned version without writing files.

.EXAMPLE
  .\update-ver.ps1 -WhatIf
  .\update-ver.ps1
#>
[CmdletBinding()]
param(
    [string]$RepoRoot = '',
    [switch]$WhatIf
)
$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($RepoRoot)) {
    $RepoRoot = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
}
$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)

# ============================== CONFIG =====================================
# Canonical manifest - the ONE file that owns the product version.
$VersionManifest = @{ Kind = 'json'; Path = 'version.json'; Key = 'version' }
# Kind: json | props (MSBuild) | yaml | plain.  For json/yaml, Key is the field.

# Timezone for the C day code; 'UTC' when the manifest does not define one.
$VersionTimezone = 'UTC'
# D on a new day. global-version-abcd default is 0; use 1 only if the manifest says so.
$NewDayResetD = 0

# Consumers - every other place the version must appear. Format is the value
# template (or, for regex, the replacement template; for generate, the whole
# file content). Placeholders: <V> <C> <D> <CD>.
$VersionTargets = @(
    @{ Kind = 'props';    Path = 'Directory.Build.props';                Format = '<V>' }
    @{ Kind = 'json';     Path = 'package.json';            Key = 'version'; Format = '<V>' }
    @{ Kind = 'yaml';     Path = 'pubspec.yaml';            Key = 'version'; Format = '1.0.<CD>' }
    @{ Kind = 'xml';      Path = 'App.csproj';              Key = 'Version'; Format = '<V>' }
    @{ Kind = 'regex';    Path = 'src/environment.ts';      Pattern = 'appVersion\s*:\s*"[^"]*"'; Format = 'appVersion: "<V>"' }
    @{ Kind = 'generate'; Path = 'src/version.g.dart';      Format = "// GENERATED - DO NOT EDIT.`nconst String kAppVersion = '<V>';`n" }
)
# ===========================================================================

function Expand-Format {
    param([string]$Format, [string]$V, [string]$C, [string]$D)
    return $Format.Replace('<CD>', "$C$D").Replace('<V>', $V).Replace('<C>', $C).Replace('<D>', $D)
}

function Get-ManifestVersion {
    param([hashtable]$Manifest)
    if (-not (Test-Path -LiteralPath $Manifest.Path)) { throw "Manifest not found: $($Manifest.Path)" }
    switch ($Manifest.Kind) {
        'json' {
            $o = Get-Content -LiteralPath $Manifest.Path -Raw -Encoding UTF8 | ConvertFrom-Json
            $v = $o.($Manifest.Key)
            if ([string]::IsNullOrWhiteSpace([string]$v)) { throw "Key '$($Manifest.Key)' missing in $($Manifest.Path)" }
            return [string]$v
        }
        'props' {
            [xml]$x = Get-Content -LiteralPath $Manifest.Path -Encoding UTF8
            $v = $x.Project.PropertyGroup.Version
            if ([string]::IsNullOrWhiteSpace([string]$v)) { $v = $x.Project.PropertyGroup.VersionPrefix }
            if ([string]::IsNullOrWhiteSpace([string]$v)) { throw "Version missing in $($Manifest.Path)" }
            return [string]$v
        }
        'yaml' {
            $text = Get-Content -LiteralPath $Manifest.Path -Raw -Encoding UTF8
            $m = [regex]::Match($text, "(?m)^$([regex]::Escape($Manifest.Key)):\s*(\S+)")
            if (-not $m.Success) { throw "Key '$($Manifest.Key)' missing in $($Manifest.Path)" }
            return $m.Groups[1].Value
        }
        'plain' {
            $line = (Get-Content -LiteralPath $Manifest.Path -Encoding UTF8 | Where-Object { $_.Trim() -ne '' })[0]
            return $line.Trim()
        }
        default { throw "Unknown manifest kind: $($Manifest.Kind)" }
    }
}

function Get-VersionNow {
    param([string]$TimeZoneId)
    try {
        if ([string]::IsNullOrWhiteSpace($TimeZoneId) -or $TimeZoneId -ieq 'UTC') {
            $now = [DateTime]::UtcNow
        }
        else {
            $now = [System.TimeZoneInfo]::ConvertTimeBySystemTimeZoneId([DateTime]::UtcNow, $TimeZoneId)
        }
    }
    catch { throw "Unknown timezone id '$TimeZoneId': $($_.Exception.Message)" }
    return [pscustomobject]@{ Year = [int]($now.ToString('yy')); DateCode = [int]($now.ToString('Mdd')) }
}

function New-NextVersion {
    param([string]$Current)
    $parts = $Current.Split('.')
    while ($parts.Count -lt 4) { $parts += '1' }
    $a = [int]$parts[0]; $b = [int]$parts[1]; $c = [int]$parts[2]; $d = [int]$parts[3]
    $now = Get-VersionNow -TimeZoneId $VersionTimezone
    if ($b -eq $now.Year -and $c -eq $now.DateCode) { $nd = $d + 1 }
    else { $b = $now.Year; $c = $now.DateCode; $nd = $NewDayResetD }
    return [pscustomobject]@{ Current = $Current; Version = "$a.$b.$c.$nd"; C = $c; D = $nd }
}

function Set-PropsVersion {
    param([string]$Path, [string]$Value)
    $t = Get-Content -LiteralPath $Path -Raw -Encoding UTF8
    foreach ($tag in 'Version', 'AssemblyVersion', 'FileVersion', 'InformationalVersion') {
        $t = [regex]::Replace($t, "<$tag>[^<]+</$tag>", "<$tag>$Value</$tag>")
    }
    [System.IO.File]::WriteAllText($Path, $t, $Utf8NoBom)
}

function Set-JsonVersion {
    param([string]$Path, [string]$Key, [string]$Value)
    $t = Get-Content -LiteralPath $Path -Raw -Encoding UTF8
    $re = [regex]('("' + [regex]::Escape($Key) + '"\s*:\s*")[^"]*(")')
    if (-not $re.IsMatch($t)) { throw "Key '$Key' not found in $Path" }
    [System.IO.File]::WriteAllText($Path, $re.Replace($t, "`${1}$Value`${2}", 1), $Utf8NoBom)
}

function Set-YamlVersion {
    param([string]$Path, [string]$Key, [string]$Value)
    $lines = Get-Content -LiteralPath $Path -Encoding UTF8
    $hit = $false
    $out = foreach ($line in $lines) {
        if ((-not $hit) -and ($line -match "^$([regex]::Escape($Key)):\s*")) { $hit = $true; "$Key`: $Value" } else { $line }
    }
    if (-not $hit) { throw "Key '$Key' not found in $Path" }
    [System.IO.File]::WriteAllText($Path, (($out -join "`n") + "`n"), $Utf8NoBom)
}

function Set-XmlVersion {
    param([string]$Path, [string]$Key, [string]$Value)
    $t = Get-Content -LiteralPath $Path -Raw -Encoding UTF8
    $k = [regex]::Escape($Key)
    $re = [regex]("<$k>[^<]*</$k>")
    if (-not $re.IsMatch($t)) { throw "Element '$Key' not found in $Path" }
    [System.IO.File]::WriteAllText($Path, $re.Replace($t, "<$Key>$Value</$Key>", 1), $Utf8NoBom)
}

function Set-RegexVersion {
    param([string]$Path, [string]$Pattern, [string]$Replacement)
    $t = Get-Content -LiteralPath $Path -Raw -Encoding UTF8
    if (-not [regex]::IsMatch($t, $Pattern)) { throw "Pattern not found in $Path" }
    [System.IO.File]::WriteAllText($Path, [regex]::Replace($t, $Pattern, $Replacement), $Utf8NoBom)
}

function Set-GenerateContent {
    param([string]$Path, [string]$Content)
    $dir = Split-Path -Parent $Path
    if ($dir -and (-not (Test-Path -LiteralPath $dir))) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    [System.IO.File]::WriteAllText($Path, $Content, $Utf8NoBom)
}

# Write the canonical manifest with its own adapter (it is not a target).
function Set-ManifestVersion {
    param([hashtable]$Manifest, [string]$Value)
    switch ($Manifest.Kind) {
        'json'  { Set-JsonVersion -Path $Manifest.Path -Key $Manifest.Key -Value $Value }
        'props' { Set-PropsVersion -Path $Manifest.Path -Value $Value }
        'yaml'  { Set-YamlVersion -Path $Manifest.Path -Key $Manifest.Key -Value $Value }
        'plain' {
            $lines = Get-Content -LiteralPath $Manifest.Path -Encoding UTF8
            $hit = $false
            $out = foreach ($line in $lines) { if ((-not $hit) -and ($line.Trim() -ne '')) { $hit = $true; $Value } else { $line } }
            [System.IO.File]::WriteAllText($Manifest.Path, (($out -join "`n") + "`n"), $Utf8NoBom)
        }
        default { throw "Unknown manifest kind: $($Manifest.Kind)" }
    }
}

# --- paths -----------------------------------------------------------------
$VersionManifest.Path = Join-Path $RepoRoot $VersionManifest.Path
foreach ($t in $VersionTargets) { $t.Path = Join-Path $RepoRoot $t.Path }

# Read-only preview path (no lock, no writes).
if ($WhatIf) {
    $preview = New-NextVersion -Current (Get-ManifestVersion -Manifest $VersionManifest)
    Write-Host "update ver (whatif): $($preview.Current) -> $($preview.Version) (tz=$VersionTimezone, manifest=$($VersionManifest.Path))" -ForegroundColor Cyan
    return
}

# --- lock first, then read + compute under the lock ------------------------
$lockPath = "$($VersionManifest.Path).version.lock"
$lockStream = $null
try {
    $lockStream = [System.IO.File]::Open($lockPath, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::Write, [System.IO.FileShare]::None)
}
catch [System.IO.IOException] {
    throw "update ver aborted; lock present ($lockPath). Another run is in progress or a stale lock exists."
}

$backups = @{}
$createdFiles = [System.Collections.Generic.List[string]]::new()
function Backup-File {
    param([string]$Path)
    if ((Test-Path -LiteralPath $Path) -and (-not $backups.ContainsKey($Path))) { $backups[$Path] = [System.IO.File]::ReadAllBytes($Path) }
}

# --- transaction: read, compute, write, reconcile (all under the lock) -----
try {
    $next = New-NextVersion -Current (Get-ManifestVersion -Manifest $VersionManifest)
    $current = $next.Current
    $newVersion = $next.Version
    $c = $next.C
    $newD = $next.D
    Write-Host "update ver: $current -> $newVersion (tz=$VersionTimezone, manifest=$($VersionManifest.Path))" -ForegroundColor Cyan

    # Preflight: every non-generated target must exist.
    $missing = @($VersionTargets | Where-Object { $_.Kind -ne 'generate' -and -not (Test-Path -LiteralPath $_.Path) } | ForEach-Object { $_.Path })
    if ($missing.Count -gt 0) { throw "update ver aborted; missing target(s):`n$($missing -join "`n")" }

    Backup-File $VersionManifest.Path
    foreach ($t in $VersionTargets) { if (Test-Path -LiteralPath $t.Path) { Backup-File $t.Path } else { $createdFiles.Add($t.Path) } }

    Set-ManifestVersion -Manifest $VersionManifest -Value $newVersion

    foreach ($t in $VersionTargets) {
        $value = Expand-Format -Format $t.Format -V $newVersion -C $c -D $newD
        switch ($t.Kind) {
            'props'    { Set-PropsVersion -Path $t.Path -Value $value }
            'json'     { Set-JsonVersion -Path $t.Path -Key $t.Key -Value $value }
            'yaml'     { Set-YamlVersion -Path $t.Path -Key $t.Key -Value $value }
            'xml'      { Set-XmlVersion -Path $t.Path -Key $t.Key -Value $value }
            'regex'    { Set-RegexVersion -Path $t.Path -Pattern $t.Pattern -Replacement $value }
            'generate' { Set-GenerateContent -Path $t.Path -Content $value }
            default    { throw "Unknown target kind: $($t.Kind)" }
        }
    }

    # Reconcile inside the transaction, so a mismatch also rolls back.
    $readBack = Get-ManifestVersion -Manifest $VersionManifest
    if ($readBack -ne $newVersion) { throw "read-back mismatch: $readBack != $newVersion" }
    foreach ($t in $VersionTargets) {
        $expected = Expand-Format -Format $t.Format -V $newVersion -C $c -D $newD
        $content = Get-Content -LiteralPath $t.Path -Raw -Encoding UTF8
        if (-not $content.Contains($expected)) { throw "reconcile failed: '$expected' not found in $($t.Path)" }
    }
}
catch {
    $rollbackErrors = @()
    foreach ($entry in $backups.GetEnumerator()) {
        try { [System.IO.File]::WriteAllBytes($entry.Key, $entry.Value) }
        catch { $rollbackErrors += "$($entry.Key): $($_.Exception.Message)" }
    }
    foreach ($cf in $createdFiles) {
        try { if (Test-Path -LiteralPath $cf) { Remove-Item -LiteralPath $cf -Force } }
        catch { $rollbackErrors += "$($cf): $($_.Exception.Message)" }
    }
    if ($rollbackErrors.Count -gt 0) {
        throw "update ver failed and rollback had errors: $($_.Exception.Message) | $($rollbackErrors -join '; ')"
    }
    throw "update ver failed and rolled back: $($_.Exception.Message)"
}
finally {
    if ($lockStream) { $lockStream.Dispose() }
    if (Test-Path -LiteralPath $lockPath) { Remove-Item -LiteralPath $lockPath -Force }
}

Write-Host "update ver complete: $newVersion" -ForegroundColor Green
