# Rule maintenance and migration

This document is the maintenance, migration, and sync guide for the global rules in `karavi-rule`.

## 1. Canonical source

The only official rule source is:

```text
D:\SourceKaravi\Agents.Project\Agent.Global.Rule\assembledPrompt.v4.0.1.txt
```

When that file changes, align `references/coverage-matrix.md` and `references/global-rules-complete.md` with it, then run the official sync script.

## 2. Official sync script

Do not create a custom sync script. Sync only through:

```powershell
& "D:\SourceKaravi\Agents.Project\Agent.Global.Rule\Global.Rule\Main\sync-global-rules.ps1"
```

The official script:

1. Backs up current destinations with a `.bak` suffix.
2. Computes the SHA256 of the rule text and compares it with the current state.
3. Writes text files as UTF-8 without BOM.
4. Applies one consistent update and does not edit generated files by hand.

## 3. Do not delete a rule silently

- An identifier removed by an explicit merge is gone, and the surviving identifier owns that invariant.
- Stored rule text in `references/global-rules-complete.md` is English.
- Record ownership, trigger, verify method, and required evidence in `references/coverage-matrix.md`.
- Planning goes to `karavi-council`, the workspace tree to `karavi-folder`, the seven-domain completion to `karavi-7expert`, acceptance to `karavi-judge`, and stage-zero correction to `karavi-prompt`, only when that skill's `SKILL.md` is readable.

## 4. Operational check

```powershell
# 1. Confirm the canonical source is readable and hash it
$src = "D:\SourceKaravi\Agents.Project\Agent.Global.Rule\assembledPrompt.v4.0.1.txt"
if (Test-Path $src) {
    $hash = (Get-FileHash -Path $src -Algorithm SHA256).Hash
    Write-Output "Canonical source verified. SHA256: $hash"
} else {
    Write-Error "Canonical source file not found at: $src"
}

# 2. Run the official sync in the development environment
& "D:\SourceKaravi\Agents.Project\Agent.Global.Rule\Global.Rule\Main\sync-global-rules.ps1"

# 3. Confirm generated text files are UTF-8 without BOM
```
