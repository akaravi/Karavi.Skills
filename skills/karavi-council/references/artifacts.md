# Karavi Council Artifact Contract

## State

`_state.md` records `schemaVersion`, council id, scope, profile (`quick|standard|critical`), current phase, lifecycle (`running|completed|blocked|failed`), seat availability, changed transitions with UTC timestamps, active blockers, and next action. Do not rewrite unchanged state as new evidence.

## Core files

| File | Required content |
|---|---|
| `00-brief.md` | user goal, problem, in-scope/out-of-scope, success criteria, constraints, profile |
| `01-context.md` | repository/config/history evidence, affected surfaces, relevant skills, sibling patterns |
| `02-assumptions.md` | assumption, evidence, owner, invalidation signal, consequence |
| `03-approaches.md` | real alternatives, trade-offs, cost, security, migration, rollback, verification |
| `04-risks.md` | risk, severity, likelihood, impact, mitigation, trigger, owner, residual risk |
| `05-decisions.md` | ADR id, decision, evidence, alternatives rejected, consequences, invalidation |
| `06-spec.md` | behavior, contracts, data/API/UI boundaries, failure paths, i18n/theme/accessibility, acceptance |
| `07-plan.md` | ordered Waves, Parts, dependencies, exact files/interfaces, commands, tests, owners, rollback, micro-steps, and tracking metadata |
| `08-readiness.md` | requirement matrix, gate results, tracking validation result, unresolved findings, degraded seats, verdict, handoff |

## Plan tracking contract

`07-plan.md` is the shared coordination surface for every later agent. It
groups Parts into ordered Waves (`W-01`, `W-02`, ...). A Wave holds the Parts
of one dependency layer; a later Wave starts only after its prerequisite
Parts in earlier Waves are `done` or `skipped`.

Every tracked node — each Wave, each section inside a Wave or Part, and every
detail row inside a section — carries these four fields:

| Field | Required value |
|---|---|
| `id` | stable identifier: `W-01`, `W-01.S-01`, `W-01.P-01`, `W-01.P-01.S-02.D-03` |
| `status` | exactly one of `not-started`, `in-progress`, `blocked`, `done`, `skipped`, `failed` |
| `startedAt` | UTC ISO-8601 timestamp (`YYYY-MM-DDTHH:MM:SSZ`) of the first transition into `in-progress`; `—` while no work has started (`not-started`, pre-start `blocked`, or `skipped`) |
| `lastChangedAt` | UTC ISO-8601 timestamp of the last status, content, date, or dependency change; never blank |

### Status meaning

| Status | Meaning |
|---|---|
| `not-started` | no work performed; `startedAt` is `—` |
| `in-progress` | work has begun and `startedAt` is set; a container follows the derived status rules below |
| `blocked` | an active blocker or unmet prerequisite prevents progress; the row or a linked decision ID records the reason and resume condition; `startedAt` is `—` only when work never started |
| `done` | completed and verified with recorded evidence |
| `skipped` | intentionally dropped or out of scope; the row records the reason and owner; `startedAt` is `—` if never started |
| `failed` | verification failed and `startedAt` is set; rework or a decision is required |

### Granularity

- Each Wave header carries `status`, `startedAt`, and `lastChangedAt`, plus
  `dependsOn`, goal, and exit criteria; its goal and exit criteria are tracked
  detail rows.
- Each Part header carries `id`, `wave`, `status`, `startedAt`,
  `lastChangedAt`, `prerequisites`, `dependsOn`, `owner`, `scope`, and links to
  its sections.
- Every section of a Wave or Part — files/interfaces, action and micro-steps,
  tests and verify commands, failure handling, rollback, completion criteria —
  is a table or list where every detail row carries `id`, `status`,
  `startedAt`, and `lastChangedAt` next to the detail content.
- Prose outside a tracked row is narrative only and is never an instruction
  to a later agent. If a detail must be executed or verified, it has a tracked
  row.

