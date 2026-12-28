---
name: karavi-council
description: Use when a project or major subsystem needs structured multi-agent planning, autonomous technical decisions, red-team analysis, failure-mode review, ADRs, a written specification, and an implementation-ready 07-plan.md with tracked Waves, sections, and detail rows (id, status, startedAt, lastChangedAt) plus readiness validation before coding.
---

# Karavi Council

## Position in the Karavi workflow

`Karavi` is the user-facing entry point. When a request needs a written plan
or pre-implementation design, Karavi routes it to this skill. The workflow is:

`stage zero → Karavi Council seats as subagents → readiness handoff`

A later implementation is a new changing command: in-agent 7expert, then
`approve|reject|revise-and-approve`, then the result, the 7expert table, and
`karavi-judge` evidence acceptance. Council must not emit `accept|block|fail`
or the pre-implementation verdict, and it must not start that implementation.

## Mission and hard gate

Karavi Council is a planning-only workflow. It turns a project or major
subsystem request into an auditable brief, assumptions, alternatives, risks,
binding decisions, specification, implementation plan, and readiness report.
Its terminal state is a written handoff at the readiness gate. It does not
implement code, scaffold production files, install dependencies, commit, push,
merge, Deploy, FTP, or silently expand scope. A later implementation request
starts a separate execution workflow.

Use it for architecture, API or DB changes, migrations, multi-consumer work,
security-sensitive changes, major UI flows, or any request whose implementation
path is not already clear. Do not use it for a small reversible change with a
known scope and verification path.

## Seats and authority

| Seat | Responsibility | Authority |
|---|---|---|
| Chair / Agent Main | runs the loop, reads context, writes every artifact, synthesises, enforces gates | owns scope and execution of the council; no vote on contested technical decisions |
| Principal | compares consequential options and signs binding ADR decisions | final technical authority for contested decisions |
| Adversary | independently frames the problem, attacks approaches, finds failure modes and gaps | advisory only; never decides or implements |
| Customer | optional acceptance-oriented advisory review | may request a Judge block only for evidence-backed high/critical acceptance defects or an unevaluable required decision |

The Chair stays in the working agent. Principal, Adversary, Customer, and each
Phase 6 executor simulation run as separate subagents. Principal and Adversary
are read-only. Only the Chair writes the repository. Do not play a seat inside
the Chair. If a subagent cannot be spawned, record that seat `degraded` and
never fabricate its result.

## Autonomy rule

The council resolves technical questions itself. Escalate to the user only if
all four conditions hold:

1. The issue blocks an artifact or acceptance decision.
2. It cannot be derived from repository evidence, rules, official docs, tests,
   or bounded inference, and Principal plus Adversary cannot infer it.
3. A wrong answer would cause material rework, risk, or cost.
4. The decision is genuinely user-owned: budget, legal policy, access,
   business rule, or personal preference. A technical judgment is not user-owned.

Anything failing one of these tests becomes an assumption with an ID,
confidence, blast radius, owner, evidence, and invalidation observation. Batch
surviving user questions once at the Phase 4 gate; do not ask them mid-round.

Routine advisory disagreement, info/low/medium findings, in-scope improvements,
missing optional tooling, and new-scope requests are recorded and routed; they
do not block by themselves. A demonstrated high/critical defect, missing
required prerequisite/evidence, or unresolved acceptance/security/contract/data
integrity issue opens an important decision record: Agent Main selects the best
safe remediation, fallback, rollback, or scope-preserving option and continues.
Do not leave the project idle merely because a finding is called a blocker.

## Block-to-decision policy

`block` is a decision signal, not an automatic stop. When a technical blocker
appears, immediately create a decision with the issue, evidence, options,
trade-offs, selected option, owner, action, verification, and residual risk.
Agent Main must choose the best evidence-backed option inside scope and proceed
with the smallest safe change. Use `decision-required` or `ACTION REQUIRED` for
the active state while the decision is being resolved.

Only a hard safety or authorization stop may pause execution: an exposed secret
requiring containment, destructive or production action without authorization,
an unavailable required credential/access, a legal/business decision owned by
the user, or an operation that cannot be made safe with a bounded fallback.
Even then, record the decision, safe interim work, owner, and exact resume
condition; never emit a bare `blocked` message.

## Setup

1. Identify the host harness and record it in `_state.md` and the final report.
2. Read target-repository `AGENTS.md`, `CLAUDE.md`, README, manifest, relevant
   history, rules, sibling files, and required skills. Repository rules outrank
   this skill.
3. Read [host-adapters.md](references/host-adapters.md),
   [resilience.md](references/resilience.md), and
   [cli-invocation.md](references/cli-invocation.md) before seat calls.
4. Create `karavi/karavi.plans.prompt/<YYYY-MM-DD>-<english-kebab-slug>/` with
   `_transcript/` and `_work/`. Both stay inside `karavi/`. Confirm `_work/` is gitignored; never place
   secrets or raw sensitive logs in either artifact area.
5. Verify available seat CLIs. Missing or unauthenticated tooling does not
   erase the run: apply quorum rules, continue independent phases, and record
   the exact degraded boundary.
6. Spawn one subagent per seat and record its id immediately.
   Phase 1 is blind and parallel; Phase 6 executor simulations are fresh and
   throwaway subagents; all other seat turns are sequential and resumable.

## Artifact and audit invariants

The artifact directory is the source of truth; sessions are only a cache.
Every prompt and reply is copied to `_transcript/NN-<phase>-<seat>-<occupant>.md`.
Write `_state.md` after every turn with current phase, lifecycle, seat roster,
session IDs, pending turn, ledger, changed transitions, blockers, and next
action. A resumed or rotated session is re-briefed from artifacts and never
claims continuity it cannot prove.

Use the complete contract in [artifacts.md](references/artifacts.md). The
canonical files are `_state.md`, `00-brief.md`, `01-context.md`,
`02-assumptions.md`, `03-approaches.md`, `04-risks.md`, `05-decisions.md`,
`06-spec.md`, `07-plan.md`, and `08-readiness.md`.

Plan tracking invariant: `07-plan.md` is the coordination surface for every
later agent. Every Wave, every section of a Wave or Part, and every detail row
in a section carries `id`, `status` (the fixed vocabulary in the plan
tracking contract), `startedAt`, and `lastChangedAt` in UTC ISO-8601. No
untracked detail is an instruction to a later agent. The definition, update
protocol, container derivation, and readiness validation live in the
[plan tracking contract](references/artifacts.md#plan-tracking-contract).

## Eight-phase loop

Run every phase. Do not load [phases.md](references/phases.md) until this cycle
starts, and do not load the other references until the named step needs them.
Scale prose for `quick|standard|critical`. Never remove a gate.

Phase 0 context, 1 blind framing, 2 approaches, 3 red team, 4 binding
decisions, 5 specification, 6 implementation plan, 7 readiness. Seats other
than the Chair are subagents. Stop at the readiness handoff.


## References

- [phases.md](references/phases.md) - eight phases, retries, and red flags; load only inside a plan cycle
- [artifacts.md](references/artifacts.md) - artifact templates, plan tracking contract, and Part contract
- [prompts-and-resilience.md](references/prompts-and-resilience.md) - seat prompts and recovery
- [cli-invocation.md](references/cli-invocation.md) - safe read-only CLI/session patterns
- [host-adapters.md](references/host-adapters.md) - Chair capabilities and harness differences
- [quality-gates.md](references/quality-gates.md) - readiness checklist and final report
- [resilience.md](references/resilience.md) - failures, quorum, rotation, pause and resume

