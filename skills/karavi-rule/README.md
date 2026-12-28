# karavi-rule

Central skill for activating Karavi global rules, installing the base skills,
and routing each request to the skill that owns it.

In conversational replies under this skill, address the user as `رفیق جونم`.
Do not put that form of address in code, logs, metadata, or artifacts.

## Responsibility

`karavi-rule` activates the canonical rule source. `karavi-council`,
`karavi-folder`, and `karavi-judge` are mandatory. When a skill's `SKILL.md`
is readable, the matching rule follows that skill and does not restate its procedure:

- `karavi-council` for plans, architecture, options, ADRs, and readiness, with its seats as subagents and `07-plan.md` tracking metadata;
- `karavi-folder` for workspace structure, migration, and cleanup;
- `karavi-judge` for evidence acceptance, including plan tracking validation; the pre-implementation verdict stays `approve`, `reject`, or `revise-and-approve`;
- `karavi-7expert` for completing a changing command (including plan tracking requirements for Wave plans) and the result table;
- `karavi-prompt` as stage zero for an incoming instruction, binding plan tracking for Wave plan prompts;
- `karavi-admin-panel-ui` for an in-scope administration UI surface: the KAPU catalog, design tokens and themes, component and page standards, responsive and RTL/LTR behavior, states, schema-driven UI, permission-aware and multi-tenant screens, accessibility, and traceability. It is a reference role, supplies evidence, and never emits the acceptance verdict.

Cross-cutting rules such as scope, secrets, Git, Deploy/FTP, encoding, security,
and i18n stay in the global rules. Procedures that overlap those skills are
delegated to the owning skill.

Stored rule text is English and lives in
[`references/global-rules-complete.md`](references/global-rules-complete.md).
Ownership of the 70 active rule IDs is in
[`references/coverage-matrix.md`](references/coverage-matrix.md).
The product-version procedure for `global-version-abcd` is in
[`references/version-update.md`](references/version-update.md), with a drop-in
template in [`assets/update-ver.template.ps1`](assets/update-ver.template.ps1).
An identifier removed by an explicit merge is gone, and the surviving identifier owns that invariant.

## Stage zero

A greeting, an approval, a rejection, a deletion decision, or selection of one
result-table suggestion passes through stage zero unchanged (stage zero does not
rewrite it). Every other instruction,
when `karavi-prompt` has a readable `SKILL.md`, is corrected by that skill in
the same turn. The reply shows the corrected text and the guard verdict, then
continues. A guard block stops the flow. If the skill is missing or
unreadable, the raw text continues and the arming procedure is not invented.
Commit, push, and Deploy keep their own authorization.

## System workflow

Stage zero runs first. A question or read-only request ends at the direct
answer. A written plan uses Council subagents and ends at the readiness
handoff with valid `07-plan.md` tracking metadata. A changing command,
including executing or updating a Wave plan, is an in-agent 7Expert completion, then
`approve`, `reject`, or `revise-and-approve`, then implementation. After the
result, one 7Expert table is shown and `karavi-judge` returns `accept`,
`block`, or `fail`. Folder, telephony, and deploy skills are not steps on
this path. The single chart for that path is in the repository
[README](../../README.md#workflow).

## Prompt cycle

Selecting a `suggest` row from the result table is a decision token. It returns
to the same incoming text and starts another changing command.

## Plan-writing cycle

A small, reversible change with a known verification path skips this cycle.
Consequential, multi-part, or unclear work enters it. When `karavi-council`
has a readable `SKILL.md`, that skill runs the cycle and this rule does not
copy its phases. A readiness gap returns to council and does not start
implementation. A ready result ends at the handoff with valid `07-plan.md`
tracking metadata. Implementation or Wave execution is a new changing command. If the skill is missing or unreadable, write only the
minimum plan the request already requires. The not-ready return is on the same
system chart.

## Install

### Install `karavi-rule`

```powershell
npx -y skills add https://github.com/akaravi/Karavi.Skills --skill karavi-rule
```

After installation, confirm that `SKILL.md` exists and is readable in the agent runtime.

Installing this skill is not the same as activating the global rules. Init needs
PowerShell, write access to the global destinations, and the canonical tree on
the same machine. This skill does not invent a missing rule source and does not
run the Council, Folder, or Judge workflow in their place.

### Mandatory dependencies

`karavi-council`, `karavi-folder`, and `karavi-judge` are mandatory. Also install
`karavi-7expert`. Verify each one separately:

```powershell
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-council
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-folder
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-judge
npx skills add https://github.com/akaravi/Karavi.Skills --skill karavi-7expert
```

These commands match [`installation.md`](references/installation.md) and use the
available `npm`. `pnpm` is not required. Install and check each dependency
separately so one failure is not hidden by a group install.

Run each command separately, then confirm that `SKILL.md` exists and is readable.
Installation does not authorize commit, push, Deploy, FTP, a production change, or a scope change.

## Rule source

After the source exists, the official sync must run so every agent uses the same
hash and body. A technical disagreement is not an automatic `block`. Turn it
into a decision packet with evidence, options, the decision, owner, action,
verify method, and residual risk. Only a hard safety or authorization stop halts the work.

## Global initialization

To place the rules in the global surface of every supported agent:

```text
/karavi-rule init
```

PowerShell equivalent:

```powershell
& .\scripts\karavi-rule.init.ps1 -Language en
```

The script runs from wherever the skill is installed and resolves the bundled
source relative to itself, so no absolute path or external tree is required.
The bundled source is English only. `-WhatIf` previews the destinations without
writing. `-NoBackup` is allowed only when the caller explicitly accepts loss of
the previous copy. Do not edit generated files by hand.

This command installs from `references/canonical/assembledPrompt.v4.0.2.txt`,
creates backups, and then verifies hash, body, encoding, and removal of the old
sidecar.

## Activation evidence

The active source is this skill's own bundled
`references/canonical/assembledPrompt.v4.0.2.txt`. A missing bundled source
means the installation is incomplete.

The activation report must record the active source path and identity, the exit
status of each install, discovered skill paths, UTF-8 readability, the exact
`SKILL.md` name, the routing decision, and the next action with its verify method.
The initializer message alone is not evidence of the destination hash, body, and encoding checks.

A missing dependency is `decision-required`. Continue only with safe,
non-destructive work that does not depend on it. No install or init grants
secret access, a Git mutation, Deploy, or a production change. Do not put
credentials or raw sensitive logs in the report. `karavi-prompt` and
`karavi-7expert` are used when their `SKILL.md` is readable. Their absence is
not permission to invent the missing procedure. `karavi-prompt` is not a mandatory install.

## References

- [`SKILL.md`](SKILL.md)
- [`references/installation.md`](references/installation.md)
- [`references/skill-routing.md`](references/skill-routing.md)
- [`references/coverage-matrix.md`](references/coverage-matrix.md)
- [`references/global-rules-complete.md`](references/global-rules-complete.md)
- [`references/migration.md`](references/migration.md)

## License

Apache-2.0
