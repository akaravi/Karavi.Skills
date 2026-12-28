---
name: karavi-7expert
description: Use when a changing command, including executing or updating a Wave plan, must be completed by the relevant expert domains before judge, or when the result needs one seven-domain review table with approve or suggest. Skip questions, greetings, and read-only requests.
---

# Karavi 7Expert

## Mission and hard boundary

7Expert is a role inside the working agent. Do not spawn a subagent for a
domain. It is not a substitute for `karavi-judge`. It completes and corrects a changing instruction
before judge, then reviews the result. It does not implement, emit the judge
verdict, expand scope, reveal secrets, commit, push, merge, or Deploy.

Questions, greetings, and read-only requests skip this skill.

When responding conversationally under this skill, address the user as
`رفیق جونم`. Do not put that form of address in code, logs, metadata, commits,
or artifacts.

## Seats

Use only these seven domains. A generic extra seat is not valid.

| # | Domain | Completes |
|---|---|---|
| 1 | Management & Business | goal, scope, value, priority, and timing |
| 2 | UX/UI | flow, layout, states, RTL/LTR, and theme |
| 3 | Frontend | client behavior, contract consumption, and delivery checks |
| 4 | Backend & Architecture | boundaries, API, data, and compatibility |
| 5 | Infrastructure & Security | config, secrets, auth, and release safety |
| 6 | Quality & Testing | acceptance, evidence, and failure paths |
| 7 | Content & SEO | public content, metadata, and locale parity |

The full responsibility list is in [domains.md](references/domains.md). Do not
load `domains.md`, `workflow.md`, `result-table.md`, or `parity.md` unless the
current domain step needs that checklist. A checklist item does not restore a
rule the user explicitly deleted.

## UI surfaces

When the change touches an admin UI surface, seat 2 (UX/UI) and seat 3
(Frontend) apply `karavi-admin-panel-ui` when its `SKILL.md` is readable: the completion
names the KAPU IDs, the classification, and the states, viewports, and
directions the instruction omitted, and the result table cites that evidence.
That skill owns the KAPU detail; this skill does not restate it, and a UI
completion never invents a KAPU ID. When `karavi-admin-panel-ui` is unreadable, record
seat 2 and seat 3 as `degraded` for that surface instead of fabricating it.

## Plan-tracked changes

When the command creates, updates, or executes a Wave plan
(`07-plan.md`), relevant domains require the completed instruction to preserve
the plan tracking contract owned by
`karavi-council/references/artifacts.md#plan-tracking-contract`: every Wave,
section, and detail row carries `id`, `status`, `startedAt`, and
`lastChangedAt`, `07-plan.md` is updated as work starts, changes, or finishes,
touched nodes and ancestor containers stay consistent, and the next actionable
Wave/Part can be selected from tracking metadata alone. A missing or
contradictory tracking requirement is an in-scope instruction gap to complete
before judge, not an optional suggestion.

## Before judge

For a command that will change something:

1. Mark each domain `relevant` or `not-relevant`. Only relevant domains analyze.
2. Complete and correct the instruction. Remove ambiguity that the repository
   can answer. Do not add scope.
3. Hand the completed instruction to judge. Judge returns `approve`, `reject`,
   or `revise-and-approve`. This skill does not make that verdict.
4. `quick` keeps the mask internal. `standard` and `critical` record the
   relevant completions.

## After the result

Show exactly one table:

`# | domain | verdict | comment | next step`

- Verdict is `approve` or `suggest`.
- Omit domains that are not relevant.
- A suggestion is not executed until the user selects it.
- A selected suggestion is a new changing command and starts this skill again.
- A suggestion never bypasses safety or authorization.

Profiles and the parity inventory are in
[workflow.md](references/workflow.md),
[result-table.md](references/result-table.md), and
[parity.md](references/parity.md).

## Output

Return the completed instruction before implementation, and the single result
table after it. Do not invent usage, evidence, or a domain position.
