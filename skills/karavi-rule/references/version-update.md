# Version ownership and the `update ver` procedure

Owner: `karavi-rule` (rule `global-version-abcd`; see
[global-rules-complete.md](global-rules-complete.md) and
[coverage-matrix.md](coverage-matrix.md)). One procedure for **every project of
the company, in any language, architecture, or topology**. Load it whenever a
request bumps, sets, or reviews a product version ("update ver", release, tag,
publish, artifact).

## 1. Principles

- The product version is `A.B.C.D` - plain numeric segments, no build metadata.
- Each project has exactly one canonical owner: its `versionManifest`
  (one file plus the key that holds the value).
- Every other appearance of the version is derived from the manifest, never
  hand-edited, and never a second committed copy.
- `update ver` changes only the product version. It never touches dependencies,
  lockfiles, or unrelated fields.
- The update is atomic: lock, read, compute, write the manifest and every
  consumer together, then diff, read back, reconcile, and verify.
- If the manifest, timezone, day-code policy, uniqueness, or consumer mapping is
  ambiguous, do not guess; report the blocker and the evidence.

## 2. The model: one parameter per project

"Project" means any independently versioned deliverable: a service, web or
desktop app, mobile app, library, package, static site, container image, CLI, or
browser extension. The model is identical regardless of language or architecture.

```mermaid
flowchart LR
  M["versionManifest (canonical A.B.C.D)"] --> C1["consumer: build metadata"]
  M --> C2["consumer: app/UI shows version"]
  M --> C3["consumer: package/artifact version"]
  M --> G["generated artifact (build, gitignored)"]
```

- **Manifest** - the single committed file that owns `A.B.C.D`.
- **Consumers** - every other place the version must appear, each with a value
  format (identity or a transform of the manifest value).
- **Generated artifacts** - build-time outputs produced from the manifest and
  gitignored (never a second committed copy).

## 3. Choosing the manifest (architecture-neutral)

Pick the file the project's own ecosystem already treats as authoritative, or
introduce a dedicated manifest when none fits.

| Ecosystem family | Typical manifest candidate | Adapter |
|---|---|---|
| JS/TS (npm, pnpm, yarn) | `package.json` | json |
| .NET / MSBuild | `Directory.Build.props`, `*.csproj` | props / xml |
| Dart / Flutter | `pubspec.yaml` | yaml |
| Python | `pyproject.toml`, `__init__.py` | regex / any |
| Rust | `Cargo.toml` | regex / any |
| Java / Kotlin | `pom.xml`, `build.gradle` | xml / regex |
| Go, shell, or no native manifest | a dedicated `version.json` / `version.txt` | json / plain |
| Container / Helm / IaC | chart `Chart.yaml`, image labels | yaml / regex |

Rules:

- The project's own manifest may be **declared** as the `versionManifest`.
  Dependency ranges inside it and every lockfile never define the product
  version, and `update ver` never touches them.
- Prefer the raw `A.B.C.D` wherever the ecosystem accepts it (for example
  `npm`/`pnpm` accept a four-segment `version`, so no second format is needed).
- Where a format cannot hold `A.B.C.D` (strict semver, `x.y.z+built`, platform
  build numbers), derive its value from the manifest with a single transform.

## 4. Consumer value formats

Each consumer declares a format with placeholders:

| Placeholder | Meaning |
|---|---|
| `<V>` | full `A.B.C.D` |
| `<C>` | day code (e.g. `Mdd`) |
| `<D>` | build/same-day sequence |
| `<CD>` | `<C><D>` (collapsed form) |

Examples: identity `"<V>"`; strict semver `"1.0.<CD>"`; labeled
`"appVersion = \"<V>\""`. Define each transform once so it cannot drift.

## 5. Procedure (atomic)

1. **Lock** the manifest (lock file or exclusive edit) against concurrent runs.
2. **Read** the manifest and enumerate every consumer.
3. **Compute** the next version: same day `D = D + 1`; new day
   `C = today's day code` and `D` follows the manifest's policy
   (`global-version-abcd` default is `D = 0`; use `1` only if the manifest says
   so). Read the day-code timezone from the manifest; use UTC when absent.
4. **Write** the manifest and every consumer in the same operation; generate
   derived artifacts.
5. **Diff, format, read back, reconcile** each consumer.
6. **Verify** proportionately (see the checklist).
7. **Record evidence**: manifest path, old `->` new, consumer list, commands,
   results, and any limitation.

## 6. Wire generation into every build and test path

A generated artifact that is gitignored must be produced by **every** path that
compiles, builds, or tests the project (local, CI build job, CI test job).
Document a fresh-checkout generation command, and add it to each path. A missing
generated file must fail loudly, not silently.

## 7. Tooling

Use the architecture-neutral, CONFIG-driven template:
[../assets/update-ver.template.ps1](../assets/update-ver.template.ps1). It is an
illustrative scaffold, not a finished tool.

- Configure the manifest and the consumer list; each consumer picks an adapter:
  `props` (MSBuild version elements), `json` (top-level key), `yaml` (key line),
  `xml` (element text), `regex` (custom pattern/replacement), `generate`
  (render a whole file - use for gitignored build outputs).
- Confirm `VersionTimezone` (day-code timezone, `UTC` when absent) and
  `NewDayResetD` (rule default `0`) before running.
- It acquires the lock **before** reading the manifest and computing the next
  version (so two runs cannot compute the same next version from stale state),
  preflights every target before writing, writes the manifest and the consumers,
  then reconciles (manifest read-back plus a value check per consumer) while it
  still holds the lock, and rolls back on any failure - including files the run
  created. `-WhatIf` is a separate read-only path that takes no lock. Run it first.
- Extend it where the project needs more: per-ecosystem validation, tags,
  artifacts, changelog, image labels.

## 8. Checklist

- [ ] One committed version parameter per project; duplicates deleted.
- [ ] Dependency ranges and lockfiles untouched.
- [ ] Generated artifacts gitignored and produced by every build/test path.
- [ ] `update ver` diff shows only version fields.
- [ ] Writers replace only the value (never round-trip a whole JSON/YAML file).
- [ ] Every consumer reconciled and read back; a cheap build where available.
- [ ] Public read API unchanged, so application code did not change.
- [ ] Evidence recorded; limitations stated.

## 9. Anti-patterns

- The same literal version duplicated across several committed files.
- Rewriting `package.json` (or any manifest) with a serializer that reformats
  the whole file.
- Committing a generated version file, or generating it in only one build path.
- Assuming one global "one file for all projects" model: each project owns one
  parameter unless the projects are genuinely one product.
- Bumping dependencies as a side effect of a version change.