### Container derivation

A Wave or section status is derived from its children, never set by hand:

1. `failed` when any child is `failed` and no child is `in-progress`;
2. else `blocked` when any child is `blocked` and no child is `in-progress`;
3. else `in-progress` when any child is `in-progress`, or when any child has a
   `startedAt` timestamp and not every child is `done`/`skipped`;
4. else `skipped` when every child is `skipped`;
5. else `done` when every child is `done` or `skipped`;
6. else `not-started`.

A container's `startedAt` is set once, when its first descendant enters
`in-progress`, to that earliest descendant `startedAt`. It is `—` while no
descendant has started and never changes afterward. Its `lastChangedAt` is the
latest `lastChangedAt` among its children and its own content change.

### Creation and update protocol

- At plan creation all nodes are `not-started`, every `startedAt` is `—`, and
  every `lastChangedAt` is the same plan creation UTC timestamp.
- Any later agent that starts, edits, blocks, completes, skips, fails, or
  reopens a node updates that node and every ancestor container's `status` and
  `lastChangedAt` in the same change, and sets an ancestor's `startedAt` only
  when it is still `—` and a descendant has just entered `in-progress`.
- Set `startedAt` once on the first transition to `in-progress`; never clear
  or backdate it. `not-started` must have `—`; `in-progress`, `done`, and
  `failed` must have a timestamp; `blocked` and `skipped` carry a timestamp
  only after work started. Never touch dates on unchanged nodes and never
  invent a future timestamp.
- Reopening a `done` node requires a reason and owner, resets affected
  descendants to `not-started`, updates `lastChangedAt`, and keeps the original
  `startedAt`.
- Never reuse or renumber IDs after the readiness handoff. New details take
  new IDs; removed details become `skipped` with a reason.
- A reader decides from the plan alone: skip `done`/`skipped`, resume
  `in-progress`, honor the recorded resume condition of `blocked`, fix
  `failed`, and never start a node whose prerequisite or Wave is not `done` or
  `skipped`.

### Readiness validation

`07-plan.md` fails readiness when any Wave, section, or detail row:

- lacks `id`, `status`, `startedAt`, or `lastChangedAt`;
- uses a status outside the fixed vocabulary;
- has a `startedAt` timestamp while `not-started`, or `—` while `in-progress`,
  `done`, or `failed`;
- has `lastChangedAt` earlier than `startedAt`;
- disagrees with its children's derived status or `lastChangedAt`;
- changes or clears a `startedAt` that was already set;
- has a cyclic dependency or a Wave order that violates `dependsOn`;
- renumbers or reuses an ID after handoff.

`08-readiness.md` records the tracking validation result and the UTC time it
ran. A fresh-context executor simulation must name the next executable
Wave/Part and its exact details from the plan metadata alone, without guessing.

## Part contract

Each Part contains `id`, `wave`, `status`, `startedAt`, `lastChangedAt`, `prerequisites`, `dependsOn`, `owner`, `scope`, `files`, `action`, `expectedResult`, `verifyMethod`, `rollback`, and `completionCriteria`. A Part is not ready if it has an unresolved placeholder, unknown dependency, missing verification, or missing, invalid, or contradictory tracking fields. Every Part detail row follows the plan tracking contract above.

## Readiness checklist

- Scope is complete and no new scope is hidden in a Part.
- Every requirement and acceptance criterion maps to evidence and a Part.
- Principal decisions are present for consequential architecture choices.
- Adversarial findings are resolved, accepted-risk, or explicitly blocked.
- Failure scenarios, security, compatibility, parity, cost, and rollback are covered.
- The plan is executable by a fresh agent without relying on the council transcript.
- Every Wave, section, and detail row carries valid tracking fields, and its status and dates agree with its children.
- Readiness is `ready` only when all required gates pass; otherwise record `blocked` or `degraded`.
