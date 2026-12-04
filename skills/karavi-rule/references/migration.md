# Rule maintenance and migration

This document is the maintenance and migration guide for the rules in `karavi-rule`.
The rule source is bundled inside this skill; nothing is fetched from outside the
repository.

## 1. Canonical source

The only official rule source is the bundled file:

```text
references/canonical/assembledPrompt.v4.0.2.txt
```

When that file changes, align `references/coverage-matrix.md` and
`references/global-rules-complete.md` with it, then run the installer. Never
point the skill at an external tree, an absolute path, or another repository.

## 2. Installer

Do not create a separate sync engine. Install only through this skill's own
self-contained script:

```powershell
& .\scripts\karavi-rule.init.ps1 -Language en
```

The script:

1. Reads the bundled `references/canonical/assembledPrompt.v4.0.2.txt` relative to itself.
2. Extracts the requested locale and resolves the shared subagent schema.
3. Backs up current destinations with a `.bak` suffix.
4. Writes each Agent's global file as UTF-8 without BOM.
5. Verifies every destination by SHA256, exact body, and absence of a BOM.

## 3. Do not delete a rule silently

- An identifier removed by an explicit merge is gone, and the surviving identifier owns that invariant.
- Stored rule text in `references/global-rules-complete.md` is English.
- Record ownership, trigger, verify method, and required evidence in `references/coverage-matrix.md`.
- Planning goes to `karavi-council`, the workspace tree to `karavi-folder`, the seven-domain completion to `karavi-7expert`, acceptance to `karavi-judge`, and stage-zero correction to `karavi-prompt`, only when that skill's `SKILL.md` is readable.

## 4. Operational check

```powershell
# 1. Confirm the bundled source is readable and hash it
$src = Join-Path $PSScriptRoot '..\references\canonical\assembledPrompt.v4.0.2.txt'
if (Test-Path $src) {
    $hash = (Get-FileHash -Path $src -Algorithm SHA256).Hash
    Write-Output "Bundled source verified. SHA256: $hash"
} else {
    Write-Error "Bundled source file not found at: $src"
}

# 2. Preview the install, then run it
& .\scripts\karavi-rule.init.ps1 -Language en -WhatIf
& .\scripts\karavi-rule.init.ps1 -Language en

# 3. Confirm generated text files are UTF-8 without BOM
```
