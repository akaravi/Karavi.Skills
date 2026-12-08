# karavi-folder

User guide for `karavi-folder`. By default it creates the full `karavi/`
skeleton (23 folders), finds legacy names and migrates them, and safely removes
temporary `karavi.temp.*` files and caches.

## 1. What it does

| Section | Operation | Detail |
|---|---|---|
| 1 | Initialize, create, and migrate (`init` / `create`) | Full structure (23 folders by default) plus rename and move of legacy folders |
| 2 | Clean temporary data (`clean`) | Remove logs, temporary status reports, temporary build/deploy output, and caches |
| 3 | Screenshots and evidence (`shots`) | Provide and empty `karavi.temp.shots` and `karavi.temp.evidence` |

### Invariants

- Default is Full: 23 folders.
- Migration does not delete data. Existing `karavi/` content is moved into the new names.
- Source, `karavi.history`, `karavi.deploy.config`, prompts, and documents are never deleted by clean.
- Only the current repository is touched. Do not import another project's `karavi/` tree.
- Re-running is idempotent.
- Every scaffolded folder gets a short `readme.md` with both Persian and English
  descriptions and labels explaining its purpose and expected files, including `karavi/`
  and grouping parents (also in Core). Paths and example filenames stay unchanged.
  Existing README files, including migrated files and alternate casing, are
  preserved. Reruns fill missing guides; `WhatIf` writes nothing and cleanup
  keeps guides. Temporary-folder guides remain gitignored.

راهنمای پوشه‌ها: هنگام `init` و `create`، در هر پوشهٔ ساخته‌شده یک
`readme.md` کوتاه با توضیحات و عنوان بخش‌ها به هر دو زبان فارسی و انگلیسی دربارهٔ دلیل وجود پوشه و نوع فایل‌های مناسب آن ایجاد می‌شود.
README موجود بازنویسی نمی‌شود و پاک‌سازی هم راهنماها را نگه می‌دارد.
این راهنماهای محلی استثنای مستندِ محل نگهداری توضیحات هستند، نه منبع قوانین پروژه.
هنگام کپی ابزارها در پروژه، فایل `karavi-folder.guides.json` را کنار
`karavi-folder.init.ps1` قرار دهید؛ متن دوزبانه با رمزگذاری UTF-8 از آن خوانده می‌شود.

## 2. Standard folders (Full — 23)

| # | Path | Use |
|---|---|---|
| 1 | `karavi/karavi.plans.prompt` | Prompts and plans only |
| 2 | `karavi/karavi.history` | Daily history (`history.YYYY-MM-DD.md`); never deleted |
| 3 | `karavi/karavi.deploy.config` | Deploy and FTP settings for this repository |
| 4 | `karavi/karavi.scripts.command` | Operator and agent commands |
| 5 | `karavi/karavi.scripts.tools` | Helper scripts and tools |
| 6 | `karavi/karavi.temp.logs` | Temporary logs (gitignored); removable |
| 7 | `karavi/karavi.temp.status` | Temporary status reports (gitignored); removable |
| 8 | `karavi/karavi.temp.deploy` | Temporary deploy files (gitignored); removable |
| 9 | `karavi/karavi.temp.build` | Temporary build output (gitignored); removable |
| 10 | `karavi/karavi.temp.shots` | Temporary screenshots and photos (gitignored); removable |
| 11 | `karavi/karavi.temp.evidence` | Temporary evidence collected while working (gitignored); removable |
| 12 | `karavi/karavi.assets/brand` | Brand assets and logos |
| 13 | `karavi/karavi.assets/icons` | Icons, SVGs, and favicons |
| 14 | `karavi/karavi.assets/screenshots` | Screenshots |
| 15 | `karavi/karavi.assets/templates` | Text and code templates |
| 16 | `karavi/karavi.mockup` | Mockups and wireframes |
| 17 | `karavi/karavi.doc` | Technical documentation |
| 18 | `karavi/karavi.BusinessModel.Doc` | Business-model documents |
| 19 | `karavi/karavi.Customer.doc` | Customer and persona documents |
| 20 | `karavi/karavi.OnlineContent/SociaMediaContent` | Social content |
| 21 | `karavi/karavi.OnlineContent/WordPressContent` | WordPress content |
| 22 | `karavi/karavi.OnlineContent/LinkedinConetnt` | LinkedIn content |
| 23 | `karavi/karavi.Rules` | The only canonical, versioned project-rule source |

### Artifact placement

Every agent, script, and tool classifies a file before writing it and stores it
under the matching `karavi/` path:

- Technical docs → `karavi/karavi.doc`
- Plan and prompt → `karavi/karavi.plans.prompt`
- Rule and policy → `karavi/karavi.Rules`
- Status and logs → `karavi/karavi.temp.status` and `karavi/karavi.temp.logs`
- Temporary screenshots and evidence → `karavi/karavi.temp.shots` and `karavi/karavi.temp.evidence`
- History → `karavi/karavi.history`
- Scripts and tools → `karavi/karavi.scripts.command` and `karavi/karavi.scripts.tools`
- Business, customer, online content, assets, and mockups → the matching canonical folder

Do not create `docs/`, `plans/`, `reports/`, `notes/`, `artifacts/`, `publish/`, `temp/`, or `tmp/`
at the repository root for those kinds of files. Move an existing file without
overwriting a collision. Source code, manifests, lockfiles, required runtime
configuration, and tool loaders may stay outside `karavi/`. A loader must not
define an independent policy. If the destination is unclear, do not invent a folder.

The full matrix is in [references/folders.md](references/folders.md).

## 3. Legacy migration

On `init` or `create`, old names under `karavi/` are renamed and moved. The
mapping is in [references/folders.md](references/folders.md).

## 4. Commands

| Command | Effect |
|---|---|
| `/karavi-folder init` | Full initialization (23 paths) plus migration |
| `/karavi-folder init --core` | Core initialization (12 paths) plus migration |
| `/karavi-folder create` | Full structure and migration, same as init |
| `/karavi-folder clean` | Clear `karavi.temp.logs` and `karavi.temp.status`, and empty `karavi.temp.shots` and `karavi.temp.evidence` |
| `/karavi-folder clean --deep` | Default scope plus `karavi.temp.build` + `karavi.temp.deploy`, caches, and repo-level outputs |
| `/karavi-folder clean --what-if` | Preview the cleanup and delete nothing |
| `/karavi-folder shots` | Provide and empty `karavi.temp.shots` and `karavi.temp.evidence` |
| `/karavi-folder help` | Show this guide |

Standing command for every repository:

```text
/karavi-folder init
```

PowerShell from the repository root:

```powershell
# Initialize and migrate the full structure
& "karavi/karavi.scripts.command/karavi-folder.init.ps1"

# Create and migrate
& "karavi/karavi.scripts.command/karavi-folder.create.ps1"

# Ordinary cleanup
& "karavi/karavi.scripts.command/karavi-folder.clean.ps1"

# Provision and empty the screenshot and evidence temp folders
& "karavi/karavi.scripts.command/karavi-folder.shots.ps1"

# Deep cleanup preview
& "karavi/karavi.scripts.command/karavi-folder.clean.ps1" -Deep -WhatIf
```

## 5. What clean removes

### `clean` (default)

Only temporary files in `karavi.temp.logs` and `karavi.temp.status`:
`*.out.txt`, `*.err.txt`, `_tmp-*`, `_fix-*`, `*.pid`, token or state dumps, and temporary HTML or JSON.
Also empties `karavi.temp.shots` and `karavi.temp.evidence`.

### `clean --deep`

Everything above, plus:

- Contents of `karavi.temp.build/` and `karavi.temp.deploy/`
- Misplaced root paths, which are removed and not recreated: `publish/`, `artifacts/`, `.run-logs/`, `temp/`, `tmp/`, `LastRunInfo.html`, `Deploy_Summary.html`
- Build caches: `**/bin/`, `**/obj/`, `**/.dart_tool/`, `.next/`, `dist/`, `out/`, `node_modules/.cache/`

### Never removed

- Project source
- `karavi.history/`
- `karavi.deploy.config/`
- `karavi.plans.prompt/`
- `karavi.scripts.*`
- `karavi.doc/`, `karavi.BusinessModel.Doc/`, `karavi.Customer.doc/`, `karavi.OnlineContent/`
- `karavi.assets/` and `karavi.mockup/`
- `README.md` and `.gitkeep`

## 6. FAQ

- Existing `karavi/` folders are not deleted. `init` moves their files into the canonical folders.
- The default is the full 23-folder structure.
- `init` and `create` both build the full structure and migrate. `init` is the main entry for setup and repair.
- Running `init` again is safe. It does not damage folders that are already canonical.

## Project-rule location

Every `init` and `create`, including Core with 12 paths, must create
`karavi/karavi.Rules`. Project rules for agents, coding, architecture, workflow,
tests, quality, security, resilience, observability, UI, i18n, and contracts
live only there. Do not create a new rule in a scattered or temporary path.
`karavi.plans.prompt` holds prompts and plans only.

`AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, and tool rule files are loaders. They
must point at the canonical rules. The agent moves prior rule content without
changing its meaning. The script does not rewrite that meaning by itself. A
collision is kept with a `.legacy-*` suffix and recorded in the final report.
A second run must not create a duplicate file or rule.

The required checklist is in [references/folders.md](references/folders.md).
