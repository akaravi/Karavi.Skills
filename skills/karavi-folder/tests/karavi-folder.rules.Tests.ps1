#Requires -Version 5.1
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$scripts = Join-Path (Split-Path $PSScriptRoot -Parent) 'scripts'
$sandbox = Join-Path ([IO.Path]::GetTempPath()) ('karavi-folder-tests-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $sandbox | Out-Null
$failures = @()
function Assert($Condition, $Message) { if (-not $Condition) { throw $Message } }
function Put($Path, $Text) {
    [IO.Directory]::CreateDirectory((Split-Path $Path -Parent)) | Out-Null
    [IO.File]::WriteAllText($Path, $Text, [Text.UTF8Encoding]::new($false))
}
function Snapshot($Root) {
    @(Get-ChildItem -LiteralPath $Root -Recurse -Force | Sort-Object FullName | ForEach-Object {
        $relative = $_.FullName.Substring($Root.Length)
        if ($_.PSIsContainer) { "D:$relative" } else { "F:${relative}:$((Get-FileHash -LiteralPath $_.FullName).Hash)" }
    }) -join "`n"
}
function Case($Name, [scriptblock]$Body) {
    try { & $Body; Write-Output "PASS $Name" } catch { $script:failures += "$Name : $($_.Exception.Message)"; Write-Output "FAIL $Name : $($_.Exception.Message)" }
}
try {
    foreach ($entry in @('init', 'create')) {
        foreach ($core in @($false, $true)) {
            Case "$entry Core=$core creates rules and reruns unchanged" {
                $root = Join-Path $sandbox "$entry-$core"
                [IO.Directory]::CreateDirectory($root) | Out-Null
                $output = (& (Join-Path $scripts "karavi-folder.$entry.ps1") -RepoRoot $root -Core:$core 6>&1 | Out-String)
                Assert (Test-Path -LiteralPath "$root/karavi/karavi.Rules" -PathType Container) 'Missing canonical rules'
                $sentinels = @(Get-ChildItem -LiteralPath "$root/karavi" -Recurse -Force -Filter .gitkeep)
                Assert ($sentinels.Count -eq $(if ($core) { 12 } else { 23 })) 'Wrong canonical path count'
                $folders = @((Get-Item -LiteralPath "$root/karavi")) + @(Get-ChildItem -LiteralPath "$root/karavi" -Directory -Recurse)
                foreach ($folder in $folders) {
                    $guidePath = Join-Path $folder.FullName 'readme.md'
                    Assert (Test-Path -LiteralPath $guidePath -PathType Leaf) "Missing folder guide: $($folder.FullName)"
                    $text = [IO.File]::ReadAllText($guidePath, [Text.Encoding]::UTF8)
                    Assert ($text -match '(?m)^\u06A9\u0627\u0631\u0628\u0631\u062F: [\u0600-\u06FF]') "Missing Persian purpose: $guidePath"
                    Assert ($text -match '(?m)^\u0641\u0627\u06CC\u0644\u200C\u0647\u0627\u06CC \u0645\u0646\u0627\u0633\u0628: [\u0600-\u06FF]') "Missing Persian file description: $guidePath"
                    Assert ($text -match '(?m)^Purpose: [A-Za-z]') "Missing English purpose: $guidePath"
                    Assert ($text -match '(?m)^Files: [A-Za-z]') "Missing English file description: $guidePath"
                    Assert ($text -notmatch '\uFFFD') "Corrupted guide: $guidePath"
                }
                $rulesGuide = [IO.File]::ReadAllText("$root/karavi/karavi.Rules/readme.md")
                Assert ($rulesGuide -match '\u062A\u0646\u0647\u0627 \u0645\u0631\u062C\u0639') 'Rules guide omits sole rule ownership'
                Assert ($rulesGuide -match 'Markdown') 'Rules guide omits expected file type'
                Assert ($rulesGuide -match 'sole canonical, versioned source') 'English rules guide omits rule ownership'
                $deployGuide = [IO.File]::ReadAllText("$root/karavi/karavi.deploy.config/readme.md")
                Assert ($deployGuide -match '\u0627\u0637\u0644\u0627\u0639\u0627\u062A \u0645\u062D\u0631\u0645\u0627\u0646\u0647 \u0631\u0627 \u062F\u0631 Git \u062B\u0628\u062A \u0646\u06A9\u0646\u06CC\u062F') 'Deploy guide omits secret safety'
                Assert ($deployGuide -match 'never commit secrets') 'English deploy guide omits secret safety'
                if ($core) {
                    Assert (-not (Test-Path -LiteralPath "$root/karavi/karavi.assets")) 'Core created optional asset folders'
                    Assert (-not (Test-Path -LiteralPath "$root/karavi/karavi.OnlineContent")) 'Core created optional online folders'
                } else {
                    $iconGuide = [IO.File]::ReadAllText("$root/karavi/karavi.assets/icons/readme.md")
                    Assert ($iconGuide -match 'SVG/PNG') 'Icon guide omits expected asset types'
                }
                $before = Snapshot $root
                & (Join-Path $scripts "karavi-folder.$entry.ps1") -RepoRoot $root -Core:$core 6>&1 | Out-Null
                Assert ((Snapshot $root) -ceq $before) 'Rerun changed tree or bytes'
            }
        }
    }
    Case 'all seven aliases preserve files, report collisions, and rerun unchanged' {
        $root = Join-Path $sandbox 'aliases'
        $aliases = @('rules','rule','project-rules','agent-rules','coding-rules','karavi.rules','karavi.project.rules')
        foreach ($alias in $aliases) { Put "$root/karavi/$alias/coding.md" $alias }
        Put "$root/karavi/karavi.rules/nested/agent.md" 'nested'
        $output = (& "$scripts/karavi-folder.init.ps1" -RepoRoot $root 6>&1 | Out-String)
        $canonical = Get-ChildItem -LiteralPath "$root/karavi" -Directory | Where-Object Name -CEQ 'karavi.Rules'
        Assert ($null -ne $canonical) 'Canonical spelling not normalized'
        $contents = @(Get-ChildItem -LiteralPath $canonical.FullName -File -Recurse | ForEach-Object { [IO.File]::ReadAllText($_.FullName) })
        foreach ($alias in $aliases) { Assert ($contents -ccontains $alias) "Lost data from $alias" }
        Assert ($output -match 'Collisions: [1-9]') 'Missing final collision report'
        $before = Snapshot $root
        & "$scripts/karavi-folder.create.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert ((Snapshot $root) -ceq $before) 'Alias rerun duplicated rules'
    }
    Case 'file-directory collisions preserve both types' {
        $root = Join-Path $sandbox 'types'
        Put "$root/karavi/karavi.Rules/group" 'existing file'
        Put "$root/karavi/rules/group/child.md" 'incoming directory'
        Put "$root/karavi/karavi.Rules/other/child.md" 'existing directory'
        Put "$root/karavi/rules/other" 'incoming file'
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root 6>&1 | Out-Null
        $contents = @(Get-ChildItem -LiteralPath "$root/karavi/karavi.Rules" -Recurse -File | ForEach-Object { [IO.File]::ReadAllText($_.FullName) })
        foreach ($value in @('existing file','incoming directory','existing directory','incoming file')) { Assert ($contents -contains $value) "Lost $value" }
    }
    Case 'WhatIf preserves all bytes and reports planned collision' {
        $root = Join-Path $sandbox 'preview'
        Put "$root/karavi/karavi.Rules/coding.md" 'canonical'
        Put "$root/karavi/rules/coding.md" 'legacy'
        $before = Snapshot $root
        $output = (& "$scripts/karavi-folder.init.ps1" -RepoRoot $root -WhatIf 6>&1 | Out-String -Width 4096)
        Assert ((Snapshot $root) -ceq $before) 'WhatIf mutated files'
        Assert ($output -match '\.legacy-') 'WhatIf omitted collision destination'
        Assert ($output -match 'Create folder guide: .*readme\.md') 'WhatIf omitted planned guides'
    }
    Case 'existing suffix is never overwritten' {
        $root = Join-Path $sandbox 'suffix'
        Put "$root/karavi/karavi.Rules/coding.md" 'canonical'
        Put "$root/karavi/karavi.Rules/coding.legacy-1.md" 'previous collision'
        Put "$root/karavi/rules/coding.md" 'new collision'
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert ([IO.File]::ReadAllText("$root/karavi/karavi.Rules/coding.legacy-1.md") -eq 'previous collision') 'Suffix overwritten'
        Assert ([IO.File]::ReadAllText("$root/karavi/karavi.Rules/coding.legacy-2.md") -eq 'new collision') 'Incoming collision missing'
    }
    Case 'existing empty rules directory remains versionable' {
        $root = Join-Path $sandbox 'empty'
        [IO.Directory]::CreateDirectory("$root/karavi/karavi.Rules") | Out-Null
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root -NoMigrate 6>&1 | Out-Null
        Assert (Test-Path -LiteralPath "$root/karavi/karavi.Rules/.gitkeep") 'Missing existing-directory sentinel'
    }
    Case 'canonical file refuses migration without losing bytes' {
        $root = Join-Path $sandbox 'occupied'
        Put "$root/karavi/karavi.Rules" 'occupied'
        Put "$root/karavi/rules/coding.md" 'legacy'
        $before = Snapshot $root
        $refused = $false
        try { & "$scripts/karavi-folder.init.ps1" -RepoRoot $root 6>&1 | Out-Null } catch { $refused = $true }
        Assert $refused 'Canonical file was not refused'
        Assert ((Snapshot $root) -ceq $before) 'Refusal changed source'
    }
    Case 'deep cleanup preserves canonical rule files in cache-named directories' {
        $root = Join-Path $sandbox 'cleanup'
        Put "$root/karavi/karavi.Rules/bin/coding.md" 'preserved rule'
        $before = Snapshot $root
        & "$scripts/karavi-folder.clean.ps1" -RepoRoot $root -Deep 6>&1 | Out-Null
        Assert ((Snapshot $root) -ceq $before) 'Cleanup removed canonical rules'
    }
    Case 'mixed-case canonical folders do not migrate into themselves' {
        $root = Join-Path $sandbox 'mixed-case'
        Put "$root/karavi/KARAVI.RULES/coding.md" 'unchanged'
        Put "$root/karavi/karavi.ONLINECONTENT/content.md" 'unchanged'
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert (Test-Path -LiteralPath "$root/karavi/karavi.Rules/coding.md") 'Case-only migration renamed a rule file'
        $before = Snapshot $root
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert ((Snapshot $root) -ceq $before) 'Case-only rerun changed files'
    }
    Case 'gitignore excludes all karavi temp folder contents' {
        $root = Join-Path $sandbox 'ignore-temp-folders'
        Put "$root/.gitignore" "existing/`n"
        & git -C $root init -q
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root 6>&1 | Out-Null
        $ignore = [IO.File]::ReadAllText("$root/.gitignore")
        Assert ($ignore.Contains('karavi/karavi.temp.*/*')) 'Gitignore does not exclude temporary-folder contents'
        Assert ($ignore.Contains('!karavi/karavi.temp.*/readme.md')) 'Gitignore does not preserve folder guides'
        foreach ($folder in @('karavi.temp.logs', 'karavi.temp.status', 'karavi.temp.build', 'karavi.temp.deploy', 'karavi.temp.shots', 'karavi.temp.evidence', 'karavi.temp.custom')) {
            $path = "$root/karavi/$folder/probe.txt"
            Put $path 'temporary'
            & git -C $root check-ignore -q -- $path
            Assert ($LASTEXITCODE -eq 0) "Git does not ignore contents under $folder"
            $readme = "$root/karavi/$folder/readme.md"
            if (-not (Test-Path -LiteralPath $readme)) { Put $readme 'folder guide' }
            & git -C $root check-ignore -q -- $readme
            Assert ($LASTEXITCODE -eq 1) "Git ignores the folder guide in $folder"
        }
    }
    Case 'existing UTF8 gitignore content survives append' {
        $root = Join-Path $sandbox 'ignore-encoding'
        $original = '# ' + [char]0x0642 + [char]0x0648 + [char]0x0627 + [char]0x0646 + [char]0x06CC + [char]0x0646 + "`nexisting/`n"
        Put "$root/.gitignore" $original
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert ([IO.File]::ReadAllText("$root/.gitignore").StartsWith($original)) 'Existing UTF8 text changed'
    }
    Case 'existing and migrated README casing and bytes survive; missing guides are repaired' {
        $root = Join-Path $sandbox 'readme-preserve'
        Put "$root/karavi/karavi.doc/README.md" 'Custom developer documentation'
        Put "$root/karavi/history/ReadMe.md" 'Custom project history guide'
        & "$scripts/karavi-folder.create.ps1" -RepoRoot $root 6>&1 | Out-Null
        foreach ($pair in @(
            @('karavi.doc', 'README.md', 'Custom developer documentation'),
            @('karavi.history', 'ReadMe.md', 'Custom project history guide')
        )) {
            $guides = @(Get-ChildItem -LiteralPath "$root/karavi/$($pair[0])" -File | Where-Object { $_.Name -ieq 'readme.md' })
            Assert ($guides.Count -eq 1) 'Duplicate README created'
            Assert ($guides[0].Name -ceq $pair[1]) 'Existing README casing changed'
            Assert ([IO.File]::ReadAllText($guides[0].FullName) -ceq $pair[2]) 'Existing README content changed'
        }
        $guidePath = "$root/karavi/karavi.assets/icons/readme.md"
        $original = [IO.File]::ReadAllText($guidePath)
        Remove-Item -LiteralPath $guidePath
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root -NoMigrate 6>&1 | Out-Null
        Assert ([IO.File]::ReadAllText($guidePath) -ceq $original) 'Missing guide was not repaired'
    }
    Case 'fresh WhatIf leaves no folders or guides for either entry point and mode' {
        foreach ($entry in @('init', 'create')) {
            foreach ($core in @($false, $true)) {
                $root = Join-Path $sandbox "readme-preview-$entry-$core"
                [IO.Directory]::CreateDirectory($root) | Out-Null
                $before = Snapshot $root
                $output = (& "$scripts/karavi-folder.$entry.ps1" -RepoRoot $root -Core:$core -WhatIf 6>&1 | Out-String -Width 4096)
                Assert ((Snapshot $root) -ceq $before) 'Fresh preview wrote files or folders'
                Assert ($output -match 'Create folder guide: .*readme\.md') 'Fresh preview omitted guides'
            }
        }
    }
    Case 'Core upgrades to Full without replacing guides' {
        $root = Join-Path $sandbox 'readme-upgrade'
        [IO.Directory]::CreateDirectory($root) | Out-Null
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root -Core 6>&1 | Out-Null
        Put "$root/karavi/readme.md" 'Workspace guide customized by user'
        & "$scripts/karavi-folder.create.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert ([IO.File]::ReadAllText("$root/karavi/readme.md") -ceq 'Workspace guide customized by user') 'Upgrade replaced workspace guide'
        Assert (Test-Path -LiteralPath "$root/karavi/karavi.OnlineContent/readme.md") 'Upgrade omitted parent guide'
        Assert (Test-Path -LiteralPath "$root/karavi/karavi.OnlineContent/WordPressContent/readme.md") 'Upgrade omitted content guide'
    }
    Case 'default and deep cleanup preserve folder guides while removing generated output' {
        $root = Join-Path $sandbox 'readme-cleanup'
        [IO.Directory]::CreateDirectory($root) | Out-Null
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root 6>&1 | Out-Null
        $before = Snapshot $root
        Put "$root/karavi/karavi.temp.logs/run.out.txt" 'temporary log'
        Put "$root/karavi/karavi.temp.status/run.json" '{}'
        Put "$root/karavi/karavi.temp.shots/capture.png" 'temporary shot'
        Put "$root/karavi/karavi.temp.evidence/proof.txt" 'temporary evidence'
        & "$scripts/karavi-folder.clean.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert ((Snapshot $root) -ceq $before) 'Default cleanup lost a guide or retained temporary output'
        Put "$root/karavi/karavi.temp.build/output.bin" 'temporary build'
        Put "$root/karavi/karavi.temp.deploy/release.zip" 'temporary deploy'
        & "$scripts/karavi-folder.clean.ps1" -RepoRoot $root -Deep 6>&1 | Out-Null
        Assert ((Snapshot $root) -ceq $before) 'Deep cleanup lost a guide or retained temporary output'
    }
    Case 'shots provisions the temp folders with guides and empties temporary content' {
        $root = Join-Path $sandbox 'shots-provision'
        [IO.Directory]::CreateDirectory($root) | Out-Null
        $output = (& "$scripts/karavi-folder.shots.ps1" -RepoRoot $root 6>&1 | Out-String)
        foreach ($folder in @('karavi.temp.shots', 'karavi.temp.evidence')) {
            $guidePath = "$root/karavi/$folder/readme.md"
            Assert (Test-Path -LiteralPath $guidePath -PathType Leaf) "shots did not create $folder guide"
            Assert (Test-Path -LiteralPath "$root/karavi/$folder/.gitkeep" -PathType Leaf) "shots did not create $folder sentinel"
            $text = [IO.File]::ReadAllText($guidePath, [Text.Encoding]::UTF8)
            Assert ($text -match '(?m)^\u06A9\u0627\u0631\u0628\u0631\u062F: [\u0600-\u06FF]') "shots guide missing Persian purpose: $guidePath"
            Assert ($text -match '(?m)^Purpose: [A-Za-z]') "shots guide missing English purpose: $guidePath"
        }
        Put "$root/karavi/karavi.temp.shots/capture.png" 'temporary shot'
        Put "$root/karavi/karavi.temp.evidence/proof.txt" 'temporary evidence'
        & "$scripts/karavi-folder.shots.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert (-not (Test-Path -LiteralPath "$root/karavi/karavi.temp.shots/capture.png")) 'shots kept a temporary screenshot'
        Assert (-not (Test-Path -LiteralPath "$root/karavi/karavi.temp.evidence/proof.txt")) 'shots kept temporary evidence'
        Assert (Test-Path -LiteralPath "$root/karavi/karavi.temp.evidence/readme.md") 'shots removed the evidence guide'
        $before = Snapshot $root
        & "$scripts/karavi-folder.shots.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert ((Snapshot $root) -ceq $before) 'shots rerun changed the tree'
    }
    Case 'clean and shots preserve nested guides and sentinels' {
        $root = Join-Path $sandbox 'nested-preserve'
        [IO.Directory]::CreateDirectory($root) | Out-Null
        & "$scripts/karavi-folder.init.ps1" -RepoRoot $root 6>&1 | Out-Null
        Put "$root/karavi/karavi.temp.shots/nested/deep/README.md" 'preserved nested guide'
        Put "$root/karavi/karavi.temp.shots/nested/capture.png" 'temporary shot'
        & "$scripts/karavi-folder.clean.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert (Test-Path -LiteralPath "$root/karavi/karavi.temp.shots/nested/deep/README.md") 'clean removed a nested guide'
        Assert (-not (Test-Path -LiteralPath "$root/karavi/karavi.temp.shots/nested/capture.png")) 'clean kept a nested temporary shot'
        Put "$root/karavi/karavi.temp.evidence/nested/deep/.gitkeep" ''
        Put "$root/karavi/karavi.temp.evidence/nested/proof.txt" 'temporary evidence'
        & "$scripts/karavi-folder.shots.ps1" -RepoRoot $root 6>&1 | Out-Null
        Assert (Test-Path -LiteralPath "$root/karavi/karavi.temp.evidence/nested/deep/.gitkeep") 'shots removed a nested sentinel'
        Assert (-not (Test-Path -LiteralPath "$root/karavi/karavi.temp.evidence/nested/proof.txt")) 'shots kept nested temporary evidence'
        Assert (Test-Path -LiteralPath "$root/karavi/karavi.temp.evidence/nested/deep") 'shots dropped a folder holding a sentinel'
    }
} finally {
    $resolved = [IO.Path]::GetFullPath($sandbox)
    $tempRoot = [IO.Path]::GetFullPath([IO.Path]::GetTempPath()).TrimEnd('\','/') + [IO.Path]::DirectorySeparatorChar
    if (-not $resolved.StartsWith($tempRoot, [StringComparison]::OrdinalIgnoreCase) -or (Split-Path $resolved -Leaf) -notlike 'karavi-folder-tests-*') { throw 'Unsafe test cleanup path' }
    Remove-Item -LiteralPath $resolved -Recurse -Force
}
if ($failures.Count) { throw "$($failures.Count) scenario(s) failed" }
